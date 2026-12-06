# Q&A 278

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 淘气仙星的灯光舞台(35371948)、淘气仙星·福克希维琪(86750474) |
| 官方页面 | [Q&A 278](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=278&request_locale=ja) |
| 改动的文件 | c35371948.lua |

## 官方裁定

福克希维琪的②（连接召唤的这张卡被战斗·效果破坏时发动，从额外卡组特殊召唤1只连接2以下的「淘气仙星」怪兽，之后给对方“对方场上卡数×200”伤害）不是在场上发动的效果。所以这次伤害不算“自己场上的「淘气仙星」怪兽用效果给对方造成伤害”，灯光舞台③追加的200伤害不适用；对方只受到福克希维琪②本身的伤害。

## 现状（修前）

修前引擎：278（灯光舞台在场，用黑洞破坏连接召唤的福克希维琪）和 278-b（福克希维琪攻击青眼白龙被战斗破坏）里，福克希维琪都在墓地发动②，特殊召唤科尔奇卡，给对方400/600伤害后，灯光舞台③又给了对方200：对方LP分别是7400（应为7600）和7200（应为7400）。去掉灯光舞台的对照局是7600，说明多出的正是灯光舞台的200。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa278-b_before.yrp](qa278-b_before.yrp)、[qa278_before.yrp](qa278_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c35371948.lua：③里的效果伤害部分是第29-32行的 e4（EVENT_DAMAGE 永续型，条件 damcon2）。damcon2 在第164-167行，只检查伤害给的是对方、不是战斗伤害、re 是怪兽效果、re 的持有者是「淘气仙星」（第165-166行），没有检查这只怪兽当时在不在自己场上。福克希维琪②是 script/c86750474.lua 第18-28行的单体诱发效果（EVENT_DESTROYED），在墓地发动，re:IsActiveType(TYPE_MONSTER) 照样为真，所以灯光舞台照样追加。修法（只改这张卡）：发动的效果要求发动位置在怪兽区 re:GetActivateLocation()==LOCATION_MZONE 且由自己发动 rp==tp（发动位置由内核在发动时记录，src/core/effect.cpp 第850-854行 set_activate_location，Lua 接口 src/core/libeffect.cpp 第566-571行）；不发动的永续效果（如霍莉安琪儿①）要求持有者此刻是自己怪兽区的表侧表示怪兽。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c35371948.lua
+++ b/script/c35371948.lua
@@ -162,8 +162,16 @@
 	return ep~=tp and Duel.GetLP(1-tp)>0 and eg:GetFirst():IsSetCard(0xfb)
 end
 function c35371948.damcon2(e,tp,eg,ep,ev,re,r,rp)
-	return ep~=tp and Duel.GetLP(1-tp)>0 and bit.band(r,REASON_BATTLE)==0 and re
-		and re:IsActiveType(TYPE_MONSTER) and re:GetHandler():IsSetCard(0xfb)
+	if not (ep~=tp and Duel.GetLP(1-tp)>0 and bit.band(r,REASON_BATTLE)==0 and re
+		and re:IsActiveType(TYPE_MONSTER) and re:GetHandler():IsSetCard(0xfb)) then return false end
+	local rc=re:GetHandler()
+	--the damage must come from a "Trickster" monster on your field:
+	--an activated effect must have been activated in your Monster Zone (not e.g. from the GY),
+	--a non-activated effect must be applied by a face-up monster you control
+	if re:IsActivated() then
+		return rp==tp and re:GetActivateLocation()==LOCATION_MZONE
+	end
+	return rc:IsFaceup() and rc:IsLocation(LOCATION_MZONE) and rc:IsControler(tp)
 end
 function c35371948.damop(e,tp,eg,ep,ev,re,r,rp)
 	Duel.Hint(HINT_CARD,0,35371948)
```

## 修后

- 录像：[qa278-b_after.yrp](qa278-b_after.yrp)、[qa278_after.yrp](qa278_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
