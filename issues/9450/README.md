# 官方问答 9450

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=9450&request_locale=ja)

涉及的卡为 血泪食人魔(82670878)、魔法筒(62279055)。

## 局面和处理

官方 9450：对方第 1 次的直接攻击被「魔法筒」等效果无效的场合，那次攻击不算作第 1 次。所以之后对方的另一只怪兽宣言直接攻击时（实际是第 1 次被计算的直接攻击），手卡的「血泪食人魔」不能特殊召唤。

## 修前表现

修前：被无效的那次直接攻击仍被计数，之后的直接攻击宣言被当成第 2 次，「血泪食人魔」可以从手卡特殊召唤。

## 改动

「血泪食人魔」脚本 c82670878.lua 第 56–61 行（统计直接攻击次数的全局处理里“攻击被无效”那一段）：原来只在“被无效的攻击有攻击对象”时才减去计数，被无效的直接攻击（没有攻击对象）反而不减。改成被无效的攻击是直接攻击时减去这一次计数；减到 0 时，那只怪兽也不再算作“第 1 次直接攻击的怪兽”。第 1 次直接攻击真的成功时照常计数（对照 first-hit.json）。

改动文件包括 `c82670878.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa9450_before.yrp) | [Lua](qa9450_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa9450_after.yrp) | [Lua](qa9450_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「血泪食人魔」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
