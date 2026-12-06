# 官方问答 16538

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16538&request_locale=ja)

涉及的卡为 禁忌之壶(91501248)、无效(80863132)。

## 局面和处理

官方 16538：「禁忌之壶」的效果选了『自己从卡组抽 2 张』来发动时，可以连锁发动「无效」（抽卡的效果发动时才能发动的反击陷阱）；选其他三个效果发动时不能连锁「无效」。另外「无效」不能在伤害步骤发动，所以禁忌之壶的效果在伤害步骤发动时也不能连锁。

## 修前表现

修前：禁忌之壶在主要阶段反转、选了抽 2 张的效果发动后，对方盖放的「无效」不出现在可以连锁的卡里；同一位置用抽卡的魔法卡代替时「无效」可以连锁。

## 改动

「无效」的脚本 c80863132.lua 第 12 行要求被连锁的效果带有『以玩家为对象』的属性（EFFECT_FLAG_PLAYER_TARGET）才算抽卡的效果。「禁忌之壶」的脚本 c91501248.lua 四个效果共用一个发动，属性只写了 EFFECT_FLAG_DELAY；选抽 2 张时（第 47–51 行）虽然登记了抽卡的玩家和张数，却没有带上这个属性。改法：选抽 2 张时把属性设为 EFFECT_FLAG_DELAY+EFFECT_FLAG_PLAYER_TARGET，选其他三个效果时设回 EFFECT_FLAG_DELAY。按所选效果设置属性是脚本里已有的写法。

改动文件包括 `c91501248.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa16538_before.yrp) | [Lua](qa16538_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa16538_after.yrp) | [Lua](qa16538_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「禁忌之壶」选择抽卡效果后，修前还能连锁「神之通告」，点「无效」只显示卡名。修后点「无效」出现「发动」。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa16538_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa16538_after.lua)

[录像文件信息](video.json)

本条有 6 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
