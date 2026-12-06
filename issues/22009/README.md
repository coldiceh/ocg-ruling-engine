# 官方问答 22009

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22009&request_locale=ja)

涉及的卡为 空牙团的大义 福尔戈(66023650)、格式弹涂鱼(50366775)。

## 局面和处理

官方 22009：「格式弹涂鱼」展示魔法师族的连接怪兽后，和电子界族怪兽、兽族怪兽一起作为连接素材连接召唤「空牙团的大义 福尔戈」，算作用了魔法师族·电子界族·兽族 3 个种族作素材。所以「福尔戈」的效果要特殊召唤的是这 3 个种族以外的「空牙团」怪兽。

## 修前表现

修前：同样的连接召唤后，「福尔戈」的效果从卡组选怪兽的列表里有魔法师族的「空牙团」怪兽，并且能把它特殊召唤出来。

## 改动

脚本 c66023650.lua 第 51–54 行记录素材种族时只看素材自己的种族，没算『作为连接素材时也当作的种族』。改成：素材自己的种族已经由别的素材提供时，记它另外当作的那个种族。

改动文件包括 `c66023650.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22009_before.yrp) | [Lua](qa22009_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22009_after.yrp) | [Lua](qa22009_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

打开候选卡列表。修前可以选「空牙团的睿智 薇兹」，修后列表里没有它。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
