# 官方问答 20144

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=20144&request_locale=ja)

涉及的卡为 光波分光(98905)。

## 局面和处理

官方 20144：「光波分光」从墓地特殊召唤的超量怪兽要放在主要怪兽区域；从额外卡组特殊召唤的同名超量怪兽放在额外怪兽区域或自己的主要怪兽区域。所以两只各自对应的区域有空位、合计能特殊召唤 2 只怪兽时，才可以发动「光波分光」。

## 修前表现

修前：只剩 1 个主要怪兽区域、额外怪兽区域空着时，「光波分光」能发动，但处理时只从墓地特殊召唤 1 只，额外卡组的那只不出场；只剩 1 个可用位置（额外怪兽区域也用不了）时也照样能发动。

## 改动

脚本 c98905.lua 第 17–21 行发动时只查『主要怪兽区域有 1 个空位』和『额外卡组那只有 1 个位置可出』，两只可以算在同一个位置上；第 37–39 行处理时又要求第二只出场前主要怪兽区域还有空位，没算额外怪兽区域。改成：发动时要求额外卡组那只可用的位置在 2 个以上（其中 1 个留给墓地那只）；处理时第二只按它实际能用的位置判断。

改动文件包括 `c98905.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa20144_before.yrp) | [Lua](qa20144_before.lua) | [JSON](cases/auto-b-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa20144_after.yrp) | [Lua](qa20144_after.lua) | [JSON](cases/auto-b-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

主要怪兽区域只剩一个位置时，修前点「光波分光」出现「发动」。修后这个窗口仍能连锁「强欲之瓶」，点「光波分光」只显示卡名。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa20144_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa20144_after.lua)

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
