# 官方问答 21294

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21294&request_locale=ja)

涉及的卡为 电子界加速人(89238128)、电容跟踪杀人蝎(29716911)。

## 局面和处理

官方 21294：额外怪兽区域的「电子界加速人」所连接的「电容跟踪杀人蝎」宣言直接攻击时，因为它已经宣言了直接攻击，不能作为「电子界加速人」的『这个回合，那只怪兽在同 1 次战斗阶段中可以向怪兽作最多 2 次攻击』效果的对象；但可以作为『那只怪兽的攻击力直到回合结束时上升 2000』效果的对象。

## 修前表现

修前：「电容跟踪杀人蝎」宣言直接攻击时，「电子界加速人」的『向怪兽作最多 2 次攻击』效果也可以以它为对象发动。

## 改动

脚本 c89238128.lua 第 71 行的对象条件没有排除正在直接攻击、或这个回合已经直接攻击过的怪兽。加上这两项排除。

改动文件包括 `c89238128.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa21294_before.yrp) | [Lua](qa21294_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa21294_after.yrp) | [Lua](qa21294_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「电容跟踪杀人蝎」宣言直接攻击后，修前可以在「电子界加速人」的菜单选「多次攻击」并以杀人蝎为对象，这次直接攻击造成 2000 伤害。修后只剩「攻击力上升」，杀人蝎的攻击力变成 4000，这次攻击造成 4000 伤害。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa21294_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa21294_after.lua)

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
