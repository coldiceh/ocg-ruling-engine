--マジックカード「エネミーコントローラー」
local s,id,o=GetID()
function s.initial_effect(c)
	aux.AddCodeList(c,id)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_SUMMON+CATEGORY_MSET)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetHintTiming(0,TIMINGS_CHECK_MONSTER+TIMING_END_PHASE)
	e1:SetCountLimit(1,id)
	e1:SetCost(s.cost)
	e1:SetTarget(s.target)
	e1:SetOperation(s.activate)
	c:RegisterEffect(e1)
	--to hand
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(id,1))
	e2:SetCategory(CATEGORY_TOHAND+CATEGORY_SEARCH)
	e2:SetType(EFFECT_TYPE_IGNITION)
	e2:SetRange(LOCATION_GRAVE)
	e2:SetCountLimit(1,id)
	e2:SetCost(aux.bfgcost)
	e2:SetTarget(s.thtg)
	e2:SetOperation(s.thop)
	c:RegisterEffect(e2)
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.CheckLPCost(tp,1000) end
	Duel.PayLPCost(tp,1000)
end
function s.filter(c)
	return c:IsFaceup()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and s.filter(chkc) end
	if chk==0 then return Duel.IsExistingTarget(s.filter,tp,0,LOCATION_MZONE,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
	local g=Duel.SelectTarget(tp,s.filter,tp,0,LOCATION_MZONE,1,1,nil)
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
end
function s.regeffect(c,ec)
	local e=Effect.CreateEffect(ec)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(EFFECT_EXTRA_RELEASE)
	e:SetReset(RESET_EVENT+RESETS_STANDARD)
	c:RegisterEffect(e,true)
	return e
end
--the target is Tributed in place of 1 monster on your field, so this is a Tribute Summon to your own field
--that Tributes from your field: no Tributes from the hand or of other opponent's monsters (e.g. a
--"from your hand and your opponent's field" method), except opponent's monsters that also replace
--monsters on your field, and no Summon to the opponent's field
function s.regsumlimit(sc,tc,ec,tp)
	local e1=Effect.CreateEffect(ec)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e1:SetCode(EFFECT_TRIBUTE_LIMIT)
	e1:SetLabel(tp)
	e1:SetLabelObject(tc)
	e1:SetValue(s.trlimit)
	e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
	sc:RegisterEffect(e1,true)
	local e2=Effect.CreateEffect(ec)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e2:SetCode(EFFECT_CANNOT_SUMMON)
	e2:SetTargetRange(1,0)
	e2:SetLabelObject(sc)
	e2:SetTarget(s.sumlimit)
	e2:SetReset(RESET_PHASE+PHASE_END)
	Duel.RegisterEffect(e2,tp)
	local e3=e2:Clone()
	e3:SetCode(EFFECT_CANNOT_MSET)
	Duel.RegisterEffect(e3,tp)
	return {e1,e2,e3}
end
function s.trlimit(e,c)
	if c==e:GetLabelObject() or c:IsOnField() and c:IsControler(e:GetLabel()) then return false end
	return not (c:IsLocation(LOCATION_MZONE)
		and (c:IsHasEffect(EFFECT_EXTRA_RELEASE) or c:IsHasEffect(EFFECT_EXTRA_RELEASE_SUM)))
end
function s.sumlimit(e,c,sump,sumtype,sumpos,toplayer)
	return c==e:GetLabelObject() and toplayer~=sump
end
function s.sumfilter(c,tc,ec,tp)
	local limits=s.regsumlimit(c,tc,ec,tp)
	local res=c:IsSummonable(true,nil,1) or c:IsMSetable(true,nil,1)
	for _,le in ipairs(limits) do
		le:Reset()
	end
	return res
end
function s.activate(e,tp,eg,ep,ev,re,r,rp)
	local tc=Duel.GetFirstTarget()
	if tc:IsRelateToChain() and tc:IsType(TYPE_MONSTER) then
		local b1=true
		local tse=s.regeffect(tc,e:GetHandler())
		local b2=Duel.IsExistingMatchingCard(s.sumfilter,tp,LOCATION_HAND,0,1,nil,tc,e:GetHandler(),tp)
		tse:Reset()
		local op=aux.SelectFromOptions(tp,
			{b1,aux.Stringid(id,2),1},
			{b2,aux.Stringid(id,3),2})
		if op==1 then
			Duel.Destroy(tc,REASON_EFFECT)
		else
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SUMMON)
			tse=s.regeffect(tc,e:GetHandler())
			local g=Duel.SelectMatchingCard(tp,s.sumfilter,tp,LOCATION_HAND,0,1,1,nil,tc,e:GetHandler(),tp)
			tse:Reset()
			local sc=g:GetFirst()
			if sc then
				local se=s.regeffect(tc,e:GetHandler())
				local restored=false
				local cleanups=s.regsumlimit(sc,tc,e:GetHandler(),tp)
				local function restore()
					if restored then return end
					restored=true
					se:Reset()
					for _,ce in ipairs(cleanups) do
						ce:Reset()
					end
				end
				local function reg_restore(event,con)
					local rse=Effect.CreateEffect(e:GetHandler())
					rse:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
					rse:SetCode(event)
					if con then
						rse:SetCondition(con)
					end
					rse:SetOperation(restore)
					Duel.RegisterEffect(rse,tp)
					table.insert(cleanups,rse)
				end
				reg_restore(EVENT_RELEASE,function(e2,tp,eg,ep,ev,re,r,rp)
					return r&REASON_SUMMON~=0
				end)
				--the Summon is done right after this chain link: clear the limits by the end of the chain at the latest
				reg_restore(EVENT_CHAIN_END)
				local s1=sc:IsSummonable(true,nil,1)
				local s2=sc:IsMSetable(true,nil,1)
				if (s1 and s2 and Duel.SelectPosition(tp,sc,POS_FACEUP_ATTACK+POS_FACEDOWN_DEFENSE)==POS_FACEUP_ATTACK) or not s2 then
					Duel.Summon(tp,sc,true,nil,1)
				elseif s2 then
					Duel.MSet(tp,sc,true,nil,1)
				else
					se:Reset()
				end
			end
		end
	end
end
function s.thfilter(c)
	return c:IsCode(id) and c:IsAbleToHand()
end
function s.thtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.thfilter,tp,LOCATION_DECK,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
end
function s.thop(e,tp,eg,ep,ev,re,r,rp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local g=Duel.SelectMatchingCard(tp,s.thfilter,tp,LOCATION_DECK,0,1,1,nil)
	if g:GetCount()>0 then
		Duel.SendtoHand(g,nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,g)
	end
end
