# 官方问答 23524

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23524&request_locale=ja)

涉及的卡为 烙印丧失(10065487)、阿不思的落胤(68468459)、融合(24094653)。

## 局面和处理

官方 23524：「烙印丧失」的『这个回合的结束阶段，双方可以各自从自身的额外卡组把 1 只以「阿不思的落胤」为融合素材的融合怪兽特殊召唤』是「烙印丧失」的处理，在这个回合发动「烙印丧失」的玩家进行效果的发动·处理的时机进行。进行这个处理时，先由回合玩家选择是否从额外卡组特殊召唤，对方确认之后再选择是否特殊召唤。双方都特殊召唤的场合，2 只当作同时特殊召唤的怪兽处理。

## 修前表现

修前：双方都特殊召唤时分成两次特殊召唤，不算同时特殊召唤。

## 改动

「烙印丧失」脚本 c10065487.lua 结束阶段的处理（第 43–52 行）对回合玩家和对方各调用一次 Duel.SpecialSummon，分成了两次特殊召唤。改成两边都用逐只特殊召唤（SpecialSummonStep，第 62 行）放上场，双方都选完后一起完成（第 51 行 SpecialSummonComplete）。回合玩家先选、对方看到之后再选的顺序不变。

改动文件包括 `c10065487.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa23524_before.yrp) | [Lua](qa23524_before.lua) | [JSON](cases/auto-b2.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa23524_after.yrp) | [Lua](qa23524_after.lua) | [JSON](cases/auto-b2.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

为了在画面上区分「一次同时特殊召唤」和「分别特殊召唤两次」，这个演示局面加了一张「召唤电击」。它开局有一个指示物，「希望皇 霍普」登场后变成两个。结束阶段「烙印丧失」让双方各特殊召唤一只融合怪兽。修前又加两次，达到四个，「召唤电击」发动，两只怪兽都被送墓。修后只加一次，两只怪兽都留在场上。

| 修前 | 修后 |
|---|---|
| [![修前客户端回放](before.gif)](before.mp4) | [![修后客户端回放](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前客户端回放 YRP](qa23524_counter_before.yrp) · [修前 Lua](qa23524_counter_before.lua) · [修后客户端回放 YRP](qa23524_counter_after.yrp) · [修后 Lua](qa23524_counter_after.lua)

[带「召唤电击」的演示局面](summon-counter.json)。两段均由同一版萌卡客户端回放。修后录屏使用[改过的「烙印丧失」脚本](../../fixed/current/script/c10065487.lua)。

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的场景、文件摘要和重放结果见 [replay.json](replay.json)。
