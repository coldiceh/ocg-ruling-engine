# 官方问答 207

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=207&request_locale=ja)

涉及的卡为 强制脱出装置(94192409)、大骚动(9074847)、哥布林突击部队(78658564)、强制转移(31036355)。

## 局面和处理

官方 207：「大骚动」只有在原本持有者是自己的怪兽因对方的卡的效果从自己场上回到自己手卡的场合才能发动。原本持有者是自己的「哥布林突击部队」因「强制转移」的效果转移到对方场上后，被自己或对方发动的「强制脱出装置」的效果回到自己手卡的场合，不能发动「大骚动」。

## 修前表现

修前：自己的「哥布林突击部队」被「强制转移」交给对方后，由对方发动「强制脱出装置」让它从对方场上回到自己手卡时，仍然可以发动「大骚动」。

## 改动

「大骚动」脚本 c9074847.lua 第 14 行：只检查了那只怪兽现在在自己手卡、之前在怪兽区域，没有检查它之前是不是在自己场上。加上『离场前的控制者是自己』的条件。

改动文件包括 `c9074847.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa207_before.yrp) | [Lua](qa207_before.lua) | [JSON](cases/auto-b2-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa207_after.yrp) | [Lua](qa207_after.lua) | [JSON](cases/auto-b2-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「大骚动」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
