# 官方问答 12913

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=12913&request_locale=ja)

涉及的卡为 魂之一击(36376145)、礼品卡(39526584)。

## 局面和处理

官方 12913：「魂之一击」发动后被连锁「礼品卡」等，效果处理时自己的基本分是 4000 或者超过 4000 的场合，「魂之一击」上升的攻击力结果是 0。

## 修前表现

修前：支付一半基本分后被连锁「礼品卡」回复到 4600，处理时对象怪兽的攻击力下降了 600（4000−4600 被当成负数加上去）。

## 改动

脚本 c36376145.lua 第 35 行直接用『4000 − 现在的基本分』作为上升值，基本分超过 4000 时成了负数。改成最小为 0。

改动文件包括 `c36376145.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa12913_before.yrp) | [Lua](qa12913_before.lua) | [JSON](cases/auto-b2.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa12913_after.yrp) | [Lua](qa12913_after.lua) | [JSON](cases/auto-b2.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「基因狼人」的攻击力修前为 1400，修后为 2000。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
