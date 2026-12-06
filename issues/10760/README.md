# 官方问答 10760

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10760&request_locale=ja)

涉及的卡为 天猪福(83991690)。

## 局面和处理

官方 10760：「天猪福」效果处理时，对象怪兽已经变成里侧表示的场合，『当作调整使用』的效果不适用。另外，处理后已经当作调整的怪兽变成里侧表示的话，之后再变回表侧也不再当作调整。

## 修前表现

修前：「天猪福」的效果发动后，连锁「月之书」把对象变成里侧；处理时照样给它加上调整身份，之后翻回表侧时它是调整，能拿去同调召唤。

## 改动

脚本 c83991690.lua 第 25 行处理时只查对象还和效果有关联，没有查它仍是表侧表示。加上表侧表示的要求。

改动文件包括 `c83991690.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa10760_before.yrp) | [Lua](qa10760_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa10760_after.yrp) | [Lua](qa10760_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这个局面下，修前可以特殊召唤「星尘龙」，修后不能。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
