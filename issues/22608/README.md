# 官方问答 22608

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22608&request_locale=ja)

涉及的卡为 交叉调试瓢虫(9097866)、转生炎兽 独角兔(60303245)。

## 局面和处理

官方 22608：「转生炎兽 独角兔」是攻击力 0 的连接怪兽，不能选为墓地的「交叉调试瓢虫」②效果（进行战斗的自己怪兽的攻击力上升对象怪兽的攻击力数值）的对象。

## 修前表现

修前：双方连接怪兽战斗的伤害计算时发动墓地「交叉调试瓢虫」的②效果，可选的对象里有攻击力 0 的「转生炎兽 独角兔」。

## 改动

脚本 c9097866.lua 第 53 行的对象条件是『攻击力 0 以上的连接怪兽』，把攻击力 0 也算了进去。改成攻击力 1 以上。

改动文件包括 `c9097866.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22608_before.yrp) | [Lua](qa22608_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22608_after.yrp) | [Lua](qa22608_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

打开候选卡列表。修前可以选「转生炎兽 独角兔」，修后列表里没有它。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 1 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
