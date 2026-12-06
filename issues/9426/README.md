# 官方问答 9426

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=9426&request_locale=ja)

涉及的卡为 太阳龙 因蒂(39823987)、转生的预言(46652477)、月影龙 基利亚(66818682)。

## 局面和处理

官方 9426：「太阳龙 因蒂」②的怪兽效果，不当作在墓地等特定的地方发动的效果。像提问那样，从场上被破坏送去墓地之后回到了额外卡组的场合，也可以发动因蒂的②；这种场合，不当作额外卡组的「太阳龙 因蒂」发动了怪兽效果。

## 修前表现

修前：因蒂②是它被破坏时以玩家名义登记（Duel.RegisterEffect）的效果，发动时引擎把发动位置记成因蒂当时所在的地方：回到额外卡组时记成从额外卡组发动，留在墓地时记成从墓地发动。能发动、能苏生「月影龙 基利亚」这一点修前就对。

## 改动

内核：连锁记录的发动位置在 field.cpp 的 chain::set_triggering_state 里按处理这个效果的卡当时的位置记（以玩家名义登记的效果，处理它的卡就是产生它的卡）；effect.cpp 的 effect::set_activate_location 同样。新加效果属性 EFFECT_FLAG2_NO_ACTIVATION_LOCATION（effect.h、constant.lua），意思是『以玩家名义登记的效果，不当作在任何地方（包括产生它的卡所在的地方）发动』：带这个属性、而且是以玩家名义登记（EFFECT_FLAG_FIELD_ONLY）的效果，发动位置记成『无』（0），连锁信息 CHAININFO_TRIGGERING_LOCATION 和 Effect.GetActivateLocation 都是 0，不和墓地、额外卡组等任何地方相符。「太阳龙 因蒂」②登记时带上这个属性（c39823987.lua）。内核里不按卡号判断，没带属性的效果不变。

改动文件包括 `c39823987.lua`、`constant.lua`、`effect.cpp`、`effect.h`、`field.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa9426_before.yrp) | [Lua](qa9426_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa9426_after.yrp) | [Lua](qa9426_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这次处理里，「太阳龙 因蒂」的效果修前发动 1 次，修后发动 0 次。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 6 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
