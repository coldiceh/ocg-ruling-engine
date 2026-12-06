# 官方问答 22598

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22598&request_locale=ja)

涉及的卡为 魂之造型家(19307353)、隆隆隆石人-黄金形态(2948263)、失落守护者(45871897)。

## 局面和处理

官方 22598：发动「魂之造型家」的①效果时，不能把攻击力或守备力是「？」的怪兽解放作为代价。

## 修前表现

修前：场上的「隆隆隆石人-黄金形态」（原本攻击力「？」）、「失落守护者」（原本守备力「？」）都能被选为解放的代价，并按『？算 0』去卡组检索。

## 改动

脚本 c19307353.lua 第 17 行的代价条件只查怪兽当前的攻击力·守备力不小于 0；卡面写「？」的怪兽在场上当前数值是 0 以上，所以通过了。加上卡面原本的攻击力和守备力都不是「？」的要求。

改动文件包括 `c19307353.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22598_before.yrp) | [Lua](qa22598_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22598_after.yrp) | [Lua](qa22598_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

出现选卡窗口时，看鼠标指向的「隆隆隆石人-黄金形态」。修前它有黄色选框，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
