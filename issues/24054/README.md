# 官方问答 24054

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24054&request_locale=ja)

涉及的卡为 灵摆进化(55795155)、灵摆返场(6992184)、神之宣告(41420027)、灵摆洞(68477598)、天杯龙 中龙(91810826)、古圣戴 始龙(4810828)。

## 局面和处理

官方 24054：效果处理时进行同调·超量·灵摆·连接召唤的效果，这个效果作为连锁 1 发动时，召唤时可以发动「古圣戴 始龙」②、「神之宣告」、「灵摆洞」这类无效召唤的效果；作为连锁 2 以后发动时，召唤是在连锁中间进行的，不能发动这些效果。官方举的『进行灵摆召唤的效果』是「灵摆进化」②和「灵摆返场」。（同一处官方说明还写着：这种召唤在连锁块处理完以后马上进行，不算『由发动的效果特殊召唤』，见官方 23173。）

## 修前表现

修前：「灵摆进化」②、「灵摆返场」在效果处理中直接把怪兽特殊召唤出来（脚本里是 Duel.SpecialSummon），不走灵摆召唤的手续。所以就算它们是连锁 1，召唤时对手也拿不到发动「神之宣告」「灵摆洞」的机会；玩家自己从空闲时点进行的灵摆召唤则可以被它们无效。

## 改动

两张卡的脚本 c55795155.lua（②，第 90 行起）和 c6992184.lua（第 22、78 行附近）原来都在处理中自己选怪兽并特殊召唤。改成让玩家用灵摆召唤的手续进行召唤：Duel.SpecialSummonRule(玩家, 左边灵摆区域的卡, SUMMON_TYPE_PENDULUM)。引擎对同调、连接这类『效果进行的召唤』本来就有一套现成做法：效果处理中只是登记，等这个连锁块处理完马上进行；连锁 1 的话在整条连锁结束后进行，连锁 2 以后的话在下一个连锁块处理之前进行。现在灵摆召唤也走这套做法。
内核改了三处：① operations.cpp 的 special_summon_rule 第 0 步和 card.cpp/card.h 的 filter_spsummon_procedure_g：用 SUMMON_TYPE_PENDULUM 调用 Duel.SpecialSummonRule 时，灵摆召唤手续的条件（procedure.lua 的 Auxiliary.PendCondition）多收到一个参数『这是效果让玩家进行的灵摆召唤』；手续的处理（Auxiliary.PendOperation）按 Duel.IsSummonCancelable() 为假认出这种情况，这和同调·超量·连接召唤手续判断『由效果进行』的办法一样。② special_summon_rule 第 25 步，也就是灵摆召唤『召唤时可以发动无效召唤的效果』那一步，加了和单卡召唤手续第 7 步一样的条件：连锁还没处理完的时候不给这个机会，即连锁 2 以后的效果进行的召唤。玩家自己从空闲时点灵摆召唤时连锁一定是空的，这一步不受影响。③ libgroup.cpp 的 Group.SelectUnselect：在效果进行的灵摆召唤手续里，选卡不能取消，和其他由效果进行的召唤手续一样。
procedure.lua 改了三个函数：Auxiliary.PConditionFilter、Auxiliary.PendCondition、Auxiliary.PendOperation 多了一个可选参数，只在『效果让玩家进行的灵摆召唤』时生效。这种召唤不是玩家这回合正常的那次灵摆召唤，不需要也不消耗它，也不用 EFFECT_EXTRA_PENDULUM_SUMMON 给的额外次数，不会弹出『用哪一次灵摆召唤』的选择。这和原来「灵摆进化」脚本的做法一样。另外，选怪兽时不能中途取消（见上面 ③）。新加效果代码 EFFECT_PENDULUM_BY_EFFECT_LIMIT（960，constant.lua）：发动效果的卡可以用它限定这次灵摆召唤能出哪些怪兽，这次召唤选完怪兽后它就重置。「灵摆返场」用它只召唤灵摆怪兽，这和原来脚本只从手卡·额外卡组的灵摆怪兽里选是一样的。
这处改动还会影响哪些卡，依据是什么：只影响「灵摆进化」②和「灵摆返场」这两张调用了新写法的卡；别的卡都不走这条路（改动前没有任何卡用 SUMMON_TYPE_PENDULUM 调用 Duel.SpecialSummonRule），玩家自己的灵摆召唤的询问和结果都不变。和这两张卡有关的变化：(1) 连锁 1 时，对手可以用「神之宣告」「灵摆洞」等无效这次灵摆召唤（官方 24054）。(2) 召唤出的怪兽不算『由发动的效果特殊召唤』，「异热同心武器-天风精灵翼」③这类『对方发动的效果让怪兽特殊召唤的场合』不能发动（官方 23173，那道题另行验收）。(3) 「轨迹之魔术师」等监听『灵摆召唤成功』（EVENT_SPSUMMON_SUCCESS_G_P）的卡，现在在召唤成功以后才收到这件事；原来脚本是在召唤之前就发出，召唤被无效也算。官方 23526 说的是『那次 P 召唤成功的话』才解除限制。(4) 「灵摆返场」的灵摆召唤不再占用玩家这回合正常的那次灵摆召唤。它只能在对方回合发动，玩家在对方回合本来就不能自己灵摆召唤，所以没有可见的差别。

改动文件包括 `c55795155.lua`、`c6992184.lua`、`constant.lua`、`procedure.lua`、`card.cpp`、`card.h`、`libgroup.cpp`、`operations.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa24054_before.yrp) | [Lua](qa24054_before.lua) | [JSON](cases/evolution-cl1-solemn-offered.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa24054_after.yrp) | [Lua](qa24054_after.lua) | [JSON](cases/evolution-cl1-solemn-offered.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这个局面下，修前不能连锁发动「神之宣告」，修后可以。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 121 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
