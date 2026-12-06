# 官方问答 22577

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22577&request_locale=ja)

涉及的卡为 海晶少女潮流(84430165)、海晶少女 奶嘴海葵(79130389)。

## 局面和处理

官方 22577：自己的「海晶少女 奶嘴海葵」和对方的「铃猫战斗机」战斗，双方怪兽都被战斗破坏。像这样进行战斗的自己的「海晶少女」连接怪兽自己也被破坏送去墓地的场合，不能发动「海晶少女潮流」。

## 修前表现

修前：双方相杀、都送去墓地后，伤害步骤结束时「海晶少女潮流」仍然可以发动。

## 改动

脚本 c84430165.lua 第 21 行只查『战斗破坏了对方怪兽的是自己的「海晶少女」连接怪兽』，没有查它自己是否还留在场上。加上『那只怪兽没有在这次战斗中离场』的要求。

改动文件包括 `c84430165.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22577_before.yrp) | [Lua](qa22577_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22577_after.yrp) | [Lua](qa22577_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

两只战斗怪兽都已送墓。修前点「海晶少女潮流」仍可选「发动」，修后点它只显示卡名。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa22577_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa22577_after.lua)

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
