# 脚本问题 900006

此编号用于记录卡片脚本问题，没有对应的官方问答编号。

涉及的卡为 二重巴塞舞姿(79997591)、魔物狩人(1184620)、荒野盗龙(1784619)、硬毛鼠(549481)。

## 局面和处理

扫描发现 6（没有对应的官方问答）：「二重巴塞舞姿」（通常陷阱，①：对方怪兽向自己场上的表侧攻击表示怪兽攻击宣言时才能发动，给与对方为攻击对象怪兽的攻击力数值的伤害，那只对方怪兽的攻击变成向自己的直接攻击，那只自己怪兽在下次的自己回合可以直接攻击）。同一次攻击宣言时连锁发动 2 张：后发动的那张先处理，攻击已经变成直接攻击；先发动的那张处理时已经没有攻击对象，这时它不应出现脚本错误。

## 修前表现

修前：后发动的那张处理完后，先发动的那张处理时引擎报脚本错误（c79997591.lua 第 23 行 attempt to index a nil value (local 'bt')）。局面 two-copies-chained.json：第 1 回合通常召唤 1 只怪兽、盖放 2 张「二重巴塞舞姿」；第 2 回合对方通常召唤怪兽向它攻击，连锁发动这 2 张。

## 改动

「二重巴塞舞姿」脚本 c79997591.lua 第 23 行，处理时用 Duel.GetAttackTarget() 取攻击对象，没考虑“已经没有攻击对象”（攻击已被变成直接攻击）的情况，直接对空值调用 IsRelateToBattle。改成先判断攻击对象存在（if not (bt and bt:IsRelateToBattle() and bt:IsControler(tp)) then return end），没有攻击对象时和这一行原本对“攻击对象已不在战斗中”的处理一样，什么也不做。

改动文件包括 `c79997591.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa900006_before.yrp) | [Lua](qa900006_before.lua) | [JSON](cases/two-copies-chained.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa900006_after.yrp) | [Lua](qa900006_after.lua) | [JSON](cases/two-copies-chained.json) | [记录](after-observed.json.gz) |

修前回放会重现原版脚本报错。
回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

原版中，后发动的那张处理完后，先发动的那张处理时引擎报脚本错误（c79997591.lua 第 23 行 attempt to index a nil value (local 'bt')）。修前录像停在原操作无法继续的地方。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
