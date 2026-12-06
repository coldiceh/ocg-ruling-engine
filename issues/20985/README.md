# 官方问答 20985

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=20985&request_locale=ja)

涉及的卡为 异色眼枪兵龙(83347294)、异色眼幻影龙(93149655)。

## 局面和处理

官方 20985：「异色眼枪兵龙」③（自己场上的「异色眼」卡被战斗·效果破坏的场合，可以作为代替把自己的手卡·怪兽区域·灵摆区域 1 张「异色眼」卡破坏）适用时，从怪兽区域选代替破坏的卡要选表侧表示的怪兽；自己怪兽区域里侧守备表示的「异色眼」怪兽不能选。

## 修前表现

修前：「异色眼枪兵龙」被效果破坏时，引擎让自己选怪兽区域里侧守备表示的「异色眼幻影龙」代替破坏；场上同时有表侧的「异色眼」怪兽时，里侧那只也列在可选的卡里。

## 改动

「异色眼枪兵龙」脚本 c83347294.lua 第 73–75 行：代替破坏的卡的条件只看『自己的、在手卡·怪兽区域·灵摆区域、是「异色眼」卡』，没有排除场上里侧表示的卡（里侧的卡不当作「异色眼」卡）。加上 IsFaceupEx（表侧表示，或者在手卡），手卡和灵摆区域的卡照旧可以选。

改动文件包括 `c83347294.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa20985_before.yrp) | [Lua](qa20985_before.lua) | [JSON](cases/select-mixed.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa20985_after.yrp) | [Lua](qa20985_after.lua) | [JSON](cases/select-mixed.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

出现选卡窗口时，看鼠标指向的「异色眼幻影龙」。修前它有黄色选框，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
