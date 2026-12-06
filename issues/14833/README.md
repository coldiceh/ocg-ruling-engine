# 官方问答 14833

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14833&request_locale=ja)

涉及的卡为 拼图之圈(2295831)、心灵崩坏(15800838)、魔法石采掘(98494543)。

## 局面和处理

官方 14833：通常抽卡抽到「拼图之圈」并公开以后，准备阶段被对方的「心灵崩坏」送去墓地；这个回合的主要阶段 1 用「魔法石采掘」把它从墓地加入手卡，也不能发动。「拼图之圈」是『把自己抽卡阶段通常抽到的这张卡一直公开，才能在那个回合的主要阶段 1 发动』的卡，公开后被送去墓地的话，即使再回到手卡也不能发动。

## 修前表现

以下错误见于上游原版。锁定的萌卡正式服原版在相同局面已清除公开标记。

修前：「拼图之圈」被送去墓地后，记录『已经公开』的标记还留着，用「魔法石采掘」回到手卡后，主要阶段 1 照样可以发动。

## 改动

采用上游 ygopro-scripts 的改法（提交 1066a01，2026-11-28「fix ピースの輪」）：脚本 c2295831.lua 第 33 行，记录『已经公开』的标记原来只在主要阶段 1 结束时重置，改成离开手卡时（标准重置 RESETS_STANDARD）也重置。

改动文件包括 `c2295831.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa14833_before.yrp) | [Lua](qa14833_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa14833_after.yrp) | [Lua](qa14833_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开「拼图之圈」的指令菜单。修前有「发动」，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的场景、文件摘要和重放结果见 [replay.json](replay.json)。
