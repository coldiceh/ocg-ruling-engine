# 官方问答 18939

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=18939&request_locale=ja)

涉及的卡为 魔术师之袍(71696014)、雷破(4178474)。

## 局面和处理

官方 18939：把手卡的「魔术师之袍」丢弃、在对方回合发动「雷破」的场合，「魔术师之袍」是在宣言发动「雷破」时作为代价丢弃的，不符合『这张卡在墓地存在的状态，对方回合自己把魔法·陷阱卡的效果发动的场合』，所以作为「雷破」的代价丢弃的「魔术师之袍」的②效果（从墓地特殊召唤这张卡）不能发动。

## 修前表现

修前：作为「雷破」的代价丢弃的「魔术师之袍」，在「雷破」发动后仍然可以发动②效果，从墓地特殊召唤。

## 改动

「魔术师之袍」脚本 c71696014.lua 第 58–62 行（修后行号）：②效果的条件只检查了对方回合、自己发动了魔法·陷阱卡的效果，没有区分这张卡是不是正好作为那次发动的代价送去墓地的。加上条件：作为那次发动的代价送去墓地的这张卡不能发动。

改动文件包括 `c71696014.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa18939_before.yrp) | [Lua](qa18939_before.lua) | [JSON](cases/auto-b1-direct.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa18939_after.yrp) | [Lua](qa18939_after.lua) | [JSON](cases/auto-b1-direct.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

修前的询问框点名「魔术师之袍」，询问是否发动它的效果。修后在对应时点没有这次点名询问。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
