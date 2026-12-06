--神星なる領域
function c86825483.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--inactivatable
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetCode(EFFECT_CANNOT_INACTIVATE)
	e2:SetRange(LOCATION_SZONE)
	e2:SetValue(c86825483.efilter)
	c:RegisterEffect(e2)
end
function c86825483.efilter(e,ct)
	local te,loc=Duel.GetChainInfo(ct,CHAININFO_TRIGGERING_EFFECT,CHAININFO_TRIGGERING_LOCATION)
	local tc=te:GetHandler()
	-- a monster no longer where it activated the effect: judged by its attribute when it activated
	local attr=tc:GetAttribute()
	if not tc:IsLocation(loc) then attr=Duel.GetChainInfo(ct,CHAININFO_TRIGGERING_ATTRIBUTE) end
	return te:IsActiveType(TYPE_MONSTER) and attr&ATTRIBUTE_LIGHT~=0
end
