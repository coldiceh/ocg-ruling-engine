# 官方问答 21261

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21261&request_locale=ja)

涉及的卡为 卫生兵 肌肉大汉(4848423)、娱乐伙伴 飞毯鼯鼠(20281581)。

## 局面和处理

官方 21261：对方的灵摆区域有「娱乐伙伴 飞毯鼯鼠」，它的灵摆效果②（自己受到的战斗伤害变成一半）适用中。自己攻击力 2200 的「卫生兵 肌肉大汉」直接攻击对方：因为肌肉大汉的①，这次战斗伤害改为让对方回复基本分，对方没有受到战斗伤害，所以飞毯鼯鼠的灵摆效果不适用，对方回复 2200。

## 修前表现

修前：引擎先按飞毯鼯鼠把战斗伤害减半成 1100，再按肌肉大汉的效果改为回复，对方只回复 1100。

## 改动

内核 processor.cpp 的战斗伤害计算（calculate_battle_damage）先套用以玩家为对象的『受到的战斗伤害』变化（EFFECT_CHANGE_BATTLE_DAMAGE：减半、加倍、变成某个数值），之后真正给伤害时（operations.cpp 的 field::damage）才检查『改为回复』（EFFECT_REVERSE_DAMAGE）。改法：计算战斗伤害时，先按 field::damage 里同样的条件检查这个玩家的战斗伤害会不会被『改为回复』的效果变成回复（processor.cpp 函数开头新加的检查，以及两处套用变化的循环前后）；会的话，以这个玩家为对象的战斗伤害变化不再适用（这些效果说的是『受到的战斗伤害』，变成回复就没有受到战斗伤害）。怪兽自身的『给与的战斗伤害』变化（不以玩家为对象的）照旧适用。这是一般规则，不针对任何卡号。

改动文件包括 `processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa21261_before.yrp) | [Lua](qa21261_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa21261_after.yrp) | [Lua](qa21261_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

对方的基本分修前为 9100，修后为 10200。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 5 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
