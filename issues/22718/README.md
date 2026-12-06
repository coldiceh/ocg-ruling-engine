# 官方问答 22718

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22718&request_locale=ja)

涉及的卡为 GO-DDD 神零王 零神·零儿(40227329)、强制脱出装置(94192409)。

## 局面和处理

官方 22718：「GO-DDD 神零王 零神·零儿」的①效果（把这张卡以外的自己场上 1 只怪兽解放才能发动，从以下效果选 1 个直到回合结束时适用）发动后，对方连锁发动「强制脱出装置」、效果处理时「GO-DDD 神零王 零神·零儿」自身已经回到手卡、不在场上的场合，不能选『●这张卡可以直接攻击』，但可以选『●对方不能把魔法与陷阱区域的卡的效果发动』或『●对方不能把手卡·墓地的卡的效果发动』来适用。

## 修前表现

修前：「GO-DDD 神零王 零神·零儿」被弹回手卡后，效果处理时的选项里仍然有『这张卡可以直接攻击』。

## 改动

「GO-DDD 神零王 零神·零儿」脚本 c40227329.lua 第 92 行：效果处理时判断能不能选『直接攻击』，没有检查这张卡是否还在场上（和这个效果有关联）。加上这项检查；另外两个选项不受影响。发动时的检查（第 84 行）不变。

改动文件包括 `c40227329.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22718_before.yrp) | [Lua](qa22718_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22718_after.yrp) | [Lua](qa22718_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

打开效果选项，修前有「这张卡可以直接攻击」，共三项。修后只剩限制对方发动效果的两项。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
