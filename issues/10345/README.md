# 官方问答 10345

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10345&request_locale=ja)

涉及的卡为 宫廷的规矩(9995766)、血之沼地(60627999)。

## 局面和处理

官方 10345：「血之沼地」的『第 2 次的自己准备阶段时这张卡破坏』不算是被效果破坏。所以第 2 次的自己准备阶段时，即使「宫廷的规矩」（只要这张卡在场上存在，这张卡以外的场上表侧表示的永续陷阱卡不会被破坏）的效果正在适用，「血之沼地」也会被破坏。

## 修前表现

修前：宫廷的规矩在场时，血之沼地到第 2 次自己的准备阶段没有被破坏，一直留在场上。

## 改动

脚本 c60627999.lua（血之沼地）：第 2 次准备阶段的自我破坏 desop（原文件第 47–55 行）用的是『因效果破坏』（REASON_EFFECT），宫廷的规矩的『不会被效果破坏』（EFFECT_INDESTRUCTABLE_EFFECT）就挡住了它。改成按规则破坏（REASON_RULE，第 53 行改 1 处，新增 1 行注释），和「卡组封锁」「暗之护封剑」等同类文字的卡写法一致。

改动文件包括 `c60627999.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa10345_before.yrp) | [Lua](qa10345_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa10345_after.yrp) | [Lua](qa10345_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「血之沼地」只在修前出现在自己的魔法与陷阱区域。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
