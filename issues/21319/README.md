# Q&A 21319

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 魔弹恶魔 萨米尔(30907810)、魔弹-无尽内啡肽(67901914)、魔弹-交叉统治者(93356623)、亚空间物质传送装置(36261276) |
| 官方页面 | [Q&A 21319](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21319&request_locale=ja) |
| 改动的文件 | c30907810.lua |

## 官方裁定

官方：亚空间物质传送装置的效果适用结束、萨米尔回到场上之后，自己一张「魔弹」魔法·陷阱卡都没有再发动，所以萨米尔的②（抽出“这个回合这张卡表侧表示存在期间自己发动的「魔弹」魔法·陷阱卡的数量”）本身就不能发动。也就是说，除外前发动的无尽内啡肽和交叉统治者不算，回到场上的萨米尔从 0 开始重新计数。

## 现状（修前）

修前引擎：萨米尔被除外、在结束阶段回到场上后，对方结束阶段的连锁窗口里仍然提供萨米尔②；实际发动后结算抽了 2 张（除外前发动的 2 张「魔弹」仍被计入）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21319_before.yrp](qa21319_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c30907810.lua 把计数存在②效果对象 e5 的 Label 上：第 44 行 e6:SetLabelObject(e5)，第 71-76 行 regop 递增、第 77-83 行 regop2 递减，只有第 51-54 行的 e8 加第 84-86 行 clearop（EVENT_PHASE_START+PHASE_DRAW，而且射程是怪兽区，只在场上时才生效）会清零。e5 是 initial_effect 里注册的永久效果对象，萨米尔离场（这里是 REASON_TEMPORARY 除外）再回场时它不变、Label 也不清零，所以第 91 行 drtg 读到 2>0 允许发动，第 99 行 drop 抽 2 张。卡片离场后回来应视为新的卡，计数应当归零。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c30907810.lua
+++ b/script/c30907810.lua
@@ -41,17 +41,12 @@
 	e6:SetCode(EVENT_CHAINING)
 	e6:SetRange(LOCATION_MZONE)
 	e6:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
-	e6:SetLabelObject(e5)
 	e6:SetOperation(c30907810.regop)
 	c:RegisterEffect(e6)
 	local e7=e6:Clone()
 	e7:SetCode(EVENT_CHAIN_NEGATED)
 	e7:SetOperation(c30907810.regop2)
 	c:RegisterEffect(e7)
-	local e8=e6:Clone()
-	e8:SetCode(EVENT_PHASE_START+PHASE_DRAW)
-	e8:SetOperation(c30907810.clearop)
-	c:RegisterEffect(e8)
 end
 function c30907810.otfilter(c,tp)
 	return c:IsSetCard(0x108) and (c:IsControler(tp) or c:IsFaceup())
@@ -69,26 +64,30 @@
 	Duel.Release(sg,REASON_SUMMON+REASON_MATERIAL)
 end
 function c30907810.regop(e,tp,eg,ep,ev,re,r,rp)
+	local c=e:GetHandler()
 	if re:GetHandler():IsSetCard(0x108) and rp==tp and re:IsHasType(EFFECT_TYPE_ACTIVATE) then
-		local val=e:GetLabelObject():GetLabel()
-		e:GetLabelObject():SetLabel(val+1)
+		local flag=c:GetFlagEffectLabel(30907810)
+		if flag then
+			c:SetFlagEffectLabel(30907810,flag+1)
+		else
+			c:RegisterFlagEffect(30907810,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1,1)
+		end
 	end
 end
 function c30907810.regop2(e,tp,eg,ep,ev,re,r,rp)
+	local c=e:GetHandler()
 	if re:GetHandler():IsSetCard(0x108) and rp==tp and re:IsHasType(EFFECT_TYPE_ACTIVATE) then
-		local val=e:GetLabelObject():GetLabel()
-		if val==0 then val=1 end
-		e:GetLabelObject():SetLabel(val-1)
+		local flag=c:GetFlagEffectLabel(30907810)
+		if flag and flag>0 then
+			c:SetFlagEffectLabel(30907810,flag-1)
+		end
 	end
 end
-function c30907810.clearop(e,tp,eg,ep,ev,re,r,rp)
-	e:GetLabelObject():SetLabel(0)
-end
 function c30907810.drcon(e,tp,eg,ep,ev,re,r,rp)
 	return Duel.GetTurnPlayer()~=tp
 end
 function c30907810.drtg(e,tp,eg,ep,ev,re,r,rp,chk)
-	local d=e:GetLabel()
+	local d=e:GetHandler():GetFlagEffectLabel(30907810) or 0
 	if chk==0 then return d>0 and Duel.IsPlayerCanDraw(tp,d) end
 	Duel.SetTargetPlayer(tp)
 	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,d)
@@ -96,7 +95,7 @@
 function c30907810.drop(e,tp,eg,ep,ev,re,r,rp)
 	if not e:GetHandler():IsRelateToEffect(e) then return end
 	local p=Duel.GetChainInfo(0,CHAININFO_TARGET_PLAYER)
-	local d=e:GetLabel()
+	local d=e:GetHandler():GetFlagEffectLabel(30907810) or 0
 	if d>0 then
 		Duel.Draw(p,d,REASON_EFFECT)
 	end
```

## 修后

- 录像：[qa21319_after.yrp](qa21319_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
