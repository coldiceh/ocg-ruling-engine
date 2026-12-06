# 官方问答 13882

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13882&request_locale=ja)

涉及的卡为 角笛粉碎(93396832)、升天之角笛(98069388)。

## 局面和处理

官方 13882：怪兽反转召唤时发动的「升天之角笛」，不是“让怪兽的召唤·特殊召唤无效”的效果，所以这个场合不能对它连锁发动「角笛粉碎」。

## 修前表现

修前：对无效反转召唤的「升天之角笛」，引擎让玩家连锁发动「角笛粉碎」。

## 改动

「角笛粉碎」脚本 c93396832.lua 第 13–18 行（发动条件）只看发动的效果是否属于“无效召唤”一类，没有区分它无效的是哪种召唤，所以无效反转召唤的效果也被算进去了。加上条件：无效反转召唤的效果不算。对照：「升天之角笛」无效通常召唤时，照常可以连锁「角笛粉碎」。

改动文件包括 `c93396832.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa13882_before.yrp) | [Lua](qa13882_before.lua) | [JSON](cases/auto-b1.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa13882_after.yrp) | [Lua](qa13882_after.lua) | [JSON](cases/auto-b1.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

连锁询问时看「角笛粉碎」的黄色选框。修前可以选它发动，修后这张卡没有选框。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
