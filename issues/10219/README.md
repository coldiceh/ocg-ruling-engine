# 官方问答 10219

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10219&request_locale=ja)

涉及的卡为 生命力吸收魔术(99517131)、芳香法师-茉莉(96789758)。

## 局面和处理

官方 10219：「生命力吸收魔术」处理时，『把场上全部里侧守备表示怪兽变成表侧表示』和『自己按场上效果怪兽的数量每只回复 400 基本分』当作同时进行。因此被它翻成表侧表示的「芳香法师-茉莉」，在「生命力吸收魔术」处理完之后，『1回合1次，自己基本分回复的场合发动，从卡组抽 1 张』的效果会发动并处理（另开一条连锁）。

## 修前表现

修前：被「生命力吸收魔术」翻开的「芳香法师-茉莉」不会发动抽卡效果，也不会抽卡。

## 改动

内核：被正在处理的效果翻成表侧表示的怪兽，引擎要等这个效果处理完才让它的效果生效（operations.cpp change_position 把它放进 delayed_enable_set，processor.cpp solve_chain 在处理完后才启用）；同一处理中紧接着发生的回复，在收集诱发效果时（processor.cpp process_instant_event）因为茉莉的效果还没生效而被跳过。改法：新加一个效果代码 EFFECT_TRIGGER_BEFORE_ENABLED（940，effect.h、constant.lua），意思是『这张卡和之后的事件在同一处理中表侧出现在场上，效果还没生效；它的诱发效果照样能对这些事件发动，其他效果（持续效果等）仍不适用于这些事件』。process_instant_event 收集场上的诱发效果（必发、选发两处）时，表侧表示且带这个效果的卡也算。这个效果由『同时进行这两件事』的那张卡在那一刻给与：「生命力吸收魔术」的脚本（c99517131.lua）在翻开之后、回复之前，给这次翻成表侧表示的怪兽各加一个，回复完马上取消。内核里不按卡号判断。

改动文件包括 `c99517131.lua`、`constant.lua`、`effect.h`、`processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa10219_before.yrp) | [Lua](qa10219_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa10219_after.yrp) | [Lua](qa10219_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这次处理里，「芳香法师-茉莉」的效果修前发动 0 次，修后发动 1 次。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 6 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
