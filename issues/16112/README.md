# 官方问答 16112

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16112&request_locale=ja)

涉及的卡为 No.81 超重型炮塔列车 优越多拉炮(49032236)、真闪珖龙 星尘·录(89474727)。

## 局面和处理

官方 16112：「No.81 超重型炮塔列车 优越多拉炮」的①（直到回合结束时，作为对象的怪兽不受那只怪兽以外的卡的效果影响）适用中的「真闪珖龙 星尘·录」，不能发动自身的①（这张卡直到回合结束时不受其他卡的效果影响）。

## 修前表现

修前：优越多拉炮的①已经让真闪珖龙不受其他卡的效果影响以后，引擎仍然允许真闪珖龙发动①（除外墓地的同调怪兽作代价）。

## 改动

两张卡的免疫都是用 EFFECT_IMMUNE_EFFECT 加一个过滤函数写的（c49032236.lua 的 efilter、c89474727.lua 的 efilter），函数没法比较两个免疫是不是同一种，所以真闪珖龙①的发动检查不知道『发动了也不会改变什么』。改法：新加一个效果代码 EFFECT_UNAFFECTED_BY_OTHER_CARDS（970，constant.lua），它是一个标记，意思是『这只怪兽现在不受自身以外所有卡的效果影响』，和做到这件事的 EFFECT_IMMUNE_EFFECT 一起登记、期限相同。优越多拉炮①处理时给对象登记这个标记（c49032236.lua 第 38–41 行；要在免疫之前登记，因为对象一旦免疫，这次效果再登记的东西会被拒收）；真闪珖龙①处理时也给自己登记（c89474727.lua 第 58–61 行）。真闪珖龙①新加发动条件 c89474727.immcon（第 20–21、41–43 行）：已经有这个标记时不能发动。两张卡互不点名，只改了脚本，没有改内核。

改动文件包括 `c49032236.lua`、`c89474727.lua`、`constant.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa16112_before.yrp) | [Lua](qa16112_before.lua) | [JSON](cases/dora-then-not-offered.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa16112_after.yrp) | [Lua](qa16112_after.lua) | [JSON](cases/dora-then-not-offered.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「No.81」的效果发动时，修前可以选鼠标指向的「真闪珖龙 星尘·录」，修后提示此时没有可以发动的效果。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 5 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请打开配套残局，按场景操作，对照「真闪珖龙 星尘·录」的发动选项。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
