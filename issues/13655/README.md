# 官方问答 13655

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13655&request_locale=ja)

涉及的卡为 圆桌的圣骑士(55742055)。

## 局面和处理

官方 13655：墓地有 12 种「圣骑士」怪兽时，结束阶段「圆桌的圣骑士」各个『●』效果不必按卡面顺序发动，比如可以先发动『●12 种类』，再按 6 种类、9 种类、3 种类的顺序发动；也不必全部发动。

## 修前表现

修前：场上有「圆桌的圣骑士」、墓地有 12 种「圣骑士」怪兽时，结束阶段只能发动 3、6、9 种类的效果，『●12 种类』的抽卡效果不出现。

## 改动

脚本 c55742055.lua 第 125 行要求场上和墓地的「圣骑士」卡种类数正好等于 12；场上的「圆桌的圣骑士」自己也算 1 种，墓地 12 种时合计是 13 种，条件不成立。改成 12 种以上。

改动文件包括 `c55742055.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa13655_before.yrp) | [Lua](qa13655_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa13655_after.yrp) | [Lua](qa13655_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开「圆桌的圣骑士」的效果选择。修前列了三项，修后在相同三项下面多出「抽1张卡」。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
