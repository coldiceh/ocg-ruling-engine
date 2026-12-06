# 官方问答 18091

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=18091&request_locale=ja)

涉及的卡为 无形阵·假面(23160024)、无形噬体·傲慢(6283472)、无形噬体·怠惰(32687071)、神之宣告(41420027)。

## 局面和处理

官方 18091：把自己怪兽区域的「无形噬体·傲慢」解放，上级召唤「无形噬体·怠惰」，这次上级召唤被对方发动的「神之宣告」无效了。祭品「无形噬体」怪兽已经被解放，所以「无形阵·假面」②（自己场上的「无形噬体」怪兽每次被解放，自己抽 1 张）照样适用、抽 1 张；时间点是「神之宣告」处理完之后马上抽。姊妹问答 18090 说明了没有被无效的情形：在上级召唤成功的时候马上抽。

## 修前表现

修前：解放祭品的一瞬间引擎就让「无形阵·假面」抽了卡，那时候召唤还在进行，对方还没有发动「神之宣告」的机会；也就是抽卡发生在「神之宣告」之前，而不是之后。没被无效时也是解放的一刻就抽，而不是召唤成功时抽。

## 改动

内核：「无形阵·假面」②是带延后标记（EFFECT_FLAG_DELAY）的持续处理（EFFECT_TYPE_CONTINUOUS）。引擎只在连锁处理中或另一个延后处理进行中才把这类处理延后（processor.cpp 的 process_instant_event、process_single_event），通常召唤的手续进行中不算，所以解放祭品时立刻执行。改法：新加一个效果属性 EFFECT_FLAG2_DELAY_DURING_SUMMON（第二标记字 0x00100000，effect.h、constant.lua），意思是『这个延后处理在通常召唤（含上级召唤）进行中被触发时也要延后』：通常召唤的手续进行中（core.summon_depth 不为 0，也就是选祭品、解放祭品、执行召唤手续的这一段）触发的、带这个属性的处理放进延后列表（process_instant_event、process_single_event 的判断各加一个条件）；召唤成功时（operations.cpp summon 第 16 步，紧接着『召唤成功』的消息）或召唤没有成功而结束时（第 14 步）执行延后列表里的处理，做法和 solve_chain 在一个连锁处理完后做的一样（新加的小函数 apply_delayed_continuous_after_summon）。召唤被「神之宣告」这类连锁无效的场合，那条连锁处理完时引擎本来就会执行延后列表，所以正好是『神之宣告处理完之后马上抽』。「无形阵·假面」②的处理带上这个属性（c23160024.lua）。内核里不按卡号判断。

改动文件包括 `c23160024.lua`、`constant.lua`、`effect.h`、`operations.cpp`、`processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa18091_before.yrp) | [Lua](qa18091_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa18091_after.yrp) | [Lua](qa18091_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

原版中，解放祭品的一瞬间引擎就让「无形阵·假面」抽了卡，那时候召唤还在进行，对方还没有发动「神之宣告」的机会；也就是抽卡发生在「神之宣告」之前，而不是之后。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 5 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
