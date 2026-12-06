"""Engine-independent replay harness: setup steps, probes, fail-closed rules.

Replay rules, applied at every decision (docs/ENGINE_INTERFACE.md, "Replay rules"):
  1. Match the next setup step against the current decision. Exactly one distinct match ->
     execute it. Several distinct matches -> action_mismatch ("not unique").
  2. No match and the decision is passable -> decline it and log it with its legal options.
  3. No match, not passable, and the decision only asks which zone a card goes to (the core's
     placement prompt: select_place for one zone, naming the card) -> take the first zone the
     engine offers and record it (by "auto"). A plan that cares about the zone writes the
     select_place step, which is matched by rule 1; a step that names a zone the engine does not
     offer is still a mismatch, and a zone an effect asks for is never chosen for the plan.
  4. No match and not passable otherwise -> a pending required choice is action_mismatch, even
     after setup is exhausted. A settled idle/battle window can end the replay without making a
     choice, and so can a decision that lists the target of an open probe: the probe has its result
     there, whether or not it also waits for the end of the chain (until). A plan that asks "is this
     question put to the player" cannot be asked to answer it first (review 2026-12-04).
  5. The engine rejects a response (MSG_RETRY) -> the run is void (action_mismatch).

One list of cards, however many prompts: a step that lists the cards to choose is one action. The
engine may ask for them in one prompt, one card per prompt (select_unselect), or in several prompts
of different kinds one after the other (a Synchro Summon by the core's procedure: the Tuner in a
select_card, the other materials in a select_sum). At each prompt the listed cards it offers are
chosen, in the order the step lists them and no more than the prompt takes; the step is finished
when every listed card is chosen (review 2026-12-04: the Tuner prompt offers one card, and a step
listing both materials was refused there).

One activation, two prompt forms: the core offers an optional trigger effect either as a yes/no
activation offer (EFFECTYN, when it is the only one) or as an option of a chain window. A step
that names the card is the same action in both forms:
  - A chain step accepts the offer for that card. The offer names the card and where it is, never
    which effect. When the step names an effect (desc), the CHAINING the core sends for this
    activation must carry that description; anything else, or no activation at all, voids the run
    (effect_mismatch). A named effect is never taken on trust.
  - An effect_yn step with a card and answer true picks that card (and effect, when named) in a
    chain window.
  - An effect_yn step with a card and answer false declines that one card. When the window offers
    nothing else, that is the window's answer (pass). When it offers other effects too, the step
    is finished without answering the engine (record choice "decline"): the rest of the window
    stays open for the steps that follow, and the declined option is not offered to them. A
    mandatory effect cannot be declined.
Lua errors / protocol errors -> engine_error. Limits -> budget_exceeded.

Probes: {after: k, player, decision_kind, target}. target is a card's option, or for idle / battle
probes a phase command without a card ({cmd: to_bp | to_m2 | to_ep}: may the player move on to that
phase; review 2026-12-02). The observation interval runs from after
setup step k until setup step k+1 is executed (the decision step k+1 matches is included).
Results, checked in this order:
  present        some decision of decision_kind for `player` listed the target (for kind
                 "effect_yn" or "yesno", a card's yes/no question in either form counts: which one the
                 core sends is the script's choice; for kind
                 "chain", an activation-offer EFFECTYN whose activator is the target card counts too;
                 EFFECTYN has no effect identity, so when the target names an effect the window is
                 card_level_only until the activation shows which effect it was)
  present_auto   for chain probes only: not listed, and a CHAINING by `player` of the target that no
                 answered decision chose (automatic: true; during_resolution: true when another
                 effect was being resolved at that moment). Without `automatic` the replay could not
                 tell who started the activation.
  present_chosen for chain probes only: not listed in the interval, and the CHAINING of the target is
                 the activation a setup step itself chose before the interval opened (chosen: the
                 step, its decision, and whether the option was mandatory). It is not the engine
                 activating anything by itself (review 2026-11-30: an optional trigger a step had
                 accepted read "activated automatically").
  absent         at least one decision of decision_kind for `player` was seen, never listing it
  not_reached    no such decision and no such CHAINING -> the run is action_mismatch
same_card: where else in the interval the engine showed the target's card to either player without
it being the target (another command, effect, place, kind of decision, timing or player; an
activation of it that is not the target). A result that is not "present" is about the target as
written; this list is what keeps it from reading as "nothing about this card".

An inquiry probe may opt into until="chain_end". It stays open across subsequent setup
steps until an actual CHAIN_END, after observed chain activity. Only that observed end can
establish absence without an inquiry window; neither exhausted steps nor duel end can.
If at is specified, that timing must also be observed within the interval to prove absence.
A question that lists the target is "present" at once, with or without that end: the interval
only matters for saying that the question never came (review 2026-12-04: such a probe had its
question, and the run was still void because the chain had not ended).
"""
import time

from .adapter import BudgetError, RetryError
from .core import EngineError
from .scenario import ScenarioError
from . import jsonschema_lite

ACTIONS_SCHEMA = None
# Copies of one card in these zones are the same choice; for "overlay", copies attached to the same monster
# (told apart by overlay_seq; review 2026-12-02: three identical materials could not all be detached).
INTERCHANGEABLE_ZONES = ("hand", "deck", "extra", "grave", "removed", "overlay")
# A step that names the cards to choose is one action whatever prompt form the engine uses:
# one-shot (select_card / select_tribute / select_sum) or one card per prompt (select_unselect).
CARD_SELECTION = ("select_card", "select_tribute", "select_sum", "select_unselect")


def _offer_for_chain_step(step, d):
    """A chain step that names a card, at the core's yes/no offer to activate an effect."""
    return (step["decision"] == "chain" and d["kind"] == "effect_yn" and bool(d.get("activation_offer"))
            and "card" in step["choose"])


def _chain_for_offer_step(step, d):
    """An effect_yn step that names a card and an answer, at a chain window."""
    return (step["decision"] == "effect_yn" and d["kind"] == "chain"
            and "card" in step["choose"] and "answer" in step["choose"])


def _step_conditions(step):
    """What a step that picks an option or answers a prompt holds the engine to (everything but its answer)."""
    return {k: v for k, v in step["choose"].items() if k != "answer"}


def _declines_in_chain_window(step, d):
    """An effect_yn step that says no to one named card, at a chain window."""
    return _chain_for_offer_step(step, d) and not step["choose"]["answer"]


CARD_KEYS = ("card", "controller", "from", "seq")
# An action window calls it "activate", a chain window "chain": the same command.
ACTIVATION_CMDS = ("activate", "chain")
# What an option of each command carries, hence what a plan can hold it to.
CARD_CMDS = ("summon", "spsummon", "repos", "mset", "sset", "attack")    # a card and its place; no effect
PHASE_CMDS = ("to_bp", "to_m2", "to_ep", "shuffle")                      # the command is the whole option
# The commands each kind of action window can offer at all.
WINDOW_CMDS = {"idle": ("summon", "spsummon", "repos", "mset", "sset", "to_bp", "to_ep", "shuffle") + ACTIVATION_CMDS,
               "battle": ("attack", "to_m2", "to_ep") + ACTIVATION_CMDS,
               "chain": ACTIVATION_CMDS, "effect_yn": ACTIVATION_CMDS}
ACTION_KINDS = ("idle", "battle", "chain")
PROMPT_KINDS = ("effect_yn", "yesno")
# a failure of one of these kinds leaves the decision it names waiting for an answer (result["pending"])
PENDING_REASONS = ("required_decision_pending", "not_found", "not_unique", "bad_step", "bad_answer")

# What a setup step may carry, by its decision kind. Every key listed is compared with what the engine
# offers or applied as the answer when the step is executed; any other key is refused before the engine
# runs. A condition a plan wrote is never dropped silently (review 2026-11-29: an effect_yn step with a
# place but no card number answered the prompt for a card somewhere else).
_OPTION_KEYS = {"cmd", "card", "controller", "from", "seq", "desc"}
_CARD_LIST_KEYS = {"cards", "cancel"}
STEP_KEYS = {
    "idle": _OPTION_KEYS, "battle": _OPTION_KEYS, "chain": _OPTION_KEYS,
    "effect_yn": {"answer", "card", "controller", "from", "seq", "desc"},
    "yesno": {"answer", "card", "desc"},              # the prompt has a description only; it may be a card's string
    "select_option": {"option"},
    "select_card": _CARD_LIST_KEYS, "select_tribute": _CARD_LIST_KEYS, "select_sum": _CARD_LIST_KEYS,
    "select_unselect": _CARD_LIST_KEYS | {"finish"},  # finish: only a one-card-per-prompt selection is ended by a step
    "select_place": {"place", "card"},                # card: the card the core is placing
    "select_disfield": {"place"},
    "select_position": {"position", "card"},          # card: the card whose position is asked
    "select_counter": {"counts"},
    "sort_card": {"order"},
    "announce_race": {"value"}, "announce_attrib": {"value"}, "announce_card": {"value"},
    "announce_number": {"value"}, "rps": {"value"},
}
# The same for a probe target, by the probe's decision kind.
TARGET_KEYS = {
    "idle": _OPTION_KEYS, "battle": _OPTION_KEYS, "chain": _OPTION_KEYS,
    "effect_yn": _OPTION_KEYS,                        # cmd (activate / chain): the prompt must be an activation offer
    "yesno": {"card", "desc"},                        # no command, controller or place to compare with
}


def _unfit_conditions(kind, cond):
    """Conditions (a step's choose, a probe's target) that no option of this kind of decision could be held to.

    The tables above say which keys a kind uses. This is the same rule for their combinations: a
    command decides what else its option carries. A plan that asks for more gets no answer from the
    engine either way, so it is refused instead of being compared with nothing (review 2026-11-30:
    "summon" together with an effect description was reported present for any description)."""
    cmd = cond.get("cmd")
    if cmd is None or kind not in WINDOW_CMDS:
        return []
    if cmd not in WINDOW_CMDS[kind]:
        return [f"cmd {cmd!r} is never offered by a decision of kind {kind} "
                f"(it offers: {', '.join(WINDOW_CMDS[kind])})"]
    if cmd in PHASE_CMDS:
        extra = sorted(k for k in ("card", "controller", "from", "seq", "desc") if cond.get(k) is not None)
        if extra:
            return [f"cmd {cmd!r} names no card: {', '.join(extra)} cannot be compared with it"]
    if cmd in CARD_CMDS and cond.get("desc") is not None:
        return [f"desc names an effect; cmd {cmd!r} is not an activation and has none to compare it with"]
    return []


def unsupported(actions):
    """Keys of a schema-valid request that the replay could not hold the engine to. Returns messages."""
    errs = []
    for i, step in enumerate(actions["setup"]):
        kind, ch = step["decision"], step["choose"]
        where = f"$.setup[{i}].choose"
        extra = sorted(set(ch) - STEP_KEYS[kind])
        if extra:
            errs.append(f"{where}: {', '.join(extra)} cannot be used in a step of kind {kind} "
                        f"(such a step uses: {', '.join(sorted(STEP_KEYS[kind]))})")
        errs += [f"{where}: {m}" for m in _unfit_conditions(kind, ch)]
        if kind in CARD_SELECTION:
            said = [k for k in ("cards", "cancel", "finish") if ch.get(k)]
            if len(said) > 1:
                errs.append(f"{where}: {' and '.join(said)} cannot be combined in one step")
    for i, probe in enumerate(actions["probes"]):
        kind, target = probe["decision_kind"], probe["target"]
        where = f"$.probes[{i}].target"
        extra = sorted(set(target) - TARGET_KEYS[kind])
        if extra:
            errs.append(f"{where}: {', '.join(extra)} cannot be checked by a probe of kind {kind} "
                        f"(such a probe checks: {', '.join(sorted(TARGET_KEYS[kind]))})")
        errs += [f"{where}: {m}" for m in _unfit_conditions(kind, target)]
    return errs


def _question_in_the_other_form(step, d):
    """A yes/no step of one kind, at a yes/no question the engine sends in the other form.

    A card's question, or one of the engine's own, reaches the player as SELECT_EFFECTYN (effect_yn) or
    SELECT_YESNO (yesno), whichever function the card's script calls: 是否改变效果？ comes either way, and a
    plan cannot tell which (review 2026-12-04; probes have looked at both forms since 2026-12-02). A step of
    either kind answers the question. The core's offer to activate is not such a question: only an effect_yn
    step (or a chain step) answers it, so a yesno step written for a later question never accepts or declines
    an activation on its way there."""
    return (step["decision"] in PROMPT_KINDS and d["kind"] in PROMPT_KINDS and step["decision"] != d["kind"]
            and not (d["kind"] == "effect_yn" and d.get("activation_offer")))


def _kind_matches(step, d):
    if step["decision"] == d["kind"]:
        return True
    if _offer_for_chain_step(step, d) or _chain_for_offer_step(step, d) or _question_in_the_other_form(step, d):
        return True
    return (step["decision"] in CARD_SELECTION and d["kind"] in CARD_SELECTION
            and bool(step["choose"].get("cards")))


def _timing_matches(item, d):
    """A setup step or probe with "at" applies only to decisions taken at that battle timing."""
    if "at" not in item:
        return True
    return (d.get("timing") or {}).get("at") == item["at"]


def _step_matches(step, d):
    return step["player"] == d["player"] and _kind_matches(step, d) and _timing_matches(step, d)


def _expands_per_prompt(step, d):
    """True when a card list must be chosen across several one-card select_unselect prompts.
    A select_unselect step naming exactly one card keeps the explicit one-step-per-prompt form."""
    cards = step["choose"].get("cards") or []
    if d["kind"] != "select_unselect" or not cards:
        return False
    return step["decision"] != "select_unselect" or len(cards) > 1


# Prompts that take their cards in one answer (select_unselect takes one card per prompt).
ONE_ANSWER_SELECTION = ("select_card", "select_tribute", "select_sum")


def _listed_here(options, refs):
    """The cards of a step's list that these options offer: [(position in refs, option)], in list order.

    Each listed card takes one option; a card the options do not offer is left for a later prompt.
    None when a listed card fits several distinguishable options (not unique: the caller reports it)."""
    found, remaining = [], list(options)
    for pos, ref in enumerate(refs):
        try:
            o, _ = pick_unique(remaining, ref)
        except Mismatch as mm:
            if mm.reason == "not_unique":
                return None
            continue
        found.append((pos, o))
        remaining = [x for x in remaining if x["id"] != o["id"]]
    return found


def _spans_prompts(step, d):
    """True when a prompt that takes its cards in one answer offers only part of a step's card list,
    or offers more of it than it takes: the rest of the list is for the prompts that follow."""
    cards = step["choose"].get("cards") or []
    if d["kind"] not in ONE_ANSWER_SELECTION or len(cards) < 2:
        return False
    here = _listed_here(d["options"], cards)
    if not here:
        return False                        # none offered, or not unique: _resolve_step reports it
    if len(here) < len(cards):
        return True
    return d["kind"] != "select_sum" and len(cards) > d["max"]


def actions_schema():
    global ACTIONS_SCHEMA
    if ACTIONS_SCHEMA is None:
        ACTIONS_SCHEMA = jsonschema_lite.load("actions.schema.json")
    return ACTIONS_SCHEMA


class Mismatch(Exception):
    def __init__(self, reason, decision=None, step=None, detail=None):
        super().__init__(reason)
        self.reason = reason
        self.decision = decision
        self.step = step
        self.detail = detail


# ---------------------------------------------------------------------------
# option matching
# One comparison for setup steps and for probes (review 2026-11-30: the two had their own, and the same
# conditions were confirmed by a probe and refused by a step). How what the engine shows fits what a plan
# wrote:
#   YES   every condition is met by what the engine shows
#   CARD  the card and its place fit and the plan named an effect, but what the engine shows here does
#         not say which effect it is. Never a match on trust: a step is not executed on it, or is held
#         to the activation that follows; a probe reports it as card level only.
#   NO    a condition is not met
YES, CARD, NO = "yes", "card", "no"


def _effect_fits(named, actual):
    """A description a plan gave for an effect, against the description the engine reports for one."""
    if named is None or named == actual:
        return YES
    return NO if actual else CARD           # 0: the script gave the effect no description (SetDescription)


# The scenario (and the planner) name the field zone and the pendulum zones on their own ("fzone", "pzone"
# [left, right]); the core reports a card there as in the spell & trap zone: szone 5, and szone 0 / 4.
# A written place is compared as the core reports it (review 2026-12-02: a step "from": "fzone" never matched
# the field spell's activation, so the plan's own words for these zones could not be used).
FIELD_ZONE_SEQ = 5
PENDULUM_ZONE_SEQS = (0, 4)


def _place_condition(cond):
    """(from, seq or a tuple of allowed seqs or None) of written conditions, in the core's terms."""
    where, seq = cond.get("from"), cond.get("seq")
    if where == "fzone":
        return "szone", FIELD_ZONE_SEQ
    if where == "pzone":
        if seq is None:
            return "szone", PENDULUM_ZONE_SEQS
        return "szone", PENDULUM_ZONE_SEQS[seq] if seq in (0, 1) else -1
    return where, seq


def _place_fits(o, cond):
    """The written from / seq against an option or a prompt's card (`o` names its place as from / seq)."""
    where, seq = _place_condition(cond)
    if where is not None and o.get("from") != where:
        return False
    return seq is None or (o.get("seq") in seq if isinstance(seq, tuple) else o.get("seq") == seq)


def _fits(o, cond):
    """An option of an action or chain window (or the card a prompt is about) against written conditions.

    cmd, card, controller, from, seq are compared as they are ("activate" and "chain" are one command;
    "fzone" / "pzone" as the szone sequence the core reports, _place_condition).
    desc is an effect's description: only an activation has one, so a summon, set, change of position or
    attack of the same card is never the named effect."""
    if not _place_fits(o, cond):
        return NO
    for key in ("cmd", "card", "controller"):
        want = cond.get(key)
        if want is None:
            continue
        if key == "cmd" and want in ACTIVATION_CMDS and o.get("cmd") in ACTIVATION_CMDS:
            continue
        if o.get(key) != want:
            return NO
    if cond.get("desc") is None:
        return YES
    if "desc" not in o:
        return NO
    return _effect_fits(cond["desc"], o["desc"])


def _prompt_card(d):
    """The card a yes/no prompt is about. EFFECTYN names it and where it is; SELECT_YESNO has a
    description only, which names a card when it is one of the card's own strings (code * 16 + index)."""
    if d["kind"] == "effect_yn":
        return d.get("card") or {}
    desc = d.get("desc") or 0
    return {"card": desc >> 4} if desc >= 16 else {}


def _fits_prompt(d, cond, kind):
    """A yes/no prompt (effect_yn, yesno) against the conditions of a step or probe of `kind`.

    What a description (desc) in the conditions means depends on the kind that wrote it:
      - effect_yn / yesno: the prompt's own description when the two are equal (the plan named the
        prompt itself, e.g. 221). Otherwise, at the core's offer to activate, the effect's.
      - any other kind (chain, idle, battle): always the effect's, whatever the number (0 and 221
        are not special: review 2026-11-30).
    The core's offer to activate (desc 0 / 221) names the card and its place, never the effect, so a
    named effect is CARD there until the activation shows it (Run._settle_offer, Run._offer_was). A
    prompt that is not an offer to activate has no effect behind its description: another number is NO."""
    offer = d["kind"] == "effect_yn" and bool(d.get("activation_offer"))
    card = _prompt_card(d)
    keys = CARD_KEYS if d["kind"] == "effect_yn" else ("card",)     # SELECT_YESNO names no place or controller
    for key in CARD_KEYS:
        if cond.get(key) is not None and key not in keys:
            return NO
    for key in ("card", "controller"):
        if cond.get(key) is not None and card.get(key) != cond[key]:
            return NO
    if not _place_fits(card, cond):
        return NO
    if cond.get("cmd") is not None and not (offer and cond["cmd"] in ACTIVATION_CMDS):
        return NO                           # the plan asks for an activation; this prompt does not offer one
    named = cond.get("desc")
    if named is None:
        return YES
    if kind in PROMPT_KINDS and named == (d.get("desc") or 0):
        return YES                          # exactly the prompt that was named
    return CARD if offer else NO


def _identity(o):
    on_field = o.get("from") in ("mzone", "szone")
    return (o.get("cmd"), o.get("card"), o.get("controller"), o.get("from"),
            o.get("seq") if on_field else None, o.get("desc"), o.get("position"))


def pick_unique(options, f):
    """Return (option, note) or raise Mismatch('not_found' | 'not_unique')."""
    fits = [(o, _fits(o, f)) for o in options]
    found = [o for o, fit in fits if fit == YES]
    if not found:
        if any(fit == CARD for _, fit in fits):
            raise Mismatch("not_found", detail="the card is offered, but its option carries no effect "
                                               "description: the named effect cannot be confirmed")
        raise Mismatch("not_found")
    groups = {}
    for o in found:
        groups.setdefault(_identity(o), []).append(o)
    if len(groups) > 1:
        raise Mismatch("not_unique", detail=[g[0] for g in groups.values()])
    group = next(iter(groups.values()))
    if len(group) > 1:
        # same identity: interchangeable copies only if they are different physical cards
        physical = {(o.get("controller"), o.get("from"), o.get("seq"), o.get("overlay_seq")) for o in group}
        if len(physical) < len(group) or group[0].get("from") not in INTERCHANGEABLE_ZONES:
            raise Mismatch("not_unique", detail=group)
        return group[0], f"{len(group)} interchangeable copies; took the first"
    return group[0], None


def _resolve_step(decision, step):
    """Map a setup step to an engine choice. Returns (choice, note) or raises Mismatch('not_found'...)."""
    kind = decision["kind"]
    ch = step["choose"]
    opts = decision["options"]
    if _offer_for_chain_step(step, decision):
        # EFFECTYN names the activating card and its place, never which effect (desc 0 / 221). A step
        # that names an effect is confirmed against the CHAINING that follows (Run._settle_offer).
        fit = _fits_prompt(decision, ch, "chain")
        if fit == NO:
            raise Mismatch("not_found")
        note = "setup 写的是连锁发动，引擎以“是否发动”的询问提出这次发动，按发动执行"
        if fit == CARD:
            note += "；这个询问不带效果编号，发动后按引擎报告的效果编号核对"
        return [0], note
    if _chain_for_offer_step(step, decision):
        filt = {k: ch[k] for k in CARD_KEYS + ("desc",) if k in ch}
        o, note = pick_unique(opts, filt)
        if ch["answer"]:
            mapped = "setup 写的是“是否发动”的回答，引擎把这次发动放在连锁窗口里，按发动执行"
            return [o["id"]], f"{note}; {mapped}" if note else mapped
        # Declining one card. Run._consume_declines has already finished every such step whose window
        # offers something else as well, so here the declined card is all that is (still) offered.
        if o.get("forced") or not decision["passable"]:
            raise Mismatch("not_found", detail="a mandatory effect cannot be declined")
        if len(opts) > 1:
            # never reached through Run; fail closed so that other effects are never passed with the card
            raise Mismatch("bad_step", detail="declining one card of a chain window that offers others")
        return "pass", "setup 写的是不发动，引擎把这次发动放在连锁窗口里，按不发动执行"
    if kind in ("idle", "battle"):
        if "cmd" not in ch:
            raise Mismatch("bad_step", detail="idle/battle steps need choose.cmd")
        o, note = pick_unique(opts, ch)
        return [o["id"]], note
    if kind == "chain":
        o, note = pick_unique(opts, {k: v for k, v in ch.items() if k != "cmd"})
        return [o["id"]], note
    if kind == "effect_yn":
        if "answer" not in ch:
            raise Mismatch("bad_step", detail="effect_yn steps need choose.answer")
        # The prompt names the card and where it is. Whatever of card / controller / from / seq the step
        # gives is compared, with or without the card number (a step that gives none of them answers
        # whichever yes/no the engine asks here, as before).
        fit = _fits_prompt(decision, _step_conditions(step), "effect_yn")
        if fit == NO:
            raise Mismatch("not_found")
        if fit == CARD:
            # The core's offer to activate carries a generic description, never the effect's. A "yes" to
            # a named effect is given and then held to the CHAINING that follows, like a chain step
            # (Run._settle_offer). A "no" cannot be checked that way: which effect was declined stays unknown.
            if not ch["answer"]:
                raise Mismatch("not_found", detail="the offer does not say which effect it is for")
            return [0], "步骤点名了效果；这个询问不带效果编号，发动后按引擎报告的效果编号核对"
        return [0 if ch["answer"] else 1], None
    if kind == "yesno":
        if "answer" not in ch:
            raise Mismatch("bad_step", detail="yesno steps need choose.answer")
        # SELECT_YESNO has a description only; it names a card when it is one of the card's own strings
        if _fits_prompt(decision, _step_conditions(step), "yesno") != YES:
            raise Mismatch("not_found")
        return [0 if ch["answer"] else 1], None
    if kind == "select_option":
        if "option" not in ch:
            raise Mismatch("bad_step", detail="select_option steps need choose.option")
        hits = [o for o in opts if o["option"] == ch["option"]]
        if not hits:
            raise Mismatch("not_found")
        if len(hits) > 1:
            raise Mismatch("not_unique", detail=hits)
        return [hits[0]["id"]], None
    if kind in ("select_card", "select_tribute", "select_sum", "sort_card"):
        if kind == "sort_card":
            if "order" not in ch:
                raise Mismatch("bad_step", detail="sort_card steps need choose.order")
            return {"order": ch["order"]}, None
        if ch.get("cancel"):
            if not decision.get("cancelable"):
                raise Mismatch("not_found", detail="selection cannot be cancelled")
            return {"cancel": True}, None
        refs = ch.get("cards")
        if not refs:
            raise Mismatch("bad_step", detail="selection steps need choose.cards")
        chosen, notes, remaining = [], [], list(opts)
        for ref in refs:
            o, note = pick_unique(remaining, ref)
            chosen.append(o["id"])
            remaining = [x for x in remaining if x["id"] != o["id"]]
            if note:
                notes.append(note)
        if kind != "select_sum" and not (decision["min"] <= len(chosen) <= decision["max"]):
            raise Mismatch("not_found", detail=f"needs {decision['min']}-{decision['max']} cards, step gives {len(chosen)}")
        return chosen, "; ".join(notes) or None
    if kind == "select_unselect":
        if ch.get("finish"):
            if not decision.get("finishable"):
                raise Mismatch("not_found", detail="selection cannot be finished at this point")
            return {"finish": True}, None
        if ch.get("cancel"):
            if not decision.get("cancelable"):
                raise Mismatch("not_found", detail="selection cannot be cancelled")
            return {"cancel": True}, None
        refs = ch.get("cards") or []
        if len(refs) != 1:
            raise Mismatch("bad_step", detail="select_unselect steps pick exactly one card (one step per prompt)")
        o, note = pick_unique(opts, refs[0])
        return [o["id"]], note
    if kind in ("select_place", "select_disfield"):
        if "place" not in ch:
            raise Mismatch("bad_step", detail="select_place steps need choose.place")
        if decision.get("count", 1) > 1:
            raise Mismatch("not_found", detail="multi-zone selection is not supported yet")
        # a step that says which card it places is held to the card the core is placing
        if "card" in ch and (decision.get("card") or {}).get("card") != ch["card"]:
            raise Mismatch("not_found", detail="the zone is asked for another card, or for no card")
        hits = [o for o in opts if o["place"] == ch["place"]]
        if not hits:
            raise Mismatch("not_found")
        return [hits[0]["id"]], None
    if kind == "select_position":
        if "position" not in ch:
            raise Mismatch("bad_step", detail="select_position steps need choose.position")
        if "card" in ch and (decision.get("card") or {}).get("card") != ch["card"]:
            raise Mismatch("not_found", detail="the position is asked for another card")
        hits = [o for o in opts if o["position"] == ch["position"]]
        if not hits:
            raise Mismatch("not_found")
        return [hits[0]["id"]], None
    if kind == "select_counter":
        if "counts" not in ch or len(ch["counts"]) != len(opts):
            raise Mismatch("bad_step", detail="select_counter needs one count per offered card")
        return {"counts": ch["counts"]}, None
    if kind in ("announce_race", "announce_attrib", "announce_number", "announce_card", "rps"):
        if "value" not in ch:
            raise Mismatch("bad_step", detail=f"{kind} steps need choose.value")
        value = ch["value"]
        if kind == "announce_number" and value not in (decision.get("values") or []):
            raise Mismatch("not_found", detail=f"offered numbers: {decision.get('values')}")
        if kind in ("announce_race", "announce_attrib"):
            available, count = decision.get("available", 0), decision.get("count", 1)
            if value & ~available or bin(value).count("1") != count:
                raise Mismatch("not_found", detail=f"declare {count} of available bits 0x{available:x}")
        return {"value": value}, None
    raise Mismatch("bad_step", detail=f"unsupported decision kind {kind}")


# ---------------------------------------------------------------------------
def _auto_choice(d):
    """The choice taken for a required decision the plan has no step for, or None.

    Only the zone one card goes to: a select_place for one zone that names the card being placed
    (the core's own placement prompt; the adapter sets decision["card"]). The first zone the engine
    offers is taken. A zone an effect asks for (no card), zones to disable (select_disfield), several
    zones at once, positions, cards, options and declarations are never chosen here."""
    if d["kind"] == "select_place" and d.get("count", 1) == 1 and d.get("card") and d["options"]:
        return [d["options"][0]["id"]]
    return None


def _resolve_answer(d, choice):
    """The engine choice an answer gives for decision d, checked against what d offers.

    An answer is bound to one decision of the replay by its index and written in the engine's own
    terms, exactly as a decision record shows a choice: a list of option ids, "pass" (a window nobody
    has to answer), or one of the forms {"finish": true}, {"cancel": true}, {"order": [...]},
    {"counts": [...]}, {"value": n}. Nothing is matched or mapped: an id the decision does not offer,
    a number of cards outside its limits or a form the decision has no use for is a bad_answer."""
    kind = d["kind"]
    if choice == "pass":
        if not d["passable"]:
            raise Mismatch("bad_answer", decision=d, detail="this decision has to be answered; it cannot be passed")
        return "pass"
    if isinstance(choice, dict):
        try:
            resolved, _ = _resolve_step(d, {"player": d["player"], "decision": kind, "choose": choice})
        except Mismatch as mm:
            raise Mismatch("bad_answer", decision=d, detail=mm.detail or f"{kind} has no use for {sorted(choice)}")
        if not isinstance(resolved, dict):
            raise Mismatch("bad_answer", decision=d, detail=f"{kind} is answered with option ids")
        return resolved
    ids = [o["id"] for o in d["options"]]
    if (not isinstance(choice, list) or not choice or len(set(choice)) != len(choice)
            or any(isinstance(c, bool) or not isinstance(c, int) or c not in ids for c in choice)):
        raise Mismatch("bad_answer", decision=d, detail={"offered_ids": ids})
    if kind in ("select_card", "select_tribute"):
        if not d["min"] <= len(choice) <= d["max"]:
            raise Mismatch("bad_answer", decision=d, detail=f"needs {d['min']}-{d['max']} cards, the answer gives {len(choice)}")
    elif kind != "select_sum" and len(choice) != 1:
        raise Mismatch("bad_answer", decision=d, detail="this decision takes exactly one option")
    return list(choice)


def _offers_something(d):
    """A window nobody has to answer that still gives its player something to do: the core's offer to
    activate one effect, or a chain window that lists at least one activation."""
    return d["kind"] == "effect_yn" or bool(d["options"])


def public_decision(d):
    """Decision as stored in the log (no engine internals)."""
    out = {k: v for k, v in d.items() if k not in ("raw",)}
    out["options"] = [{k: v for k, v in o.items() if not k.startswith("_")} for o in d["options"]]
    return out


def _window_fit(d, probe):
    """Whether decision d is one this probe looks at and, if so, how it lists the probe target.

    Returns None (the probe does not look at decisions of this kind), or (hits, card_level): the
    options, or the prompt's card, that are the target; card_level: they fit by card and place, and the
    effect the target names is not shown here (see CARD above). A probe of kind "chain" also looks at
    the core's yes/no offer to activate: the same activation in its other prompt form."""
    kind, target = probe["decision_kind"], probe["target"]
    if d["kind"] in PROMPT_KINDS:
        offer = d["kind"] == "effect_yn" and bool(d.get("activation_offer"))
        # A card's own yes/no question reaches the player as SELECT_EFFECTYN (effect_yn) or SELECT_YESNO
        # (yesno), whichever the card's script calls; a plan cannot tell which (review 2026-12-02: a yesno
        # probe never saw the effect_yn question it was about, and read "not asked"). A probe of either
        # kind looks at both; the core's offer to activate is not such a question.
        question = kind in PROMPT_KINDS and not offer
        if not (d["kind"] == kind or question or (kind == "chain" and offer)):
            return None
        fit = _fits_prompt(d, target, kind)
        return ([_prompt_card(d)] if fit != NO else []), fit == CARD
    if d["kind"] != kind:
        return None
    fits = [(o, _fits(o, target)) for o in d["options"]]
    hits = [o for o, fit in fits if fit == YES]
    if hits:
        return hits, False
    loose = [o for o, fit in fits if fit == CARD]
    return loose, bool(loose)


def _declined_fit(x, probe):
    """How what a setup step declined (self.declines) fits a probe target: YES, CARD or NO.

    CARD: the target names an effect, and what was declined did not say which effect it was (the core's
    yes/no offer, or a chain option without a description)."""
    if probe["decision_kind"] == "yesno":
        return NO                           # a yes/no question of a card is not an activation that was declined
    if "prompt" in x:
        return _fits_prompt(x["prompt"], probe["target"], probe["decision_kind"])
    return _fits(x["option"], probe["target"])


SAME_CARD_MAX = 8
_SIGHTING_KEYS = ("cmd", "controller", "from", "seq", "desc", "desc_text", "forced")


def _same_card(d, code, hits=()):
    """Where decision d shows the card `code` other than as `hits`: one same_card entry, or None."""
    entry = {"decision": d["index"], "kind": d["kind"], "player": d["player"]}
    at = (d.get("timing") or {}).get("at")
    if at:
        entry["at"] = at
    if d["kind"] in ACTION_KINDS:
        taken = {h.get("id") for h in hits}
        shown = [o for o in d["options"] if o.get("card") == code and o["id"] not in taken]
        if not shown:
            return None
        entry["options"] = [{k: o[k] for k in _SIGHTING_KEYS if k in o} for o in shown]
        return entry
    if d["kind"] in PROMPT_KINDS and not hits and _prompt_card(d).get("card") == code:
        entry.update(desc=d.get("desc"), desc_text=d.get("desc_text"))
        if d["kind"] == "effect_yn":
            entry["card"] = {k: v for k, v in d["card"].items() if k in ("controller", "from", "seq")}
            if d.get("activation_offer"):
                entry["activation_offer"] = True
        return entry
    return None


class Run:
    def __init__(self, session, actions, max_decisions=400, time_limit=None):
        errs = jsonschema_lite.validate(actions, actions_schema())
        if errs:
            raise ScenarioError("schema", errs[:20])
        n = len(actions["setup"])
        for i, p in enumerate(actions["probes"]):
            if p["after"] > n:
                raise ScenarioError("schema", [f"probes[{i}].after = {p['after']} exceeds setup length {n}"])
            if p.get("until") and p["decision_kind"] not in ("yesno", "effect_yn"):
                raise ScenarioError("schema", [f"probes[{i}].until is only supported for yesno/effect_yn inquiries"])
        errs = unsupported(actions)
        if errs:
            raise ScenarioError("schema", errs[:20])
        answered = [a["decision"] for a in actions.get("answers", [])]
        if len(set(answered)) != len(answered):
            raise ScenarioError("schema", ["answers: one decision is answered more than once"])
        self.answers = {a["decision"]: a["choice"] for a in actions.get("answers", [])}
        self.answers_used = set()
        self.ask_optional = bool(actions.get("ask_optional"))
        self.ask_optional_from = actions.get("ask_optional_from", 0)
        self.pending = None       # the decision the replay stopped at without an answer (run)
        self.s = session
        self.setup = actions["setup"]
        self.probes = actions["probes"]
        self.max_decisions = max_decisions
        self.deadline = (time.monotonic() + time_limit) if time_limit else None
        self.next_step = 0
        self.decisions = []       # chronological record
        self.multi = None         # card list being chosen one card per select_unselect prompt
        self.seen_at = (None, set())   # (pending step index, battle timings seen while it was pending)
        self.probe_obs = [dict(windows=[], listed=False, chainings=[], ambiguous=False, same_card=[], same_card_more=0)
                          for _ in self.probes]
        self.chain_active = False
        self.offer = None         # an accepted activation offer whose effect is not known yet (see _settle_offer)
        self.probe_status = None  # the run status the probe results were computed with (label_offers)
        self.declines = []        # what setup steps declined: {"step", "player", "option"} (+ "prompt": the offer)
        self.started = None       # the activation an answered decision chose, until its CHAINING shows (_chaining_origin)
        self.solving = 0          # chain links being resolved right now (CHAIN_SOLVING .. CHAIN_SOLVED)

    def _open_probes(self):
        # Legacy intervals end at the next setup step. Explicit chain intervals instead
        # include all subsequent choices until their observed chain end.
        return [i for i, p in enumerate(self.probes)
                if (p["after"] <= self.next_step and not self.probe_obs[i].get("interval_completed"))
                if p.get("until") or p["after"] == self.next_step]

    def _start_chain_intervals(self):
        for i in self._open_probes():
            p, ob = self.probes[i], self.probe_obs[i]
            if p.get("until") and self.chain_active:
                ob["chain_seen"] = True

    def _observe_interval_timing(self, at):
        # A timing restriction filters inquiries, not the start of their enclosing chain.
        # Its absence is meaningful only if that timing occurs while the interval is open.
        for i in self._open_probes():
            p = self.probes[i]
            if p.get("until") and "at" in p and p["at"] == at:
                self.probe_obs[i]["timing_seen"] = True

    def _observe_decision(self, d, only=None, declined=()):
        """Record decision d for the open probes (`only`: just these probe indices).

        A probe gets the decision as the engine presented it, every option included. `declined`: ids of
        the options setup steps have declined at this decision so far. The engine still lists them, so
        they still count as listed; the window says which they are (a plan declining an activation is
        not the engine offering none: review 2026-11-29).
        Whatever else the decision shows of the target's card goes to the probe's same_card list.
        """
        self._observe_interval_timing((d.get("timing") or {}).get("at"))
        for i in self._open_probes():
            if only is not None and i not in only:
                continue
            p, ob = self.probes[i], self.probe_obs[i]
            found = _window_fit(d, p) if d["player"] == p["player"] and _timing_matches(p, d) else None
            hits = found[0] if found else []
            if p["target"].get("card") is not None:     # a phase command names no card to see elsewhere
                self._sighting(ob, _same_card(d, p["target"]["card"], hits))
            if found is None:
                continue
            card_level = found[1]
            if len(hits) > 1 and len({_identity(h) for h in hits}) > 1:
                ob["ambiguous"] = True
            w = {"decision": d["index"], "kind": d["kind"], "phase": d["phase"], "timing": d.get("timing"),
                 "hint": d.get("hint"), "hint_timing": d.get("hint_timing"),
                 "options": public_decision(d)["options"], "contains_target": bool(hits),
                 "chain_links": d.get("chain_links"), "after_chain_end": d.get("after_chain_end"),
                 "in_activation": d.get("in_activation"), "in_resolution": d.get("in_resolution")}
            if d["kind"] == "effect_yn":
                w["card"] = d.get("card")
                if d.get("activation_offer"):
                    w["activation_offer"] = True
            if d["kind"] in PROMPT_KINDS:
                w["desc"] = d.get("desc")
                w["desc_text"] = d.get("desc_text")
            if card_level and hits:
                w["card_level_only"] = True          # the target names an effect this decision does not show
            if declined:
                w["declined"] = sorted(declined)
                if hits and all(h.get("id") in declined for h in hits):
                    w["target_declined"] = True      # listed, but only as what the plan had declined
            ob["windows"].append(w)
            ob["listed"] = any(x["contains_target"] for x in ob["windows"])

    @staticmethod
    def _sighting(ob, entry):
        """Add one same_card entry: once per distinct sighting (the first decision that showed it)."""
        if entry is None:
            return
        same = lambda x: {k: v for k, v in x.items() if k not in ("decision", "offered")}
        if any(same(x) == same(entry) for x in ob["same_card"]):
            return
        if len(ob["same_card"]) >= SAME_CARD_MAX:
            ob["same_card_more"] += 1
            return
        ob["same_card"].append(entry)

    def _chaining_origin(self, e):
        """Who put activation e on the chain, as far as the replay knows: (origin, chosen).

        "chosen": an answered decision picked exactly this activation (an option of an action or chain
        window, or a yes to the core's offer); `chosen` says which step. The core announces a chosen
        activation before it asks anything about another one (add_chain: only costs that apply to
        activating and the zone a card from the hand goes to come first), so the first CHAINING after
        such an answer is that activation. It is still compared with what was picked (card, controller
        and, where the option carried one, description; not the place: the core reports a Spell or Trap
        Card activated from the hand at the zone it went to): anything else is not attributed.
        "automatic": no answered decision chose an activation that is still to be announced. The
        engine put the effect on the chain without asking: a mandatory effect that is the only
        candidate, or an activation another effect performs while it is resolved.
        None: an answer chose an activation, and this is not it."""
        c = self.started
        if c is None:
            return "automatic", None
        where = e.get("activated_from") or {}
        same = (e["card"] == c["card"] and (c.get("controller") is None or where.get("player") == c["controller"])
                and (c.get("desc") is None or e["desc"] == c["desc"]))
        if not same:
            return None, None
        self.started = None
        chosen = {"step": c["step"], "decision": c["decision"], "kind": c["kind"]}
        if c.get("forced"):
            chosen["forced"] = True         # a mandatory effect: the choice was only its place in the order
        return "chosen", chosen

    def _observe_events(self, start):
        log = self.s.log()
        timings = getattr(self.s, "event_timing", [])
        self._start_chain_intervals()
        for pos in range(start, len(log)):
            e = log[pos]
            at = timings[pos] if pos < len(timings) else None
            self._observe_interval_timing(at)
            if e["type"] in ("chaining", "chained", "chain_solving", "chain_solved"):
                self.chain_active = True
                self._start_chain_intervals()
            elif e["type"] == "chain_end":
                for i in self._open_probes():
                    p, ob = self.probes[i], self.probe_obs[i]
                    if p.get("until") and ob.get("chain_seen"):
                        ob["interval_completed"] = True
                        ob["interval_log_index"] = pos
                self.chain_active = False
            if e["type"] == "chain_solving":
                self.solving += 1
            elif e["type"] == "chain_solved":
                self.solving = max(0, self.solving - 1)
            elif e["type"] == "chain_end":
                self.solving = 0
            if e["type"] != "chaining":
                continue
            origin, chosen = self._chaining_origin(e)
            where = e.get("activated_from") or {}
            for i in self._open_probes():
                p, ob = self.probes[i], self.probe_obs[i]
                t = p["target"]
                if e["card"] != t.get("card"):
                    continue
                # CHAINING carries the effect's description; when it is 0 the effect can only be
                # confirmed by card
                fit = NO
                if (p["decision_kind"] == "chain" and e["player"] == p["player"] and ("at" not in p or at == p["at"])
                        and all(t.get(k) is None or where.get(w) == t[k]
                                for k, w in (("controller", "player"), ("from", "location"), ("seq", "seq")))):
                    fit = _effect_fits(t.get("desc"), e["desc"])
                if fit == NO:
                    # an activation of the card that is not the target (another effect, place, player or
                    # timing; or the probe is not about activations on the chain)
                    seen = {"event": "chaining", "player": e["player"], "desc": e["desc"], "desc_text": e.get("desc_text"),
                            "from": where.get("location"), "seq": where.get("seq")}
                    if at:
                        seen["at"] = at
                    if origin:
                        seen["origin"] = origin
                    if chosen:
                        seen["chosen"] = chosen
                    self._sighting(ob, seen)
                    continue
                hit = {"auto_desc": e["desc"], "card_level_only": fit == CARD, "origin": origin}
                if chosen:
                    hit["chosen"] = chosen
                if origin == "automatic" and self.solving:
                    hit["during_resolution"] = True
                ob["chainings"].append(hit)

    def _consume_declines(self, d, rec):
        """Finish the setup steps that decline one card of chain window d while d offers something else.

        Such a step says "this card's effect is not activated"; the engine has no answer for that
        while other effects are on offer (it takes one option or a pass for the whole window). The
        step is recorded (choice "decline") without answering, and the declined option is hidden from
        the steps that follow at this decision (not from probes: see _observe_decision). A step whose
        card is all that is (still) offered is left to _resolve_step, where it answers the window with
        a pass. Returns the hidden option ids.
        """
        hidden = set()
        while self.next_step < len(self.setup):
            step = self.setup[self.next_step]
            if not (_step_matches(step, d) and _declines_in_chain_window(step, d)):
                break
            visible = [o for o in d["options"] if o["id"] not in hidden]
            ch = step["choose"]
            try:
                o, _ = pick_unique(visible, {k: ch[k] for k in CARD_KEYS + ("desc",) if k in ch})
            except Mismatch as mm:
                if mm.reason == "not_unique":
                    raise Mismatch("not_unique", decision=d, step=self.next_step, detail=mm.detail)
                break                      # the window does not offer this card: the usual rules apply
            if o.get("forced"):
                raise Mismatch("not_found", decision=d, step=self.next_step,
                               detail="a mandatory effect cannot be declined")
            if len(visible) == 1:
                break                      # nothing else is offered: the step answers the window
            public = {k: v for k, v in o.items() if not k.startswith("_")}
            self.decisions.append(dict(rec, by="setup", step=self.next_step, choice="decline", declined=public,
                                       note="setup 写的是不发动这张卡；窗口里还有别的可发动效果，这一步不回答引擎，窗口留给后面的步骤"))
            self.declines.append({"step": self.next_step, "player": d["player"], "option": public})
            hidden.add(o["id"])
            before = self.next_step
            self.next_step += 1
            # Probes whose interval starts after this step look at the same, still open window. They see
            # it as the engine lists it: the declined option is marked, not removed (it is hidden only
            # from the steps that follow).
            opened = {i for i in self._open_probes() if self.probes[i]["after"] > before}
            if opened:
                self._observe_decision(d, only=opened, declined=hidden)
        return hidden

    def _settle_offer(self, final=False):
        """Find out which effect an accepted activation offer was for (self.offer).

        The offer named only the card. After a "yes" the core puts that effect on the chain at once
        (process_point_event / process_phase_event: new_chains + PROCESSOR_ADD_CHAIN, before any other
        prompt), so the first CHAINING after the answer is this activation, and it carries the card and
        the effect's description. (The event's player field is the card's controller, which need not be
        the player who was asked, so it is not compared.)
          - A step that named an effect (a chain step, or an effect_yn "yes" with the effect's
            description) is held to it: another card or description, or no activation at all, voids
            the run (effect_mismatch).
          - Probes that saw the offer learn what it was for (_offer_was).
        `final`: nothing more will happen; an activation that never showed is not confirmed.
        """
        c = self.offer
        if c is None:
            return
        log = self.s.log()
        for pos in range(c["log_pos"], len(log)):
            e = log[pos]
            if e["type"] != "chaining":
                continue
            self.offer = None
            self._offer_was(c["decision"]["index"], e, "answer")
            if c["desc"] is not None and not (e["card"] == c["card"] and _effect_fits(c["desc"], e["desc"]) == YES):
                raise Mismatch("effect_mismatch", decision=c["decision"], step=c["step"],
                               detail={"expected_desc": c["desc"], "activated": {"card": e["card"], "desc": e["desc"]}})
            return
        c["log_pos"] = len(log)
        if final:
            self.offer = None
            if c["desc"] is not None:
                raise Mismatch("effect_mismatch", decision=c["decision"], step=c["step"],
                               detail={"expected_desc": c["desc"], "activated": None})

    def _offer_was(self, index, e, source):
        """The yes/no offer at decision `index` is for the activation e: tell the probes that recorded it.

        `source`: "answer" (a step accepted the offer in this replay, e is the CHAINING that followed) or
        "lookahead" (no step accepted it; a second duel answered yes, see api._peek_offer). Every such
        window gets `offered` (card, description, source), and so does a same_card entry for that offer.
        A window that listed the target at card level only (the target names an effect, the offer shows
        none) is settled by the same rule a step is held to (_effect_fits): the named effect -> the mark
        goes; another effect -> the window no longer lists the target, and the offer becomes a same_card
        entry (the card was asked about, for another effect); an activation without a description
        settles nothing.
        """
        offered = {"card": e["card"], "desc": e["desc"], "desc_text": e.get("desc_text"), "source": source}
        for p, ob in zip(self.probes, self.probe_obs):
            target = p["target"]
            for x in ob["same_card"]:
                if x.get("decision") == index and x.get("kind") == "effect_yn":
                    x["offered"] = offered
            for w in ob["windows"]:
                if w["decision"] != index or w["kind"] != "effect_yn":
                    continue
                w["offered"] = offered
                if not (w["contains_target"] and w.get("card_level_only")):
                    continue
                fit = _effect_fits(target.get("desc"), e["desc"]) if e["card"] == target.get("card") else CARD
                if fit == CARD:
                    continue
                del w["card_level_only"]
                if fit == NO:
                    w["contains_target"] = False
                    seen = {"decision": index, "kind": "effect_yn", "player": p["player"], "desc": w.get("desc"),
                            "desc_text": w.get("desc_text"), "activation_offer": True, "offered": offered,
                            "card": {k: v for k, v in (w.get("card") or {}).items() if k in ("controller", "from", "seq")}}
                    at = (w.get("timing") or {}).get("at")
                    if at:
                        seen["at"] = at
                    self._sighting(ob, seen)
            ob["listed"] = any(x["contains_target"] for x in ob["windows"])

    def open_offers(self):
        """Decision indexes of the offers a probe listed its card at, whose effect no answer has shown yet."""
        found = []
        for ob in self.probe_obs:
            for w in ob["windows"]:
                if (w.get("activation_offer") and w["contains_target"] and "offered" not in w
                        and w["decision"] not in found):
                    found.append(w["decision"])
        return sorted(found)

    def label_offers(self, labels):
        """labels: {decision index: the activation the core announces when that offer is accepted}.
        Returns the probe results again, with the offers settled."""
        for index, event in labels.items():
            self._offer_was(index, event, "lookahead")
        return self._probe_results(self.probe_status)

    def run(self):
        status, failure = "completed", None
        completion = None
        ev_index = 0
        try:
            while True:
                if self.deadline and time.monotonic() > self.deadline:
                    raise BudgetError("time limit")
                d = self.s.legal_actions()
                # Some per-card selections close automatically after their final card.
                # Their following events belong AFTER that whole setup step, not before it.
                if (self.multi is not None and not self.multi["pending"]
                        and (d is None or d["kind"] != "select_unselect" or d["player"] != self.multi["player"])):
                    self.multi = None
                    self.next_step += 1
                self._observe_events(ev_index)
                ev_index = len(self.s.log())
                self._settle_offer(final=d is None)
                if d is not None and d["kind"] in ACTION_KINDS:
                    self.started = None     # the core is asking for the next action: nothing is still to be announced
                if d is None:
                    completion = {"kind": "duel_end"}
                    break
                if len(self.decisions) >= self.max_decisions:
                    raise BudgetError(f"more than {self.max_decisions} decisions")
                self._observe_decision(d)
                rec = {"decision": public_decision(d), "log_pos": len(self.s.log())}
                if d["index"] in self.answers:
                    # An answer is bound to this decision by its index and says the engine's own choice.
                    if self.multi is not None:
                        if self.multi["pending"]:
                            raise Mismatch("bad_answer", decision=d, step=self.next_step,
                                           detail="the answer falls inside a card list a setup step is still choosing")
                        # the step has given every card it lists and the engine goes on asking: the step
                        # is done, and the answer continues the selection
                        self.multi = None
                        self.next_step += 1
                    choice = _resolve_answer(d, self.answers[d["index"]])
                    self.answers_used.add(d["index"])
                    rec.update(by="answer", choice=choice)
                    self.decisions.append(rec)
                    self._note_answer(d, rec, choice)
                    self.s.apply(d, choice)
                    continue
                if self.multi is not None:
                    if self._continue_multi(d, rec):
                        continue
                hidden = self._consume_declines(d, rec)
                # what the following steps may still choose at this decision
                view = d if not hidden else dict(d, options=[o for o in d["options"] if o["id"] not in hidden])
                step = self.setup[self.next_step] if self.next_step < len(self.setup) else None
                if step is not None and "at" in step:
                    if self.seen_at[0] != self.next_step:
                        self.seen_at = (self.next_step, set())
                    self.seen_at[1].add((d.get("timing") or {}).get("at"))
                choice, note = None, None
                if step is not None and _step_matches(step, d) and (_expands_per_prompt(step, d) or _spans_prompts(step, d)):
                    self.multi = {"step": self.next_step, "player": d["player"],
                                  "pending": list(step["choose"]["cards"]), "total": len(step["choose"]["cards"])}
                    self._continue_multi(d, rec)
                    continue
                if step is not None and _step_matches(step, d):
                    try:
                        choice, note = _resolve_step(view, step)
                    except Mismatch as mm:
                        if mm.reason in ("not_unique", "bad_step"):
                            raise Mismatch(mm.reason, decision=d, step=self.next_step, detail=mm.detail)
                        if not d["passable"]:
                            raise Mismatch("not_found", decision=d, step=self.next_step, detail=mm.detail)
                        choice = None
                if choice is not None:
                    if step["decision"] != d["kind"] and step["decision"] in CARD_SELECTION:
                        mapped = f"setup 写的是 {step['decision']}，引擎询问的是 {d['kind']}，按同一组卡执行"
                        note = f"{note}; {mapped}" if note else mapped
                    rec.update(by="setup", step=self.next_step, choice=choice, note=note)
                    self.decisions.append(rec)
                    if d["kind"] == "effect_yn" and d.get("activation_offer"):
                        if choice == [0]:
                            # which effect this is is known only from the CHAINING that follows
                            self._settle_offer(final=True)          # an earlier one cannot stay open
                            fit = _fits_prompt(d, _step_conditions(step), step["decision"])
                            self.offer = {"step": self.next_step, "decision": d, "card": d["card"]["card"],
                                          "desc": step["choose"]["desc"] if fit == CARD else None,
                                          "log_pos": rec["log_pos"]}
                            self.started = {"step": self.next_step, "decision": d["index"], "kind": d["kind"],
                                            "card": d["card"]["card"], "controller": d["card"].get("controller")}
                        else:
                            self.declines.append({"step": self.next_step, "player": d["player"],
                                                  "option": {k: v for k, v in d["card"].items() if k != "id"},
                                                  "prompt": {"kind": "effect_yn", "activation_offer": True,
                                                             "desc": d.get("desc"), "card": d["card"]}})
                    elif choice == "pass" and _declines_in_chain_window(step, d):
                        # the declined card was all the window (still) offered
                        left = [o for o in view["options"]]
                        self.declines.append({"step": self.next_step, "player": d["player"],
                                              "option": {k: v for k, v in left[0].items() if not k.startswith("_")}})
                    elif d["kind"] in ACTION_KINDS and isinstance(choice, list):
                        picked = next((o for o in d["options"] if o["id"] == choice[0]), None)
                        if picked and picked.get("cmd") in ACTIVATION_CMDS:
                            self.started = {"step": self.next_step, "decision": d["index"], "kind": d["kind"],
                                            "card": picked.get("card"), "controller": picked.get("controller"),
                                            "desc": picked.get("desc"), "forced": bool(picked.get("forced"))}
                    self.next_step += 1
                    try:
                        self.s.apply(d, choice)
                    except RetryError:
                        raise
                    continue
                if d["passable"]:
                    if (self.ask_optional and step is None and d["index"] >= self.ask_optional_from
                            and _offers_something(d)):
                        # Nobody has to answer this window, but its player could do something here and
                        # the plan has no step left: the caller asked to be asked instead of a silent pass.
                        completion = {"kind": "choice_window", "decision_index": d["index"]}
                        self.pending = d
                        self._settle_offer(final=True)
                        rec.update(by="end", choice=None)
                        self.decisions.append(rec)
                        break
                    rec.update(by="pass", choice="pass")
                    self.decisions.append(rec)
                    self.s.apply(d, "pass")
                    continue
                auto = _auto_choice(d)
                if auto is not None:
                    rec.update(by="auto", choice=auto, note="计划没有写放在哪个区域，取引擎给出的第一个可用区域")
                    self.decisions.append(rec)
                    self.s.apply(d, auto)
                    continue
                if step is not None:
                    raise Mismatch("not_found", decision=d, step=self.next_step, detail=self._at_detail(step))
                settled_action = (d["kind"] in ("idle", "battle") and not d.get("in_activation")
                                  and not d.get("in_resolution") and not d.get("chain_links"))
                # A decision that lists the target of an open probe is that probe's result. A probe that
                # also waits for the end of the chain (until) has it just the same: the wait is for saying
                # the question never came, and the plan cannot answer a question it only asks about.
                matching_probes = [i for i in self._open_probes()
                                   if any(w["decision"] == d["index"] and w["contains_target"]
                                          for w in self.probe_obs[i]["windows"])]
                if settled_action:
                    completion = {"kind": "action_window", "decision_index": d["index"]}
                elif matching_probes:
                    completion = {"kind": "probe_window", "decision_index": d["index"],
                                  "probe_indices": matching_probes}
                else:
                    raise Mismatch("required_decision_pending", decision=d, step=self.next_step)
                self.pending = d
                self._settle_offer(final=True)
                rec.update(by="end", choice=None)
                self.decisions.append(rec)
                break
        except Mismatch as mm:
            status = "action_mismatch"
            failure = {"reason": mm.reason, "step": mm.step,
                       "step_spec": self.setup[mm.step] if mm.step is not None and mm.step < len(self.setup) else None,
                       "decision": public_decision(mm.decision) if mm.decision else None,
                       "detail": mm.detail}
            # the decision that was being asked when the steps and answers could not go on
            if mm.decision is not None and mm.reason in PENDING_REASONS and mm.decision["index"] not in self.answers_used:
                self.pending = mm.decision
        except RetryError as e:
            status = "action_mismatch"
            last = self.decisions[-1] if self.decisions else None
            failure = {"reason": "engine_rejected_response", "message": str(e),
                       "last_decision": last, "last_response": self.s.responses()[-1:] or None}
        except BudgetError as e:
            status = "budget_exceeded"
            failure = {"reason": str(e)}
        except EngineError as e:
            status = "engine_error"
            failure = {"reason": str(e)}
        unreached = sorted(i for i in self.answers if i not in self.answers_used)
        if status == "completed" and unreached:
            status = "action_mismatch"
            failure = {"reason": "answer_not_reached", "answers": unreached,
                       "message": "the replay stopped before the decisions these answers are for"}
        elif status == "completed" and self.next_step < len(self.setup):
            status = "action_mismatch"
            failure = {"reason": "setup_not_consumed", "step": self.next_step,
                       "step_spec": self.setup[self.next_step],
                       "message": "the duel ended before this setup step could be applied"}
            if self._at_detail(self.setup[self.next_step]):
                failure["detail"] = self._at_detail(self.setup[self.next_step])
        self.probe_status = status
        probes = self._probe_results(status)
        # an interval that did not reach the end of its chain leaves "never asked" open; "present" needs no end
        unclosed = [p["index"] for p in probes
                    if p.get("until") and not p["interval"]["completed"] and p["result"] != "present"]
        if status == "completed" and unclosed:
            status = "action_mismatch"
            failure = {"reason": "probe_interval_incomplete", "probes": unclosed, "step": self.next_step}
        elif status == "completed" and any(p["result"] == "not_reached" for p in probes):
            status = "action_mismatch"
            failure = {"reason": "probe_not_reached",
                       "probes": [i for i, p in enumerate(probes) if p["result"] == "not_reached"]}
        pending = None
        if self.pending is not None and self.pending["index"] not in self.answers_used:
            pending = {"required": not self.pending["passable"], "decision": public_decision(self.pending)}
        return {"status": status, "failure": failure, "decisions": self.decisions, "probes": probes,
                "setup_consumed": self.next_step, "completion": completion if status == "completed" else None,
                "pending": pending}

    def _note_answer(self, d, rec, choice):
        """What the replay keeps track of after an answer, as after a setup step that made the same choice:
        an accepted or declined offer to activate, and an activation picked in an action or chain window."""
        if d["kind"] == "effect_yn" and d.get("activation_offer"):
            if choice == [0]:
                self._settle_offer(final=True)
                self.offer = {"step": None, "decision": d, "card": d["card"]["card"], "desc": None,
                              "log_pos": rec["log_pos"]}
                self.started = {"step": None, "decision": d["index"], "kind": d["kind"],
                                "card": d["card"]["card"], "controller": d["card"].get("controller")}
            else:
                self.declines.append({"step": self.next_step, "player": d["player"],
                                      "option": {k: v for k, v in d["card"].items() if k != "id"},
                                      "prompt": {"kind": "effect_yn", "activation_offer": True,
                                                 "desc": d.get("desc"), "card": d["card"]}})
        elif d["kind"] in ACTION_KINDS and isinstance(choice, list):
            picked = next((o for o in d["options"] if o["id"] == choice[0]), None)
            if picked and picked.get("cmd") in ACTIVATION_CMDS:
                self.started = {"step": None, "decision": d["index"], "kind": d["kind"],
                                "card": picked.get("card"), "controller": picked.get("controller"),
                                "desc": picked.get("desc"), "forced": bool(picked.get("forced"))}

    def _at_detail(self, step):
        """Why a step restricted to one battle timing was not executed: the timings it saw."""
        if "at" not in step:
            return None
        seen = sorted(t for t in (self.seen_at[1] if self.seen_at[0] == self.next_step else set()) if t)
        return (f"step restricted to at={step['at']}; battle timings of the decisions seen while it was pending: "
                f"{', '.join(seen) if seen else 'none'}")

    def _continue_multi(self, d, rec):
        """Advance a card list chosen one card per select_unselect prompt. Returns True when the
        decision was consumed; False when the selection ended and d must be handled normally."""
        m = self.multi
        if d["kind"] in ONE_ANSWER_SELECTION and d["player"] == m["player"] and m["pending"]:
            # this prompt takes its cards in one answer: the listed cards it offers, in list order
            here = _listed_here(d["options"], m["pending"])
            if here is None:
                raise Mismatch("not_unique", decision=d, step=m["step"],
                               detail="a listed card fits several of the cards offered here")
            if d["kind"] != "select_sum":
                here = here[:d["max"]]
                if len(here) < d["min"]:
                    raise Mismatch("not_found", decision=d, step=m["step"],
                                   detail=f"needs {d['min']}-{d['max']} cards here; the step lists {len(here)} of the cards offered")
            if not here:
                raise Mismatch("not_found", decision=d, step=m["step"],
                               detail="none of the cards the step still lists is offered here")
            taken = {pos for pos, _ in here}
            m["pending"] = [ref for pos, ref in enumerate(m["pending"]) if pos not in taken]
            k = m["total"] - len(m["pending"])
            rec.update(by="setup", step=m["step"], choice=[o["id"] for _, o in here],
                       note=f"选卡分几次询问 {k}/{m['total']}")
            self.decisions.append(rec)
            if not m["pending"]:
                # the list is used up by a prompt that takes its cards in one answer: the step is done, as a
                # one-prompt selection is (a selection prompt that follows belongs to the next step)
                self.multi = None
                self.next_step += 1
            self.s.apply(d, rec["choice"])
            return True
        if d["kind"] == "select_unselect" and d["player"] == m["player"]:
            if m["pending"]:
                selectable = [o for o in d["options"] if not o.get("selected")]
                try:
                    o, note = pick_unique(selectable, m["pending"][0])
                except Mismatch as mm:
                    raise Mismatch(mm.reason, decision=d, step=m["step"], detail=mm.detail)
                m["pending"].pop(0)
                k = m["total"] - len(m["pending"])
                tag = f"逐张选卡 {k}/{m['total']}"
                rec.update(by="setup", step=m["step"], choice=[o["id"]], note=f"{tag}; {note}" if note else tag)
                self.decisions.append(rec)
                self.s.apply(d, [o["id"]])
                return True
            if d.get("finishable"):
                rec.update(by="setup", step=m["step"], choice={"finish": True}, note="已选完 setup 列出的卡，结束选择")
                self.decisions.append(rec)
                self.s.apply(d, {"finish": True})
                self.multi = None
                self.next_step += 1
                return True
            raise Mismatch("not_found", decision=d, step=m["step"],
                           detail="the engine needs more cards than the step lists")
        if m["pending"]:
            raise Mismatch("not_found", decision=d, step=m["step"],
                           detail="the selection ended before every listed card was chosen")
        # the engine closed the selection itself once enough cards were chosen
        self.multi = None
        self.next_step += 1
        return False

    def _probe_results(self, status):
        out = []
        for i, p in enumerate(self.probes):
            ob = self.probe_obs[i]
            closed = self.next_step > p["after"] or status == "completed"
            # An activation of the target the engine announced without listing it in the interval. One
            # that nobody chose says the most (the engine did it by itself), then one the replay could
            # not attribute; one a setup step chose is that step's own doing.
            rank = {"automatic": 0, None: 1, "chosen": 2}
            hit = min(ob["chainings"], key=lambda c: rank[c["origin"]], default=None)
            if ob["listed"]:
                res = "present"
            elif hit:
                res = "present_chosen" if hit["origin"] == "chosen" else "present_auto"
            elif p.get("until"):
                if ob.get("interval_completed"):
                    res = "absent" if "at" not in p or ob.get("timing_seen") else "not_reached"
                else:
                    res = "incomplete" if ob.get("chain_seen") or ob["windows"] else "not_reached"
            elif ob["windows"]:
                res = "absent" if closed else "incomplete"
            else:
                res = "not_reached" if closed else "incomplete"
            r = {"index": i, "after": p["after"], "player": p["player"], "decision_kind": p["decision_kind"],
                 "target": p["target"], "result": res, "windows": ob["windows"],
                 "ambiguous": ob["ambiguous"]}
            if "at" in p:
                r["at"] = p["at"]
            if p.get("until"):
                r["until"] = p["until"]
                r["interval"] = {"end": p["until"], "completed": bool(ob.get("interval_completed"))}
                if ob.get("interval_completed"):
                    r["interval"]["log_index"] = ob["interval_log_index"]
            if res in ("present_auto", "present_chosen"):
                r["auto_desc"] = hit["auto_desc"]
                if hit["card_level_only"]:
                    r["card_level_only"] = True
                if hit["origin"] == "automatic":
                    r["automatic"] = True
                    if hit.get("during_resolution"):
                        r["during_resolution"] = True
                if hit["origin"] == "chosen":
                    r["chosen"] = hit["chosen"]
            if res == "present":
                listing = [w for w in ob["windows"] if w["contains_target"]]
                # card level only: no window confirmed the target at effect level
                if all(w.get("card_level_only") for w in listing):
                    r["card_level_only"] = True
                # listed only where the plan had declined it (the engine made the offer; the plan passed on it)
                if all(w.get("target_declined") for w in listing):
                    r["declined_only"] = True
            # a setup step before this interval declined the target: "not offered (again)" is not "never offered"
            before = [(x["step"], _declined_fit(x, p)) for x in self.declines
                      if x["step"] < p["after"] and x["player"] == p["player"]]
            before = [(step, how) for step, how in before if how != NO]
            if before:
                step, how = max(before, key=lambda item: item[0])
                r["declined"] = {"step": step}
                if how == CARD:
                    r["declined"]["card_level_only"] = True     # which effect the declined offer was for is not known
            if ob["same_card"]:
                r["same_card"] = ob["same_card"]
                if ob["same_card_more"]:
                    r["same_card_more"] = ob["same_card_more"]
            out.append(r)
        return out
