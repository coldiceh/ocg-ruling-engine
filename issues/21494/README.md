# 官方问答 21494

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21494&request_locale=ja)

涉及的卡为 魔导兽 刻耳柏洛斯尊主(53842431)。

## 局面和处理

官方 21494：「魔导兽 刻耳柏洛斯尊主」的③效果以对方的怪兽衍生物为对象时，衍生物离场时消灭，结果上没有被除外，所以『这张卡的攻击力上升除外的那只怪兽的原本攻击力数值』的处理不适用。

## 修前表现

修前：③效果把攻击力 2000 的衍生物除外（消灭）后，「刻耳柏洛斯尊主」的攻击力仍然上升了 2000（变成 4800）。

## 改动

脚本 c53842431.lua 第 106 行只查『除外的处理进行了』，没有查那张卡是否真的到了除外区。加上这个检查。

改动文件包括 `c53842431.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa21494_before.yrp) | [Lua](qa21494_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa21494_after.yrp) | [Lua](qa21494_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

鼠标指向「魔导兽 刻耳柏洛斯尊主」时，卡旁显示的攻击力修前是4800，修后是2800。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的场景、文件摘要和重放结果见 [replay.json](replay.json)。
