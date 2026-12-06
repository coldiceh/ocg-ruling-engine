# 官方问答 21911

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21911&request_locale=ja)

涉及的卡为 神鬼食人魔(15744417)。

## 局面和处理

官方 21911：「神鬼食人魔」的①效果发动后被连锁，处理时它已经不在怪兽区域表侧表示存在的场合，只进行掷骰子的处理；攻击力·守备力上升的处理和各个『●』效果都不适用。

## 修前表现

修前：连锁「强制脱出装置」让「神鬼食人魔」回到手卡后，处理时掷出两个相同点数，仍然适用了对应的『●』效果（抽 2 张）。

## 改动

脚本 c15744417.lua 第 20–21 行掷骰子之后没有查这张卡是否还在场上表侧表示，后面的处理照常进行。加上检查：不在场上表侧表示时掷完骰子就结束。

改动文件包括 `c15744417.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa21911_before.yrp) | [Lua](qa21911_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa21911_after.yrp) | [Lua](qa21911_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

自己的手卡中，「第13人的埋葬者」修前有 2 张，修后有 0 张。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
