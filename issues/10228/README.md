# 官方问答 10228

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10228&request_locale=ja)

涉及的卡为 废铁双生龙(50278554)。

## 局面和处理

官方 10228：「废铁双生龙」效果处理时，选为对象的场上的卡控制权已经转移的场合，不能把原本选的自己的卡破坏，也不能把原本选的对方的卡弹回手卡。

## 修前表现

修前：效果发动后连锁交换双方怪兽的控制权，处理时仍然把已经到对方场上的那张卡破坏，并把已经到自己场上的两张卡弹回手卡。

## 改动

脚本 c50278554.lua 第 43–44 行处理时只查对象还和效果有关联，没有查控制者。加上『要破坏的卡仍由自己控制、要弹回的卡仍由对方控制』的要求。

改动文件包括 `c50278554.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa10228_before.yrp) | [Lua](qa10228_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa10228_after.yrp) | [Lua](qa10228_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「白骨」从怪兽区到墓地的移动，修前发生 1 次，修后发生 0 次。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
