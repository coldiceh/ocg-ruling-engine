# 引擎复现接口（ocg-repro v1）

本文定义引擎无关的三层：**场景**（scenario）→ **引擎适配器**（engine adapter）→ **回放与探测**（harness）。
ocgcore（mycard/ygopro-core）是第一个实现（`ocgrepro/adapter.py`）。另一个引擎只要实现第 5 节的适配器接口，
就能复用场景格式、动作格式、回放规则、探测判定和冻结测试。

引擎输出始终是**实验性参考**：它显示钉死版本的核心与卡片脚本在构造局面下做了什么，不是官方裁定。

---

## 1. 场景（`schema/scenario.schema.json`）

- 玩家编号 0/1 是题目里的标签（P0/P1）。`first_player` 指定谁进行第 1 回合。
- 对局从 `first_player` 第 1 回合的抽卡阶段开始。默认允许该回合攻击，便于复现任意可以战斗的回合。设置 `first_turn_attack: false` 时，先攻第 1 回合不能进入战斗阶段。
  卡组保持列出的顺序，不洗切（`deck` 第一个是卡组最上面）；`draw_count` 是每个抽卡阶段的抽卡数（默认 1）。
- 区域：`hand`、`deck`（上→下）、`extra`（里侧）、`extra_faceup`（表侧灵摆）、`grave`（下→上）、
  `removed`（含表里）、`mzone`（0–4 主要怪兽区，5–6 额外怪兽区）、`szone`（0–4）、`fzone`、`pzone`（左/右）。
- 怪兽区的怪兽视为已正规召唤；`summon` 可以注明召唤方式（`link`、`xyz` 等）与来源。
- 墓地的卡和表侧除外的卡（2026-10-19 起）也按“已正规出场”放置（`Debug.AddCard` 的 proc 参数，即 STATUS_PROC_COMPLETE）：
  题目里墓地 / 除外的怪兽通常是从场上去的；没完成正规出场的额外卡组怪兽和只能特殊召唤的怪兽不能被任何效果苏生（包括自身效果），
  例如墓地的赐炎之咎姬发动③把自身特殊召唤，此前引擎根本不询问。里侧除外的卡不标记。“从额外卡组直接送去墓地、没有正规出场过”
  这种前提目前表示不了。
- 可以预置：叠放素材、指示物、装备对象（`equip_to`）、持续对象（`targets`）。
- **不能预置、必须用动作打出来或判"不可表示"的状态**：本回合已通常召唤、已使用过的每回合一次、本回合刚盖放
  （预置的盖卡可以立即发动）、处于伤害步骤/结束阶段、连锁进行中、"之前曾经……"、被当作魔陷的怪兽等。
- 校验分三类错误：`schema`（格式错误）、`identity`（卡号不在卡库）、`unrepresentable`（局面不合法或无法预置）。
- 种子：`seed` 是 32 位整数，展开成引擎需要的随机序列（ocgcore 为 8 个 uint32，见 `scenario.seed_sequence`）。

ocgcore 的编译产物是 puzzle Lua（`Debug.ReloadFieldBegin/AddCard/PreSummon/PreEquip/PreSetTarget/PreAddCounter/ReloadFieldEnd`），
它就是引擎实际执行的输入，可供下载。规则为大师规则 2020（rule 5），选项 `DUEL_ATTACK_FIRST_TURN|DUEL_PSEUDO_SHUFFLE`，
**不含** `DUEL_SIMPLE_AI`（否则对方的决策会在核心内部被自动应答）。

## 2. 动作（`schema/actions.schema.json`）

```json
{"schema": "ocg-repro-actions/v1",
 "setup": [{"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": 81439173, "from": "hand"}}, ...],
 "probes": [{"after": 2, "player": 1, "decision_kind": "chain", "target": {"card": 14558127}}]}
```

### 2.1 决策类型与 `choose`

| decision | 含义 | choose |
|---|---|---|
| `idle` | 主要阶段行动 | `cmd`（activate/summon/spsummon/repos/mset/sset/to_bp/to_ep/shuffle）+ 卡的过滤条件 |
| `battle` | 战斗阶段行动 | `cmd`（activate/attack/to_m2/to_ep）+ 卡的过滤条件 |
| `chain` | 连锁/发动窗口 | 卡的过滤条件（可加 `desc`） |
| `effect_yn` | "是否发动/使用该效果" | `answer`，可加询问里那张卡的 `card` / `controller` / `from` / `seq`，和询问的 `desc` |
| `yesno` | 是/否 | `answer`，可加 `desc`、`card`（询问的描述号是这张卡自己的字符串） |
| | | 这两种步骤回答的是同一类询问，引擎用哪种问法都能答；发动询问只有 `effect_yn` 步骤回答（第 3 节，2026-12-04 起） |
| `select_option` | 选项 | `option`（选项的描述编号） |
| `select_card` / `select_tribute` / `select_sum` | 选卡 | `cards`（每张一个过滤条件）或 `cancel` |
| `select_unselect` | 逐张选卡（每个提示一步） | `cards`（恰好一张）或 `finish` / `cancel`；列多张时同下方“选卡词汇” |
| `select_place` / `select_disfield` | 选区域 | `place: {player, zone, seq}`；`select_place` 可加 `card`（被放置的卡） |
| `select_position` | 选表示形式 | `position`，可加 `card`（被问表示形式的卡） |
| `select_counter` | 移除指示物 | `counts` |
| `sort_card` | 排序 | `order` |
| `announce_*` / `rps` | 宣言 / 猜拳 | `value` |

`value` 写宣言的内容本身：`announce_card` 写卡号；`announce_number` 写数字，必须是引擎给出的可选数字之一
（核心要的应答是它在可选列表里的位置，由适配层换算；2026-10-18 之前直接发了数字，核心按位置读，宣言的是错位的数字或被拒绝）；
`announce_attrib` / `announce_race` 写位值，一次宣言多个时相加；`rps` 写 1 剪刀 / 2 石头 / 3 布。中文回放把它们写成卡名、数字、属性名、种族名、出拳。
数字不在可选列表里、属性 / 种族的位不在可宣言范围内或个数与引擎要求的不同，都是 `not_found`（不再发给核心等它拒绝）；
失败记录的 `detail` 和中文回放列出当时可宣言的数字或范围。

卡的过滤条件：`card`（卡号，必填）、`controller`、`from`（区域）、`seq`、`desc`。只写需要的字段。

**写了的条件要么比较，要么拒绝**（2026-11-29 起，`harness.STEP_KEYS` / `TARGET_KEYS`）。每种步骤的 `choose` 只能写下表的键；
表里的每个键在执行这一步时都会与引擎给出的内容比较，或作为应答发给引擎。写了表外的键，在引擎运行之前就拒绝：
`status = "invalid_input"`，`errors` 逐条写明是哪一步的哪个键、这种步骤能用哪些键。此前表外的键被悄悄丢掉
（例：`effect_yn` 步骤只写位置不写卡号时位置不比较，替别处的卡回答了询问）。

| 步骤类型 | `choose` 能写的键 |
|---|---|
| `idle` / `battle` / `chain` | `cmd`、`card`、`controller`、`from`、`seq`、`desc`（`chain` 的 `cmd` 只能是 `activate` / `chain`，两者是同一个命令） |
| `effect_yn` | `answer`、`card`、`controller`、`from`、`seq`、`desc` |
| `yesno` | `answer`、`card`、`desc` |
| `select_option` | `option` |
| `select_card` / `select_tribute` / `select_sum` | `cards`、`cancel` |
| `select_unselect` | `cards`、`cancel`、`finish` |
| `select_place` | `place`、`card` |
| `select_disfield` | `place` |
| `select_position` | `position`、`card` |
| `select_counter` | `counts` |
| `sort_card` | `order` |
| `announce_*` / `rps` | `value` |

`cards` / `cancel` / `finish` 一步只能写一种。探测的 `target` 同理（第 4 节）：`idle` / `battle` / `chain` / `effect_yn` 探测能写
`card`、`cmd`、`controller`、`from`、`seq`、`desc`（`chain` / `effect_yn` 探测的 `cmd` 只能是 `activate` / `chain`）；
`yesno` 探测只能写 `card`、`desc`（这种询问不带位置和控制者，写了没法比较）。
`idle` / `battle` 探测的目标也可以是不带卡的阶段指令 `{"cmd": "to_bp" | "to_m2" | "to_ep"}`，问的是“这时能不能进入那个阶段”
（2026-12-02 起；之前探测目标必须有 `card`）。阶段指令不带卡，写了 `card` 等字段的请求被拒绝；`idle` 不会给 `to_m2`，
`battle` 不会给 `to_bp`，探测这样的指令同样被拒绝。冻结用例 `tests/frozen/regression/R24.json`。
`tests/test_replay_rules.py` 的两组测试守着这张表：表外的键一律被拒绝；表内的每个键换成对不上的值，结果一定改变。

**选卡词汇**：`select_card` / `select_tribute` / `select_sum` / `select_unselect` 四种步骤只要写了 `cards`，就是同一个动作“选这几张卡”，
与引擎实际用哪种提示无关：引擎一次性询问时一次应答；引擎逐张询问（`select_unselect`）时按列出的顺序每个提示选一张，
选完后引擎若还询问且可结束就结束选择，引擎自己结束也算完成；引擎要求的张数多于列出的、或在选完前结束，都是 `action_mismatch`。
只有 `select_unselect` 且恰好一张卡的步骤保持“每个提示一步、需要时另写 `finish` 步”的旧写法。映射写进记录的备注，不默认选任何卡。

**一步列的卡，引擎分几次问就分几次答**（2026-12-04 起）。引擎也会用几个种类不同的提示接连询问同一组卡：核心自带的同调召唤手续
先用 `select_card` 单独问调整（只列调整、只取 1 张），再用 `select_sum` 问其余素材。列了两张以上卡的步骤遇到一个只列出其中一部分、
或者列出的比它能取的多的一次性提示（`select_card` / `select_tribute` / `select_sum`）时：取这个提示列出的那些，按步骤里列出的顺序，
不超过提示的上限（`max`；`select_sum` 由核心按数值核对）；剩下的留给紧接着的选卡提示（一次性的或逐张的都行），全部选完这一步才算完成。
每次作答都记在这一步名下，备注“选卡分几次询问 k/n”。仍然是 `action_mismatch` 的情况：这个提示一张列出的卡都不给（照旧在这里失败）；
它要的张数比步骤在这里对得上的多；后面的提示不给剩下的卡（“none of the cards the step still lists is offered here”）；
选卡结束时还有列出的卡没被选到（“the selection ended before every listed card was chosen”，失败记在随后的那个决策上）。
此前第一个提示就以“needs 1-1 cards, step gives 2”拒绝，而规划提示词要求同调素材写在一步里。冻结用例 `tests/frozen/regression/R26.json`，
固定决策序列的测试在 `tests/test_card_list_prompts.py`。

### 2.2 战斗时点（`at`，步骤与探测都可写）

战斗步骤和伤害步骤里核心不发阶段变更消息。适配器从战斗阶段的第一个战斗指令（`battle` 决策，只在战斗步骤出现）起把 `phase`
记为 `battle_step`，之前的战斗阶段开始步骤仍是 `battle_start`（2026-12-02 起；之前整个战斗阶段都报 `battle_start`）。
伤害步骤里的窗口 `phase` 同样是 `battle_step`，“伤害步骤开始时”和“伤害计算前”这类窗口靠 `phase` 区分不了。适配器给每个决策记 `timing`（`{id, text, at}`）：
攻击宣言时由 MSG_ATTACK 设定（这个窗口之前核心不发 HINT_EVENT，`id` 为 null），其余取自核心在窗口前发的 HINT_EVENT（系统字串编号）。
新回合、新阶段、伤害步骤结束时清空；每次行动选择（`idle` / `battle`）也清空，所以攻击在宣言时被无效或弹回后不会残留。
效果进行的伤害计算（`Duel.CalculateDamage`，在连锁处理中自己写 MSG_ATTACK 和伤害步骤）不算攻击宣言：原来的时点先存起来，
这个伤害步骤结束时恢复（例：攻击宣言时发动攻击诱导铠甲，处理后剩下的攻击宣言窗口仍是 `attack_declaration`）。
setup 步骤或探测写了 `at`，就只和 `timing.at` 等于它的决策匹配；其他时点的决策按“不匹配”处理（可放弃的照常自动放弃）。
带 `at` 的步骤一直没执行就遇到不可放弃的决策（或对局结束）时，失败记录的 `detail` 列出它等待期间见过的时点。

| `at` | HINT_EVENT | 时点 |
|---|---|---|
| `attack_declaration` | MSG_ATTACK；24 | 攻击宣言时：宣言后的第一个窗口（攻击宣言时才能发动的卡只在这里，例如神圣防护罩，P09），以及其后编号 24（字串“战斗阶段中”）的自由连锁窗口，直到进入伤害步骤 |
| `damage_step_start` | 40 | 伤害步骤开始时 |
| `before_damage_calc` | 41 | 伤害计算前 |
| `damage_calc` | 42 | 伤害计算时 |
| `after_damage_calc` | 43 | 伤害计算后 |
| `damage_step_end` | 44 | 伤害步骤结束时 |

例：伤害计算前才发动欧尼斯特，跳过伤害步骤开始时的发动机会——
`{"player": 0, "decision": "chain", "choose": {"card": 37742478, "from": "hand"}, "at": "before_damage_calc"}`（P08）。
没有 `at` 时行为不变：下一个步骤在第一个玩家与类型都一致的决策上匹配。

### 2.3 选项匹配

**步骤和探测用同一套比较**（2026-11-30 起，`harness._fits` / `_fits_prompt` / `_effect_fits`；此前各有一套，
同样的条件探测报命中、步骤却作废）。计划写的条件与引擎给出的东西比较，结果只有三种：

| 结果 | 含义 | 步骤 | 探测 |
|---|---|---|---|
| 相符 | 写的每个条件引擎都给出了 | 执行 | 含目标 |
| 只到卡 | 卡和位置相符，计划点名了效果，但引擎在这里不说明是哪个效果（“是否发动”的通用询问；描述号为 0 的选项） | 不执行；通用询问则先回答、再用随后的 CHAINING 核对，对不上整次回放作废 | 含目标但标 `card_level_only`；通用询问查明效果后改成相符或不相符 |
| 不相符 | 有条件对不上 | 不执行 | 不含目标 |

`desc` 的含义按写它的 `decision` / `decision_kind` 定：
- `idle` / `battle` / `chain`：永远是**效果**的描述号，不论数值。0 和 221 没有特殊含义：连锁步骤或连锁探测写 221，
  意思是“描述号为 221 的效果”，与真实效果的编号对不上（2026-11-30 之前连锁探测把 0 / 221 当成“问询问本身”，报命中）。
- `effect_yn` / `yesno`：与询问自己的描述号相同 → 指的是这次询问本身（例如 221）；不同 → 在发动询问上指效果（只到卡，待核对），
  在其他询问上就是另一个询问（不相符）。
只有发动（`activate` / `chain`）带效果描述号：同一张卡的召唤、盖放、改变表示形式、攻击不是它的任何一个效果。

**写了比较不了的东西，请求在引擎运行前被拒绝**（`invalid_input`，步骤和探测相同）：
- 该类决策用不上的键（2.1 的表；第 4 节的 `target`）。
- 该类决策从不提供的命令：`idle` 写 `attack` / `to_m2`，`battle` 写 `summon` / `to_bp` 等，`chain` / `effect_yn` 写发动以外的命令。
- 没有效果的命令（`summon` / `spsummon` / `repos` / `mset` / `sset` / `attack`）同时写 `desc`
  （2026-11-30 之前探测会丢掉 `desc`，换成哪个编号都报命中）。
- 不带卡的命令（`to_bp` / `to_m2` / `to_ep` / `shuffle`）同时写 `card` / `controller` / `from` / `seq` / `desc`。

`tests/test_one_comparison.py` 把这张表逐格跑了一遍：10 种决策形态 × 5 种写法 × 每个键“不写 / 写对 / 写错”和描述号
“不写 / 效果的 / 别的效果的 / 0 / 221 / 询问的”全部组合（14.4 万组），每组都分别当步骤和当探测执行，
要求两者结论相同，且与测试里按“决策实际给出了什么”独立写的预期相同。
唯一一处步骤能执行而同类探测不看的地方：`effect_yn` 步骤点名一张卡并回答“是”，核心把这次发动放在连锁窗口里时照样执行
（一次发动两种询问形式，第 3 节）；`effect_yn` 探测问的是“是 / 否”询问本身，不把连锁窗口的选项算作这个询问——
此时该选项必须出现在探测的 `same_card` 里（第 4 节），测试对此也有断言。

1. 用过滤条件筛选当前决策的选项。
2. 按"身份"分组：（命令, 卡号, 控制者, 区域, 场上序号, 效果描述, 表示形式）。
3. 多于一组 → **选项不唯一**。
4. 一组多项：如果是同一张实体卡（同一区域同一序号）→ **选项不唯一**（同卡多个效果的描述编号相同或为 0 时会出现）；
   如果是手卡/卡组/额外/墓地/除外里的不同实体（同名可互换的复制）→ 取第一张，并在记录里注明。
5. 不允许默认取第一个可区分的选项。

## 3. 回放规则（每个决策点依次判断）

1. 用**下一个** setup 步骤匹配当前决策（玩家与决策类型都要一致；步骤写了 `at` 时战斗时点也要一致）：唯一匹配 → 执行；匹配多个 → 未复现：`action_mismatch`（选项不唯一）。
2. 不匹配且该决策**可放弃** → 放弃，并把该决策连同当时的合法选项写进记录（"此时 Px 本可发动：…"）。
3. 不匹配、不可放弃，而这个决策只是问**一张卡放在哪个区域**（核心自己的放置询问：`select_place`、只选 1 个区域、决策带着被放置的卡 `card`）
   → 取引擎给出的第一个可用区域，记录为 `by: "auto"`，不消耗 setup 步骤，探测区间也不受影响（2026-11-29 起）。
   计划关心区域时照常写 `select_place` 步骤，按第 1 条匹配；步骤写了引擎没有给出的区域仍是 `action_mismatch`。
   效果自己要求指定的区域（`select_disfield`）、一次选多个区域、表示形式、选卡、选项、宣言都不代选。
4. 不匹配且**不可放弃**的其他决策 → setup 未执行完：未复现：`action_mismatch`，附全部合法选项；setup 已全部执行完：
   必需的选择仍待作答就是未完成（`required_decision_pending`），只有处理完成的 idle / battle 或命中的探测窗口可以作为回放终点。
   “命中的探测窗口”指这个决策列出了某个仍在观察的探测的目标：探测在这里已经有结果（`completion.kind = "probe_window"`）。
   写了 `until: "chain_end"` 的探测同样算（2026-12-04 起；此前这种探测不能作为终点，询问明明出现了，整次回放仍是 `required_decision_pending`）：
   “这个询问会不会出现”正是这种探测要问的事，计划没法先把回答写成步骤——出现就得写、不出现就不能写。
5. 引擎拒绝了应答（ocgcore 的 `MSG_RETRY`）→ 本次作废，记 `action_mismatch`，附刚发出的应答；不换选项重试。

**同一次发动的两种询问形式**（2026-11-29 起）：任意发动的诱发效果只有它一个时，核心用“是否发动”询问（`effect_yn`，发动询问）；
同时有几个时放进连锁窗口（`chain`）。步骤写明了卡，两种形式就是同一个动作：
- `chain` 步骤（写了 `card`）遇到这张卡的发动询问 → 回答“是”。询问只带发动者的卡号和位置，步骤里的 `controller` / `from` / `seq` 照常比较。
  步骤写了 `desc`（点名了效果）时不能凭询问确认：回答之后，以接下来的第一条 CHAINING 为准，它的卡号和描述号必须与步骤一致；
  不一致、描述号为 0、或直到回放结束都没有这次发动 → 本次作废：`action_mismatch`，`failure.reason = "effect_mismatch"`，
  `failure.detail = {"expected_desc": 步骤写的, "activated": {"card", "desc"} | null}`，`failure.decision` 是被回答的那个询问。
  （核心在处理代价和取对象之前就发出 CHAINING，所以这条核对发生在这次发动的任何后续选择之前。）
- `effect_yn` 步骤写了 `card` 和 `answer: true`，遇到列有这张卡的连锁窗口 → 选它发动；写了 `desc` 时按选项的描述号匹配。
- `effect_yn` 步骤写了 `card` 和 `answer: false`，遇到列有这张卡的连锁窗口 → 只是不发动这一张：
  - 窗口里（还）只有这张卡 → 放弃这个窗口（应答 pass）。
  - 窗口里还有别的效果 → 这一步完成但**不应答引擎**（核心只接受“选一个”或“整个窗口放弃”）：记录一条 `by: "setup"`、`choice: "decline"`、
    `declined: 被拒绝的选项`，窗口留给后面的步骤，被拒绝的选项对它们不可见；后面没有步骤选这个窗口时按第 2 条放弃。
    区间从这一步之后开始的探测看到的仍是引擎列出的整个窗口，被拒绝的选项照样算“列出过”，只是加了标记（第 4 节“步骤拒绝过的选项”）：
    步骤主动不发动，不等于引擎没有给发动机会。（此前给这些探测的是去掉被拒绝选项后的窗口，探测被拒绝的那张卡得到“未出现”。）
  - 被拒绝的是必发效果 → `action_mismatch`（`not_found`）。同一张卡在窗口里有两个选项而步骤没写 `seq` / `desc` → `not_unique`。
- `effect_yn` 步骤没写 `card` 时不知道指的是哪张卡，不与连锁窗口匹配（与此前相同）。
- `effect_yn` 步骤遇到“是否发动”询问本身：步骤写了 `card` / `controller` / `from` / `seq` 中的哪几个，就拿哪几个与询问里的卡比较，
  写不写卡号都一样（此前只在写了 `card` 时才比较位置：只写 `from: grave` 的步骤会回答场上那张卡的询问，R19）；一个都没写的步骤照旧回答此处出现的询问。
- `effect_yn` 步骤的 `desc`：与询问的描述号相同时，指的就是这个询问。遇到核心的发动询问（描述号是通用的 0 / 221，从不带效果编号）而 `desc` 与它不同时，
  步骤点名的是效果：`answer: true` → 回答“是”，再按随后的 CHAINING 核对，规则与点名了效果的 `chain` 步骤完全相同（R20 对得上，R21 是 `effect_mismatch`）；
  `answer: false` → 这一步不回答：被拒绝的询问是为哪个效果提出的无从得知（询问按第 2 条自动放弃，这一步没有执行，回放以 `not_found` 结束）。
  卡自己的是 / 否询问（不是发动询问）只按描述号比较，对不上就是 `not_found`。
此前 `chain` 步骤对不上发动询问，询问被自动放弃，这次发动就没有发生。

**是 / 否步骤，两种问法都能答**（2026-12-04 起）。卡自己的询问（“是否改变效果？”、效果里“那之后，可以……”的部分）和引擎自己的询问
（“战斗回卷，是否继续攻击？”）用 SELECT_EFFECTYN（`effect_yn`）还是 SELECT_YESNO（`yesno`）发给玩家，取决于卡片脚本调用哪个函数
（钉死的脚本库里 1409 个脚本用 `Duel.SelectYesNo`，273 个用 `Duel.SelectEffectYesNo`），计划无从得知。探测自 2026-12-02 起两种都看；
步骤此前只回答自己写的那一种，写成另一种就是 `action_mismatch`。现在 `effect_yn` 步骤和 `yesno` 步骤回答的是同一类询问，
写了的条件照常比较：`card` 和 `desc` 两种问法都能比较；SELECT_YESNO 不带控制者和位置，写了 `controller` / `from` / `seq` 的步骤对不上它。
核心的发动询问（`effect_yn`，描述号 0 / 221）不是这种询问：只有 `effect_yn` 步骤（和点名了卡的 `chain` 步骤）回答它，`yesno` 步骤从不回答，
所以为后面某个询问写的 `yesno` 步骤不会在半路上接受或拒绝一次发动。冻结用例 R27（`effect_yn` 步骤回答战斗回卷的 SELECT_YESNO，日志与 R08 相同）、
R28（点名了卡的 `yesno` 步骤回答一掷乾坤的 SELECT_EFFECTYN，日志与 P21 相同），固定决策序列的测试在 `tests/test_question_forms.py`；
`tests/test_one_comparison.py` 的预期表同步改成“步骤和探测一样，两种问法都看”。

**被接受的发动询问是哪个效果**：询问被回答“是”之后，核心立刻把这个效果放上连锁（`process_point_event` / `process_phase_event`
在接受后马上 `PROCESSOR_ADD_CHAIN`，中间不会有别的发动询问或别的 CHAINING），所以回答之后的第一条 CHAINING 就是这次发动，
它带着卡号和效果描述号。回放用它做两件事：核对点名了效果的 `chain` 步骤（上面的 `effect_mismatch`）；告诉看到这次询问的探测“它问的是哪个效果”（第 4 节）。

另外：引擎/Lua 报错 → `engine_error`；超过决策数、处理步数、CPU、内存或墙钟上限 → `budget_exceeded`；
对局在 setup 用完之前结束 → `action_mismatch`（`setup_not_consumed`）。

**可放弃**（ocgcore 的判定，见 `adapter.py`）：
- `chain`：选项里没有必发项（`CHAIN_FORCED`）时可放弃；有必发项时回 -1 会被核心拒绝。
- `effect_yn`：仅当描述编号为 0 或 221（核心发出的"是否发动诱发效果"）且不在发动过程（MSG_CHAINING–MSG_CHAINED）
  与效果处理过程（MSG_CHAIN_SOLVING–MSG_CHAIN_SOLVED）之内。其余 EFFECTYN（31、94、97、218–220、脚本自带描述）都不可放弃。
- 其余决策都不可放弃。

另一个引擎需要给出同样含义的 `passable`：放弃 = 不做选择也不改变局面走向的决策。

### 3.1 一步一步作答：`answers`、`ask_optional`、`pending`（2026-12-04 起）

一次写完整套步骤的计划，要事先猜中引擎会问的每一句话。反过来做更简单：回放停在哪个决策上，就把这个决策和它的选项交给调用方，
调用方选好再送回来。这是三样加法，不带这些字段的请求行为不变。

```json
{"schema": "ocg-repro-actions/v1", "setup": [...], "probes": [],
 "ask_optional": true,
 "answers": [{"decision": 8, "choice": [0]}, {"decision": 11, "choice": [1]}]}
```

- **`answers`：按决策编号作答。** `decision` 是这局回放里那个决策的编号（`decisions[].decision.index`，上一次回放给出的）；`choice` 用引擎自己的说法，
  和决策记录里的 `choice` 同一种写法：选项 `id` 的数组、`"pass"`（可放弃的窗口不发动）、或 `{"finish": true}` / `{"cancel": true}` /
  `{"order": [...]}` / `{"counts": [...]}` / `{"value": n}`。
  - 被回答的决策不再拿去和 setup 步骤匹配，回答原样发给引擎，记录为 `by: "answer"`。
  - 不做任何匹配或映射：这个决策没有给出的 `id`、张数超出 `min`–`max`、对必须回答的决策写 `"pass"`、写了这个决策用不上的形式
    → 不发送任何应答，`failure.reason = "bad_answer"`。
  - 一个步骤列的卡要分几次询问才选完（逐张选卡）时：步骤列出的卡还没给完，回答落在这段询问里 → `bad_answer`；
    步骤列出的卡已经给完、引擎还要接着选（步骤少列了卡），回答可以接上，这个步骤算执行完。
  - 回放在某个回答对应的决策出现之前就停了 → `failure.reason = "answer_not_reached"`，`failure.answers` 是没用上的编号。
  - 同一个决策写两条回答 → `invalid_input`。
  - 回放是确定的，所以**一局对局就是场景加一串回答**：把一次回放里每个决策的选择（步骤选的、放弃的窗口、自动取的区域）原样作为
    `answers` 送回去、不带任何步骤，引擎收到的应答和日志逐字节相同（`tests/test_answers_replay.py` 对全部冻结用例检查这一点）。
    只有一种例外：步骤点名了效果而引擎发动的是另一个（`effect_mismatch`）时回放在那里作废，回答不点名效果，会照常往下走。
- **`ask_optional`：有东西可发动时停下来问。** setup 步骤用完之后，遇到“可放弃、但它的玩家在这里有事可做”的窗口——核心的发动询问
  （`effect_yn`），或者列出了至少一个发动的连锁窗口——回放停在那里（`completion.kind = "choice_window"`），不再默默放弃。
  没有任何发动可选的空窗口照旧放弃。setup 还有步骤没用完时不停（后面的步骤要用的是后面的决策）。
  停下之后对这个决策写回答（`"pass"` 或选项 `id`）就能继续。`ask_optional_from: N` 让编号小于 N 的窗口照旧放弃。
- **`pending`：回放停在哪个没有回答的决策上。** 结果里的 `pending` 是 `null`（对局结束）或
  `{"required": true|false, "decision": {...全部合法选项...}}`：`required` 为假就是上面那种可放弃的窗口。必须回答的询问
  （`required_decision_pending`）、对不上步骤的决策（`not_found` 等）、不合法的回答（`bad_answer`）、处理完成后的行动选择、
  命中的探测窗口，都在这里给出同一种形式。

冻结用例 P23–P23e、R29 是同一道题用这种办法走一遍：计划写到同调召唤为止 → 停在“是否发动黑蔷薇龙的效果” → 回答发动 →
停在“是否使用寒武耙虾的效果代替破坏？” → 回答“是”或“否”，两种结果分别在 P23c、P23d。

## 4. 探测（probe）

`{after: k, player, decision_kind, target}`：观察区间是"第 k 步执行之后、第 k+1 步执行之前"，
第 k+1 步匹配的那个决策本身也在区间内（先记录、再执行）。`k` 等于 setup 长度时，区间到回放结束为止。
可选 `at`（2.2）：只看区间内该战斗时点的决策和连锁。
`target` 的写法与 setup 步骤的卡的过滤条件相同（2026-10-18 起）：`card`（必填）、`controller`、`from`、`seq`、`desc`，另可写 `cmd`；
选项按这些字段比较，核心直接放进连锁的发动（`present_auto`）按发动时所在的区域比较 `from` / `controller` / `seq`，
SELECT_YESNO 不带区域，只比较卡号（和 `desc`）。此前只接受 `card` / `cmd` / `desc`，计划写了 `from` 就是 `invalid_input`。
`target` 能写哪些键按 `decision_kind` 定（2.1 的表）：写了比较不了的键（`yesno` 探测写位置、`chain` 探测写 `cmd: summon`）是 `invalid_input`。
`cmd` 的 `activate` 与 `chain` 是同一个命令（行动窗口里叫 activate，连锁窗口里叫 chain），互相匹配。
卡自己的是 / 否询问（例如“是否改变效果？”）核心用 SELECT_EFFECTYN 还是 SELECT_YESNO 发，取决于卡片脚本调用哪个函数，计划无从得知。
所以 `effect_yn` 探测和 `yesno` 探测两种都看（2026-12-02 起）：此前写成 `yesno` 的探测看不到以 `effect_yn` 发出的同一句询问，
结果是“没有被问到”（复审：一掷乾坤的询问，冻结用例 P21）。核心的发动询问（`effect_yn`，描述号 0 / 221）不是这种询问，`yesno` 探测不看；
`yesno` 探测仍只能写 `card` / `desc`。setup 步骤自 2026-12-04 起同样两种问法都能答（第 3 节“是 / 否步骤，两种问法都能答”）。

**观察到连锁结束的探测**（`until: "chain_end"`，只用于 `effect_yn` / `yesno` 探测）：区间从第 `after` 步之后开始，跨过后面的 setup 步骤，
一直开到观察到连锁活动之后的那次 CHAIN_END；结果带 `interval: {end: "chain_end", completed, log_index?}`。阶段时点在没有任何可发动效果、
没有任何询问时核心不发决策，所以只有“连锁确实处理完了”才能证明“没有问过”（`absent`）：setup 用完、对局结束都不行；写了 `at` 时还要求区间内到过那个时点。
目标一被某个询问列出，结果就是 `present`，不需要等连锁结束（2026-12-04 起）：区间有没有走完只影响“没有问过”这句话。此前 `present` 而区间没走完
也算未完成（`probe_interval_incomplete`），加上这种探测不能作为回放终点（第 3 节第 4 条），计划要想复现成功就得先知道询问会不会出现。
同一次回放里另一个 `until` 探测还没等到它的询问、连锁也没结束时，仍是 `probe_interval_incomplete`。
冻结用例：P22（代替破坏的询问出现，回放停在询问上，三种写法的探测都是 `present`）、P22c（同一份计划，局面里没有可代替的卡：连锁处理完，`absent`）、
P22b（加一步回答“是”：连锁处理完，区间完整，卡的去向可查）、P22a（探测点名了卡的另一句字符串：不是目标，回放停在没有探测对上的必需询问上，仍是未完成）。

判定（按顺序）：

| 结果 | 条件 |
|---|---|
| `present` | 区间内该玩家某个 `decision_kind` 决策列出了目标；`decision_kind=chain` 时，可放弃的 `effect_yn`（发动询问）也算（目标写了 `controller` / `from` / `seq` 时要与询问里的卡一致，2026-11-29 起；此前只比较卡号）；`decision_kind` 是 `effect_yn` 或 `yesno` 时，卡在效果处理中问的是 / 否两种形式（SELECT_EFFECTYN、SELECT_YESNO）都看（2026-12-02 起，见下） |
| `present_auto` | 没有被列出，且区间内有该玩家以目标卡为发动者的连锁（chaining 事件），这次发动**不是任何已回答的决策选的**：带 `automatic: true`。没有 `automatic` 时表示回放分不清是谁引起的（见下） |
| `present_chosen` | 没有被列出，且区间内目标的那次连锁发动是**区间开始之前的操作步骤自己选的**：带 `chosen: {step, decision, kind}`，那个选项是必发效果时另带 `forced: true`（2026-11-30 起；此前记成 `present_auto`） |

**一次连锁发动是谁引起的**（2026-11-30 起）。核心把效果放上连锁（CHAINING）只有两种来路：
某个决策的回答选了它（行动窗口的“发动”、连锁窗口的一个选项、对发动询问回答“是”），或者核心没有问任何人。
回放记下每个选了发动的回答，随后的第一条 CHAINING 就是它（核心在发出 CHAINING 之前只会处理发动本身的代价、
以及从手卡发动的魔法陷阱卡放到哪个区域：`field::add_chain` 第 0 步），并再核对卡号、控制者和选项带的描述号
（不核对位置：手卡发动的魔法陷阱卡，核心报告的是它放上场之后的位置）。下一个行动 / 连锁窗口出现时，这个记录作废。
- 选了它的是操作步骤 → 这条 CHAINING 记为 `chosen`。探测区间内没有列出目标时，结果是 `present_chosen`：
  “这次发动是第几步选的”，不是引擎自动发动（复审反例：步骤对「终末之骑士」的询问回答了“是”，区间从这一步之后开始，P14）。
  选的是连锁窗口里标着必发的选项时带 `forced`：效果是必须发动的，步骤选的只是处理顺序（P19）。
- 没有任何回答选过它 → `automatic`：核心直接把它放上连锁。唯一的必发诱发效果（P03）、多个必发效果里排到最后剩下的那个（P19）
  都是这样。发生在另一个连锁块处理过程中（CHAIN_SOLVING 与 CHAIN_SOLVED 之间）时另带 `during_resolution: true`：
  那是正在处理的效果让它发动的（脚本接口 `Duel.Activate`；当前脚本库里没有卡用它，只有照事件顺序写的测试）。
- 有回答选了发动、而这条 CHAINING 与所选的对不上 → 不标 `automatic` 也不标 `chosen`（核心不会这样做；回放不猜）。
同一区间内几种都有时，结果取“没人选的”，其次“分不清的”，最后才是“步骤选的”。
`present_auto` / `present_chosen` 的结果都带 `auto_desc`：那次连锁发动的效果描述号（0 表示脚本没设描述；此时目标若点名了效果，结果另标 `card_level_only`）。

**同一张卡在别处的出现**（`same_card`，2026-11-30 起）。`absent` / `not_reached` / “只到卡”说的都是**所写的那个目标**：
那个命令、那个效果、那个位置、那类决策、那个玩家、那个时点。区间内引擎以别的方式给出过同一张卡时，逐条记在 `same_card` 里
（至多 8 条，同样内容只记第一次；多出的条数记 `same_card_more`），读结果的人不得把“不是这个”说成“与这张卡无关”：
- 决策里的选项：`{decision, kind, player, at?, options: [{cmd, controller, from, seq, desc?, desc_text?, forced?}]}`——
  同一窗口里这张卡的其他命令或其他效果、别类决策（连锁探测时主要阶段行动里的“发动”）、对方的决策、别的战斗时点。
- 是 / 否询问：`{decision, kind, player, desc, desc_text, card?, activation_offer?, offered?}`——关于这张卡的另一个询问；
  发动询问查明是别的效果时（见下，复审反例「梅洛人鱼」，P17 / P17a）带着 `offered`。
- 连锁发动：`{event: "chaining", player, desc, desc_text, from, seq, origin?, chosen?}`——这张卡进了连锁但不算目标
  （别的效果、别的位置、对方的；或者探测问的不是连锁）。

目标写了 `desc` 时，只有发动才能与它对上：同一张卡的召唤、盖放、改变表示形式、攻击选项不算（2026-11-29 起；此前任何不带描述号的选项都算“只能确认到卡”）；
目标自己写了没有效果编号的 `cmd`（`summon`、`sset` 等）又写 `desc` 是 `invalid_input`（2.3；2026-11-30 之前 `desc` 被丢掉）。
EFFECTYN 只带发动者卡号、位置和通用描述号（0 或 221），按发动者的卡号和位置匹配；连锁窗口里描述号为 0 的选项、
描述号为 0 的 CHAINING 也只按卡号匹配。目标点名了效果而只能这样匹配时，结果标 `card_level_only`，输出注明“只能确认到卡”
（目标没有点名效果时没有什么待确认，不标：2026-11-30 之前发动询问一律标）。
`card_level_only` 说的是整个探测：列出目标的窗口**全部**只能确认到卡时才标；有一个窗口确认到了效果就不标。
标了它的探测不能回答“这个效果能不能发动”，只能说“引擎给过这张卡的一次发动机会”；上层不得把它当成点名效果的结果。

**发动询问问的是哪个效果**（2026-11-29 起）：发动询问（窗口记 `activation_offer: true`）只带卡号和位置。它问的是哪个效果，按下面两条途径查明，
查明后看到这次询问的探测窗口都记 `offered: {card, desc, desc_text, source}`：
- `source: "answer"`：本次回放里有步骤接受了它，取回答后的第一条 CHAINING（第 3 节）。
- `source: "lookahead"`：没有步骤接受它（探测只是看它出没出现，P02d）。回放结束后**另开一局**：同一个局面、照原样重放到这次询问为止的全部应答，
  然后回答“是”，读核心随即发出的 CHAINING。这一局只用来查这一个编号，查完就丢弃；返回的 `log`、`state`、`responses`、`decisions`、状态都仍是原来那一局的
  （`tests/test_announce.py` 逐项比较了有无探测两次运行的这些字段）。每个请求最多查 3 个询问，每次的处理步数不超过原回放的步数 + 2000；原回放是 `engine_error` / `budget_exceeded` 时不查。
  几次补查共用 2 秒（`OFFER_LOOKAHEAD_SECONDS`）：时间用完之后不再开新的一局、不再开始读下一个决策，
  正在进行的那次读取在下一次调用核心之前停下（适配层 `OcgcoreSession.deadline`）；所以总耗时至多超出“一次调用核心”的时间，
  不是“一整局”（2026-11-30 之前只在两局之间看时间，复审把补查放慢后一局用了 2.89 秒）。因超时没查到的记 `lookahead.stopped: "time_limit"`。
  查了哪些记在结果的 `lookahead: {offers: [决策序号], settled: [查到的], stopped?}`，耗时记在 `timings.lookahead_ms`。
  区间内列出目标卡的发动询问都查（不论目标有没有点名效果），查到的效果写进窗口的 `offered`。
查明之后按 2.3 的同一条规则核对目标点名的效果（`_effect_fits`，与步骤被核对的规则相同）：相同 → 去掉 `card_level_only`；
不同 → 这次询问不是为目标提出的，窗口改成不含目标（P11、P13、P15、P15z：整个探测因此是 `absent`），这次询问另记进 `same_card`；
发动的描述号为 0（脚本没设描述）而目标点名的不是 0、或查不到（超时、超出上限、另一局出错）时，仍只能确认到卡。
窗口被改成不含目标之后，区间内若有目标效果自己进连锁的 CHAINING，结果按上面“是谁引起的”定（`present_auto` / `present_chosen`）。

**步骤拒绝过的选项**（2026-11-29 起）：setup 步骤对窗口里某一张卡选了不发动（第 3 节）之后，区间从那一步之后开始的探测看到同一个窗口时，
窗口记 `declined: [被拒绝的选项 id]`；目标只以被拒绝的选项出现时这个窗口另记 `target_declined: true`，它照样算列出了目标。
探测结果里：列出目标的窗口全部是 `target_declined` → `declined_only: true`（引擎给了发动机会，是步骤主动放弃的，P10）；
区间开始之前已有步骤拒绝过目标 → `declined: {step: 最近那一步的序号（从 0 起）}`，无论结果是什么都带着：
此时的 `absent` / `not_reached` 说的是“放弃之后没有再列出”，不是“从来没有发动机会”。
目标点名了效果、而被拒绝的那次询问或选项不说明是哪个效果（核心的“是否发动”询问、描述号为 0 的选项）时，
另带 `card_level_only: true`：只知道步骤拒绝过这张卡的一次发动，不知道是不是目标效果。
以“否”回答发动询问、以放弃整个窗口的方式拒绝唯一的那张卡，也都算拒绝。比较范围与目标相同：目标写了位置就要求位置相同，
目标点名了效果而被拒绝的选项带着别的描述号时不算。
| `absent` | 区间内至少有一个该玩家的 `decision_kind` 决策，目标从未出现 |
| `not_reached` | 区间内没有这类决策也没有目标卡的连锁 → 本次回放记 `action_mismatch`（`probe_not_reached`） |

每个探测都输出逐窗口记录（决策序号、类型、阶段、战斗时点 `timing`、最近的提示文本、hint_timing、全部选项、是否含目标）。
每个决策和逐窗口记录都带连锁状态（适配层按 MSG_CHAINING / MSG_CHAIN_SOLVING / MSG_CHAIN_END 记录，2026-10-18 起）：
`chain_links` 是询问时连锁上尚未处理的连锁块数；`in_activation` / `in_resolution` 表示询问发生在某个连锁块的发动或处理过程中；
`after_chain_end` 表示连锁为空、不在发动或处理过程中，且同一回合、阶段、战斗时点里刚有连锁处理完毕、之后还没有行动选择（idle / battle）；
效果自己进行伤害计算时，连锁按被暂时搁置的那个时点算（攻击诱导铠甲：伤害步骤结束后重新开放的攻击宣言时窗口算“连锁处理完毕后”）。
中文回放据此在窗口行写“连锁 n 处理前”“连锁 n 发动中”“连锁 n 处理中”“连锁处理完毕后”，其余不写。

`decision_kind` 为 `effect_yn` / `yesno` 时，这两种询问的选项只有“是 / 否”，按询问的卡匹配：EFFECTYN 带着它询问的卡；
SELECT_YESNO 只有描述号，描述号是卡自己的字符串（卡号 × 16 + 序号）时取其卡号。目标写的 `desc` 与询问的描述号相同时，
问的就是这次询问本身（写 221 就是问“有没有 221 号发动询问”，P16）；不同时，在发动询问（0 / 221）上它指效果，
只能确认到卡（`card_level_only`），查明后按 2.3 核对（P17）；在其他询问上是另一个询问，不含目标。
`effect_yn` 探测只看“是 / 否”询问：同一次发动被核心放进连锁窗口时不算（那个选项记进 `same_card`）。这两种询问不一定是“发动”：代替破坏的询问（描述号 96）、
卡在处理时用自己的字符串问对方的是 / 否都会匹配，所以中文回放引用核心的原问题（`[%ls]` 换成卡名），只有通用询问写“是否发动…的效果”。
2026-10-18 之前这两种探测拿卡号去“是 / 否”选项里找，永远不会“出现”。
"出现"只说明区间内某个窗口有它；是不是题目问的那个时点，由读者看逐窗口记录判断，代码不做这个判断。

ocgcore 的已验证行为（`tests/frozen/probe/`）：
- 一般响应窗口即使没有可发动效果也会发 0 选项的连锁决策（P01、P06）。
- 回合玩家宣言进入下一阶段时，对方先有一个响应窗口（P06）。
- 阶段时点在没有任何可发动效果时不发决策（P04 → `not_reached`），所以 `not_reached` 不能当作"不能发动"的证据。
- 唯一的任意诱发且当前无连锁时，以 EFFECTYN 询问（P02）；唯一的必发诱发直接进连锁（P03，`automatic`）。
- 两个必发诱发同时触发时，必须由 setup 指定处理顺序（P05a/P05b）；选了第一个之后剩下的那个由核心直接放上连锁（P19）。
- 从手卡发动魔法卡：先询问放在哪个区域，然后才发出 CHAINING，报告的位置是放上场之后的位置（P19 的第一个探测）。
- 伤害步骤里决策的 `phase` 不变，`timing` 依次为 40–44；欧尼斯特在 40、41 两个窗口都可发动，带 `at` 的步骤跳过 40、在 41 发动，
  处理后对方在 41 仍可发动（P08）。
- 攻击宣言后的第一个窗口前没有 HINT_EVENT；神圣防护罩只在这个窗口出现，`at: attack_declaration` 的探测与步骤都命中它（P09）。

## 5. 适配器接口

```python
session = EngineSession(scenario)        # build：校验 + 建局；失败抛 ScenarioError(kind, problems)
d = session.legal_actions()              # 推进到下一个决策并返回；对局结束返回 None
session.apply(d, choice)                 # choice: "pass" | [option ids] | {"cancel"|"finish"|"value"|"counts"|"order": ...}
session.log()                            # 引擎无关的事件列表
session.state()                          # 局面快照
session.version()                        # {core, scripts, database, lua, sha256{...}}
```

决策对象：

```json
{"index": 7, "kind": "chain", "player": 1, "passable": true, "phase": "main1", "timing": null, "turn": 1, "turn_player": 0,
 "hint": {"id": 203, "text": "..."}, "in_activation": false, "in_resolution": false,
 "options": [{"id": 0, "cmd": "chain", "card": 14558127, "name": "灰流丽", "controller": 1, "from": "hand",
              "seq": 0, "desc": 0, "desc_text": null, "forced": false}]}
```

`effect_yn` 另有 `card`、`desc`、`activation_offer`；选卡类另有 `min`、`max`、`cancelable`（`select_unselect` 还有 `finishable`）。
`select_place` 是核心自己的放置询问时另有 `card`（被放置的卡：核心在询问前发出的选择提示里的卡号，2026-11-29 起）。
`decisions` 里每条记录的 `by`：`setup`（某个步骤作答，带 `step`）、`pass`（放弃）、`auto`（计划没写的放置区域，取第一个可用的）、`end`（回放停在这里，没有作答）。
`by: "setup"` 的 `choice` 一般是发给引擎的应答；`choice: "decline"` 例外（2026-11-29 起）：这一步只是不发动窗口里的某一张卡，没有应答引擎，
同一个决策随后还有一条真正作答的记录（所以同一个 `decision.index` 可以出现两条以上记录）。
探测的窗口记录里与此对应的字段是 `declined` / `target_declined` / `offered`（第 4 节）。
所有玩家编号都是题目标签，不是引擎内部编号。

事件（`log()`）：`turn`、`phase`、`draw`、`chaining`（card, player, link, desc, activated_from）、`chained`、
`chain_solving`、`chain_solved`、`chain_negated`、`chain_disabled`、`chain_end`、`move`（from/to 含玩家、区域、序号、表示形式；reason 列表）、
`summoning`/`spsummoning`/`flipsummoning`、`set`、`pos_change`、`damage`、`recover`、`pay_lp`、`lp_set`、`attack`、
`battle`、`attack_disabled`、`missed_timing`（时点错过）、`become_target`、`equip`、`add_counter`/`remove_counter`、
`toss_coin`/`toss_dice`、`confirm`、`win` 等。

## 6. 结果（`ocgrepro.api.reproduce`）

```json
{"status": "replayed | not_reproduced | invalid_input",
 "reason_code": null | "identity" | "unrepresentable" | "engine_error" | "action_mismatch" | "budget_exceeded" | "invalid_input",
 "failure": {...}, "pending": null | {"required": true, "decision": {...}}, "probes": [...], "decisions": [...], "log": [...], "state": {...},
 "responses": [["i", 65541], ["b", "0102"], ...], "puzzle_lua": "...", "versions": {...},
 "scenario_sha256": "...", "log_sha256": "...", "timings": {...}}
```

`state` 是回放停下时的局面（`decisions` 最后一条 `by: "end"` 是停下时那个没有步骤可用的决策）：各区的卡、怪兽区的攻守；
怪兽区和魔法陷阱区的卡另带 `disabled`（2026-10-20 起，取自核心的 STATUS_DISABLED：此刻效果被无效）。问处理结果的题靠它回答，
例如虹之衣：战斗卷回时选择不继续攻击，回放停在战斗阶段的行动选择，被攻击的怪兽 `disabled` 仍为 true。

`lookahead`（2026-11-29 起，可缺省）：为查明没有被接受的发动询问问的是哪个效果而另开的对局（第 4 节）；它不改变上面任何一个字段，只改 `probes`。
`stopped: "time_limit"`（2026-11-30 起）表示补查的时间用完时还有询问没查到。

2026-10-30 起，七个区域的每张卡都返回完整查询状态，包括当前种类、属性、种族、等级/阶级/连接、原本攻守、刻度、
指示物、素材、装备对象、持续对象和持有者。字段、查询位、`null` / `[]` 语义及兼容性例外见 [FULL_CARD_STATE.md](FULL_CARD_STATE.md)。

`replayed` 只表示"setup 全部执行、探测都有结论"，不表示引擎结论正确。题目级别的状态（已复现/部分复现/未复现/不适用）、
假设清单和标记由上层（阶段 2 的计划与汇总）给出。

可重放：`replay_responses(scenario, responses)` 只凭应答序列重放，冻结测试要求日志逐字节一致。
