# 官方问答 9937

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=9937&request_locale=ja)

涉及的卡为 音响战士 合成器(49919798)、音响战士 贝司手(68933343)。

## 局面和处理

官方 9937：「音响战士 合成器」因自己的效果得到「音响战士 贝司手」的卡名和效果时，另一只「音响战士 合成器」发动效果不能以它为对象。

## 修前表现

修前：第二只「音响战士 合成器」发动复制效果时，可选的对象里有已经当作「音响战士 贝司手」的第一只「音响战士 合成器」。

## 改动

脚本 c49919798.lua 第 55 行排除『「音响战士 合成器」』时只看当前卡名；第一只的卡名已经变成「音响战士 贝司手」，所以没被排除。加上按卡本来的卡名也排除。

改动文件包括 `c49919798.lua`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa9937_before.yrp) | [Lua](qa9937_before.lua) | [JSON](cases/auto-b1-after.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa9937_after.yrp) | [Lua](qa9937_after.lua) | [JSON](cases/auto-b1-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

出现选卡窗口时，看鼠标指向的「音响战士 合成器」。修前它有黄色选框，修后没有。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前实操 MP4](before.mp4) · [修后实操 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修后实操 YRP](interactive-after.yrp)。使用上表同一侧的 Lua。要看鼠标打开的菜单，请看 MP4 或动图。

[录像文件信息](video.json)

本条有 2 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。上表原始 YRP 的两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。上表原始 YRP 对应的场景和文件信息见 [replay.json](replay.json)。
