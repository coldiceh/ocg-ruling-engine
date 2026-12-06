# Q&A 16130

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 封魔之矢(97120394)、龙骑兵团-士兵(81661951)、龙骑兵团-黑枪龙(13361027)、苦纹样的土像(23626223) |
| 官方页面 | [Q&A 16130](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16130&request_locale=ja) |
| 改动的文件 | c97120394.lua |

## 官方裁定

封魔之矢①适用的回合，直到回合结束双方都不能发动魔法·陷阱卡（卡的发动和效果的发动都不行）。但苦纹样的土像在怪兽区域、作为陷阱怪兽发动的③（自己魔陷区的卡在怪兽区域特殊召唤时破坏场上1张卡）属于怪兽效果，所以即使封魔之矢的效果在适用中，龙骑兵团-士兵把魔陷区的龙骑兵团-黑枪龙特殊召唤时，苦纹样的土像的③也能照常发动。

## 现状（修前）

修前引擎：封魔之矢在战斗阶段开始时发动并结算后，主要阶段2用龙骑兵团-士兵把魔陷区（龙骑兵团-指挥官装备着的）龙骑兵团-黑枪龙特殊召唤，苦纹样的土像③的诱发不询问、不能发动，直接回到空闲菜单，对方的兵主部留在场上。对照局（不发动封魔之矢）同样操作会询问是否发动③。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa16130_before.yrp](qa16130_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c97120394.lua:33 封魔之矢的限制值函数 aclimit 写成 return re:IsActiveType(TYPE_SPELL+TYPE_TRAP)。内核 src/core/effect.cpp:861-868 effect::get_active_type() 对场上发动的效果返回持有者当前的卡片类型；苦纹样的土像经 AddMonsterAttribute(TYPE_EFFECT+TYPE_TRAP) 特殊召唤后类型是 怪兽+效果+陷阱，所以它的③在 Effect.IsActiveType（src/core/libeffect.cpp:497-502，按位与）下也算 TYPE_TRAP，被 EFFECT_CANNOT_ACTIVATE 当成陷阱效果封住。按官方裁定，陷阱怪兽在怪兽区域发动的效果是怪兽效果，不该被『不能发动魔法·陷阱卡的效果』限制。修法：aclimit 改为 re:IsActiveType(TYPE_SPELL+TYPE_TRAP) and not re:IsActiveType(TYPE_MONSTER)；卡的发动（发动时还是陷阱/魔法卡类型）、灵摆区效果（类型是 灵摆+魔法）、作为装备卡的怪兽（类型改成 装备+魔法）都不含 TYPE_MONSTER，仍被封住。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c97120394.lua
+++ b/script/c97120394.lua
@@ -30,5 +30,5 @@
 	Duel.RegisterEffect(e1,tp)
 end
 function c97120394.aclimit(e,re,tp)
-	return re:IsActiveType(TYPE_SPELL+TYPE_TRAP)
+	return re:IsActiveType(TYPE_SPELL+TYPE_TRAP) and not re:IsActiveType(TYPE_MONSTER)
 end
```

## 修后

- 录像：[qa16130_after.yrp](qa16130_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
