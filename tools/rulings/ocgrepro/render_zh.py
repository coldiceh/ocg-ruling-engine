"""Chinese rendering of an engine reproduce() result.

This renders only what the engine run shows. The question-level status (已复现/部分复现/
未复现/不适用), assumptions and flags are added by the caller that owns the plan.
"""
PHASE = {"draw": "抽卡阶段", "standby": "准备阶段", "main1": "主要阶段1", "battle_start": "战斗阶段开始",
         "battle_step": "战斗步骤", "damage": "伤害步骤", "damage_calc": "伤害计算", "battle": "战斗阶段",
         "main2": "主要阶段2", "end": "结束阶段", None: "?"}
LOC = {"deck": "卡组", "hand": "手卡", "mzone": "怪兽区", "szone": "魔法与陷阱区", "grave": "墓地",
       "removed": "除外", "extra": "额外卡组", "overlay": "超量素材", None: "?"}
POS = {"faceup_attack": "表侧攻击", "faceup_defense": "表侧守备", "facedown_defense": "里侧守备",
       "facedown_attack": "里侧攻击", "faceup": "表侧", "facedown": "里侧"}
REASON = {"destroy": "破坏", "release": "解放", "material": "作为素材", "battle": "战斗", "effect": "效果",
          "cost": "代价", "rule": "规则", "spsummon": "特殊召唤", "discard": "丢弃", "return": "返回",
          "draw": "抽卡", "redirect": "改变去向", "replace": "代替", "summon": "召唤", "fusion": "融合",
          "synchro": "同调", "xyz": "超量", "link": "连接", "ritual": "仪式", "temporary": "暂时",
          "lost_target": "失去对象", "dissummon": "召唤无效", "flip": "翻转", "reveal": "翻开",
          "maintenance": "维持代价", "action": "宣言之际", "adjust": "调整", "rdamage": "伤害转换",
          "rrecover": "回复转换"}
KIND = {"idle": "行动选择", "battle": "战斗阶段行动选择", "chain": "连锁/发动窗口", "effect_yn": "是否发动效果",
        "yesno": "是/否", "select_option": "选择选项", "select_card": "选择卡", "select_tribute": "选择解放的卡",
        "select_unselect": "逐张选择卡", "select_sum": "按数值合计选择卡", "select_place": "选择区域",
        "select_disfield": "选择区域", "select_position": "选择表示形式", "select_counter": "选择指示物",
        "sort_card": "排列卡的顺序", "announce_race": "宣言种族", "announce_attrib": "宣言属性",
        "announce_card": "宣言卡名", "announce_number": "宣言数字", "rps": "猜拳"}
CMD = {"activate": "发动", "summon": "通常召唤", "spsummon": "特殊召唤", "repos": "改变表示形式", "mset": "盖放怪兽",
       "sset": "盖放魔陷", "attack": "攻击", "to_bp": "进入战斗阶段", "to_m2": "进入主要阶段2", "to_ep": "进入结束阶段",
       "shuffle": "洗切手卡", "chain": "发动", "yes": "是", "no": "否"}
# Battle timings (decision.timing.at, harness "at"); the core's own system strings 24 / 40-44.
AT_TEXT = {"attack_declaration": "攻击宣言时", "damage_step_start": "伤害步骤开始时", "before_damage_calc": "伤害计算前",
           "damage_calc": "伤害计算时", "after_damage_calc": "伤害计算后", "damage_step_end": "伤害步骤结束时"}
# Declared values: attribute bit i is !system 1010+i and race bit i is !system 1020+i in strings.conf.
ATTRIBUTE_NAMES = ("地", "水", "炎", "风", "光", "暗", "神")
RACE_NAMES = ("战士", "魔法师", "天使", "恶魔", "不死", "机械", "水", "炎", "岩石", "鸟兽", "植物", "昆虫", "雷", "龙", "兽",
              "兽战士", "恐龙", "鱼", "海龙", "爬虫类", "念动力", "幻神兽", "创造神", "幻龙", "电子界", "幻想魔")
RPS_NAMES = {1: "剪刀", 2: "石头", 3: "布"}   # the response values ygopro clients and WindBot send
PROBE = {"present": "出现", "present_auto": "出现（核心自动发动，没有经过选择）", "absent": "未出现",
         "not_reached": "未到达", "incomplete": "未完成（回放提前中止）"}
FAILURE = {"not_found": "该步骤在当前合法选项中找不到", "not_unique": "该步骤匹配到不止一个选项（选项不唯一）",
           "bad_step": "步骤格式不完整", "engine_rejected_response": "引擎拒绝了应答（MSG_RETRY）",
           "setup_not_consumed": "对局在该步骤执行之前就结束了", "probe_not_reached": "探测点未到达",
           "required_decision_pending": "计划步骤已用完，但引擎仍在等待一个必须作出的选择",
           "probe_interval_incomplete": "尚未观察到指定连锁处理完毕，不能据此判断询问没有出现"}
DISCLAIMER = ("实验性功能，未经评测。引擎局面可能与题意有偏差，卡片脚本也可能有 bug；"
              "引擎只显示发生了什么，不解释原因，也不代表官方裁定。")


def _where(w):
    if not w:
        return "?"
    s = f"P{w['player']}的{LOC.get(w['location'], w['location'])}"
    if w["location"] in ("mzone", "szone"):
        s += f"[{w['seq']}]"
    return s


def _opt(o):
    if o.get("cmd") in ("to_bp", "to_m2", "to_ep", "shuffle"):
        return CMD[o["cmd"]]
    if o.get("cmd") in ("yes", "no"):
        return CMD[o["cmd"]]
    if o.get("cmd") == "place":
        p = o["place"]
        return f"P{p['player']}的{LOC[p['zone']]}[{p['seq']}]"
    if o.get("cmd") == "position":
        return POS.get(o["position"], o["position"])
    if o.get("cmd") == "option":
        return o.get("desc_text") or f"选项{o['option']}"
    name = o.get("name", "?")
    if o.get("cmd") == "attack":
        s = f"以{name}攻击"
    elif o.get("cmd") in ("card", "counter"):
        s = name
    else:
        s = f"{CMD.get(o.get('cmd'), '')}{name}"
    if o.get("desc_text"):
        s += f"（{o['desc_text']}）"
    if o.get("forced"):
        s += "（必发）"
    return s


def _event(e):
    t = e["type"]
    if t == "turn":
        return f"—— 第 {e['turn']} 回合，回合玩家 P{e['player']} ——"
    if t == "phase":
        return f"[{PHASE.get(e['phase'], e['phase'])}]"
    if t == "chaining":
        s = f"P{e['player']} 发动 {e['name']}（连锁{e['link']}，从{LOC.get(e['activated_from']['location'], '?')}）"
        if e.get("desc_text"):
            s += f"：{e['desc_text']}"
        return s
    if t == "chain_solving":
        return f"  连锁{e['link']} 开始处理"
    if t == "chain_negated":
        return f"  连锁{e['link']} 的发动被无效"
    if t == "chain_disabled":
        return f"  连锁{e['link']} 的效果被无效"
    if t == "chain_end":
        return "  连锁处理完毕"
    if t == "move":
        if e["from"] and e["to"] and (e["from"]["location"], e["from"]["player"]) == (e["to"]["location"], e["to"]["player"]):
            return None
        why = "、".join(REASON.get(r, r) for r in e["reason"]) or "—"
        return f"  {e['name']}：{_where(e['from'])} → {_where(e['to'])}（原因：{why}）"
    if t in ("summoning", "spsummoning", "flipsummoning"):
        k = {"summoning": "通常召唤", "spsummoning": "特殊召唤", "flipsummoning": "反转召唤"}[t]
        return f"  {k} {e['name']}（{_where(e)}，{POS.get(e.get('position'), '')}）"
    if t == "set":
        return f"  盖放 {e['name']}（{_where(e)}）"
    if t == "pos_change":
        return f"  {e['name']} 表示形式：{POS.get(e['from_position'], '?')} → {POS.get(e.get('position'), '?')}"
    if t == "damage":
        return f"  P{e['player']} 受到 {e['value']} 伤害"
    if t == "recover":
        return f"  P{e['player']} 回复 {e['value']} 基本分"
    if t == "pay_lp":
        return f"  P{e['player']} 支付 {e['value']} 基本分"
    if t == "lp_set":
        return f"  P{e['player']} 基本分变为 {e['value']}"
    if t == "attack":
        tgt = _where(e["target"]) + "的怪兽" if e.get("target") else "直接攻击"
        return f"[战斗步骤]\n  攻击宣言：{_where(e['attacker'])}的怪兽 → {tgt}"
    if t == "damage_step_start":
        return "[伤害步骤]"
    if t == "damage_step_end":
        return "[伤害步骤结束]"
    if t == "battle":
        tgt = f"，对象攻击力 {e['target_atk']} / 守备力 {e['target_def']}" if e.get("target") else ""
        return f"[伤害计算]\n  攻击方攻击力 {e['attacker_atk']}{tgt}"
    if t == "attack_disabled":
        return "  攻击被无效"
    if t == "missed_timing":
        return f"  {e['name']} 错过时点"
    if t == "draw":
        return f"  P{e['player']} 抽卡：{'、'.join(c['name'] for c in e['cards'])}"
    if t == "become_target":
        return "  成为对象：" + "、".join(_where(w) for w in e["cards"])
    if t in ("toss_coin", "toss_dice"):
        return f"  P{e['player']} {'投掷硬币' if t == 'toss_coin' else '掷骰子'}结果：{e['results']}"
    if t == "equip":
        return f"  装备：{_where(e['a'])} → {_where(e['b'])}"
    if t == "win":
        return f"  对局结束，胜者 P{e['winner']}" if e.get("winner") is not None else "  对局结束"
    return None


def _when(d):
    """Where a decision was taken: its battle timing when known (the phase does not change during the
    battle and damage steps), else its phase."""
    at = (d.get("timing") or {}).get("at")
    return AT_TEXT.get(at) or PHASE.get(d.get("phase"), d.get("phase") or "?")


def _bit_names(value, names, suffix):
    picked = [names[i] + suffix for i in range(len(names)) if value >> i & 1]
    unknown = value >> len(names) << len(names)
    if unknown or not picked:
        picked.append(f"位值 {unknown or value}")
    return "、".join(picked)


def _dict_choice(d, ch, db):
    """A setup choice written as a dict: cancel / finish, a declared value, counter counts or a sort order."""
    if "cancel" in ch:
        return "取消"
    if "finish" in ch:
        return "结束选择"
    kind = d["kind"]
    opts = d.get("options") or []
    if "value" in ch:
        v = int(ch["value"])
        if kind == "announce_card":
            return f"「{db.name(v)}」" if db is not None else f"卡号 {v}"
        if kind == "announce_attrib":
            return _bit_names(v, ATTRIBUTE_NAMES, "属性")
        if kind == "announce_race":
            return _bit_names(v, RACE_NAMES, "族")
        if kind == "rps":
            return RPS_NAMES.get(v, f"出拳 {v}")
        return str(v)
    if "counts" in ch:
        parts = [f"{_opt(o)} 移除 {n} 个" for o, n in zip(opts, ch["counts"]) if n]
        return "、".join(parts) or "一个也不移除"
    if "order" in ch:
        order = [int(x) for x in ch["order"]]
        if sorted(order) == list(range(len(opts))):
            # order[i] is the place the i-th offered card takes, 0 first (ocgcore PROCESSOR_SORT_DECK)
            placed = [None] * len(opts)
            for i, pos in enumerate(order):
                placed[pos] = opts[i]
            cards = "、".join(_opt(o) for o in placed)
            if (d.get("hint") or {}).get("id") == 513:
                return "超量素材从下往上依次为 " + cards
            return "从卡组最上面起依次为 " + cards
        return "顺序 " + "、".join(str(x) for x in order)
    return str(ch)


GENERIC_PROMPTS = (0, 221)     # "是否发动…的效果" offers (adapter ACTIVATION_OFFER_DESCS)


def _prompt(d):
    """What a yes/no prompt asks, from its description string (the client puts the card name in [%ls]),
    or None for the core's generic activation offer of an effect_yn prompt."""
    if d.get("kind") == "effect_yn" and (d.get("desc") or 0) in GENERIC_PROMPTS:
        return None
    text = d.get("desc_text")
    if not text:
        return None
    name = ((d.get("card") or {}).get("name")) or ""
    return text.replace("[%ls]", name).replace("%ls", name)


def _chain_text(d):
    """The chain state of a decision or probe window (adapter fields chain_links, after_chain_end,
    in_activation, in_resolution): "连锁 n 处理前" while n links wait on the chain, "连锁 n 发动中" /
    "连锁 n 处理中" for a choice made while link n is activated / resolved, "连锁处理完毕后" for an empty
    chain right after a chain resolved at the same turn, phase and battle timing; otherwise empty."""
    links = d.get("chain_links")
    if not isinstance(links, int) or isinstance(links, bool):
        return ""
    if d.get("in_activation"):
        return f"连锁 {links} 发动中"
    if d.get("in_resolution"):
        return f"连锁 {links + 1} 处理中"
    if links > 0:
        return f"连锁 {links} 处理前"
    return "连锁处理完毕后" if d.get("after_chain_end") else ""


def _decision_line(rec, db=None):
    d = rec["decision"]
    who = f"P{d['player']}"
    if rec["by"] == "pass":
        avail = [o for o in d["options"] if o.get("cmd") not in ("yes", "no")]
        at = AT_TEXT.get((d.get("timing") or {}).get("at"))
        when = f"（{at}）" if at else ""
        if d["kind"] == "effect_yn":
            return f"  · 此时{when} {who} 本可发动：{d['card']['name']}（未发动）"
        if avail:
            return f"  · 此时{when} {who} 本可发动：{'、'.join(_opt(o) for o in avail)}（未发动）"
        return None
    if rec["by"] == "setup":
        ch = rec["choice"]
        picked = []
        if isinstance(ch, list):
            ids = set(ch)
            picked = [_opt(o) for o in d["options"] if o["id"] in ids]
        elif isinstance(ch, dict):
            picked = [_dict_choice(d, ch, db)]
        note = f"（{rec['note']}）" if rec.get("note") else ""
        what = KIND.get(d['kind'], d['kind'])
        at = AT_TEXT.get((d.get("timing") or {}).get("at"))
        if at:
            what = f"{what}（{at}）"
        if d["kind"] == "effect_yn" and d.get("card"):
            asked = _prompt(d)
            what = f"询问「{asked}」" if asked else f"是否发动{d['card']['name']}的效果"
        elif d["kind"] in ("yesno", "select_option") and d.get("desc_text") and "%" not in d["desc_text"]:
            what = f"{what}「{d['desc_text']}」"
        return f"  ▶ 步骤{rec['step'] + 1}：{who} {what} → {'、'.join(picked)}{note}"
    if rec["by"] == "end":
        # setup is used up at a decision nobody may skip: show what was being asked, so the reader sees
        # e.g. that a search is about to happen; the engine does not choose for anyone
        # the hint is the most recent one sent; it only describes the pending choice for selection prompts
        if d["kind"] in ("yesno", "effect_yn", "select_option") and d.get("desc_text"):
            hint = d["desc_text"]          # the question itself, e.g. 战斗回卷，是否继续攻击？
        elif d["kind"] in ("idle", "battle", "chain", "yesno", "effect_yn"):
            hint = None                    # the latest hint text is stale for these
        else:
            hint = (d.get("hint") or {}).get("text")
        opts = [o for o in d.get("options", []) if o.get("cmd") not in ("to_bp", "to_m2", "to_ep", "shuffle")]
        tail = f"（提示：{hint}）" if hint else ""
        if opts:
            shown = "、".join(_opt(o) for o in opts[:8]) + ("等" if len(opts) > 8 else "")
            tail += f"，当时可选：{shown}"
        return f"  ■ 回放在此结束：{who} 的{KIND.get(d['kind'], d['kind'])}{tail}"
    return None


def _chosen_cards(rec):
    """Cards whose activation a decision record chose (setup choices and accepted activation offers)."""
    if rec.get("by") != "setup":
        return []
    d = rec["decision"]
    ch = rec.get("choice")
    if d["kind"] == "effect_yn":
        return [d["card"]["card"]] if ch == [0] and d.get("card") else []
    if d["kind"] in ("idle", "battle", "chain") and isinstance(ch, list):
        ids = set(ch)
        return [o["card"] for o in d["options"] if o["id"] in ids and o.get("card")
                and o.get("cmd") in ("activate", "chain")]
    return []


def _board(sc, db):
    if sc.get("first_turn_attack", True) is not False and not sc.get("opening_hand"):
        lines = [f"先攻：P{sc['first_player']}（对局从该玩家第 1 回合开始，且该回合允许攻击）"]
    else:
        start = (f"从对局开头开始，双方由引擎从卡组顶各发 {sc['opening_hand']} 张起手" if sc.get("opening_hand")
                 else "对局从该玩家第 1 回合开始")
        rule = "该回合允许攻击" if sc.get("first_turn_attack", True) is not False else "按正常规则，先攻第 1 回合不能进行战斗阶段"
        lines = [f"先攻：P{sc['first_player']}（{start}，{rule}）"]
    for i, p in enumerate(sc["players"]):
        parts = [f"LP {p['lp']}"]
        if p.get("hand"):
            parts.append("手卡：" + "、".join(db.name(c) for c in p["hand"]))
        for m in p.get("mzone", []):
            s = f"怪兽区[{m['seq']}]：{db.name(m['code'])}（{POS[m['position']]}）"
            if m.get("overlay"):
                s += "，素材：" + "、".join(db.name(c) for c in m["overlay"])
            parts.append(s)
        for s_ in p.get("szone", []):
            parts.append(f"魔陷区[{s_['seq']}]：{db.name(s_['code'])}（{POS[s_['position']]}）")
        if p.get("fzone"):
            parts.append(f"场地区：{db.name(p['fzone']['code'])}（{POS[p['fzone']['position']]}）")
        for side, e in enumerate(p.get("pzone") or []):
            if e:
                parts.append(f"{'左' if side == 0 else '右'}灵摆区：{db.name(e['code'])}")
        if p.get("grave"):
            parts.append("墓地：" + "、".join(db.name(c) for c in p["grave"]))
        if p.get("removed"):
            parts.append("除外：" + "、".join(db.name(c["code"]) for c in p["removed"]))
        if p.get("extra") or p.get("extra_faceup"):
            parts.append(f"额外卡组：{len(p.get('extra', []))} 张里侧，{len(p.get('extra_faceup', []))} 张表侧")
        parts.append(f"卡组：{len(p.get('deck', []))} 张")
        lines.append(f"P{i}：" + "；".join(parts))
    return lines


def render(result, db):
    out = ["【引擎复现】"]
    st = result.get("status")
    if st == "replayed":
        out.append("状态：已按步骤回放完成")
    else:
        reason = result.get("reason_code")
        f = result.get("failure") or {}
        detail = FAILURE.get(f.get("reason"), f.get("reason") or "")
        out.append(f"状态：未复现（{reason}{'：' + detail if detail else ''}）")
    v = result["versions"]
    out.append(f"版本：核心 {v['core'][:7]} · 脚本 {v['scripts'][:7]} · 卡库 {v['database'][:7]} · Lua {v['lua']}")
    if result.get("scenario") and st not in ("invalid_input",):
        out.append("局面：")
        try:
            out += ["  " + x for x in _board(result["scenario"], db)]
        except (KeyError, TypeError):
            pass
    if result.get("errors"):
        out.append("问题：")
        out += ["  " + e for e in result["errors"]]
    log = result.get("log") or []
    decs = result.get("decisions") or []
    if log or decs:
        out.append("过程：")
        di = 0
        chosen = []   # cards some player chose to activate since the previous CHAINING
        for i, e in enumerate(log + [None]):
            while di < len(decs) and decs[di].get("log_pos", 0) <= i:
                line = _decision_line(decs[di], db)
                if line:
                    out.append(line)
                chosen += _chosen_cards(decs[di])
                di += 1
            if e is None:
                break
            line = _event(e)
            if line and e["type"] == "chaining":
                if e["card"] in chosen:
                    chosen.remove(e["card"])
                else:
                    # nobody selected it: the core put a unique mandatory effect on the chain itself
                    line += "（必发，核心自动发动）"
                chosen = [c for c in chosen if c != e["card"]]
            if line:
                out.extend(line.split("\n"))
        quiet = sum(1 for r in decs if r["by"] == "pass" and not [o for o in r["decision"]["options"]
                                                                    if o.get("cmd") not in ("yes", "no")])
        if quiet:
            out.append(f"  （另有 {quiet} 个响应窗口无可发动效果，已跳过）")
    st_ = result.get("state")
    if st_:
        out.append("结束时基本分：" + "，".join(f"P{k} {p['lp']}" for k, p in sorted(st_["players"].items())))
    f = result.get("failure")
    if f and f.get("decision"):
        d = f["decision"]
        out.append(f"中止位置：P{d['player']} 的{KIND.get(d['kind'], d['kind'])}（{_when(d)}）")
        if f.get("step_spec"):
            out.append(f"  未能执行的步骤：{f['step'] + 1}")
        if d["kind"] == "announce_number":
            out.append("  当时可宣言的数字：" + ("、".join(str(v) for v in d.get("values") or []) or "（无）"))
        elif d["kind"] in ("announce_attrib", "announce_race"):
            names, suffix = (ATTRIBUTE_NAMES, "属性") if d["kind"] == "announce_attrib" else (RACE_NAMES, "族")
            out.append(f"  当时可宣言（宣言 {d.get('count', 1)} 个）：{_bit_names(d.get('available', 0), names, suffix)}")
        else:
            out.append("  当时的全部合法选项：" + ("、".join(_opt(o) for o in d["options"]) or "（无）"))
    for p in result.get("probes") or []:
        tgt = db.name(p["target"]["card"])
        at = f"{AT_TEXT[p['at']]}的" if p.get("at") in AT_TEXT else ""
        out.append(f"探测 #{p['index'] + 1}：P{p['player']} 在{at}{KIND.get(p['decision_kind'], p['decision_kind'])}"
                   f"中能否选择 {tgt} → {PROBE.get(p['result'], p['result'])}")
        if p.get("ambiguous"):
            out.append("  注意：目标匹配到不止一个选项（选项不唯一）")
        if p.get("card_level_only"):
            out.append("  注意：引擎在该窗口只给出了卡（没有具体效果的描述编号），只能确认到卡，不能确认是这张卡的哪个效果。")
        if p.get("until") == "chain_end":
            interval = p.get("interval") or {}
            out.append("  观察区间：从指定步骤之后持续观察到连锁处理完毕。" +
                       (f"已观察到连锁结束（事件#{interval['log_index']}）。" if interval.get("completed")
                        else "尚未确认连锁结束；不能把没有询问当作已证实的否定结果。"))
        for w in p["windows"]:
            asked = _prompt(w) if w["kind"] in ("effect_yn", "yesno") else None
            if asked:
                about = f"{w['card']['name']}，" if w.get("card") else ""
                opts = f"「{asked}」（{about}描述号 {w.get('desc')}）"
            elif w["kind"] == "effect_yn" and w.get("card"):
                opts = (f"是否发动{w['card']['name']}（{LOC.get(w['card'].get('from'), '?')}）的效果"
                        f"（核心通用询问，描述号 {w.get('desc')}）")
            else:
                opts = "、".join(_opt(o) for o in w["options"]) or "无可发动效果"
            mark = "含目标" if w["contains_target"] else "不含目标"
            chain = _chain_text(w)
            when = f"{_when(w)}，{chain}" if chain else _when(w)
            out.append(f"  窗口（决策#{w['decision']}，{when}，{KIND.get(w['kind'], w['kind'])}）"
                       f"：{opts}【{mark}】")
        if p["result"] == "not_reached":
            out.append("  该区间内没有出现这类决策。阶段时点在没有任何可发动效果时，引擎不会询问玩家，"
                       "所以“未到达”不能当作“不能发动”的证据。")
        if p["result"] == "present_auto" and not p.get("auto_desc"):
            out.append("  该效果的描述编号为 0，只能确认到卡，不能确认是这张卡的哪个效果。")
    errs = [t for k, t in (result.get("lua_messages") or []) if k == "lua_error"]
    out.append("引擎报错：" + ("；".join(errs) if errs else "无"))
    out.append(DISCLAIMER)
    return "\n".join(out)
