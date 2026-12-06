# 官方问答 10921

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10921&request_locale=ja)

涉及的卡为 彼岸的恶鬼 法尔法雷洛(36553319)、幻影骑士团 墓盾(51606429)、彼岸的恶鬼 斯卡尔米利奥内(84764038)。

## 局面和处理

官方 10921：「幻影骑士团 墓盾」发动后当作怪兽特殊召唤；它被「彼岸的恶鬼 法尔法雷洛」③除外到结束阶段。结束阶段它回到怪兽区域，但已经不能当作怪兽，所以马上被送去墓地。这时自己怪兽区域里的「彼岸的恶鬼 斯卡尔米利奥内」②（自己场上有「彼岸」怪兽以外的怪兽存在的场合，这张卡破坏）也马上适用，斯卡尔米利奥内被破坏。

## 修前表现

修前：墓盾回到怪兽区域后，引擎在同一步里就把它送去墓地，中间没有检查自坏，斯卡尔米利奥内留在场上（墓盾马上送墓这一点修前就和官方一致）。

## 改动

内核：operations.cpp move_to_field 里，暂时除外的卡回到怪兽区域时如果已不是怪兽，立刻按规则送去墓地，送墓之前没有自坏检查。改法：新加一个效果属性 EFFECT_FLAG2_SELFDES_ON_RETURN（第二标记字 0x00080000，effect.h、constant.lua），意思是『这个 EFFECT_SELF_DESTROY 在“暂时除外的卡回到怪兽区域、但已不能当作怪兽”的那一刻也检查一次』。move_to_field 在这种卡被送去墓地之前，先把双方怪兽区域里表侧表示、带这个属性的自坏效果此刻成立的卡放进自坏的处理（和 adjust_self_destroy_set 用同一个处理，伤害步骤中暂停自坏检查时也同样暂停），自坏先处理，然后回来的卡送去墓地。斯卡尔米利奥内的②（c84764038.lua）带上这个属性。内核里不按卡号判断。

改动文件包括 `c84764038.lua`、`constant.lua`、`effect.h`、`operations.cpp`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa10921_before.yrp) | [Lua](qa10921_before.lua) | [JSON](cases/auto-b2.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa10921_after.yrp) | [Lua](qa10921_after.lua) | [JSON](cases/auto-b2.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「彼岸的恶鬼 斯卡尔米利奥内」从怪兽区到墓地的移动，修前发生 0 次，修后发生 1 次。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 7 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
