# 官方问答 23436

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23436&request_locale=ja)

涉及的卡为 娱乐伙伴 宝剑鱼(15452043)。

## 局面和处理

官方 23436：自己场上有「娱乐伙伴 宝剑鱼」，同一个连锁里发动的效果让自己多次特殊召唤怪兽成功的场合，不管特殊召唤了几次，这一连串连锁处理结束后「娱乐伙伴 宝剑鱼」的②效果只发动 1 次。

## 修前表现

修前：连锁 2 的「活死人的呼声」和连锁 1 的「死者苏生」分两次特殊召唤，连锁结束后「娱乐伙伴 宝剑鱼」的②效果发动了 2 次，对方怪兽的攻击力·守备力下降 1200。

## 改动

脚本 c15452043.lua 第 13–17 行的②效果直接监听『特殊召唤成功』，同一连锁里每次特殊召唤都各触发一次。改用通用函数把同一连锁里的多次特殊召唤合并成一次触发（aux.RegisterMergedDelayedEvent_ToSingleCard，其他『……的场合发动』的卡已在用）。

改动文件包括 `c15452043.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa23436_before.yrp) | [Lua](qa23436_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa23436_after.yrp) | [Lua](qa23436_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「青眼白龙」的攻击力修前为 1800，修后为 2400。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 1 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
