"""Pending monster links and the returned Trap are independent (official 24115 and 24426)."""
import os
import unittest
from pathlib import Path

from ocgrepro.api import reproduce

ROOT = os.environ.get("OCG_REPRO_ROOT", str(Path(__file__).resolve().parents[1] / "build/out"))
SLIME, POWER, DARK_SUN, TRUE_SUN = 79654215, 71599345, 85804398, 11587414
HARPIES, MARSHMALLON, MAKYURA, POET = 27533198, 31305911, 18446859, 82951145
TRAP_STUN, BOOK, CHALICE, IMPERM = 59616123, 14087893, 25789292, 10045474
FILLER = 1184620


def step(player, decision, **choose):
    return {"player": player, "decision": decision, "choose": choose}


def backrow(card, seq=0, up=False):
    return {"code": card, "seq": seq, "position": "faceup" if up else "facedown"}


def pick(player, *cards):
    return step(player, "select_card", cards=[
        {"controller": owner, "from": zone, "card": card} for owner, zone, card in cards])


def chain(player, card, zone="szone"):
    return step(player, "chain", card=card, **{"from": zone})


def scenario_for(player, slot, target):
    players = [{"lp": 8000, "draw_count": 0, "deck": [FILLER] * 5} for _ in range(2)]
    players[player]["szone"] = [backrow(SLIME)]
    players[player]["deck"][0] = target
    scenario = {"schema": "ocg-repro-scenario/v1", "seed": 1, "first_player": player, "players": players}
    setup = [step(player, "idle", cmd="activate", card=SLIME, **{"from": "szone"}),
             step(player, "select_place", place={"player": player, "zone": "mzone", "seq": slot}),
             step(player, "effect_yn", card=SLIME, answer=True)]
    return scenario, setup


class TrapMonsterNegation(unittest.TestCase):
    def resolve(self, scenario, setup, links, *, search, target=TRUE_SUN):
        player = scenario["first_player"]
        if search:
            setup.append(pick(player, (player, "deck", target)))
        result = reproduce(ROOT, scenario, {"schema": "ocg-repro-actions/v1", "setup": setup, "probes": []})
        self.assertEqual(result["status"], "replayed", result.get("failure"))
        self.assertEqual(result["setup_consumed"], len(setup))
        self.assertFalse(result["lua_messages"])
        self.assertEqual(result["completion"]["kind"], "action_window")
        log = result["log"]
        activations = [e for e in log if e["type"] == "chaining"]
        self.assertEqual([(e["link"], e["card"]) for e in activations],
                         [(1, SLIME), *enumerate([SLIME, *links], 1)])
        self.assertEqual(activations[1]["activated_from"]["location"], "mzone")
        self.assertEqual(activations[1]["desc"], SLIME * 16 + 1)
        self.assertEqual(sum(e["type"] == "chain_end" for e in log), 2)
        self.assertFalse(any(e["type"] == "chain_negated" for e in log))
        self.assertEqual([e["link"] for e in log if e["type"] == "chain_disabled"], [] if search else [1])
        moves = [(e["card"], e["from"]["location"], e["to"]["location"]) for e in log if e["type"] == "move"]
        self.assertEqual([c for c, src, dst in moves if (src, dst) == ("deck", "hand")], [target] if search else [])
        zones = result["state"]["players"][str(player)]
        self.assertIn(target, [c["card"] for c in zones["hand" if search else "deck"]])
        return result, zones, [(src, dst) for c, src, dst in moves if c == SLIME]

    def power(self, second=DARK_SUN, *, destroy=False, remove=False):
        p = 0 if second == MARSHMALLON else 1
        q = p if second == MAKYURA else 1 - p
        target = POET if second == MAKYURA else TRUE_SUN
        scenario, setup = scenario_for(p, 0 if p == 0 else 2, target)
        players = scenario["players"]
        players[q].setdefault("szone", []).append(backrow(POWER, int(p == q)))
        if second == DARK_SUN:
            players[p]["szone"].append(backrow(DARK_SUN, 1, True))
            other = (p, "szone", DARK_SUN)
        else:
            players[q]["mzone"] = [{"code": second, "seq": 1, "position": "faceup_attack"}]
            other = (q, "mzone", second)
        if destroy:
            players[q]["mzone"] = [{"code": HARPIES, "seq": 1, "position": "faceup_attack",
                                    "summon": {"type": "fusion", "from": "extra"}}]
            setup.append(chain(q, HARPIES, "mzone"))
        attrs = 0x03 if remove else 0x0f
        cards = [(p, "mzone", SLIME)] + ([] if remove else [other])
        setup.extend([chain(q, POWER), step(q, "select_option", option=POWER * 16 + (1 if remove else 3)),
                      step(q, "announce_attrib", value=attrs), pick(q, *cards)])
        result, zones, moves = self.resolve(scenario, setup, [HARPIES, POWER] if destroy else [POWER],
                                             search=remove, target=target)
        decisions = result["decisions"]
        self.assertEqual([d["choice"]["value"] for d in decisions if d["decision"]["kind"] == "announce_attrib"], [attrs])
        chosen = next(d for d in decisions if d["decision"]["kind"] == "select_card")
        selected = [o for o in chosen["decision"]["options"] if o["id"] in chosen["choice"]]
        self.assertCountEqual([(o["controller"], o["from"], o["card"]) for o in selected], cards)
        expected = [("szone", "mzone"), ("mzone", "removed" if remove else "szone")]
        self.assertEqual(moves, expected + ([("szone", "grave")] if destroy else []))
        if not remove and not destroy:
            trap = next(c for c in zones["szone"] if c and c["card"] == SLIME)
            self.assertTrue(trap["position"].startswith("faceup"))
            self.assertTrue(trap["disabled"])
            row = result["state"]["players"][str(other[0])][other[1]]
            self.assertTrue(next(c for c in row if c and c["card"] == second)["disabled"])
        if destroy:
            self.assertFalse(next(c for c in zones["grave"] if c["card"] == SLIME)["disabled"])

    def test_two_faceup_cards(self):
        self.power()

    def test_destroy_after_return(self):
        self.power(destroy=True)

    def test_marshmallon_on_opposing_side(self):
        self.power(MARSHMALLON)

    def test_same_controller(self):
        self.power(MAKYURA)

    def test_banish_only(self):
        self.power(remove=True)

    def test_draw_and_discard(self):
        scenario, setup = scenario_for(1, 2, TRUE_SUN)
        scenario["players"][0].update(szone=[backrow(POWER)], deck=[32864, FILLER, 91152256, 32274490, 55550921])
        setup.extend([chain(0, POWER), step(0, "select_option", option=POWER * 16 + 2),
                      step(0, "announce_attrib", value=7), pick(0, (0, "hand", 32864))])
        result, _, moves = self.resolve(scenario, setup, [POWER], search=True)
        self.assertEqual(moves, [("szone", "mzone")])
        other = result["state"]["players"]["0"]
        self.assertEqual([c["card"] for c in other["hand"]], [FILLER])
        self.assertIn(32864, [c["card"] for c in other["grave"]])

    def test_trap_only(self):
        scenario, setup = scenario_for(1, 2, TRUE_SUN)
        scenario["players"][0]["szone"] = [backrow(TRAP_STUN)]
        setup.append(chain(0, TRAP_STUN))
        _, zones, moves = self.resolve(scenario, setup, [TRAP_STUN], search=True)
        self.assertEqual(moves[-1], ("mzone", "szone"))
        self.assertTrue(zones["szone"][0]["disabled"])

    def test_monster_only(self):
        scenario, setup = scenario_for(1, 2, TRUE_SUN)
        scenario["players"][0]["szone"] = [backrow(IMPERM, 0)]  # different column
        setup.extend([chain(0, IMPERM), pick(0, (1, "mzone", SLIME))])
        _, zones, moves = self.resolve(scenario, setup, [IMPERM], search=False)
        self.assertEqual(moves, [("szone", "mzone")])
        self.assertTrue(zones["mzone"][2]["disabled"])

    def test_monster_negated_before_trap_stun(self):
        scenario, setup = scenario_for(1, 2, TRUE_SUN)
        scenario["players"][0]["szone"] = [backrow(TRAP_STUN), backrow(CHALICE, 1)]
        setup.extend([chain(0, TRAP_STUN), chain(0, CHALICE), pick(0, (1, "mzone", SLIME))])
        _, _, moves = self.resolve(scenario, setup, [TRAP_STUN, CHALICE], search=False)
        self.assertEqual(moves[-1], ("mzone", "szone"))

    def test_returned_argostars_continuous_and_activated_effects(self):
        # As in 24115 C, use a second Trap Monster on the following turn.
        # Measure both the Warrior boost and the next attempt to summon it.
        trap, warrior = 65889305, 75953262
        players = [{"lp": 8000, "draw_count": 0, "deck": [FILLER] * 5} for _ in range(2)]
        players[0].update(szone=[backrow(trap, 1, True)], hand=[91152256, 32274490],
                          mzone=[{"code": warrior, "seq": 4, "position": "faceup_attack"}])
        players[1].update(hand=[POWER], mzone=[{"code": MARSHMALLON, "seq": 1, "position": "faceup_attack"}])
        scenario = {"schema": "ocg-repro-scenario/v1", "first_player": 0, "seed": 1, "players": players}
        setup = [step(0, "idle", cmd="activate", card=trap), pick(0, (0, "hand", 91152256)),
                 step(0, "select_place", place={"player": 0, "zone": "mzone", "seq": 0}),
                 step(0, "select_position", position="faceup_attack"), step(0, "idle", cmd="to_ep"),
                 step(1, "idle", cmd="activate", card=POWER), step(1, "select_option", option=POWER * 16 + 3),
                 step(1, "announce_attrib", value=15), pick(1, (0, "mzone", trap), (1, "mzone", MARSHMALLON)),
                 step(0, "select_place", place={"player": 0, "zone": "szone", "seq": 1}),
                 chain(0, trap), pick(0, (0, "hand", 32274490))]
        result = reproduce(ROOT, scenario, {"schema": "ocg-repro-actions/v1", "setup": setup, "probes": []})
        self.assertEqual(result["status"], "replayed", result.get("failure"))
        self.assertEqual(result["setup_consumed"], len(setup))
        self.assertFalse(result["lua_messages"])
        log = result["log"]
        self.assertEqual([e["card"] for e in log if e["type"] == "chaining"], [trap, POWER, trap])
        self.assertEqual([e["link"] for e in log if e["type"] == "chain_disabled"], [1])
        self.assertEqual(sum(e["type"] == "chain_end" for e in log), 3)
        zones = result["state"]["players"]["0"]
        self.assertEqual(zones["mzone"][4]["attack"], 1700)
        self.assertEqual(zones["szone"][1]["card"], trap)
        self.assertTrue(zones["szone"][1]["disabled"])

    def test_set_with_and_without_prior_monster_negation(self):
        for links in ([BOOK], [BOOK, CHALICE]):
            with self.subTest(links=links):
                scenario, setup = scenario_for(1, 2, TRUE_SUN)
                scenario["players"][0]["szone"] = [backrow(code, i) for i, code in enumerate(links)]
                for code in links:
                    setup.extend([chain(0, code), pick(0, (1, "mzone", SLIME))])
                _, zones, moves = self.resolve(scenario, setup, links, search=CHALICE not in links)
                self.assertEqual(moves[-1], ("mzone", "szone"))
                self.assertEqual(zones["szone"][0]["position"], "facedown")
                self.assertFalse(zones["szone"][0]["disabled"])
