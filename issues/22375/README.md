# 官方问答 22375

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22375&request_locale=ja)

涉及的卡为 元素英雄 宏伟侠(36841733)、元素英雄 星云新宇侠(40080312)、电子终结龙(1546123)、星级变化(63485233)。

## 局面和处理

官方 22375：「元素英雄 宏伟侠」②特殊召唤的「元素英雄 星云新宇侠」不能攻击等级在自身（9 星）以下的怪兽。它向 10 星的「电子终结龙」攻击宣言后，对方发动「星级变化」让电子终结龙的等级下降 1 星、变成 9 星：这次攻击不能进行，发生战斗卷回。

## 修前表现

修前：电子终结龙降到 9 星后引擎不卷回，照常进行伤害计算，星云新宇侠被电子终结龙战斗破坏。

## 改动

「宏伟侠」脚本 c36841733.lua 第 94 行把『不能攻击自身等级以下的怪兽』写成了『不能选为攻击对象』（EFFECT_CANNOT_SELECT_BATTLE_TARGET）。内核在攻击宣言后重新核对攻击对象时（field.cpp 的 get_attack_target，select_target 为假的那条路）故意不看这种效果，这对『不能选为攻击对象』是对的：官方 10015「幻影雾剑」、13029「No.82 心园小龙」规定，攻击对象选定后才适用的『不能选为攻击对象』不引起卷回。所以不能让这种效果一律引起卷回，要把两种限制分开。内核新加一个效果代码 EFFECT_CANNOT_ATTACK_MONSTER（编号 900，effect.h；constant.lua 里加同名常量），意思是『这只怪兽不能攻击 value(e,c) 为真的怪兽』，写法和 EFFECT_CANNOT_SELECT_BATTLE_TARGET 一样（单体效果挂在攻击的怪兽上，value 判断对方的怪兽），区别是 get_attack_target 不论在选攻击对象时还是攻击宣言后重新核对时都检查它，所以攻击宣言后对象变得符合条件就会卷回（和『只能攻击某怪兽』EFFECT_ONLY_ATTACK_MONSTER 的地位一样）；card.cpp 的 is_capable_be_battle_target（脚本里的 Card.IsCanBeBattleTarget）也把它算进去。卡文是『不能攻击（某类）怪兽』的卡都可以用这个代码；卡文是『不能选为攻击对象』的仍用原来的代码。这次只把「宏伟侠」第 94 行改用它。本修复版新加的效果代码从 900 起编号，避开上游以后会用的号（上游脚本的 constant.lua 已经把 381 用作别的意思）。

改动文件包括 `c36841733.lua`、`constant.lua`、`card.cpp`、`effect.h`、`field.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22375_before.yrp) | [Lua](qa22375_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22375_after.yrp) | [Lua](qa22375_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「元素英雄 星云新宇侠」只在修后出现在自己的怪兽区。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 9 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
