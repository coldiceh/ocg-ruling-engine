# 官方问答 11296

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=11296&request_locale=ja)

涉及的卡为 恶魔的手镜(58607704)、二重电光(33846209)。

## 局面和处理

官方 11296：对方以场上的魔法·陷阱卡为对象发动「二重电光」时，可以连锁发动「恶魔的手镜」，把「二重电光」的对象改成场上的怪兽卡，并把那只怪兽破坏。

## 修前表现

修前：「恶魔的手镜」选新对象时只列出场上的魔法·陷阱卡，同样是「二重电光」正确对象的怪兽不在可选之列。

## 改动

脚本 c58607704.lua 第 23 行把新对象限定为魔法·陷阱卡。卡文是『转移到另外的正确的对象』，去掉这个限定，只要是那张魔法卡的正确对象就能选。

改动文件包括 `c58607704.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa11296_before.yrp) | [Lua](qa11296_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa11296_after.yrp) | [Lua](qa11296_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

出现选卡窗口时，看鼠标指向的「精灵剑士」。修前它没有黄色选框，修后可以选。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
