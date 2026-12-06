# 官方问答 13807

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13807&request_locale=ja)

涉及的卡为 极星宝 梅金吉奥德(86827882)、极星兽 加尔姆(88283496)。

## 局面和处理

官方 13807：不能以宣言了直接攻击的怪兽为对象发动「极星宝 梅金吉奥德」。

## 修前表现

修前：自己的「极星兽 加尔姆」宣言直接攻击时，可以以它为对象发动「极星宝 梅金吉奥德」，攻击力·守备力变成两倍后照常直接攻击。

## 改动

脚本 c86827882.lua 第 21 行只在伤害步骤把『正在直接攻击的怪兽』排除在对象之外，攻击宣言后的战斗步骤没有排除。改成战斗步骤、伤害步骤、伤害计算时都排除。

改动文件包括 `c86827882.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa13807_before.yrp) | [Lua](qa13807_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa13807_after.yrp) | [Lua](qa13807_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「极星兽 加尔姆」宣言直接攻击时，修前能发动「极星宝 梅金吉奥德」。修后这个窗口仍能连锁「强欲之瓶」，点「极星宝 梅金吉奥德」只显示卡名。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa13807_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa13807_after.lua)

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
