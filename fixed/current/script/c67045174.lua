--二重の落とし穴
function c67045174.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_DESTROY)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_BATTLE_DESTROYED)
	e1:SetCondition(c67045174.condition)
	e1:SetTarget(c67045174.target)
	e1:SetOperation(c67045174.activate)
	c:RegisterEffect(e1)
	if not c67045174.global_check then
		c67045174.global_check=true
		--record which battling Gemini monsters are in Gemini state when damage calculation is performed
		--(before the battle destruction is determined; re-checked after each chain at the damage calculation timing)
		local ge1=Effect.CreateEffect(c)
		ge1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
		ge1:SetCode(EVENT_PRE_DAMAGE_CALCULATE)
		ge1:SetOperation(c67045174.checkop)
		Duel.RegisterEffect(ge1,0)
		local ge2=ge1:Clone()
		ge2:SetCode(EVENT_CHAIN_END)
		ge2:SetCondition(c67045174.checkcon)
		Duel.RegisterEffect(ge2,0)
	end
end
c67045174.has_text_type=TYPE_DUAL
function c67045174.checkcon(e,tp,eg,ep,ev,re,r,rp)
	return Duel.GetCurrentPhase()==PHASE_DAMAGE_CAL and not Duel.IsDamageCalculated()
end
function c67045174.check(c)
	c:ResetFlagEffect(67045174)
	if c:IsDualState() then
		c:RegisterFlagEffect(67045174,RESET_PHASE+PHASE_DAMAGE,0,1)
	end
end
function c67045174.checkop(e,tp,eg,ep,ev,re,r,rp)
	local a=Duel.GetAttacker()
	local t=Duel.GetAttackTarget()
	if a then c67045174.check(a) end
	if t then c67045174.check(t) end
end
function c67045174.filter(c)
	return c:GetFlagEffect(67045174)~=0
end
function c67045174.condition(e,tp,eg,ep,ev,re,r,rp)
	return eg:IsExists(c67045174.filter,1,nil)
end
function c67045174.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(aux.TRUE,tp,0,LOCATION_MZONE,1,nil) end
	local sg=Duel.GetMatchingGroup(aux.TRUE,tp,0,LOCATION_MZONE,nil)
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,sg,sg:GetCount(),0,0)
end
function c67045174.activate(e,tp,eg,ep,ev,re,r,rp)
	local sg=Duel.GetMatchingGroup(aux.TRUE,tp,0,LOCATION_MZONE,nil)
	Duel.Destroy(sg,REASON_EFFECT)
end
