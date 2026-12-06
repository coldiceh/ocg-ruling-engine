# 官方问答 22805

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22805&request_locale=ja)

涉及的卡为 圣剑 克拉伦特(41359411)、魔装战士 风龙(93298460)。

## 局面和处理

官方 22805：「圣剑 克拉伦特」可以把「魔装战士 风龙」选为装备对象。不过「魔装战士 风龙」本身就有『这张卡可以直接攻击』的效果，所以装备着的「圣剑 克拉伦特」的②效果（支付 500 基本分，这个回合装备怪兽可以直接攻击）不能发动。

## 修前表现

修前：「圣剑 克拉伦特」装备给「魔装战士 风龙」后，②效果照样能发动，并支付 500 基本分。

## 改动

脚本 c41359411.lua 第 63–64 行②效果的发动条件只查能否进入战斗阶段，没有查装备怪兽是否本来就能直接攻击。加上『装备怪兽还没有直接攻击能力』的要求。

改动文件包括 `c41359411.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22805_before.yrp) | [Lua](qa22805_before.lua) | [JSON](cases/auto-b-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22805_after.yrp) | [Lua](qa22805_after.lua) | [JSON](cases/auto-b-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开「圣剑 克拉伦特」的指令菜单。修前有「发动」，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请打开配套残局，按场景操作，对照「圣剑 克拉伦特」的发动选项。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
