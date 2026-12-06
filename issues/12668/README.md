# 官方问答 12668

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=12668&request_locale=ja)

涉及的卡为 火舞太刀(97396380)。

## 局面和处理

官方 12668：「火舞太刀」效果处理时，选为对象的怪兽已经变成里侧表示的场合，那只怪兽不会被破坏，也不会给与对方 500 伤害。

## 修前表现

修前：「火舞太刀」的效果以对方表侧怪兽为对象发动，连锁「月之书」把它变成里侧，处理时仍然破坏它并给与对方 500 伤害。

## 改动

脚本 c97396380.lua 第 33 行处理时只查对象还和效果有关联，没有查它仍是表侧表示。加上表侧表示的要求。

改动文件包括 `c97396380.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa12668_before.yrp) | [Lua](qa12668_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa12668_after.yrp) | [Lua](qa12668_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「精灵剑士」只在修前出现在对方的墓地。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
