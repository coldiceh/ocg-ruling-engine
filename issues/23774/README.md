# 官方问答 23774

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23774&request_locale=ja)

涉及的卡为 反转骰子(83241722)、胡出乱目(39454112)、No.7 幸运条纹人(82308875)。

## 局面和处理

官方 23774：「反转骰子」和「胡出乱目」的效果都适用中掷骰子时，不论两张卡的控制者是谁，先决定是否适用「反转骰子」，适用的话重新掷骰子。不适用「反转骰子」时，接着决定是否适用「胡出乱目」（适用「胡出乱目」之后不能再适用「反转骰子」）。用「反转骰子」重新掷骰子的场合，对重新掷出的结果决定是否适用「胡出乱目」。

## 修前表现

修前：引擎按回合玩家先、非回合玩家后的顺序处理这两张卡。回合玩家控制「胡出乱目」、非回合玩家控制「反转骰子」时，先问是否改点数，改完之后还会问是否重掷。另外重掷之后，「胡出乱目」会被问两次：一次对重新掷出的结果，一次对被重掷掉的那一次。

## 改动

内核：两张卡都是挂在『掷骰子之后』事件（EVENT_TOSS_DICE_NEGATE）上的持续处理，processor.cpp 的 process_instant_event 把它们分成回合玩家、非回合玩家两组依次处理。改法：新加一个效果属性 EFFECT_FLAG2_RETOSS（effect.h、constant.lua），意思是『从头重新掷骰子的处理』：带这个属性的处理排在同一事件的其他持续处理之前，不论控制者（process_instant_event）；它真的重新掷骰子时（operations.cpp 的 toss_dice），对上一次掷骰还没处理的其他处理标记为作废（field.h 新加的标记 CHAIN_SUPERSEDED），solve_continuous 跳过它们——它们会对新掷出的结果另外收到一次事件。「反转骰子」的处理带上这个属性（c83241722.lua）。这是一般规则，不针对卡号，目前只有「反转骰子」用它。

改动文件包括 `c83241722.lua`、`constant.lua`、`effect.h`、`field.h`、`operations.cpp`、`processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa23774_before.yrp) | [Lua](qa23774_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa23774_after.yrp) | [Lua](qa23774_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

原版中，引擎按回合玩家先、非回合玩家后的顺序处理这两张卡。两版回放的终局相同，处理经过可对照本页的记录。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 7 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。录像对应的场景和文件信息见 [replay.json](replay.json)。
