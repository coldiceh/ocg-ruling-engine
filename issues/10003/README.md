# 官方问答 10003

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10003&request_locale=ja)

涉及的卡为 速射扳机(67526112)、反大革命(99188141)、强欲之瓶(83968380)。

## 局面和处理

官方 10003：「速射扳机」是把场上作为一组融合素材的 2 只以上怪兽破坏来融合召唤的卡，所以对方发动「速射扳机」时，可以连锁发动「反大革命」（『让场上的卡 2 张以上破坏的效果·魔法·陷阱卡发动时』才能发动）。

## 修前表现

修前：对方场上有一组融合素材并发动「速射扳机」时，自己盖着的「反大革命」不能连锁发动（同一个连锁窗口里「强欲之瓶」可以发动）。

## 改动

「速射扳机」脚本 c67526112.lua 第 40–43 行：发动时登记的『破坏』信息没有指出要破坏哪些卡、数量也只写了 1，「反大革命」按这个信息判断『不会破坏场上 2 张以上的卡』。改成把自己场上可以被这张卡破坏的融合素材候选登记为破坏对象、数量 2（一组融合素材至少 2 只）。

改动文件包括 `c67526112.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa10003_before.yrp) | [Lua](qa10003_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa10003_after.yrp) | [Lua](qa10003_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

对方发动「速射扳机」时，修前可以连锁「强欲之瓶」，点「反大革命」只显示卡名。修后点同一张「反大革命」可以选「发动」。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa10003_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa10003_after.lua)

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
