--トリックスター・シャクナージュ
function c59604521.initial_effect(c)
	--special summon
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(59604521,0))
	e1:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e1:SetType(EFFECT_TYPE_IGNITION)
	e1:SetCountLimit(1,59604521)
	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCost(c59604521.spcost)
	e1:SetTarget(c59604521.sptg)
	e1:SetOperation(c59604521.spop)
	c:RegisterEffect(e1)
	--damage
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(59604521,1))
	e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e2:SetCode(EVENT_REMOVE)
	e2:SetRange(LOCATION_MZONE)
	e2:SetCondition(c59604521.damcon)
	e2:SetOperation(c59604521.damop)
	c:RegisterEffect(e2)
	--cards banished as the procedure of a summon: the damage is applied when that summon succeeds,
	--or, if the summon is negated, after the negating effect has resolved
	local e3=Effect.CreateEffect(c)
	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e3:SetCode(EVENT_SPSUMMON_SUCCESS)
	e3:SetRange(LOCATION_MZONE)
	e3:SetLabelObject(e2)
	e3:SetCondition(c59604521.sdamcon)
	e3:SetOperation(c59604521.sdamop)
	c:RegisterEffect(e3)
	local e4=e3:Clone()
	e4:SetCode(EVENT_SUMMON_SUCCESS)
	c:RegisterEffect(e4)
	local e5=e3:Clone()
	e5:SetProperty(EFFECT_FLAG_DELAY)
	e5:SetCode(EVENT_SPSUMMON_NEGATED)
	e5:SetCondition(c59604521.ndamcon)
	c:RegisterEffect(e5)
	local e6=e5:Clone()
	e6:SetCode(EVENT_SUMMON_NEGATED)
	c:RegisterEffect(e6)
end
function c59604521.cfilter(c)
	return c:IsSetCard(0xfb) and c:IsDiscardable()
end
function c59604521.spcost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(c59604521.cfilter,tp,LOCATION_HAND,0,1,e:GetHandler()) end
	Duel.DiscardHand(tp,c59604521.cfilter,1,1,REASON_COST+REASON_DISCARD)
end
function c59604521.filter(c,e,tp)
	return c:IsSetCard(0xfb) and c:IsType(TYPE_LINK) and c:IsCanBeSpecialSummoned(e,0,tp,false,false)
end
function c59604521.sptg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_GRAVE) and chkc:IsControler(tp) and c59604521.filter(chkc,e,tp) end
	if chk==0 then return Duel.IsExistingTarget(c59604521.filter,tp,LOCATION_GRAVE,0,1,nil,e,tp)
		and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local g=Duel.SelectTarget(tp,c59604521.filter,tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,g,1,0,0)
end
function c59604521.spop(e,tp,eg,ep,ev,re,r,rp)
	local tc=Duel.GetFirstTarget()
	if tc:IsRelateToEffect(e) then
		Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP)
	end
end
function c59604521.damfilter(c,tp)
	return c:IsPreviousLocation(LOCATION_GRAVE) and c:IsPreviousControler(1-tp)
end
function c59604521.damcon(e,tp,eg,ep,ev,re,r,rp)
	return eg:IsExists(c59604521.damfilter,1,nil,tp)
end
function c59604521.isproc(re)
	if not re then return false end
	local code=re:GetCode()
	return code==EFFECT_SPSUMMON_PROC or code==EFFECT_SUMMON_PROC or code==EFFECT_LIMIT_SUMMON_PROC
end
function c59604521.damop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local ct=eg:FilterCount(c59604521.damfilter,nil,tp)
	if c59604521.isproc(re) then
		--banished as the procedure of a summon: wait until that summon is completed
		if e:GetLabelObject()~=re then
			c:ResetFlagEffect(59604521)
			e:SetLabelObject(re)
		end
		for i=1,ct do
			c:RegisterFlagEffect(59604521,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
		end
		return
	end
	Duel.Hint(HINT_CARD,0,59604521)
	Duel.Damage(1-tp,ct*200,REASON_EFFECT)
end
function c59604521.sdamcon(e,tp,eg,ep,ev,re,r,rp)
	local proc=e:GetLabelObject():GetLabelObject()
	return e:GetHandler():GetFlagEffect(59604521)>0 and proc and re==proc
end
function c59604521.nfilter(c,proc)
	return c:GetReasonEffect()==proc
end
function c59604521.ndamcon(e,tp,eg,ep,ev,re,r,rp)
	local proc=e:GetLabelObject():GetLabelObject()
	return e:GetHandler():GetFlagEffect(59604521)>0 and proc and eg:IsExists(c59604521.nfilter,1,nil,proc)
end
function c59604521.sdamop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local ct=c:GetFlagEffect(59604521)
	c:ResetFlagEffect(59604521)
	e:GetLabelObject():SetLabelObject(nil)
	if ct==0 then return end
	Duel.Hint(HINT_CARD,0,59604521)
	Duel.Damage(1-tp,ct*200,REASON_EFFECT)
end
