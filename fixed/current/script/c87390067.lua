--BF－蒼天のジェット
function c87390067.initial_effect(c)
	--indes
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_QUICK_O)
	e2:SetDescription(aux.Stringid(87390067,0))
	e2:SetCode(EVENT_PRE_DAMAGE_CALCULATE)
	e2:SetRange(LOCATION_HAND)
	e2:SetCondition(c87390067.condition)
	e2:SetCost(c87390067.cost)
	e2:SetOperation(c87390067.operation)
	c:RegisterEffect(e2)
end
function c87390067.condition(e,tp,eg,ep,ev,re,r,rp)
	local a=Duel.GetAttacker()
	local d=Duel.GetAttackTarget()
	if not d then return false end
	return (a:IsControler(tp) and a:IsSetCard(0x33) and not c87390067.indes(a,d))
		or (d:IsControler(tp) and d:IsSetCard(0x33) and not c87390067.indes(d,a))
end
--the monster already cannot be destroyed by this battle (e.g. "Waboku" applies): this effect cannot be activated
function c87390067.indes(c,bc)
	for _,te in ipairs({c:IsHasEffect(EFFECT_INDESTRUCTABLE_BATTLE)}) do
		local v=te:GetValue()
		if type(v)=="function" then
			local r=v(te,bc)
			if r and r~=0 then return true end
		elseif v and v~=0 then
			return true
		end
	end
	return false
end
function c87390067.cost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return e:GetHandler():IsAbleToGraveAsCost() end
	Duel.SendtoGrave(e:GetHandler(),REASON_COST)
end
function c87390067.operation(e,tp,eg,ep,ev,re,r,rp)
	local a=Duel.GetAttacker()
	if Duel.GetTurnPlayer()~=tp then a=Duel.GetAttackTarget() end
	if not a:IsRelateToBattle() then return end
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetCode(EFFECT_INDESTRUCTABLE_BATTLE)
	e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_DAMAGE_CAL)
	e1:SetValue(1)
	a:RegisterEffect(e1)
end
