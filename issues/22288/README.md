# 官方问答 22288

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22288&request_locale=ja)

涉及的卡为 DDD 深渊王 比尔伽美斯(9024198)、DDD 反骨王 列奥尼达(92536468)、DDD 坏薙王 深渊末日神(74069667)。

## 局面和处理

官方 22288：用「DDD 深渊王 比尔伽美斯」的怪兽效果（从卡组把 2 只卡名不同的「DD」灵摆怪兽放到自己的灵摆区，自己受到 1000 伤害）把「DDD 反骨王 列奥尼达」放到灵摆区的场合，也可以就这次 1000 伤害发动列奥尼达的灵摆效果（自己受到效果伤害时才能发动：这张卡破坏，这个回合给与基本分伤害的效果变成回复基本分的效果）。同一张卡的姊妹问答 22890：同样放上去的「GO-DDD 神零王 零神·零儿」①（持续效果，让伤害变成 0）要在比尔伽美斯的效果处理完之后才适用，这次 1000 伤害照样受到。

## 修前表现

修前：被比尔伽美斯放到灵摆区的列奥尼达，对这次 1000 伤害不能发动灵摆效果（引擎根本不问）。

## 改动

比尔伽美斯的脚本（c9024198.lua）为了让放上去的卡的持续效果不适用于这次伤害（官方 22890），放置时先不让卡的效果生效，受到伤害之后才生效；于是内核收集诱发效果时（processor.cpp process_instant_event）列奥尼达的效果还没生效，被跳过。改法：用题 10219 加的内核能力——效果代码 EFFECT_TRIGGER_BEFORE_ENABLED（940）：表侧表示、带这个效果的卡，效果还没生效时诱发效果也能收到事件，持续效果仍不适用。比尔伽美斯的脚本在两张卡放好之后、受到伤害之前给它们各加一个这个效果，受到伤害之后马上取消，其余不变（两张卡仍在伤害之后才生效）。内核改动和题 10219 完全相同（effect.h、constant.lua、processor.cpp 同样几行），内核里不按卡号判断。

改动文件包括 `c9024198.lua`、`constant.lua`、`effect.h`、`processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa22288_before.yrp) | [Lua](qa22288_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa22288_after.yrp) | [Lua](qa22288_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

修后的询问框点名「DDD 反骨王 列奥尼达」，询问是否发动它的效果。修前在对应时点没有这次点名询问。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 7 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
