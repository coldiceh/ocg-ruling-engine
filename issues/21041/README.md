# 官方问答 21041

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21041&request_locale=ja)

涉及的卡为 光之天穿 巴哈路蒂亚(53318263)。

## 局面和处理

官方 21041：对方从卡组把怪兽加入手卡时，自己手卡的 2 张「光之天穿 巴哈路蒂亚」的①（对方从卡组把怪兽加入手卡的场合才能发动：这张卡上级召唤）不能在同一连锁上都发动，只能发动其中 1 张。

## 修前表现

修前：第一张作为连锁 1 发动后，自己的连锁窗口里还给第二张，两张可以在同一连锁上发动。

## 改动

规则『从手卡发动、让这张卡自身召唤的诱发效果，同一连锁上只能发动 1 个』内核原来就有（field.cpp check_spself_from_hand_trigger），但它只认『检查过能否特殊召唤这张卡自身』的效果（EFFECT_STATUS_SPSELF），巴哈路蒂亚①是上级召唤自身，认不出来。之前试过在『能否通常召唤这张卡自身』的检查里也打这个标记，会误拦「绝神鸟 斯摩夫」①（『召唤 1 只斯摩夫怪兽』，候选里含它自己，官方 23413 说它可以和「影蜥蜴」同一连锁）。这次改成由脚本明确声明：新加效果属性 EFFECT_FLAG2_SUMMON_SELF（effect.h，constant.lua 同名常量），意思是『从手卡发动、通常召唤（上级召唤）这张卡自身的诱发效果』，check_spself_from_hand_trigger 把带这个属性的效果和特殊召唤自身的效果同样算（field.cpp 第 3660 行起）；巴哈路蒂亚的脚本 c53318263.lua 第 21–22 行给①带上这个属性。

改动文件包括 `c53318263.lua`、`constant.lua`、`effect.h`、`field.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa21041_before.yrp) | [Lua](qa21041_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa21041_after.yrp) | [Lua](qa21041_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这个局面下，修前可以选择「光之天穿 巴哈路蒂亚」，修后不能。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
