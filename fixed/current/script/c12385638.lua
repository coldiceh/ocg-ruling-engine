--Kozmo－エピローグ
function c12385638.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--to deck
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetRange(LOCATION_SZONE)
	e2:SetCode(EFFECT_BATTLE_DESTROY_REDIRECT)
	--not an effect the Kozmo monster receives: it applies even when that monster is unaffected by trap effects
	e2:SetProperty(EFFECT_FLAG_IGNORE_IMMUNE)
	e2:SetTargetRange(LOCATION_MZONE,0)
	e2:SetTarget(c12385638.tdtg)
	e2:SetValue(LOCATION_DECKSHF)
	c:RegisterEffect(e2)
	--damage conversion
	local e3=Effect.CreateEffect(c)
	e3:SetType(EFFECT_TYPE_QUICK_O)
	e3:SetCode(EVENT_FREE_CHAIN)
	e3:SetRange(LOCATION_GRAVE)
	e3:SetCost(aux.bfgcost)
	e3:SetOperation(c12385638.operation)
	c:RegisterEffect(e3)
end
function c12385638.tdtg(e,c)
	return c:IsSetCard(0xd2)
end
function c12385638.operation(e,tp,eg,ep,ev,re,r,rp)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e1:SetCode(EFFECT_REVERSE_DAMAGE)
	e1:SetTargetRange(1,0)
	e1:SetValue(c12385638.valcon)
	e1:SetReset(RESET_PHASE+PHASE_END)
	Duel.RegisterEffect(e1,tp)
end
function c12385638.valcon(e,re,r,rp,rc)
	if bit.band(r,REASON_BATTLE)~=0 then
		local tp=e:GetHandlerPlayer()
		local bc=rc:GetBattleTarget()
		--a battle of your "Kozmo" monster: it may also be the monster that dealt the damage
		--(e.g. its direct attack's damage is taken by you instead because of "Dimension Wall")
		if (rc:IsSetCard(0xd2) and rc:IsControler(tp) or bc and bc:IsSetCard(0xd2) and bc:IsControler(tp))
			and Duel.GetFlagEffect(tp,12385638)==0 then
			--the "only once" is used up when the battle damage is actually dealt (after damage calculation);
			--an earlier check (e.g. whether a card can be activated at damage calculation) does not use it up
			if Duel.IsDamageCalculated() then
				Duel.RegisterFlagEffect(tp,12385638,RESET_PHASE+PHASE_END,0,1)
			end
			return true
		end
	end
	return false
end
