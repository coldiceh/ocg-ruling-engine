# 官方问答 9434

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=9434&request_locale=ja)

涉及的卡为 一星同调士(56897896)、调和支援士(92676637)。

## 局面和处理

官方 9434：用「一星同调士」作同调素材进行同调召唤时，其他同调素材怪兽的等级都当作 1。不能适用「调和支援士」的效果把它当作 2 星。

## 修前表现

修前：「一星同调士」和「调和支援士」两只可以同调召唤 3 星的同调怪兽（把「调和支援士」当作 2 星）。

## 改动

内核 card.cpp 的 get_mat_level（第 1068 行起）取同调素材等级时，先看素材自己的『可以当作 N 星』效果，有就直接用，绕过了这次检查里被指定的等级（「一星同调士」指定其他素材当作 1 星）。改成：这次检查里已经被指定了等级的素材，就用被指定的等级。

改动文件包括 `card.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa9434_before.yrp) | [Lua](qa9434_before.lua) | [JSON](cases/level3-not-offered.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa9434_after.yrp) | [Lua](qa9434_after.lua) | [JSON](cases/level3-not-offered.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

点开额外卡组时，两边的列表里都有「龙子」。再点“特殊召唤”，修前的候选里有两只怪兽，包括「龙子」。修后只剩另一只同调怪兽，「龙子」不能选。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
