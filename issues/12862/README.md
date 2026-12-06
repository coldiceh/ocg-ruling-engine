# 官方问答 12862

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=12862&request_locale=ja)

涉及的卡为 燃烧拳击手 反击拳手(4549095)。

## 局面和处理

官方 12862：自己里侧守备表示的「燃烧拳击手」怪兽被攻击时，要等它在伤害步骤翻开之后才能发动「燃烧拳击手 反击拳手」的效果，翻开之前不能发动。

## 修前表现

修前：里侧的「燃烧拳击手」怪兽被攻击，伤害步骤开始时（还没翻开）就能发动手卡的「燃烧拳击手 反击拳手」。

## 改动

脚本 c4549095.lua 第 24 行的发动条件只查被攻击的自己怪兽是「燃烧拳击手」，没有要求它表侧。加上表侧表示的要求。

改动文件包括 `c4549095.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa12862_before.yrp) | [Lua](qa12862_before.lua) | [JSON](cases/auto-b2.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa12862_after.yrp) | [Lua](qa12862_after.lua) | [JSON](cases/auto-b2.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这个局面下，修前可以选择「燃烧拳击手 反击拳手」，修后不能。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
