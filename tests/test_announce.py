"""Declarations (announce_card / announce_number / announce_attrib / announce_race) and how the Chinese
replay writes setup choices given as values, plus the chain state shown on probe windows.

A step names the declared value itself. The core answers MSG_ANNOUNCE_NUMBER with the position of the
number in the offered list, so the adapter converts it; card, attribute and race declarations are sent as
the value.

Run:  OCG_REPRO_ROOT=build/out python3 -m unittest -v tests.test_announce
"""
import json
import os
import unittest

from ocgrepro.api import reproduce
from ocgrepro.core import Runtime
from ocgrepro.render_zh import ATTRIBUTE_NAMES, RACE_NAMES, _chain_text, _decision_line, render

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
KURIBOH = 40640057
GUNNER = 85087012                     # カードガンナー: declares 3, 2 or 1 and sends that many cards from the deck
CROSSOUT, UMI, OCEAN = 65681983, 22702055, 295517
SURGERY, TRANSPLANT = 74701381, 56769674
TORRENTIAL, RYKO = 53582587, 21502796    # 激流葬; ライトロード・ハンター ライコウ asks a yes/no while its flip effect resolves
DARK_HOLE, IRON = 53129443, 10002346      # 黑洞; 硬邦邦岩铁 asks whether to destroy-replace with its own effect (desc 96)
CYBER, ORION, DORON, ARMOR = 70095154, 2971090, 756652, 3103067


def scenario(p0, p1=None):
    base = {"lp": 8000, "draw_count": 0, "deck": [KURIBOH] * 3}
    return {"schema": "ocg-repro-scenario/v1", "seed": 7, "first_player": 0,
            "players": [{**base, **p0}, {**base, **(p1 or {})}]}


def actions(*steps):
    return {"schema": "ocg-repro-actions/v1", "setup": list(steps), "probes": []}


def step_lines(result):
    """The replay's setup step lines, joined (one per line)."""
    return "\n".join(line.strip() for line in render(result, Runtime.get(ROOT).db).splitlines() if "▶ 步骤" in line)


class AnnounceTest(unittest.TestCase):
    def gunner(self, value):
        sc = scenario({"deck": [KURIBOH] * 6, "mzone": [{"seq": 0, "code": GUNNER, "position": "faceup_attack"}]})
        r = reproduce(ROOT, sc, actions({"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": GUNNER}},
                                        {"player": 0, "decision": "announce_number", "choose": {"value": value}}))
        sent = [e for e in r["log"] if e["type"] == "move" and (e.get("from") or {}).get("location") == "deck"
                and (e.get("to") or {}).get("location") == "grave"]
        return r, len(sent)

    def test_the_declared_number_is_the_number_named_by_the_step(self):
        for value in (1, 2, 3):
            r, sent = self.gunner(value)
            self.assertEqual(r["status"], "replayed", value)
            offered = [d["decision"]["values"] for d in r["decisions"] if d["decision"]["kind"] == "announce_number"]
            self.assertEqual(offered, [[3, 2, 1]])
            self.assertEqual(sent, value)
            self.assertEqual(r["state"]["players"]["0"]["mzone"][0]["attack"], 400 + 500 * value)
            self.assertIn(f"P0 宣言数字 → {value}", step_lines(r))

    def test_a_number_that_is_not_offered_does_not_match(self):
        r, sent = self.gunner(4)
        self.assertEqual((r["status"], r["reason_code"], r["failure"]["reason"]), ("not_reproduced", "action_mismatch", "not_found"))
        self.assertEqual(sent, 0)
        self.assertIn("[3, 2, 1]", r["failure"]["detail"])
        self.assertIn("当时可宣言的数字：3、2、1", render(r, Runtime.get(ROOT).db))

    def test_a_race_declaration_must_name_the_asked_count_of_available_races(self):
        sc = scenario({"szone": [{"seq": 0, "code": SURGERY, "position": "facedown"}],
                       "mzone": [{"seq": 0, "code": KURIBOH, "position": "faceup_attack"}]})
        r = reproduce(ROOT, sc, actions({"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": SURGERY}},
                                        {"player": 0, "decision": "announce_race", "choose": {"value": 0x2000 | 0x1}}))
        self.assertEqual((r["reason_code"], r["failure"]["reason"]), ("action_mismatch", "not_found"))
        self.assertIn("declare 1 of available bits", r["failure"]["detail"])
        self.assertIn("当时可宣言（宣言 1 个）：战士族、魔法师族", render(r, Runtime.get(ROOT).db))

    def test_a_declared_card_is_written_by_name(self):
        sc = scenario({"hand": [CROSSOUT], "deck": [OCEAN] + [KURIBOH] * 4})
        r = reproduce(ROOT, sc, actions(
            {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CROSSOUT}},
            {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "szone", "seq": 0}}},
            {"player": 0, "decision": "announce_card", "choose": {"value": UMI}},
            {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": OCEAN, "from": "deck"}]}}))
        self.assertEqual(r["status"], "replayed")
        self.assertIn("P0 宣言卡名 → 「海」", step_lines(r))
        self.assertTrue(any(e["type"] == "move" and e["card"] == OCEAN and e["to"]["location"] == "removed" for e in r["log"]))

    def test_a_declared_race_or_attribute_is_written_by_name(self):
        for card, kind, value, text in ((SURGERY, "announce_race", 0x2000, "宣言种族 → 龙族"),
                                        (TRANSPLANT, "announce_attrib", 0x10, "宣言属性 → 光属性")):
            sc = scenario({"szone": [{"seq": 0, "code": card, "position": "facedown"}],
                           "mzone": [{"seq": 0, "code": KURIBOH, "position": "faceup_attack"}]})
            r = reproduce(ROOT, sc, actions({"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": card}},
                                            {"player": 0, "decision": kind, "choose": {"value": value}}))
            self.assertEqual(r["status"], "replayed", kind)
            self.assertIn(f"P0 {text}", step_lines(r))

    def test_name_tables_match_the_system_strings(self):
        system = Runtime.get(ROOT).strings.system
        self.assertEqual(list(ATTRIBUTE_NAMES), [system[1010 + i] for i in range(len(ATTRIBUTE_NAMES))])
        self.assertEqual(list(RACE_NAMES), [system[1020 + i] for i in range(len(RACE_NAMES))])


class ChoiceTextTest(unittest.TestCase):
    """Setup choices given as dicts, written without an engine run."""

    def line(self, kind, choice, options=(), **decision_fields):
        rec = {"by": "setup", "step": 0, "choice": choice,
               "decision": {"kind": kind, "player": 0, "options": list(options), **decision_fields}}
        return _decision_line(rec, Runtime.get(ROOT).db)

    def test_values(self):
        self.assertTrue(self.line("announce_attrib", {"value": 0x10 | 0x20}).endswith("→ 光属性、暗属性"))
        self.assertTrue(self.line("announce_race", {"value": 0x1}).endswith("→ 战士族"))
        self.assertTrue(self.line("announce_race", {"value": 1 << 26}).endswith("→ 位值 67108864"))
        self.assertTrue(self.line("rps", {"value": 2}).endswith("→ 石头"))
        self.assertTrue(self.line("announce_card", {"value": UMI}).endswith("→ 「海」"))

    def test_counts_and_order(self):
        cards = [{"id": 0, "cmd": "card", "card": OCEAN, "name": "传说之都 亚特兰蒂斯"},
                 {"id": 1, "cmd": "card", "card": UMI, "name": "海"},
                 {"id": 2, "cmd": "card", "card": KURIBOH, "name": "栗子球"}]
        counters = [dict(o, cmd="counter") for o in cards[:2]]
        self.assertTrue(self.line("select_counter", {"counts": [0, 2]}, counters).endswith("→ 海 移除 2 个"))
        # order[i] is the place the i-th offered card takes
        self.assertTrue(self.line("sort_card", {"order": [2, 0, 1]}, cards).endswith("→ 从卡组最上面起依次为 海、栗子球、传说之都 亚特兰蒂斯"))
        materials = self.line("sort_card", {"order": [2, 0, 1]}, cards, hint={"id": 513})
        self.assertTrue(materials.endswith("→ 超量素材从下往上依次为 海、栗子球、传说之都 亚特兰蒂斯"))
        self.assertTrue(self.line("sort_card", {"order": [0, 0, 1]}, cards).endswith("→ 顺序 0、0、1"))
        self.assertTrue(self.line("select_unselect", {"finish": True}).endswith("→ 结束选择"))


class ChainStateTest(unittest.TestCase):
    """decision.chain_links / after_chain_end (adapter) and the chain state the replay writes on probe windows."""

    def test_honest_windows_before_and_after_the_chain_resolves(self):
        with open(os.path.join(HERE, "frozen", "probe", "P08.json"), encoding="utf-8") as f:
            doc = json.load(f)
        r = reproduce(ROOT, doc["scenario"], doc["actions"])
        windows = r["probes"][1]["windows"]
        self.assertEqual([(w["chain_links"], w["after_chain_end"]) for w in windows], [(1, False), (0, True)])
        lines = render(r, Runtime.get(ROOT).db).splitlines()
        start = next(i for i, line in enumerate(lines) if line.startswith("探测 #2"))
        shown = [line for line in lines[start + 1:] if line.lstrip().startswith("窗口（")][:2]
        self.assertIn("伤害计算前，连锁 1 处理前，连锁/发动窗口", shown[0])
        self.assertIn("伤害计算前，连锁处理完毕后，连锁/发动窗口", shown[1])

    def test_choices_while_a_link_is_activated_or_resolved(self):
        sc = scenario({"hand": [CROSSOUT], "deck": [OCEAN] + [KURIBOH] * 4})
        r = reproduce(ROOT, sc, actions(
            {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CROSSOUT}},
            {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "szone", "seq": 0}}},
            {"player": 0, "decision": "announce_card", "choose": {"value": UMI}},
            {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": OCEAN, "from": "deck"}]}}))
        by_kind = {x["decision"]["kind"]: x["decision"] for x in r["decisions"] if x.get("by") == "setup"}
        self.assertEqual(_chain_text(by_kind["announce_card"]), "连锁 1 发动中")
        self.assertEqual(_chain_text(by_kind["select_card"]), "连锁 1 处理中")
        self.assertEqual(_chain_text(by_kind["idle"]), "")

    def test_an_action_choice_ends_the_after_resolution_state(self):
        # Crossout resolves, then a Normal Summon: the summon's response window is not "after the chain".
        sc = scenario({"hand": [CROSSOUT, KURIBOH], "deck": [OCEAN] + [KURIBOH] * 4},
                      {"szone": [{"seq": 0, "code": TORRENTIAL, "position": "facedown"}]})
        acts = actions(
            {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CROSSOUT}},
            {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "szone", "seq": 0}}},
            {"player": 0, "decision": "announce_card", "choose": {"value": UMI}},
            {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": OCEAN, "from": "deck"}]}},
            {"player": 0, "decision": "idle", "choose": {"cmd": "summon", "card": KURIBOH}},
            {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "mzone", "seq": 0}}})
        acts["probes"] = [{"after": 6, "player": 1, "decision_kind": "chain", "target": {"card": TORRENTIAL}}]
        r = reproduce(ROOT, sc, acts)
        self.assertEqual(r["probes"][0]["result"], "present")
        hit = next(w for w in r["probes"][0]["windows"] if w["contains_target"])
        self.assertEqual((hit["chain_links"], hit["after_chain_end"]), (0, False))
        self.assertEqual(_chain_text(hit), "")


class EffectDamageCalculationChainTest(unittest.TestCase):
    def test_attack_declaration_windows_after_the_effects_damage_step_are_after_the_chain(self):
        # 攻击诱导铠甲 at attack declaration redirects the attack and conducts damage calculation; its chain
        # ends while the attack declaration timing is set aside, and that timing returns afterwards.
        sc = scenario({"mzone": [{"seq": 0, "code": CYBER, "position": "faceup_attack"}]},
                      {"mzone": [{"seq": 0, "code": ORION, "position": "faceup_attack"}, {"seq": 1, "code": DORON, "position": "faceup_attack"}],
                       "szone": [{"seq": 0, "code": ARMOR, "position": "facedown"}]})
        r = reproduce(ROOT, sc, actions(
            {"player": 0, "decision": "idle", "choose": {"cmd": "to_bp"}},
            {"player": 0, "decision": "battle", "choose": {"cmd": "attack", "card": CYBER}},
            {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": ORION, "controller": 1, "from": "mzone"}]}},
            {"player": 1, "decision": "chain", "choose": {"card": ARMOR, "from": "szone"}, "at": "attack_declaration"},
            {"player": 1, "decision": "select_option", "choose": {"option": ARMOR * 16 + 1}},
            {"player": 1, "decision": "select_card", "choose": {"cards": [{"card": DORON, "controller": 1, "from": "mzone"}]}}))
        self.assertEqual(r["status"], "replayed")
        chain = [d["decision"] for d in r["decisions"] if d["decision"]["kind"] == "chain" and d["decision"]["turn"] == 1
                 and d["decision"]["phase"] in ("battle_start", "battle_step")]
        seen = [((d.get("timing") or {}).get("at"), d["chain_links"], d["after_chain_end"]) for d in chain]
        self.assertEqual(seen[-2:], [("attack_declaration", 0, True)] * 2)
        self.assertTrue(all(not after for at, _, after in seen if at in ("after_damage_calc", "damage_step_end")))


class YesNoProbeTest(unittest.TestCase):
    """Probes of decision_kind effect_yn / yesno match the card the prompt asks about (its options are only
    yes and no); before 2026-10-18 they could never be "present"."""

    def test_an_effect_yn_probe_finds_the_asked_card(self):
        with open(os.path.join(HERE, "frozen", "probe", "P02.json"), encoding="utf-8") as f:
            doc = json.load(f)
        acts = json.loads(json.dumps(doc["actions"]))
        acts["probes"][0]["decision_kind"] = "effect_yn"
        r = reproduce(ROOT, doc["scenario"], acts)
        probe = r["probes"][0]
        self.assertEqual(probe["result"], "present")
        self.assertTrue(any(w["contains_target"] and w["kind"] == "effect_yn" for w in probe["windows"]))
        # The core's generic offer (desc 221) names only the card. Nobody accepts it here, so a second duel
        # answers yes to learn which effect it is for; the replay itself is the one without that answer.
        window = next(w for w in probe["windows"] if w["contains_target"])
        self.assertEqual(window["offered"], {"card": 83011277, "desc": 83011277 * 16, "desc_text": "特殊召唤", "source": "lookahead"})
        self.assertNotIn("card_level_only", probe)
        self.assertEqual(r["lookahead"], {"offers": [window["decision"]], "settled": [window["decision"]]})
        plain = reproduce(ROOT, doc["scenario"], {**acts, "probes": []})
        self.assertNotIn("lookahead", plain)
        for key in ("status", "log_sha256", "state", "responses", "decisions", "completion"):
            self.assertEqual(r[key], plain[key], key)
        self.assertEqual(r["log_sha256"], doc["expected_log_sha256"])

    def test_a_replacement_prompt_is_quoted_not_called_an_activation(self):
        sc = scenario({"hand": [DARK_HOLE], "mzone": [{"seq": 0, "code": IRON, "position": "faceup_attack", "overlay": [KURIBOH]}]},
                      {"mzone": [{"seq": 0, "code": KURIBOH, "position": "faceup_attack"}]})
        acts = actions({"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": DARK_HOLE}},
                       {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "szone", "seq": 0}}},
                       {"player": 0, "decision": "effect_yn", "choose": {"answer": True}})
        acts["probes"] = [{"after": 2, "player": 0, "decision_kind": "effect_yn", "target": {"card": IRON}}]
        r = reproduce(ROOT, sc, acts)
        # Answering the replacement inquiry still requires selecting its overlay cost.
        # Seeing the earlier target prompt does not authorize stopping at this later choice.
        self.assertEqual(r["status"], "not_reproduced")
        self.assertEqual(r["failure"]["reason"], "required_decision_pending")
        self.assertEqual(r["failure"]["decision"]["kind"], "select_card")
        self.assertEqual(r["setup_consumed"], 3)
        self.assertIsNone(r["completion"])
        acts["setup"].append({"player": 0, "decision": "select_card",
                              "choose": {"cards": [{"card": KURIBOH, "from": "overlay"}]}})
        r = reproduce(ROOT, sc, acts)
        self.assertEqual(r["status"], "replayed")
        probe = r["probes"][0]
        self.assertEqual((probe["result"], bool(probe.get("card_level_only"))), ("present", False))
        self.assertEqual(probe["windows"][0]["desc"], 96)
        text = render(r, Runtime.get(ROOT).db)
        self.assertIn("「是否使用硬邦邦岩铁的效果代替破坏？」（硬邦邦岩铁，描述号 96）", text)
        self.assertIn("P0 询问「是否使用硬邦邦岩铁的效果代替破坏？」 → 是", text)
        self.assertNotIn("是否发动硬邦邦岩铁", text)

    def test_a_yesno_probe_finds_the_card_named_by_the_prompt(self):
        sc = scenario({"deck": [KURIBOH] * 6, "mzone": [{"seq": 0, "code": RYKO, "position": "facedown_defense"}]},
                      {"mzone": [{"seq": 0, "code": KURIBOH, "position": "faceup_attack"}]})
        acts = actions({"player": 0, "decision": "idle", "choose": {"cmd": "repos", "card": RYKO}},
                       {"player": 0, "decision": "yesno", "choose": {"answer": False}})
        acts["probes"] = [{"after": 1, "player": 0, "decision_kind": "yesno", "target": {"card": RYKO}},
                          {"after": 1, "player": 0, "decision_kind": "yesno", "target": {"card": RYKO, "desc": RYKO * 16 + 1}},
                          {"after": 1, "player": 0, "decision_kind": "yesno", "target": {"card": RYKO, "desc": RYKO * 16 + 5}}]
        r = reproduce(ROOT, sc, acts)
        self.assertEqual(r["status"], "replayed")
        self.assertEqual([p["result"] for p in r["probes"]], ["present", "present", "absent"])
        window = r["probes"][0]["windows"][0]
        self.assertEqual((window["desc"], _chain_text(window)), (RYKO * 16 + 1, "连锁 1 处理中"))
        self.assertIn("连锁 1 处理中", render(r, Runtime.get(ROOT).db))


class ProbeTargetFilterTest(unittest.TestCase):
    """A probe target takes the same card filter as a setup step (card, controller, from, seq, desc), 2026-10-18.
    Before, only card / cmd / desc were accepted and a plan naming where the card is was invalid_input."""
    RECAPTURE, SOPHIA, MAXX = 44654994, 74631897, 23434538   # 神艺学的厚涂-夺还-, 神艺智慧少女 (Fusion), 增殖的G

    def recapture(self, position, target):
        sc = scenario({"deck": [KURIBOH] * 5, "mzone": [{"seq": 0, "code": self.SOPHIA, "position": position}],
                       "szone": [{"seq": 0, "code": self.RECAPTURE, "position": "facedown"}]},
                      {"deck": [KURIBOH] * 5, "hand": [self.MAXX]})
        acts = actions({"player": 0, "decision": "idle", "choose": {"cmd": "to_bp"}},
                       {"player": 1, "decision": "chain", "choose": {"card": self.MAXX, "from": "hand"}})
        acts["probes"] = [{"after": 2, "player": 0, "decision_kind": "chain", "target": target}]
        r = reproduce(ROOT, sc, acts)
        self.assertEqual(r["status"], "replayed", r.get("errors"))
        return r["probes"][0]["result"]

    def test_location_filters_on_a_probe_target(self):
        # 夺还 needs a face-up Fusion monster to banish: with only a face-down one it is not offered
        self.assertEqual(self.recapture("facedown_defense", {"card": self.RECAPTURE, "from": "szone"}), "absent")
        self.assertEqual(self.recapture("faceup_attack", {"card": self.RECAPTURE, "from": "szone"}), "present")
        self.assertEqual(self.recapture("faceup_attack", {"card": self.RECAPTURE, "from": "szone", "controller": 0, "seq": 0}),
                         "present")
        self.assertEqual(self.recapture("faceup_attack", {"card": self.RECAPTURE, "from": "hand"}), "absent")
        self.assertEqual(self.recapture("faceup_attack", {"card": self.RECAPTURE, "controller": 1}), "absent")

    def test_an_automatic_activation_is_matched_by_where_it_was_activated_from(self):
        with open(os.path.join(HERE, "frozen", "probe", "P03.json"), encoding="utf-8") as f:
            doc = json.load(f)
        results = []
        for where in ("grave", "mzone"):
            acts = json.loads(json.dumps(doc["actions"]))
            acts["probes"][0]["target"]["from"] = where
            results.append(reproduce(ROOT, doc["scenario"], acts)["probes"][0]["result"])
        self.assertEqual(results[0], "present_auto")
        self.assertNotIn(results[1], ("present", "present_auto"))


if __name__ == "__main__":
    unittest.main()
