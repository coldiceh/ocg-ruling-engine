--遅すぎたオーク
function c64892035.initial_effect(c)
	--cannot attack
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e1:SetCode(EVENT_SUMMON_SUCCESS)
	e1:SetOperation(c64892035.atklimit)
	c:RegisterEffect(e1)
end
function c64892035.atklimit(e,tp,eg,ep,ev,re,r,rp)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetCode(EFFECT_CANNOT_ATTACK)
	--a monster Normal or Special Summoned this turn is still one after it is turned face-down and flipped face-up again;
	--a Flip Summoned one is not (its Flip Summon is undone when it is turned face-down)
	if e:GetCode()==EVENT_FLIP_SUMMON_SUCCESS then
		e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
	else
		e1:SetReset(RESET_EVENT+RESETS_STANDARD-RESET_TURN_SET+RESET_PHASE+PHASE_END)
	end
	e:GetHandler():RegisterEffect(e1)
end
