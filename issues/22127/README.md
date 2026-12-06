# 官方问答 22127

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22127&request_locale=ja)

涉及的卡为 方程式运动员白热阶段(5641251)、方程式运动员 闪光赛道名星GT(37414347)、方程式运动员 声速侧挂骑手(93449450)、魔物狩人(1184620)。

## 局面和处理

官方 22127：连接怪兽「方程式运动员 闪光赛道名星GT」没有等级。自己的「方程式运动员 闪光赛道名星GT」进行战斗的场合，伤害计算前自己不能发动「方程式运动员白热阶段」②的效果（双方各掷 1 次骰子，自己的数目大的场合那只进行战斗的自己怪兽等级上升 4 星，小的场合那只怪兽破坏）。

## 修前表现

修前：「方程式运动员 闪光赛道名星GT」和对方怪兽战斗时，伤害计算前引擎仍会询问是否发动「方程式运动员白热阶段」②的效果，选发动就会掷骰子。

## 改动

「方程式运动员白热阶段」脚本 c5641251.lua 第 55 行：②的发动条件只检查进行战斗的自己怪兽是「方程式运动员」怪兽，没有检查它有没有等级。加上『那只怪兽持有等级』（IsHasLevel：超量·连接怪兽等没有等级的怪兽不符合）。

改动文件包括 `c5641251.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22127_before.yrp) | [Lua](qa22127_before.lua) | [JSON](cases/no-level-probe.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22127_after.yrp) | [Lua](qa22127_after.lua) | [JSON](cases/no-level-probe.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

修前的询问框点名「方程式运动员白热阶段」，询问是否发动它的效果。修后在对应时点没有这次点名询问。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
