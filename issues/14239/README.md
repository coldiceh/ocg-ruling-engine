# 官方问答 14239

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14239&request_locale=ja)

涉及的卡为 玄化荷鲁斯龙(36898537)、禁忌的圣杯(25789292)。

## 局面和处理

官方 14239：「禁忌的圣杯」适用、效果已被无效的效果怪兽，不能选作「玄化荷鲁斯龙」『●效果怪兽：以这张卡以外的场上 1 张表侧表示的卡为对象才能发动。那个效果无效』的对象。

## 修前表现

修前：用效果怪兽做素材同调召唤「玄化荷鲁斯龙」后发动这个效果时，已被「禁忌的圣杯」无效的对方怪兽仍出现在可选的对象里。

## 改动

「玄化荷鲁斯龙」脚本 c36898537.lua 第 84 行：选对象的条件只要求表侧表示、不是通常怪兽，没有排除效果已经被无效的卡。加上『效果没有被无效』的条件。

改动文件包括 `c36898537.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa14239_before.yrp) | [Lua](qa14239_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa14239_after.yrp) | [Lua](qa14239_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

出现选卡窗口时，看鼠标指向的「圣夜骑士团·奥比泰尔」。修前它有黄色选框，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
