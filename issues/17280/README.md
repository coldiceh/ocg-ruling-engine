# 官方问答 17280

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=17280&request_locale=ja)

涉及的卡为 刀神-不知火(57288064)、白骨王(36021814)、白骨王子(57473560)。

## 局面和处理

官方 17280：「刀神-不知火」的①（1 回合 1 次，以除外的 1 只自己的不死族怪兽为对象发动：那只怪兽回到卡组，对方场上攻击力在那只怪兽的攻击力以下的怪兽全部变成守备表示；对方回合也能发动）不能以「白骨王」等攻击力为「？」的不死族怪兽为对象。对方场上有攻击力 0 的表侧攻击表示怪兽的话，可以以「白骨王子」等攻击力 0 的不死族怪兽为对象（那只回到卡组，把攻击力 0 的表侧攻击表示怪兽变成守备表示）。

## 修前表现

修前：除外的白骨王（攻击力「？」）也出现在可选的对象里，可以选它回到卡组。

## 改动

脚本 c57288064.lua（刀神-不知火）：选对象的过滤 filter（原文件第 32–36 行）用『攻击力 >= 0』想排除攻击力「？」的怪兽，但取攻击力的 GetAttack 遇到「？」会返回 0（内核 libcard.cpp 的 card_get_attack 把负数当成 0），这个判断不起作用。改成看卡上印的攻击力（GetTextAttack，「？」是 -2）不小于 0（改第 34 行的 1 处）。

改动文件包括 `c57288064.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa17280_before.yrp) | [Lua](qa17280_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa17280_after.yrp) | [Lua](qa17280_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

打开候选卡列表。修前可以选「白骨王」，修后列表里没有它。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
