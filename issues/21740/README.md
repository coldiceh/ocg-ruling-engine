# Q&A 21740

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 淘气仙星·施南(59604521)、退行手雷破坏者(50426119) |
| 官方页面 | [Q&A 21740](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21740&request_locale=ja) |
| 改动的文件 | c59604521.lua |

## 官方裁定

施南②（只要这张卡在怪兽区域存在，每次从对方墓地有卡被除外，给与对方除外数量×200伤害）在对方墓地的卡被除外时适用。题目里对方用『除外自己墓地2只电子界族怪兽』的方法从手卡特召退行手雷破坏者，墓地的卡是作为这次特殊召唤的手续被除外的，所以施南②的伤害不是在除外的当下，而是在退行手雷破坏者特殊召唤成功时才适用（给对方2×200=400）。

## 现状（修前）

对方执行退行手雷破坏者的特召手续、除外墓地2只电子界族后，引擎立刻结算施南②给对方400伤害；这时对方还在选怪兽区格子，退行手雷破坏者还在手卡、特殊召唤尚未成功（事件顺序：伤害在第7条，spsummoned 在第10条；选格子时对方LP已是7600）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21740-b_before.yrp](qa21740-b_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c59604521.lua：第16-23行 e2 是 EVENT_REMOVE 的永续型效果（FIELD+CONTINUOUS），第55-59行 damop 不管这次除外是怎么发生的都当场 Duel.Damage。内核的流程本身没错：operations.cpp special_summon_rule 第3步（第2822行）执行特召手续的 operation，里面的 Duel.Remove 走 send_to，第4381行发出 EVENT_REMOVE、第4390行 process_instant_event 立即处理永续型效果（processor.cpp 第1852-1861行，只有带 EFFECT_FLAG_DELAY 且正在处理连锁时才延后；第1949/1953行加入 PROCESSOR_SOLVE_CONTINUOUS），而选格子在第4步（第2859行 move_to_field）、MSG_SPSUMMONED 在第2954行、EVENT_SPSUMMON_SUCCESS 在第2982行。召唤手续中的永续效果何时适用，上游是在单卡脚本里各自处理的（同类先例 c47605577.lua「レイズ・ムーンの朔 スクイーズ」把 REASON_SPSUMMON 的事件挪到召唤成功时处理），施南的脚本没有这样处理，所以伤害提前到了手续中途。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c59604521.lua
+++ b/script/c59604521.lua
@@ -21,6 +21,27 @@
 	e2:SetCondition(c59604521.damcon)
 	e2:SetOperation(c59604521.damop)
 	c:RegisterEffect(e2)
+	--cards banished as the procedure of a summon: the damage is applied when that summon succeeds,
+	--or, if the summon is negated, after the negating effect has resolved
+	local e3=Effect.CreateEffect(c)
+	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
+	e3:SetCode(EVENT_SPSUMMON_SUCCESS)
+	e3:SetRange(LOCATION_MZONE)
+	e3:SetLabelObject(e2)
+	e3:SetCondition(c59604521.sdamcon)
+	e3:SetOperation(c59604521.sdamop)
+	c:RegisterEffect(e3)
+	local e4=e3:Clone()
+	e4:SetCode(EVENT_SUMMON_SUCCESS)
+	c:RegisterEffect(e4)
+	local e5=e3:Clone()
+	e5:SetProperty(EFFECT_FLAG_DELAY)
+	e5:SetCode(EVENT_SPSUMMON_NEGATED)
+	e5:SetCondition(c59604521.ndamcon)
+	c:RegisterEffect(e5)
+	local e6=e5:Clone()
+	e6:SetCode(EVENT_SUMMON_NEGATED)
+	c:RegisterEffect(e6)
 end
 function c59604521.cfilter(c)
 	return c:IsSetCard(0xfb) and c:IsDiscardable()
@@ -52,8 +73,45 @@
 function c59604521.damcon(e,tp,eg,ep,ev,re,r,rp)
 	return eg:IsExists(c59604521.damfilter,1,nil,tp)
 end
+function c59604521.isproc(re)
+	if not re then return false end
+	local code=re:GetCode()
+	return code==EFFECT_SPSUMMON_PROC or code==EFFECT_SUMMON_PROC or code==EFFECT_LIMIT_SUMMON_PROC
+end
 function c59604521.damop(e,tp,eg,ep,ev,re,r,rp)
-	Duel.Hint(HINT_CARD,0,59604521)
+	local c=e:GetHandler()
 	local ct=eg:FilterCount(c59604521.damfilter,nil,tp)
+	if c59604521.isproc(re) then
+		--banished as the procedure of a summon: wait until that summon is completed
+		if e:GetLabelObject()~=re then
+			c:ResetFlagEffect(59604521)
+			e:SetLabelObject(re)
+		end
+		for i=1,ct do
+			c:RegisterFlagEffect(59604521,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
+		end
+		return
+	end
+	Duel.Hint(HINT_CARD,0,59604521)
+	Duel.Damage(1-tp,ct*200,REASON_EFFECT)
+end
+function c59604521.sdamcon(e,tp,eg,ep,ev,re,r,rp)
+	local proc=e:GetLabelObject():GetLabelObject()
+	return e:GetHandler():GetFlagEffect(59604521)>0 and proc and re==proc
+end
+function c59604521.nfilter(c,proc)
+	return c:GetReasonEffect()==proc
+end
+function c59604521.ndamcon(e,tp,eg,ep,ev,re,r,rp)
+	local proc=e:GetLabelObject():GetLabelObject()
+	return e:GetHandler():GetFlagEffect(59604521)>0 and proc and eg:IsExists(c59604521.nfilter,1,nil,proc)
+end
+function c59604521.sdamop(e,tp,eg,ep,ev,re,r,rp)
+	local c=e:GetHandler()
+	local ct=c:GetFlagEffect(59604521)
+	c:ResetFlagEffect(59604521)
+	e:GetLabelObject():SetLabelObject(nil)
+	if ct==0 then return end
+	Duel.Hint(HINT_CARD,0,59604521)
 	Duel.Damage(1-tp,ct*200,REASON_EFFECT)
 end
```

## 修后

- 录像：[qa21740-b_after.yrp](qa21740-b_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
