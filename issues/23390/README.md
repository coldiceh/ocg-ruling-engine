# 官方问答 23390

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23390&request_locale=ja)

涉及的卡为 伊吕波红叶(73104892)。

## 局面和处理

官方 23390：「伊吕波红叶」①效果处理时自己的效果已被无效的话，①的处理不适用，不会得到『●』的效果。①效果适用后（已经得到『●』的效果）自己的效果被无效的话，仍然保有『●』的效果，只是不适用；之后效果不再被无效时，『●』的效果重新适用。

## 修前表现

修前：「伊吕波红叶」得到『●』的效果、把场上怪兽变成宣言的属性之后被「技能抽取」无效；再把「技能抽取」破坏，怪兽的属性也不再变回宣言的属性（得到的效果已经消失）。

## 改动

脚本 c73104892.lua 第 44 行给得到的『●』效果设了『被无效时消失』的重置条件。去掉这个条件：被无效期间效果本来就不适用，无效解除后恢复适用。

改动文件包括 `c73104892.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa23390_before.yrp) | [Lua](qa23390_before.lua) | [JSON](cases/auto-b.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa23390_after.yrp) | [Lua](qa23390_after.lua) | [JSON](cases/auto-b.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

鼠标指向「青眼白龙」时，卡旁显示的属性修前是光，修后是炎。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的场景、文件摘要和重放结果见 [replay.json](replay.json)。
