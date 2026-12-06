# 官方问答 8755

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=8755&request_locale=ja)

涉及的卡为 光波镜骑士(58383100)、银河眼光波龙(18963306)、光子粉碎者(1362589)。

## 局面和处理

官方 8755：用「银河眼光波龙」的效果得到控制权的怪兽，在场上适用的卡名当作「银河眼光波龙」。题目里，原本持有者是自己的「光子粉碎者」被这样夺回，之后被战斗破坏送去自己墓地；这时墓地里的「光子粉碎者」的卡名已经不是「银河眼光波龙」了，所以不能发动手卡「光波镜骑士」①（自己的「光波」怪兽 1 只被战斗破坏送去自己墓地时才能发动）。

## 修前表现

修前：上面的情形里，引擎允许发动「光波镜骑士」①，把墓地的「光子粉碎者」特殊召唤。

## 改动

「光波镜骑士」脚本 c58383100.lua 第 37 行：判断『破坏的是「光波」怪兽』时只看它在场上时的状态（IsPreviousSetCard），那时它被当作「银河眼光波龙」。改成同时要求送去墓地的这张卡本身也是「光波」怪兽（再加 IsSetCard）。真正的「光波」怪兽被战斗破坏时照常可以发动。

改动文件包括 `c58383100.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa8755_before.yrp) | [Lua](qa8755_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa8755_after.yrp) | [Lua](qa8755_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「光波镜骑士」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
