# 官方问答 6147

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=6147&request_locale=ja)

涉及的卡为 王家的财宝(63571750)、人造人-念力震慑者(77585513)、王宫的通告(51452091)。

## 局面和处理

官方 6147：①「王宫的通告」的效果适用中可以发动「王家的财宝」，但效果被无效，财宝不混进卡组，直接送去墓地。②「人造人-念力震慑者」的效果适用中，不能发动盖放的「王家的财宝」。③已经表侧混进卡组的「王家的财宝」的效果，不会被之后才发动的「王宫的通告」、之后才召唤的「人造人-念力震慑者」无效：抽到它时可以把墓地的卡加入手卡。

## 修前表现

修前：财宝已经表侧混进卡组以后，再上级召唤「人造人-念力震慑者」，之后抽到财宝时，它『抽到时把墓地的卡加入手卡』的效果不能发动（墓地的卡回收不了，财宝也留在手卡），和官方③不符。①②，以及③里「王宫的通告」的情形，修前就和官方一致。

## 改动

财宝『抽到时』的效果，是财宝处理时给自己登记的诱发效果（c63571750.lua 第 26–36 行）。念力震慑者的『陷阱卡不能发动』，是对手卡和魔法与陷阱区域的陷阱卡适用 EFFECT_CANNOT_TRIGGER（c77585513.lua 第 3–13 行）；内核 effect.cpp 的发动检查 is_activateable 只看『这张卡有没有受到 EFFECT_CANNOT_TRIGGER』，于是手卡里的财宝留下的这个效果也被挡住了。改法：新加两个效果属性（第二组属性，effect.h、constant.lua）。EFFECT_FLAG2_LINGERING：卡在之前的处理中给自己留下的效果，用它不算发动这张卡。EFFECT_FLAG2_ALLOW_LINGERING：用在 EFFECT_CANNOT_TRIGGER 上，表示这个『不能发动』只限制发动这张卡和它本来的效果，挡不住带 EFFECT_FLAG2_LINGERING 的效果。内核 is_activateable 检查 EFFECT_CANNOT_TRIGGER 的那一处（effect.cpp 第 344–346 行）改成：带 EFFECT_FLAG2_LINGERING 的效果，只有影响这张卡的 EFFECT_CANNOT_TRIGGER 全都带 EFFECT_FLAG2_ALLOW_LINGERING 时才不被挡（新函数 lingering_allowed，第 242–250 行）。财宝留下的抽到时效果带上 EFFECT_FLAG2_LINGERING；念力震慑者的『陷阱卡不能发动』（普通版，以及装备「电脑增幅器」后只限对方的版本，后者是前者的复制）带上 EFFECT_FLAG2_ALLOW_LINGERING。这是一般规则，不针对卡号；没有声明这两个属性的卡，判断和修前完全一样。陷阱卡本身的发动（包括从手卡发动）走的是另一处检查，没有改。

改动文件包括 `c63571750.lua`、`c77585513.lua`、`constant.lua`、`effect.cpp`、`effect.h`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa6147_before.yrp) | [Lua](qa6147_before.lua) | [JSON](cases/jinzo-summoned-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa6147_after.yrp) | [Lua](qa6147_after.lua) | [JSON](cases/jinzo-summoned-after.json) | [记录](after-observed.json.gz) |

修前引擎在记录中的决策位置无法继续执行同一操作。
回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「人造人－念力震慑者」已经登场。修前抽到的「王家的财宝」留在手中，修后财宝进入墓地，手中出现从墓地取回的怪兽。完整视频可分别看修前 7–9 秒和修后 7–10 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 9 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
