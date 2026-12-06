# 官方问答 22161

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22161&request_locale=ja)

涉及的卡为 齐唱调整(12743620)、幽鬼兔(59438930)。

## 局面和处理

官方 22161：「齐唱调整」①（以自己或对方墓地 1 只调整和场上 1 只表侧表示怪兽为对象发动；墓地那只除外，之后场上那只直到回合结束变成和除外的怪兽相同等级、当作调整使用）的场上对象和墓地调整可以是相同等级的怪兽；场上对象也可以是和墓地调整相同等级的调整，所以也可以选同名卡（对方墓地和对方场上各 1 只「幽鬼兔」）。

## 修前表现

修前：场上的表侧怪兽如果已经是和墓地调整相同等级的调整（例如两边都是 3 星的「幽鬼兔」，或场上「幽鬼兔」、墓地「灰流丽」），就不能作为对象，「齐唱调整」不能发动。

## 改动

「齐唱调整」脚本 c12743620.lua 第 19–21 行（场上对象的条件）排除了“已经是调整、而且等级和墓地调整相同”的怪兽。官方说这样的怪兽也可以作为对象，删掉这条排除。场上是同等级的非调整怪兽（normal-turn-same-level-control.json）、或墓地调整等级不同（normal-turn-changed-level.json）的对照修前修后都可以发动。

改动文件包括 `c12743620.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22161_before.yrp) | [Lua](qa22161_before.lua) | [JSON](cases/auto-b.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22161_after.yrp) | [Lua](qa22161_after.lua) | [JSON](cases/auto-b.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

场上和墓地各有一只 3 星调整「幽鬼兔」。修前点「齐唱调整」只能盖放。修后可以发动，先选墓地的幽鬼兔，再选场上的幽鬼兔，处理后墓地的那只被除外。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa22161_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa22161_after.lua)

[录像文件信息](video.json)

本条有 6 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请打开配套残局，按场景操作，对照「齐唱调整」的发动选项。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
