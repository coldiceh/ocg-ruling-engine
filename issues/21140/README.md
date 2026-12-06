# Q&A 21140

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | V-LAN多头蛇(13536606)、虚无空间(5851097)、连接弟子(32995276) |
| 官方页面 | [Q&A 21140](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21140&request_locale=ja) |
| 改动的文件 | c13536606.lua |

## 官方裁定

官方回答：V-LAN多头蛇②以连接弟子为对象发动、被连锁虚无空间时，V-LAN多头蛇的效果是在虚无空间①（只要这张卡在魔陷区存在，双方不能特殊召唤怪兽）已经适用的状态下处理。『那只怪兽解放』照常适用（连接弟子被解放）；『那个连接标记数量的「V-LAN衍生物」在自己场上特殊召唤』不适用；即使这样，『这个回合自己不能把连接标记数量和作为对象的怪兽相同的怪兽特殊召唤』仍然适用（本题对象连接弟子是连接1，所以本回合不能特殊召唤连接标记数量为1的怪兽）。

## 现状（修前）

修前引擎：连接弟子被解放、没有出衍生物，这两点和官方一致；但限制没有登记。之后用旋风破坏虚无空间，P0 仍然可以把连接1的连接蜘蛛(98978921)从额外卡组连接召唤（探测结果 present；修前录像里实际以数字机灵为素材把连接蜘蛛连接召唤到左边的额外怪兽区）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21140_before.yrp](qa21140_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c13536606.lua 的 c13536606.tkop（第50–72行）：解放成功后，第55行 `if ft<ct or (ft>1 and Duel.IsPlayerAffectedByEffect(tp,59822133)) then return end` 和第56行 `if not Duel.IsPlayerCanSpecialSummonMonster(tp,13536607,...) then return end` 在衍生物不能特殊召唤时直接 return，整个函数结束，跳过了第63–71行登记限制（EFFECT_CANNOT_SPECIAL_SUMMON，Label=对象的连接标记数，splimit 用 IsLink 判断）的代码。虚无空间适用时第56行的 IsPlayerCanSpecialSummonMonster 为 false，于是限制没登记。修法：两处 return 改成只包住生成衍生物那一段的 if（条件原样保留），不管衍生物能不能特殊召唤，函数都会走到后面的限制登记。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c13536606.lua
+++ b/script/c13536606.lua
@@ -52,13 +52,14 @@
 	local ct=tc:GetLink()
 	if tc:IsRelateToEffect(e) and not tc:IsImmuneToEffect(e) and Duel.Release(tc,REASON_EFFECT)>0 then
 		local ft=Duel.GetLocationCount(tp,LOCATION_MZONE)
-		if ft<ct or (ft>1 and Duel.IsPlayerAffectedByEffect(tp,59822133)) then return end
-		if not Duel.IsPlayerCanSpecialSummonMonster(tp,13536607,0,TYPES_TOKEN_MONSTER,0,0,1,RACE_CYBERSE,ATTRIBUTE_LIGHT) then return end
-		for i=1,ct do
-			local token=Duel.CreateToken(tp,13536607)
-			Duel.SpecialSummonStep(token,0,tp,tp,false,false,POS_FACEUP)
+		if ft>=ct and not (ft>1 and Duel.IsPlayerAffectedByEffect(tp,59822133))
+			and Duel.IsPlayerCanSpecialSummonMonster(tp,13536607,0,TYPES_TOKEN_MONSTER,0,0,1,RACE_CYBERSE,ATTRIBUTE_LIGHT) then
+			for i=1,ct do
+				local token=Duel.CreateToken(tp,13536607)
+				Duel.SpecialSummonStep(token,0,tp,tp,false,false,POS_FACEUP)
+			end
+			Duel.SpecialSummonComplete()
 		end
-		Duel.SpecialSummonComplete()
 	end
 	local e1=Effect.CreateEffect(e:GetHandler())
 	e1:SetType(EFFECT_TYPE_FIELD)
```

## 修后

- 录像：[qa21140_after.yrp](qa21140_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
