# 官方问答 23032

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23032&request_locale=ja)

涉及的卡为 奇迹之穿孔(44297127)、化石融合(59419719)。

## 局面和处理

官方 23032：自己墓地没有「化石融合」、卡组只有 1 张 4 星以下岩石族怪兽时，可以发动「奇迹之穿孔」。墓地有「化石融合」时，卡组里需要有送去墓地的那只怪兽和抽的那张卡，合计 2 张，所以卡组只有 1 张时不能发动。

## 修前表现

修前：墓地有「化石融合」、卡组只有 1 张卡时，「奇迹之穿孔」仍然可以发动。

## 改动

脚本 c44297127.lua 第 20 行在墓地有「化石融合」时只查『能抽 1 张』（卡组有 1 张就算能抽），没有算上要先送去墓地的那 1 张。加上卡组至少 2 张的要求。

改动文件包括 `c44297127.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa23032_before.yrp) | [Lua](qa23032_before.lua) | [JSON](cases/auto-b2.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa23032_after.yrp) | [Lua](qa23032_after.lua) | [JSON](cases/auto-b2.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开「奇迹之穿孔」的指令菜单。修前有「发动」，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请打开配套残局，按场景操作，对照「奇迹之穿孔」的发动选项。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
