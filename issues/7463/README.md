# 官方问答 7463

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=7463&request_locale=ja)

涉及的卡为 真红眼不死龙(5186893)、DNA改造手术(74701381)、僵尸带菌者(33420078)。

## 局面和处理

官方 7463：「真红眼不死龙」『战斗破坏不死族怪兽送去墓地时，可以把那只怪兽在自己场上特殊召唤』的效果，要被战斗破坏的怪兽在场上是作为不死族存在的、送去墓地的时点也被当作不死族，才能发动。所以原本是不死族、但在场上因「DNA改造手术」等效果变成别的种族的怪兽被「真红眼不死龙」战斗破坏时，即使送去墓地时又是不死族，也不能发动。

## 修前表现

修前：在场上被「DNA改造手术」当作战士族的不死族怪兽被「真红眼不死龙」战斗破坏后，引擎仍然询问是否发动，可以把它特殊召唤。

## 改动

「真红眼不死龙」脚本 c5186893.lua 第 45 行：发动条件只看被破坏的怪兽送到墓地之后是不是不死族（墓地里「DNA改造手术」已不再适用）。加上『离开场上之前在场上也是不死族』（GetPreviousRaceOnField）的条件，两个都满足才能发动。

改动文件包括 `c5186893.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa7463_before.yrp) | [Lua](qa7463_before.lua) | [JSON](cases/after-probe.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa7463_after.yrp) | [Lua](qa7463_after.lua) | [JSON](cases/after-probe.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

修前的询问框点名「真红眼不死龙」，询问是否发动它的效果。修后在对应时点没有这次点名询问。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
