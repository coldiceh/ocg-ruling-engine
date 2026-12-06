# 官方问答 22571

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22571&request_locale=ja)

涉及的卡为 布局上钩拳(19590644)、命运女郎·帕丝蒂(57869175)。

## 局面和处理

官方 22571：被战斗破坏的「命运女郎·帕丝蒂」是原本攻击力「？」的怪兽，所以这时「布局上钩拳」本身不能发动。

## 修前表现

修前：「命运女郎·帕丝蒂」被战斗破坏送去墓地时，「布局上钩拳」可以发动，并把它的攻击力当成 0，从卡组特殊召唤攻击力 0 的怪兽。

## 改动

脚本 c19590644.lua 第 19–20 行把被破坏怪兽的攻击力小于 0（即「？」）的情况改当成 0 处理。改成被破坏怪兽的原本攻击力是「？」时不能发动。

改动文件包括 `c19590644.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22571_before.yrp) | [Lua](qa22571_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22571_after.yrp) | [Lua](qa22571_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「布局上钩拳」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
