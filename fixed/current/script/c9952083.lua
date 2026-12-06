--サモンチェーン
function c9952083.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetCondition(c9952083.condition)
	e1:SetTarget(c9952083.target)
	e1:SetOperation(c9952083.activate)
	c:RegisterEffect(e1)
end
function c9952083.condition(e,tp,eg,ep,ev,re,r,rp)
	return Duel.GetCurrentChain()>1 and Duel.CheckChainUniqueness() and Duel.GetTurnPlayer()==tp
end
function c9952083.target(e,tp,eg,ep,ev,re,r,rp,chk)
	--it cannot be activated in a turn you cannot Normal Summon or Set
	if chk==0 then
		if not Duel.IsPlayerCanSummon(tp) and not Duel.IsPlayerCanMSet(tp) then return false end
		local ct=0
		local ce={Duel.IsPlayerAffectedByEffect(tp,EFFECT_SET_SUMMON_COUNT_LIMIT)}
		for _,te in ipairs(ce) do
			ct=math.max(ct,te:GetValue())
		end
		return ct<3
	end
	--the turn this is activated, the effects whose activation turn forbids Normal Summons cannot be activated (official 61):
	--a player flag shared by "Double Summon", "Summon Chain" and "Floowandereeze & Snowl" ①
	--OATH: the flag is withdrawn if this activation is negated (official 16204), kept if only the effect is negated
	Duel.RegisterFlagEffect(tp,43422537,RESET_PHASE+PHASE_END,EFFECT_FLAG_OATH,1)
end
function c9952083.activate(e,tp,eg,ep,ev,re,r,rp)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_SET_SUMMON_COUNT_LIMIT)
	e1:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e1:SetTargetRange(1,0)
	e1:SetValue(3)
	e1:SetReset(RESET_PHASE+PHASE_END)
	Duel.RegisterEffect(e1,tp)
end
