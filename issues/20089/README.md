# 官方问答 20089

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=20089&request_locale=ja)

涉及的卡为 一时休战(33782437)、不知火流 轮回之阵(78765160)。

## 局面和处理

官方 20089：对方发动的「一时休战」『直到下次的对方回合结束时，双方受到的全部伤害变成 0』的效果适用的回合，自己不能发动「不知火流 轮回之阵」的『●把自己场上 1 只表侧表示的不死族怪兽除外才能发动。这个回合，自己受到的全部伤害变成 0』的效果。

## 修前表现

修前：「一时休战」适用中，自己仍然可以把不死族怪兽除外，发动「不知火流 轮回之阵」让自己受到的伤害变成 0 的效果。

## 改动

「不知火流 轮回之阵」脚本 c78765160.lua：这个效果（第 11–20 行）没有任何发动检查，只要能支付代价就能发动。加上发动检查（第 18 行，判断在第 43–53 行）：自己已经同时受到『受到的伤害变成 0』（数值固定为 0）和『不受效果伤害』两种效果时（「一时休战」正是这样适用的），这个效果发动也不会改变任何东西，不能发动。

改动文件包括 `c78765160.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa20089_before.yrp) | [Lua](qa20089_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa20089_after.yrp) | [Lua](qa20089_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「一时休战」适用中，修前点「不知火流 轮回之阵」可以发动防止伤害的效果。修后点同一张卡只显示卡名和它在场上使用的名称。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa20089_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa20089_after.lua)

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请打开配套残局，按场景操作，对照「不知火流 轮回之阵」的发动选项。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
