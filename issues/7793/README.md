# 官方问答 7793

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=7793&request_locale=ja)

涉及的卡为 火车(52512994)。

## 局面和处理

官方 7793：场上有融合·同调·超量·连接怪兽时，特殊召唤成功的「火车」的效果也会发动，「火车」以外的双方怪兽回到持有者的卡组，但融合·同调·超量·连接怪兽不是回卡组而是回额外卡组。所以计算『原本种族是不死族的表侧表示怪兽回到卡组』的数量时，不算没有回到卡组的融合·同调·超量·连接怪兽。（一只原本是不死族的表侧怪兽都没有回到卡组的话，「火车」的攻击力结果是 0。）

## 修前表现

修前：回到额外卡组的不死族融合·同调·超量·连接怪兽也被算进去，每只让「火车」的攻击力多 1000。

## 改动

「火车」脚本 c52512994.lua 第 43 行：计数的条件是回到『卡组或额外卡组』（LOCATION_DECK+LOCATION_EXTRA）。改成只算回到卡组（LOCATION_DECK）的。

改动文件包括 `c52512994.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa7793_before.yrp) | [Lua](qa7793_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa7793_after.yrp) | [Lua](qa7793_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「火车」的攻击力修前为 3000，修后为 2000。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 10 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
