# 官方问答 21307

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21307&request_locale=ja)

涉及的卡为 魔弹-无尽内啡肽(67901914)、魔弹射手 医生(68246154)。

## 局面和处理

官方 21307：「魔弹射手 医生」宣言直接攻击后，对方场上出现怪兽发生卷回，改为攻击对方怪兽时，可以以「魔弹射手 医生」为对象发动「魔弹-无尽内啡肽」；正在进行直接攻击时不能选它为对象。

## 修前表现

修前：宣言过直接攻击、卷回后改为攻击对方怪兽的「魔弹射手 医生」，不能被选为「魔弹-无尽内啡肽」的对象。

## 改动

脚本 c67901914.lua 第 30–32 行用『宣言过直接攻击』的记号排除对象，记号在宣言时就打上，卷回后改攻怪兽也不撤销。改成按实际情况判断：这个回合真的进行过直接攻击的、或者现在正在直接攻击的怪兽不能选。

改动文件包括 `c67901914.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa21307_before.yrp) | [Lua](qa21307_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa21307_after.yrp) | [Lua](qa21307_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「魔弹-无尽内啡肽」的黄色选框。修前没有，修后出现，可以选它发动。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
