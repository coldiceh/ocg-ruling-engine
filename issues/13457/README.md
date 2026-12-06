# 官方问答 13457

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13457&request_locale=ja)

涉及的卡为 DDD的人事权(72648577)、转生断绝(66100045)。

## 局面和处理

官方 13457：「转生断绝」适用时也可以发动「DDD的人事权」。处理时选了墓地的「DD」怪兽的话，「转生断绝」的『从墓地回到卡组的卡不回到卡组而除外』适用，那张墓地的「DD」怪兽被除外。这样没能把合计 3 张卡回到卡组，所以『那之后，可以从卡组把 2 只「DD」怪兽加入手卡』的处理不能适用。

## 修前表现

修前：选的 3 张里有墓地的「DD」怪兽、被「转生断绝」改成除外后，只要有 1 张真的回到了卡组，仍然可以从卡组把 2 只「DD」怪兽加入手卡。

## 改动

脚本 c72648577.lua 第 33–35 行只查『至少有 1 张回到了卡组』。改成 3 张都回到了卡组（或额外卡组）才可以加入手卡。

改动文件包括 `c72648577.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa13457_before.yrp) | [Lua](qa13457_before.lua) | [JSON](cases/auto-c.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa13457_after.yrp) | [Lua](qa13457_after.lua) | [JSON](cases/auto-c-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「DD 魔导贤者 开普勒」只在修后出现在自己的卡组。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
