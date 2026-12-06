# Q&A 24399

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 魔法卡「敌人操纵器」(49122098)、天下独步之大义贼(24203749)、拉之翼神龙-球体形(10000080) |
| 官方页面 | [Q&A 24399](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24399&request_locale=ja) |
| 改动的文件 | c100268024.lua |

## 官方裁定

自己怪兽区1只怪兽也没有时，发动魔法卡「敌人操纵器」并适用第2个●（进行1只怪兽的上级召唤，那时必须把作为对象的对方怪兽当作自己场上1只怪兽的代替解放）：既不能解放对方2只怪兽（对象+另1只）上级召唤天下独步之大义贼，也不能解放对象怪兽+自己手卡1只怪兽上级召唤它（两问都“不能”）。自己怪兽区有1只以上怪兽时，可以把对象怪兽和自己的怪兽各解放1只上级召唤大义贼。拉之翼神龙-球体形同样：不能用敌人操纵器解放对方3只怪兽上级召唤；可以解放对象怪兽1只和自己怪兽区2只上级召唤，这时召唤到自己场上。

原文关键句：「どちらもできません。」

## 现状（修前）

修前（sim-pre，先行卡 100268024）：自己场上没有怪兽时，敌人操纵器处理时仍提供第2个●；选大义贼后，解放选择是 min=max=2、候选为手卡兵主部、对象魔物狩人、对方另1只猫妖精，对象不是必选。24399 解放魔物狩人+猫妖精、24399-b 解放魔物狩人+手卡兵主部，大义贼都表侧攻击召唤到自己场上。24399-d：球体形可以选第2个手续（解放对方场上3只、召唤到对方场上），解放对象和对方另2只后球体形出现在对方怪兽区。

这是 MyCard 先行卡（ygopro-super-pre 29.34）里的脚本，要改 MyCard 那边。

- 录像：[qa24399-b_before.yrp](qa24399-b_before.yrp)、[qa24399-d_before.yrp](qa24399-d_before.yrp)、[qa24399_before.yrp](qa24399_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

先行卡脚本 script/c100268024.lua 只在对象怪兽身上登记灵魂交错用的 EFFECT_EXTRA_RELEASE（第44-51行 s.regeffect），检查和选择要召唤的怪兽（第52-55行 s.sumfilter，第61、71行）以及真正召唤（第100-105行 Duel.Summon/Duel.MSet）都不限制召唤方法。内核 src/core/field.cpp:1801-1808（get_summon_release_list）判断对方怪兽时，先看“召唤到对方场上”（ex，球体形第2手续 c10000080.lua:84/88 的 CheckTribute/SelectTribute(...,mg,1-tp)）或“在 EFFECT_ADD_EXTRA_TRIBUTE 范围内”（大义贼 c24203749.lua:8-10，手卡及对方怪兽区），满足就当普通解放候选放进 release_list；都不满足时才按 EXTRA_RELEASE 放进必须解放的 ex_list。所以大义贼“从手卡及对方场上解放”、球体形“解放对方3只召唤到对方场上”这两种不解放自己场上怪兽的方法里，对象怪兽不再是“自己场上怪兽的代替”（也不是必选），手卡和对方其他怪兽也能一起解放，还能召唤到对方场上。官方的意思是：这次上级召唤里对象只能当作自己场上1只怪兽的代替被解放，因此只能是召唤到自己场上、解放自己场上怪兽（由对象顶替其中1只）的上级召唤。修法只改这张卡的脚本：检查、选择和召唤时给要召唤的怪兽临时加 EFFECT_TRIBUTE_LIMIT（只允许自己场上的卡、对象怪兽、以及本身也带 EXTRA_RELEASE/EXTRA_RELEASE_SUM 的对方怪兽当解放），再加只针对这只怪兽的 EFFECT_CANNOT_SUMMON/EFFECT_CANNOT_MSET（不能召唤到对方场上）；召唤时这些限制放进原有的 cleanups，在解放时（原有的 EVENT_RELEASE）或最迟连锁结束时（新加 EVENT_CHAIN_END）清掉。内核不改：EFFECT_EXTRA_RELEASE 和灵魂交错(68005187)共用，灵魂交错是“这个回合解放时必须代替”的限制，它在这两种方法下怎么处理本地没有官方依据；而且只改 field.cpp 的先后顺序，对象变成必选后手卡/对方另1只仍能一起解放，修不好 Q1/Q2。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c100268024.lua
+++ b/script/c100268024.lua
@@ -49,8 +49,48 @@
 	c:RegisterEffect(e,true)
 	return e
 end
-function s.sumfilter(c)
+--the target is Tributed in place of 1 monster on your field, so this is a Tribute Summon to your own field
+--that Tributes from your field: no Tributes from the hand or of other opponent's monsters (e.g. a
+--"from your hand and your opponent's field" method), except opponent's monsters that also replace
+--monsters on your field, and no Summon to the opponent's field
+function s.regsumlimit(sc,tc,ec,tp)
+	local e1=Effect.CreateEffect(ec)
+	e1:SetType(EFFECT_TYPE_SINGLE)
+	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
+	e1:SetCode(EFFECT_TRIBUTE_LIMIT)
+	e1:SetLabel(tp)
+	e1:SetLabelObject(tc)
+	e1:SetValue(s.trlimit)
+	e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
+	sc:RegisterEffect(e1,true)
+	local e2=Effect.CreateEffect(ec)
+	e2:SetType(EFFECT_TYPE_FIELD)
+	e2:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
+	e2:SetCode(EFFECT_CANNOT_SUMMON)
+	e2:SetTargetRange(1,0)
+	e2:SetLabelObject(sc)
+	e2:SetTarget(s.sumlimit)
+	e2:SetReset(RESET_PHASE+PHASE_END)
+	Duel.RegisterEffect(e2,tp)
+	local e3=e2:Clone()
+	e3:SetCode(EFFECT_CANNOT_MSET)
+	Duel.RegisterEffect(e3,tp)
+	return {e1,e2,e3}
+end
+function s.trlimit(e,c)
+	if c==e:GetLabelObject() or c:IsOnField() and c:IsControler(e:GetLabel()) then return false end
+	return not (c:IsLocation(LOCATION_MZONE)
+		and (c:IsHasEffect(EFFECT_EXTRA_RELEASE) or c:IsHasEffect(EFFECT_EXTRA_RELEASE_SUM)))
+end
+function s.sumlimit(e,c,sump,sumtype,sumpos,toplayer)
+	return c==e:GetLabelObject() and toplayer~=sump
+end
+function s.sumfilter(c,tc,ec,tp)
+	local limits=s.regsumlimit(c,tc,ec,tp)
 	local res=c:IsSummonable(true,nil,1) or c:IsMSetable(true,nil,1)
+	for _,le in ipairs(limits) do
+		le:Reset()
+	end
 	return res
 end
 function s.activate(e,tp,eg,ep,ev,re,r,rp)
@@ -58,7 +98,7 @@
 	if tc:IsRelateToChain() and tc:IsType(TYPE_MONSTER) then
 		local b1=true
 		local tse=s.regeffect(tc,e:GetHandler())
-		local b2=Duel.IsExistingMatchingCard(s.sumfilter,tp,LOCATION_HAND,0,1,nil,e)
+		local b2=Duel.IsExistingMatchingCard(s.sumfilter,tp,LOCATION_HAND,0,1,nil,tc,e:GetHandler(),tp)
 		tse:Reset()
 		local op=aux.SelectFromOptions(tp,
 			{b1,aux.Stringid(id,2),1},
@@ -68,13 +108,13 @@
 		else
 			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SUMMON)
 			tse=s.regeffect(tc,e:GetHandler())
-			local g=Duel.SelectMatchingCard(tp,s.sumfilter,tp,LOCATION_HAND,0,1,1,nil,e)
+			local g=Duel.SelectMatchingCard(tp,s.sumfilter,tp,LOCATION_HAND,0,1,1,nil,tc,e:GetHandler(),tp)
 			tse:Reset()
 			local sc=g:GetFirst()
 			if sc then
 				local se=s.regeffect(tc,e:GetHandler())
 				local restored=false
-				local cleanups={}
+				local cleanups=s.regsumlimit(sc,tc,e:GetHandler(),tp)
 				local function restore()
 					if restored then return end
 					restored=true
@@ -97,6 +137,8 @@
 				reg_restore(EVENT_RELEASE,function(e2,tp,eg,ep,ev,re,r,rp)
 					return r&REASON_SUMMON~=0
 				end)
+				--the Summon is done right after this chain link: clear the limits by the end of the chain at the latest
+				reg_restore(EVENT_CHAIN_END)
 				local s1=sc:IsSummonable(true,nil,1)
 				local s2=sc:IsMSetable(true,nil,1)
 				if (s1 and s2 and Duel.SelectPosition(tp,sc,POS_FACEUP_ATTACK+POS_FACEDOWN_DEFENSE)==POS_FACEUP_ATTACK) or not s2 then
```

## 修后

- 录像：[qa24399-b_after.yrp](qa24399-b_after.yrp)、[qa24399-d_after.yrp](qa24399-d_after.yrp)、[qa24399_after.yrp](qa24399_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

默认正式服引擎可使用[正式卡号的局面](formal-cases/)。例如[己方场上没有怪兽](formal-cases/24399-b.json)与[己方有两只可解放的怪兽](formal-cases/24399-e.json)展示了不同的上级召唤选择。原录像和 [scenario/](scenario/) 使用当时的先行卡号。

游戏录像的打开方法见[播放说明](../../docs/录像怎么看.md)。
