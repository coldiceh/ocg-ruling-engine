# 官方问答 6781

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=6781&request_locale=ja)

涉及的卡为 漆黑之魔王 LV6(12817939)、漆黑之魔王 LV4(85313220)、漆黑之魔王 LV8(58206034)、化合兽 碳素蟹(81599449)。

## 局面和处理

官方 6781：「漆黑之魔王 LV6」战斗破坏二重怪兽时，『这张卡战斗破坏的对方怪兽的效果无效化』照常适用（被破坏的二重怪兽当时是否当作效果怪兽，处理都一样）。下次自己回合的准备阶段，『把这张卡送去墓地，特殊召唤「漆黑之魔王 LV8」』的效果也照常可以发动。

## 修前表现

修前：用「漆黑之魔王 LV4」的效果特殊召唤的「漆黑之魔王 LV6」战斗破坏没有再度召唤的二重怪兽「化合兽 碳素蟹」，它的效果没有被无效；下次准备阶段也不能发动升级成「漆黑之魔王 LV8」的效果。

## 改动

脚本 c12817939.lua 第 29 行只对『当前是效果怪兽』的怪兽适用无效；没有再度召唤的二重怪兽在场上当作通常怪兽，被排除了。改成卡本身印着效果怪兽的也适用。

改动文件包括 `c12817939.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa6781_before.yrp) | [Lua](qa6781_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa6781_after.yrp) | [Lua](qa6781_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「漆黑之魔王 LV6」战斗破坏「化合兽 碳素蟹」后，比较下一次自己的准备阶段。修前点 LV6 没有「发动」，它留在场上。修后可以发动升级效果，画面先显示手卡中的 LV8，接着能看到 LV8 登场。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa6781_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa6781_after.lua)

[录像文件信息](video.json)

本条有 5 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的场景、文件摘要和重放结果见 [replay.json](replay.json)。
