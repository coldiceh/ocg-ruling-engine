# 官方问答 6878

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=6878&request_locale=ja)

涉及的卡为 嵌合要塞龙(79229522)、宏观宇宙(30241314)、人造人-念力震慑者(77585513)、电子龙(70095154)、机关炮装甲车(2311603)。

## 局面和处理

官方 6878：「宏观宇宙」的效果被「人造人-念力震慑者」的效果无效的状况下，那只「人造人-念力震慑者」被送去墓地的场合，仍会被「宏观宇宙」的效果除外。所以「宏观宇宙」和「人造人-念力震慑者」都在场上表侧表示存在时，不能把这只「人造人-念力震慑者」送去墓地来从额外卡组特殊召唤「嵌合要塞龙」。

## 修前表现

修前：自己场上有「电子龙」「人造人-念力震慑者」，魔法与陷阱区域有被念力震慑者无效的「宏观宇宙」时，可以把这两只送去墓地特殊召唤「嵌合要塞龙」；实际执行时两只都被除外，召唤照样成功。

## 改动

内核 card.cpp：判断『能否作为代价送去墓地』（is_capable_cost_to_grave）时，只看当前生效的『送去墓地的卡改为…』效果；而真正移动卡片时（field::send_to）会先让移动中的卡自己的场上效果失效再决定去向，所以只被这张卡无效的「宏观宇宙」会重新适用，两处不一致。改成：新增 is_grave_redirect_freed_by_leaving()（card.cpp 第 2346 行起，声明在 card.h 第 326 行）——这张卡在场上，且某个『送去墓地的卡改为…』的场上效果只是因为这张卡自己的场上无效效果才失效时，视为这张卡送不到墓地；在 is_capable_cost_to_grave 里调用（第 3919–3920 行）。

改动文件包括 `card.cpp`、`card.h`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa6878_before.yrp) | [Lua](qa6878_before.lua) | [JSON](cases/review-jinzo-negates-still-cannot.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa6878_after.yrp) | [Lua](qa6878_after.lua) | [JSON](cases/review-jinzo-negates-still-cannot.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

这个局面下，修前可以特殊召唤「嵌合要塞龙」，修后不能。选择窗口另有实操录像。

[修前录像](before.mp4) · [修后录像](after.mp4)

也可查看实际操作的[修前录像](interactive_before.mp4)和[修后录像](interactive_after.mp4)。

下面的动图来自两段实际操作录像。

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 4 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。两版终局相同。请在配套残局中按场景操作，对照两侧的选择窗口和观察记录。录像对应的场景和文件信息见 [replay.json](replay.json)。
