# 官方问答 13621

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13621&request_locale=ja)

涉及的卡为 苍炎之剑士(50903514)、强制脱出装置(94192409)。

## 局面和处理

官方 13621：「苍炎之剑士」的①效果（1 回合 1 次，自己或对方的战斗阶段，以这张卡以外的自己场上 1 只战士族怪兽为对象才能发动，这张卡的攻击力下降 600，对象怪兽的攻击力上升 600）处理时，对象怪兽已经离开场上（被连锁发动的「强制脱出装置」弹回）的场合，只适用『「苍炎之剑士」的攻击力下降 600』的处理。

## 修前表现

修前：对象怪兽已经离开场上时，引擎什么都不做，「苍炎之剑士」的攻击力没有下降（仍是 1800）。

## 改动

「苍炎之剑士」脚本 c50903514.lua 第 47–54 行：对象无效时整个处理直接结束。改成先让这张卡的攻击力下降 600，再看对象：对象还在场上才让它的攻击力上升 600。

改动文件包括 `c50903514.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa13621_before.yrp) | [Lua](qa13621_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa13621_after.yrp) | [Lua](qa13621_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

鼠标指向「苍炎之剑士」时，卡旁显示的攻击力修前是1800，修后是1200。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的场景、文件摘要和重放结果见 [replay.json](replay.json)。
