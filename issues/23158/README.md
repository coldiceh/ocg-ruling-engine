# 官方问答 23158

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23158&request_locale=ja)

涉及的卡为 交错之魂(5253985)、命运之抽卡(856784)。

## 局面和处理

官方 23158：「交错之魂」的『这张卡发动后，直到下个回合结束时自己只能把幻神兽族怪兽以外的魔法·陷阱·怪兽的效果 1 回合发动 1 次』适用后，自己发动的幻神兽族怪兽以外的效果的发动被无效的场合，也不能再发动第二次。「命运之抽卡」的『这张卡发动后，直到回合结束时自己只能发动 1 次魔法·陷阱·怪兽的效果』同样如此。

## 修前表现

修前：限制适用后，自己发动的「强欲之壶」被「神之宣告」无效了发动，之后还能再发动别的卡的效果（两张卡都是这样）。

## 改动

脚本 c5253985.lua 第 78、106–109 行和 c856784.lua 第 58、79–82 行用引擎的『连锁次数统计』来数已经发动了几次，这个统计在发动被无效时不计数。改成在每次发动的那一刻自己记一次，发动之后被无效也算已经发动过。

改动文件包括 `c5253985.lua`、`c856784.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa23158_before.yrp) | [Lua](qa23158_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa23158_after.yrp) | [Lua](qa23158_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开「强欲之瓶」的指令菜单。修前有「发动」，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请打开配套残局，按场景操作，对照「强欲之瓶」的发动选项。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
