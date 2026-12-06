# 官方问答 18550

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=18550&request_locale=ja)

涉及的卡为 娱乐伙伴 飞毯鼯鼠(20281581)、伤害瘦身(95448692)。

## 局面和处理

官方 18550：自己的灵摆区域有「娱乐伙伴 飞毯鼯鼠」（②：这张卡在灵摆区域存在期间，自己受到的战斗伤害变成一半），并且这个回合自己发动了「伤害瘦身」（这个回合自己受到的全部伤害变成一半）。这时对方用攻击力 2500 的「娱乐伙伴 手艺魔术家」直接攻击：两个效果都适用，自己受到的战斗伤害也只变成一半，是 1250。

## 修前表现

修前：两个效果各减半一次，受到 625。

## 改动

飞毯鼯鼠②是『战斗伤害减半』（EFFECT_CHANGE_BATTLE_DAMAGE，值 HALF_DAMAGE），在内核伤害计算（processor.cpp calculate_battle_damage）里减半；伤害瘦身是『受到的伤害减半』（EFFECT_CHANGE_DAMAGE，脚本自己算 math.floor(dam/2)），在伤害处理（operations.cpp damage）时再减一次，内核不知道它是减半。改成：伤害计算把某个玩家的战斗伤害减半时记下（field.h 新加 battle_damage_halved；processor.cpp 两处计算各加 1 行，被固定数值覆盖、或和加倍抵消时不记）；伤害处理时 EFFECT_CHANGE_DAMAGE 的值可以返回 HALF_DAMAGE 表示『减半』，内核只在这次伤害还没被减半过时才减半（同一次伤害有几个 HALF_DAMAGE 也只减一次）。这份记录只给伤害计算算出的那次战斗伤害用，用过就清；脚本用 Duel.ChangeBattleDamage 改了战斗伤害时也清掉（libduel.cpp）。伤害瘦身的脚本 c95448692.lua 改成返回 HALF_DAMAGE。

改动文件包括 `c95448692.lua`、`field.h`、`libduel.cpp`、`operations.cpp`、`processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa18550_before.yrp) | [Lua](qa18550_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa18550_after.yrp) | [Lua](qa18550_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这段处理里，1250 点伤害修前出现 0 次，修后出现 1 次。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 5 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
