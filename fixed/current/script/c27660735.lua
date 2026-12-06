--SR三つ目のダイス
function c27660735.initial_effect(c)
	--disable attack
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(27660735,0))
	e1:SetType(EFFECT_TYPE_QUICK_O)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetHintTiming(0,TIMING_ATTACK)
	e1:SetRange(LOCATION_GRAVE)
	e1:SetCondition(c27660735.condition)
	e1:SetCost(aux.bfgcost)
	e1:SetOperation(c27660735.activate)
	c:RegisterEffect(e1)
end
function c27660735.condition(e,tp,eg,ep,ev,re,r,rp)
	return Duel.GetTurnPlayer()~=tp and aux.bpcon(e,tp,eg,ep,ev,re,r,rp)
end
function c27660735.operation(e,tp,eg,ep,ev,re,r,rp)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e1:SetCode(EVENT_ATTACK_ANNOUNCE)
	e1:SetReset(RESET_PHASE+PHASE_END)
	e1:SetCountLimit(1)
	e1:SetOperation(c27660735.disop)
	if Duel.GetAttacker() then
		--an attack is already declared: it is negated by this lingering effect too, not by the activated effect
		e1:SetCode(EVENT_CUSTOM+27660735)
		Duel.RegisterEffect(e1,tp)
		Duel.RaiseEvent(e:GetHandler(),EVENT_CUSTOM+27660735,e,0,tp,tp,0)
	else
		Duel.RegisterEffect(e1,tp)
	end
end
function c27660735.disop(e,tp,eg,ep,ev,re,r,rp)
	--the lingering effect and its twin for an attack made by an effect (c27660735.activate) negate only one attack together
	local c=e:GetOwner()
	if c:GetFlagEffect(27660735)~=0 then return end
	c:RegisterFlagEffect(27660735,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
	Duel.Hint(HINT_CARD,0,27660735)
	Duel.NegateAttack()
end
function c27660735.activate(e,tp,eg,ep,ev,re,r,rp)
	local declared=Duel.GetAttacker()
	c27660735.operation(e,tp,eg,ep,ev,re,r,rp)
	if declared then return end
	--the same negation also for an attack made by an effect without an attack declaration (the first attack of either kind)
	local e2=Effect.CreateEffect(e:GetHandler())
	e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e2:SetCode(EVENT_ATTACK_WITHOUT_DECLARE)
	e2:SetReset(RESET_PHASE+PHASE_END)
	e2:SetCountLimit(1)
	e2:SetOperation(c27660735.disop)
	Duel.RegisterEffect(e2,tp)
end
