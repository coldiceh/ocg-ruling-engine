# 官方问答 13353

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13353&request_locale=ja)

涉及的卡为 假面英雄 神风(22093873)。

## 局面和处理

官方 13353：里侧守备表示的「假面英雄 神风」被攻击而翻开时，也不会被那次战斗破坏；而且对方在这个战斗阶段已经用 1 只怪兽攻击过了，所以其他怪兽不能攻击。

## 修前表现

修前：里侧的「假面英雄 神风」被攻击翻开后，对方的另一只怪兽还可以继续攻击。

## 改动

脚本 c22093873.lua 由这张卡在场上表侧时记录『对方第一只宣言攻击的怪兽』（第 27–34、53–58 行）；它里侧被攻击时，那次攻击宣言没有被记下，翻开后就当成对方还没攻击过。加上：这张卡因被攻击而翻开时，把正在攻击它的那只怪兽记为对方这个回合的那 1 只攻击怪兽（第 34 行后和第 67 行前新增）。

改动文件包括 `c22093873.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa13353_before.yrp) | [Lua](qa13353_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa13353_after.yrp) | [Lua](qa13353_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开「荒野盗龙」的指令菜单。修前有「攻击」，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
