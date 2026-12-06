# 官方问答 14611

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14611&request_locale=ja)

涉及的卡为 圣骑士 贝德维尔(30575681)、怀抱圣剑的王后 桂妮薇儿(19748583)。

## 局面和处理

官方 14611：「圣骑士 贝德维尔」②（这张卡在场上表侧表示存在期间只有 1 次，以场上 1 张「圣剑」装备魔法卡和可以装备那张卡的 1 只怪兽为对象发动：那张装备魔法卡给作为正确对象的那只怪兽移转装备；对方回合也能发动）要移转的装备魔法卡，不能选当作装备魔法卡的「怀抱圣剑的王后 桂妮薇儿」。

## 修前表现

修前：桂妮薇儿用自己的效果当作装备魔法卡装备后，贝德维尔可以选它为对象、把它移转给别的怪兽。

## 改动

脚本 c30575681.lua（圣骑士 贝德维尔）：选要移转的装备卡的过滤 eqfilter1（原文件第 42–45 行）只查了卡名带「圣剑」、正装备着怪兽；桂妮薇儿的卡名也带「圣剑」，当作装备魔法卡装备时就被算了进去。改成再要求它原本就是装备魔法卡（GetOriginalType 带装备魔法类别，改第 43 行的 1 处）。

改动文件包括 `c30575681.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa14611_before.yrp) | [Lua](qa14611_before.lua) | [JSON](cases/auto-a-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa14611_after.yrp) | [Lua](qa14611_after.lua) | [JSON](cases/auto-a-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「圣骑士 贝德维尔」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
