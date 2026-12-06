# 官方问答 14876

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14876&request_locale=ja)

涉及的卡为 超重武者装留 爆裂手甲(35800511)、超重武者 刀狩-999(77013169)。

## 局面和处理

官方 14876：自己里侧守备表示的「超重武者 刀狩-999」被攻击时，伤害步骤开始时它还是里侧守备表示，所以这时不能发动手卡「超重武者装留 爆裂手甲」的②效果；到伤害计算前、它被翻开之后才可以发动。

## 修前表现

修前：里侧的「超重武者 刀狩-999」被攻击，伤害步骤开始时（还没翻开）就能把手卡的「超重武者装留 爆裂手甲」送去墓地发动。

## 改动

脚本 c35800511.lua 第 68 行的发动条件只查进行战斗的自己怪兽是「超重武者」且守备表示，没有要求它表侧。加上表侧表示的要求。

改动文件包括 `c35800511.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa14876_before.yrp) | [Lua](qa14876_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa14876_after.yrp) | [Lua](qa14876_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「超重武者装留 爆裂手甲」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
