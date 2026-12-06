# Q&A 22434

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 方界缘起(38606913)、方界超兽 破坏之乾闼尔(4998619)、青眼亚白龙(38517737) |
| 官方页面 | [Q&A 22434](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22434&request_locale=ja) |
| 改动的文件 | c38606913.lua |

## 官方裁定

官方 22434：「方界缘起」②适用的怪兽和攻击力相同的怪兽战斗、双方都被战斗破坏时，照样给予 3000 效果伤害。

## 现状（修前）

修前：双方同时被战斗破坏时，不给这次伤害。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa22434_before.yrp](qa22434_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

方界缘起脚本 c38606913.lua 把给伤害的效果登记在被战斗的对方怪兽身上，那只怪兽在同一次战斗里也被破坏时，这个效果跟着消失。修法和上游未合并的 PR #3339 相同：改成登记在玩家身上，伤害时读那只怪兽离场时的原本攻击力。同一个 PR 还把①放置指示物改成第 2 个以后可以不放（卡文是『最多』放置那么多个）。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c38606913.lua
+++ b/c38606913.lua
@@ -40,7 +40,9 @@
 	if g:GetCount()==0 then return end
 	for i=1,ct do
 		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_COUNTER)
-		local tc=g:Select(tp,1,1,nil):GetFirst()
+		local sg=g:Select(tp,i==1 and 1 or 0,1,nil)
+		if #sg==0 then break end
+		local tc=sg:GetFirst()
 		tc:AddCounter(0x1038,1)
 		local e1=Effect.CreateEffect(c)
 		e1:SetType(EFFECT_TYPE_SINGLE)
@@ -69,36 +71,50 @@
 	local c=e:GetHandler()
 	local tc=Duel.GetFirstTarget()
 	if tc:IsFaceup() and tc:IsRelateToEffect(e) then
+		--record that the battle target leaves the field with a counter
 		local e1=Effect.CreateEffect(c)
 		e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
 		e1:SetCode(EVENT_LEAVE_FIELD_P)
 		e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
-		e1:SetTargetRange(0,LOCATION_MZONE)
-		e1:SetRange(LOCATION_MZONE)
+		e1:SetLabel(tc:GetFieldID(),0)
+		e1:SetLabelObject(tc)
 		e1:SetOperation(c38606913.regop)
-		tc:RegisterEffect(e1)
+		e1:SetReset(RESET_PHASE+PHASE_END)
+		Duel.RegisterEffect(e1,tp)
+		--damage, also when the target monster is destroyed in the same battle
 		local e2=Effect.CreateEffect(c)
-		e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
-		e2:SetRange(LOCATION_MZONE)
+		e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
 		e2:SetCode(EVENT_BATTLE_DESTROYING)
-		e2:SetOperation(c38606913.damop2)
-		e2:SetReset(RESET_EVENT+RESETS_STANDARD+EVENT_PHASE+PHASE_END)
+		e2:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
 		e2:SetLabelObject(e1)
-		tc:RegisterEffect(e2)
-		tc:RegisterFlagEffect(38606913,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
+		e2:SetCondition(c38606913.damcon2)
+		e2:SetOperation(c38606913.damop2)
+		e2:SetReset(RESET_PHASE+PHASE_END)
+		Duel.RegisterEffect(e2,tp)
 	end
 end
 function c38606913.regop(e,tp,eg,ep,ev,re,r,rp)
-	local c=eg:GetFirst()
-	local ct=c:GetCounter(0x1038)
-	e:SetLabel(ct)
+	local fid=e:GetLabel()
+	local tc=e:GetLabelObject()
+	if tc:GetFieldID()~=fid then return end
+	local bc=tc:GetBattleTarget()
+	if bc and eg:IsContains(bc) and bc:IsReason(REASON_BATTLE) and bc:GetCounter(0x1038)>0 then
+		e:SetLabel(fid,1)
+	end
+end
+function c38606913.damcon2(e,tp,eg,ep,ev,re,r,rp)
+	local te=e:GetLabelObject()
+	local _,ct=te:GetLabel()
+	return ct==1 and eg:IsContains(te:GetLabelObject())
 end
 function c38606913.damop2(e,tp,eg,ep,ev,re,r,rp)
-	local c=e:GetHandler()
-	local tc=c:GetBattleTarget()
-	local ct=e:GetLabelObject():GetLabel()
-	if c:GetFlagEffect(38606913)>0 and ct>0 then
-		local atk=tc:GetBaseAttack()
-		Duel.Damage(1-tp,atk,REASON_EFFECT)
+	local te=e:GetLabelObject()
+	local tc=te:GetLabelObject()
+	te:SetLabel(te:GetLabel(),0)
+	--the destroyed monster's original ATK where it is now
+	local bc=Duel.GetAttacker()
+	if bc==tc then bc=Duel.GetAttackTarget() end
+	if bc then
+		Duel.Damage(1-tp,bc:GetBaseAttack(),REASON_EFFECT)
 	end
 end
```

## 修后

- 录像：[qa22434_after.yrp](qa22434_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

有一方适用「方界缘起」的两只怪兽同归于尽后，修前对方保持 8000 LP，修后吃到 3000 效果伤害，降到 5000 LP。完整视频可分别看修前 12–15 秒和修后 14–17 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
