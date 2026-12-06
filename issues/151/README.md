# 官方问答 151

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=151&request_locale=ja)

涉及的卡为 蛮勇鳞粉(52497105)。

## 局面和处理

官方 151：对正在宣言直接攻击的自己怪兽，在那次攻击的战斗步骤和伤害步骤都不能以它为对象发动「蛮勇鳞粉」。同一个战斗阶段里，已经完成直接攻击之后的怪兽可以作为对象。

## 修前表现

修前：直接攻击宣言时（战斗步骤）发动「蛮勇鳞粉」，可以选正在直接攻击的那只怪兽；伤害步骤里已经不能选。

## 改动

脚本 c52497105.lua 第 16 行的对象条件只在伤害步骤排除『正在直接攻击的怪兽』，攻击宣言后的战斗步骤没有排除。改成战斗步骤、伤害步骤、伤害计算时都排除。

改动文件包括 `c52497105.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa151_before.yrp) | [Lua](qa151_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa151_after.yrp) | [Lua](qa151_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这个局面下，修前可以选择「青眼白龙」，修后不能。选择窗口另有实操录像。

[修前录像](before.mp4) · [修后录像](after.mp4)

也可查看实际操作的[修前录像](interactive_before.mp4)和[修后录像](interactive_after.mp4)。

下面的动图来自两段实际操作录像。

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。录像对应的场景和文件信息见 [replay.json](replay.json)。
