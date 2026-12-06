# Q&A 23505

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 卡组封锁(1149109)、魔术礼帽(81210420)、混沌礼帽(2372506) |
| 官方页面 | [Q&A 23505](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23505&request_locale=ja) |
| 改动的文件 | c1149109.lua |

## 官方裁定

官方 (B)：卡组封锁『也不能从卡组把怪兽特殊召唤』的效果适用中，魔术礼帽和混沌礼帽都能发动。（官方没写理由；从卡文看，两张礼帽从卡组特殊召唤的是魔法·陷阱卡，而卡组封锁只禁止从卡组特召怪兽。同题另两问——化石恐龙 肿头龙②适用中两张都不能发动、核成龙①适用中魔术礼帽能发动而混沌礼帽不能——引擎本来就一致，没动。）

原文关键句：「(A)発動できません。」

## 现状（修前）

修前（sim-latest 原引擎）：23505-c 对方战斗阶段攻击宣言时的连锁窗口里，自己能发动无关的强欲之瓶，但盖着的魔术礼帽不在可发动列表里（probe=absent）；23505-d 对方发动通常魔法强欲之壶时的连锁窗口里，盖着的混沌礼帽不在可发动列表里（absent）。去掉卡组封锁的对照局，两张都能发动。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa23505-c_before.yrp](qa23505-c_before.yrp)、[qa23505-d_before.yrp](qa23505-d_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

卡组封锁脚本 script/c1149109.lua 第 19–24 行的 e3（EFFECT_CANNOT_SPECIAL_SUMMON，SetTargetRange(LOCATION_DECK,LOCATION_DECK)）没设 target，于是对双方卡组里的每一张卡都适用，魔法·陷阱卡也算在内。两张礼帽的 spfilter（c81210420.lua 第 20–22 行、c2372506.lua 第 24–27 行）对卡组里的魔法·陷阱卡调用 Card.IsCanBeSpecialSummoned；内核 field.cpp 第 3232 行（is_player_can_spsummon 开头）和 card.cpp 第 3524 行（is_can_be_special_summoned）检查到这张卡受 EFFECT_CANNOT_SPECIAL_SUMMON 影响就返回 false，于是 target 的 chk==0 判定失败，礼帽不能发动。卡文只禁止『从卡组把怪兽特殊召唤』，所以给 e3 加 target，只对卡组里的怪兽卡适用：e3:SetTarget(aux.TargetBoolFunction(Card.IsType,TYPE_MONSTER))。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c1149109.lua
+++ b/script/c1149109.lua
@@ -21,6 +21,7 @@
 	e3:SetRange(LOCATION_SZONE)
 	e3:SetCode(EFFECT_CANNOT_SPECIAL_SUMMON)
 	e3:SetTargetRange(LOCATION_DECK,LOCATION_DECK)
+	e3:SetTarget(aux.TargetBoolFunction(Card.IsType,TYPE_MONSTER))
 	c:RegisterEffect(e3)
 end
 function c1149109.target(e,tp,eg,ep,ev,re,r,rp,chk)
```

## 修后

- 录像：[qa23505-c_after.yrp](qa23505-c_after.yrp)、[qa23505-d_after.yrp](qa23505-d_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
