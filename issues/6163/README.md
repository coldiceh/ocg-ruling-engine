# 官方问答 6163

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=6163&request_locale=ja)

涉及的卡为 黑翼复仇(9925982)、DNA改造手术(74701381)、黑羽-疾风之盖尔(2009101)。

## 局面和处理

官方 6163：「DNA改造手术」宣言鸟兽族正在适用时，原本是战士族的怪兽被战斗破坏送去墓地；以及「DNA改造手术」宣言战士族正在适用时，原本是鸟兽族的怪兽被战斗破坏送去墓地。这两种情况都不当作『自己场上的鸟兽族怪兽被战斗破坏送去墓地』，都不能发动「黑翼复仇」。

## 修前表现

修前：第二种情况（在场上被当作战士族、原本是鸟兽族的「黑羽-疾风之盖尔」被战斗破坏送去墓地）仍可以发动「黑翼复仇」，特殊召唤 2 只衍生物。第一种情况本来就不能发动。

## 改动

「黑翼复仇」脚本 c9925982.lua 第 14 行：发动条件只看被破坏的怪兽送到墓地之后是不是鸟兽族（墓地里「DNA改造手术」已不再适用，又变回原本的鸟兽族）。加上『离开场上之前在场上也是鸟兽族』（GetPreviousRaceOnField）的条件，两个都满足才能发动；第一种情况（墓地里是战士族）照旧不能发动。

改动文件包括 `c9925982.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa6163_before.yrp) | [Lua](qa6163_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa6163_after.yrp) | [Lua](qa6163_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「黑翼复仇」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
