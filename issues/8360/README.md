# 官方问答 8360

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=8360&request_locale=ja)

涉及的卡为 防霸龙 日球层龙(51043053)、神龙骑士 闪耀(1639384)。

## 局面和处理

官方 8360：「防霸龙 日球层龙」的效果不是由怪兽接受的效果。对方场上只有表侧表示的「防霸龙 日球层龙」、自己手卡在 4 张以下，它『对方手卡是 4 张以下而自己场上的怪兽只有这张卡的场合，对方不能攻击宣言』正在适用时，即使自己的「神龙骑士 闪耀」以自身为对象发动效果、处于『不受这张卡以外的效果影响』的状态，也不能用它攻击宣言。

## 修前表现

修前：「神龙骑士 闪耀」以自身为对象发动效果后，引擎允许它在「防霸龙 日球层龙」的效果适用中攻击宣言。

## 改动

「防霸龙 日球层龙」脚本 c51043053.lua 第 4–11 行：『对方不能攻击宣言』写成作用于对方怪兽区域怪兽的场地效果，于是会被『不受其他效果影响』的怪兽挡掉。官方说这不是怪兽接受的效果，给它加上 EFFECT_FLAG_IGNORE_IMMUNE（第 7 行），不受对象怪兽免疫的影响。其他很多『不能攻击宣言』的卡本来就带有这个属性。

改动文件包括 `c51043053.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa8360_before.yrp) | [Lua](qa8360_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa8360_after.yrp) | [Lua](qa8360_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开「神龙骑士 闪耀」的指令菜单。修前有「攻击」，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
