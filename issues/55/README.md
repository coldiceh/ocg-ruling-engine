# Q&A 55

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 削魂的死灵(23205979)、对死者的供奉(79759861)、天使的手镜(17653779)、爬虫妖女使魔(16008155)、驱使梦魇的死灵(85684223) |
| 官方页面 | [Q&A 55](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=55&request_locale=ja) |
| 改动的文件 | c16008155.lua、c23205979.lua、c85684223.lua |

## 官方裁定

官方 55：「对死者的供奉」以「削魂的死灵」为对象发动，连锁「天使的手镜」把要破坏的怪兽换成别的怪兽。结果供奉破坏换过去的那只怪兽；削魂的死灵因为一开始就是供奉的对象，也会因自己『成为卡的效果的对象时破坏』的效果被破坏。

## 现状（修前）

修前：对象被手镜换掉以后，供奉只破坏换过去的怪兽，削魂的死灵留在场上，没有自己破坏。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa55_before.yrp](qa55_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

削魂的死灵脚本 c23205979.lua 里，『成为对象时破坏』在处理时还要求它仍是那个效果的对象（IsRelateToEffect）。对象被手镜换掉后这个条件不成立，所以不破坏。修法和上游未合并的 PR #3343 相同：只看它是否还表侧存在，并在连锁结束时清掉记录。同样写法的「爬虫妖女使魔」(c16008155)、「驱使梦魇的死灵」(c85684223) 一起改。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c16008155.lua
+++ b/c16008155.lua
@@ -29,15 +29,23 @@
 	e4:SetOperation(c16008155.desop3)
 	e4:SetLabelObject(e2)
 	c:RegisterEffect(e4)
-	--cannot summon
 	local e5=Effect.CreateEffect(c)
-	e5:SetType(EFFECT_TYPE_FIELD)
-	e5:SetCode(EFFECT_CANNOT_SUMMON)
+	e5:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
 	e5:SetRange(LOCATION_MZONE)
-	e5:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
-	e5:SetTargetRange(1,1)
-	e5:SetValue(1)
+	e5:SetCode(EVENT_CHAIN_END)
+	e5:SetOperation(c16008155.clearop)
+	e5:SetLabelObject(e2)
 	c:RegisterEffect(e5)
+	--cannot summon
+	local e6=Effect.CreateEffect(c)
+	e6:SetType(EFFECT_TYPE_FIELD)
+	e6:SetCode(EFFECT_CANNOT_SUMMON)
+	e6:SetRange(LOCATION_MZONE)
+	e6:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
+	e6:SetTargetRange(1,1)
+	e6:SetValue(1)
+	c:RegisterEffect(e6)
+
 end
 function c16008155.sdcon(e)
 	return e:GetHandler():GetOwnerTargetCount()>0
@@ -52,7 +60,8 @@
 end
 function c16008155.desop2(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
-	if re==e:GetLabelObject():GetLabelObject() and c:IsRelateToEffect(re) then
+	if re==e:GetLabelObject():GetLabelObject() and c:IsFaceup() then
+		e:GetLabelObject():SetLabelObject(nil)
 		if Duel.GetCurrentPhase()==PHASE_DAMAGE and not Duel.IsDamageCalculated() then
 			e:GetLabelObject():SetLabel(1)
 		else
@@ -60,6 +69,9 @@
 		end
 	end
 end
+function c16008155.clearop(e,tp,eg,ep,ev,re,r,rp)
+	e:GetLabelObject():SetLabelObject(nil)
+end
 function c16008155.desop3(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
 	local des=e:GetLabelObject():GetLabel()
--- a/c23205979.lua
+++ b/c23205979.lua
@@ -45,6 +45,13 @@
 	e6:SetOperation(c23205979.desop3)
 	e6:SetLabelObject(e4)
 	c:RegisterEffect(e6)
+	local e7=Effect.CreateEffect(c)
+	e7:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
+	e7:SetRange(LOCATION_MZONE)
+	e7:SetCode(EVENT_CHAIN_END)
+	e7:SetOperation(c23205979.clearop)
+	e7:SetLabelObject(e4)
+	c:RegisterEffect(e7)
 end
 function c23205979.condition(e,tp,eg,ep,ev,re,r,rp)
 	return ep~=tp and Duel.GetAttackTarget()==nil
@@ -71,7 +78,9 @@
 end
 function c23205979.desop2(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
-	if re==e:GetLabelObject():GetLabelObject() and c:IsRelateToEffect(re) then
+	--it was targeted when the effect was activated: destroyed even if the target was changed since
+	if re==e:GetLabelObject():GetLabelObject() and c:IsFaceup() then
+		e:GetLabelObject():SetLabelObject(nil)
 		if Duel.GetCurrentPhase()==PHASE_DAMAGE and not Duel.IsDamageCalculated() then
 			e:GetLabelObject():SetLabel(1)
 		else
@@ -80,6 +89,9 @@
 		end
 	end
 end
+function c23205979.clearop(e,tp,eg,ep,ev,re,r,rp)
+	e:GetLabelObject():SetLabelObject(nil)
+end
 function c23205979.desop3(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
 	local des=e:GetLabelObject():GetLabel()
--- a/c85684223.lua
+++ b/c85684223.lua
@@ -48,11 +48,18 @@
 	e6:SetOperation(c85684223.desop3)
 	e6:SetLabelObject(e4)
 	c:RegisterEffect(e6)
-	--direct attack
 	local e7=Effect.CreateEffect(c)
-	e7:SetType(EFFECT_TYPE_SINGLE)
-	e7:SetCode(EFFECT_DIRECT_ATTACK)
+	e7:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
+	e7:SetRange(LOCATION_MZONE)
+	e7:SetCode(EVENT_CHAIN_END)
+	e7:SetOperation(c85684223.clearop)
+	e7:SetLabelObject(e4)
 	c:RegisterEffect(e7)
+	--direct attack
+	local e8=Effect.CreateEffect(c)
+	e8:SetType(EFFECT_TYPE_SINGLE)
+	e8:SetCode(EFFECT_DIRECT_ATTACK)
+	c:RegisterEffect(e8)
 end
 function c85684223.condition(e,tp,eg,ep,ev,re,r,rp)
 	return ep~=tp and Duel.GetAttackTarget()==nil
@@ -79,7 +86,8 @@
 end
 function c85684223.desop2(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
-	if re==e:GetLabelObject():GetLabelObject() and c:IsRelateToEffect(re) then
+	if re==e:GetLabelObject():GetLabelObject() and :IsFaceup() then
+		e:GetLabelObject():SetLabelObject(nil)
 		if Duel.GetCurrentPhase()==PHASE_DAMAGE and not Duel.IsDamageCalculated() then
 			e:GetLabelObject():SetLabel(1)
 		else
@@ -87,6 +95,9 @@
 		end
 	end
 end
+function c85684223.clearop(e,tp,eg,ep,ev,re,r,rp)
+	e:GetLabelObject():SetLabelObject(nil)
+end
 function c85684223.desop3(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
 	local des=e:GetLabelObject():GetLabel()
```

## 修后

- 录像：[qa55_after.yrp](qa55_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

「天使的手镜」改换对象后，观察对方最右边的「削魂的死灵」。修前它留场，修后它也被自身效果破坏，怪兽格空出来。完整视频可分别看修前 9–11 秒和修后 10–12 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
