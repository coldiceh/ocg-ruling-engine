# 官方问答 10674

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10674&request_locale=ja)

涉及的卡为 云魔物-高层云(79703905)、限制苏生(27551)、攻击性云魔物(23639291)。

## 局面和处理

官方 10674：「云魔物-高层云」『这张卡表侧守备表示在场上存在的场合，这张卡破坏』和「限制苏生」『那只怪兽变成守备表示时，把那只怪兽和这张卡破坏』都是不入连锁的效果。对方上个回合发动的「限制苏生」特殊召唤的「云魔物-高层云」在自己回合的主要阶段从表侧攻击表示变成表侧守备表示时，由回合玩家选先适用哪一个；选高层云的效果先破坏的场合，可以发动「攻击性云魔物」。

## 修前表现

题面中的两张卡不能直接组成这个场面。[限制苏生](https://www.db.yugioh-card.com/yugiohdb/card_search.action?ope=2&cid=7636&request_locale=ja)只能复活攻击力 1000 以下的怪兽，[云魔物-高层云](https://www.db.yugioh-card.com/yugiohdb/card_search.action?ope=2&cid=7280&request_locale=ja)的攻击力是 1300。录像里先用「限制苏生」复活攻击力 0 的「混沌幻影」，再让它复制高层云的名字和效果并转为守备表示。此时两个破坏效果都要适用，可以在同一场面分别试[先处理怪兽](cases/choose-altus-first.json)和[先处理限制苏生](cases/choose-limit-reverse-first.json)。

修前：引擎总是先让「云魔物-高层云」自坏，再处理「限制苏生」的破坏，不询问；回合玩家选不了先适用「限制苏生」的破坏（那样怪兽和限制苏生一起被限制苏生的效果破坏，不能发动「攻击性云魔物」）。

## 改动

内核：自坏（EFFECT_SELF_DESTROY）在 operations.cpp 的 field::self_destroy 里处理；「限制苏生」的破坏是 processor.cpp 收集的持续处理（process_instant_event 收集、solve_continuous 处理）。改变表示形式时自坏的处理总是先排上，所以总是自坏在前。新加一个效果属性 EFFECT_FLAG2_CHOOSE_ORDER（effect.h、constant.lua），意思是『不入连锁的处理：同一玩家的几个这样的处理同时适用时，由那个玩家选先后』。self_destroy 要破坏带这个属性的卡时，如果同一玩家还有带这个属性、刚收集到还没开始处理的持续处理，就让这个玩家从这几张卡里选先处理哪个（选卡，提示『请选择要处理效果的卡』）：选自坏就照原来破坏；选另一个就这次先不破坏，那个处理完之后照常重新检查自坏（新加第 12 步）。同一玩家同时有两个以上带这个属性的持续处理时（题 6381），process_instant_event 把它们排在一起并做标记（field.h 新加 CHAIN_CHOOSE_ORDER），solve_continuous 处理到其中第一个时询问先后（新加第 5 步）。「云魔物-高层云」的自坏（c79703905.lua）和「限制苏生」『变成守备表示时破坏』的处理（c27551.lua）带上这个属性。分属双方的处理不询问，仍按原来先回合玩家、后非回合玩家。内核里不按卡号判断。

改动文件包括 `c27551.lua`、`c79703905.lua`、`constant.lua`、`effect.h`、`field.h`、`operations.cpp`、`processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa10674_before.yrp) | [Lua](qa10674_before.lua) | [JSON](cases/choose-altus-first.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa10674_after.yrp) | [Lua](qa10674_after.lua) | [JSON](cases/choose-altus-first.json) | [记录](after-observed.json.gz) |

修前引擎在记录中的决策位置无法继续执行同一操作。
回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「混沌幻影」从墓地到怪兽区的移动，修前发生 1 次，修后发生 2 次。修前录像停在原操作无法继续的地方。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 19 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
