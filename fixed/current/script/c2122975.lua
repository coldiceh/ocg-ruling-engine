--トラップ・キャプチャー
function c2122975.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_CHAINING)
	e1:SetCondition(c2122975.condition)
	e1:SetCost(c2122975.cost)
	e1:SetOperation(c2122975.activate)
	c:RegisterEffect(e1)
end
function c2122975.condition(e,tp,eg,ep,ev,re,r,rp)
	return rp==tp and re:IsHasType(EFFECT_TYPE_ACTIVATE) and re:IsActiveType(TYPE_TRAP)
end
function c2122975.cost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsDiscardable,tp,LOCATION_HAND,0,1,e:GetHandler()) end
	Duel.DiscardHand(tp,Card.IsDiscardable,1,1,REASON_COST+REASON_DISCARD,nil)
end
function c2122975.activate(e,tp,eg,ep,ev,re,r,rp)
	if re:GetHandler():IsRelateToEffect(re) then
		local e1=Effect.CreateEffect(e:GetHandler())
		e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
		e1:SetCode(EVENT_TO_GRAVE)
		e1:SetOperation(c2122975.thop)
		e1:SetReset(RESET_EVENT+RESET_TURN_SET+RESET_REMOVE+RESET_TEMP_REMOVE+RESET_TOHAND+RESET_TODECK+RESET_OVERLAY)
		re:GetHandler():RegisterEffect(e1)
	end
end
function c2122975.thop(e,tp,eg,ep,ev,re,r,rp)
	e:Reset()
	local c=e:GetHandler()
	--a Trap Monster that was not treated as a Trap Card while on the field is not returned (Q&A 6182)
	if c:IsPreviousLocation(LOCATION_ONFIELD) and (c:GetPreviousTypeOnField()&TYPE_TRAP)~=0
		and not c:IsHasEffect(EFFECT_NECRO_VALLEY) then
		Duel.SendtoHand(c,tp,REASON_EFFECT)
	end
end
