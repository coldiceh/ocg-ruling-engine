# 官方问答 18868

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=18868&request_locale=ja)

涉及的卡为 虚空之黑魔导师(85551711)、收缩(55713623)、强制脱出装置(94192409)。

## 局面和处理

官方 18868：用「虚空之黑魔导师」①在对方回合从手卡发动速攻魔法·陷阱卡时，先取除「虚空之黑魔导师」的 1 个超量素材，然后宣言发动想发动的那张卡。题目里的「收缩」是『以场上 1 只表侧表示怪兽为对象才能发动』的速攻魔法，照通常手续在发动时选择对象怪兽。（题包的另一个分支用取对象的陷阱「强制脱出装置」检查同样的手续。）

## 修前表现

修前：引擎先把「收缩」（或陷阱）放到魔法与陷阱区域、宣言发动，之后才取除「虚空之黑魔导师」的超量素材，再选对象。结果和官方一致，只是取除素材和放上场·宣言发动的先后反了。

## 改动

和题 18867 是同一处改动（内核 processor.cpp 的 add_chain，新加的效果属性 EFFECT_FLAG2_PERMIT_COST_FIRST 和连锁标记 CHAIN_PERMIT_CHOSEN，「虚空之黑魔导师」c85551711.lua 声明这个属性）：用带这个属性的许可从手卡发动时，先选格子、选许可、支付许可的代价（取除素材），然后才把卡放上场、宣言发动，再照通常手续取对象。询问的先后和修前一样。

改动文件包括 `c85551711.lua`、`constant.lua`、`processor.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa18868_before.yrp) | [Lua](qa18868_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa18868_after.yrp) | [Lua](qa18868_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

看取除超量素材的窗口。修前窗口打开时，「收缩」已从手卡放到后场。修后先选素材，再出现「收缩」的发动动画。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 6 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的场景、文件摘要和重放结果见 [replay.json](replay.json)。
