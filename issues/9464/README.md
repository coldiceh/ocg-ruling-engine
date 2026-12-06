# 官方问答 9464

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=9464&request_locale=ja)

涉及的卡为 黑面波波(76218643)、自然调整(62896588)。

## 局面和处理

官方 9464：因「自然调整」等效果而当作调整的怪兽衍生物从场上离开时，「黑面波波」的效果也会发动，回复基本分。

## 修前表现

修前：被「自然调整」变成调整的衍生物从场上离开时，「黑面波波」的回复效果不发动。

## 改动

脚本 c76218643.lua 第 30 行在卡离场之后才查它是不是调整；由效果赋予的调整身份在离场时已经失去。改成查它在场上时的种类。

改动文件包括 `c76218643.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa9464_before.yrp) | [Lua](qa9464_before.lua) | [JSON](cases/auto-a.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa9464_after.yrp) | [Lua](qa9464_after.lua) | [JSON](cases/auto-a.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

自己的基本分修前为 8000，修后为 8800。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 3 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
