# 官方问答 7615

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=7615&request_locale=ja)

涉及的卡为 虚无空间(5851097)、怪兽角子机(9576193)。

## 局面和处理

官方 7615：「虚无空间」适用中、不能特殊召唤怪兽的状态下，以及怪兽区域没有空位、不能特殊召唤怪兽的状态下，「怪兽角子机」本身都不能发动。

## 修前表现

修前：「虚无空间」适用中，或自己的主要怪兽区域已满时，引擎仍然可以发动「怪兽角子机」（除外墓地怪兽并抽卡）。

## 改动

「怪兽角子机」脚本 c9576193.lua 第 22–24 行（修后行号）：发动时只检查了能不能抽卡和有没有可选的对象，没有检查能不能特殊召唤。加上『玩家可以特殊召唤』和『自己的怪兽区域有空位』两项检查。

改动文件包括 `c9576193.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa7615_before.yrp) | [Lua](qa7615_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa7615_after.yrp) | [Lua](qa7615_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这个局面下，修前可以发动「怪兽角子机」，修后不能。选择窗口另有实操录像。

[修前录像](before.mp4) · [修后录像](after.mp4)

也可查看实际操作的[修前录像](interactive_before.mp4)和[修后录像](interactive_after.mp4)。

下面的动图来自两段实际操作录像。

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。两版终局相同。请打开配套残局，按场景操作，对照「怪兽角子机」的发动选项。录像对应的场景和文件信息见 [replay.json](replay.json)。
