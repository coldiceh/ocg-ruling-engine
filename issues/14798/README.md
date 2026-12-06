# 官方问答 14798

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14798&request_locale=ja)

涉及的卡为 截敌蛋(75078585)、阿匹卜之化神(28649820)。

## 局面和处理

官方 14798：作为怪兽卡存在于自己场上的「阿匹卜之化神」被战斗或卡的效果破坏送去墓地的场合，它在墓地不当作怪兽卡，是作为陷阱卡送去墓地。所以不算『自己场上的怪兽被战斗·效果破坏送去墓地』，不能发动「截敌蛋」。

## 修前表现

修前：当作怪兽的「阿匹卜之化神」被战斗或效果破坏送去墓地时，引擎允许发动「截敌蛋」，并从卡组特殊召唤「小走鹃」。

## 改动

「截敌蛋」脚本 c75078585.lua 第 14–17 行：发动条件只看送去墓地的卡『被破坏、原本在自己怪兽区域』，没有检查它在墓地是不是怪兽卡。陷阱怪兽送去墓地时是陷阱卡。加上『是怪兽卡』这一条。

改动文件包括 `c75078585.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa14798_before.yrp) | [Lua](qa14798_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa14798_after.yrp) | [Lua](qa14798_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「截敌蛋」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
