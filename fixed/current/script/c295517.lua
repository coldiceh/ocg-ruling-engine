--伝説の都 アトランティス
function c295517.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--level
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetCode(EFFECT_UPDATE_LEVEL)
	e2:SetRange(LOCATION_FZONE)
	e2:SetTargetRange(LOCATION_HAND+LOCATION_MZONE,LOCATION_HAND+LOCATION_MZONE)
	e2:SetTarget(aux.TargetBoolFunction(Card.IsAttribute,ATTRIBUTE_WATER))
	e2:SetValue(-1)
	c:RegisterEffect(e2)
	-- A monster returning to the hand loses the attribute given to it on the field.
	local eh=Effect.CreateEffect(c)
	eh:SetType(EFFECT_TYPE_FIELD)
	eh:SetRange(LOCATION_FZONE)
	eh:SetCode(EFFECT_UPDATE_HAND_LEVEL)
	eh:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	eh:SetTargetRange(1,1)
	eh:SetValue(function(e,tc) return tc:GetOriginalAttribute()&ATTRIBUTE_WATER~=0 and -1 or 0 end)
	c:RegisterEffect(eh)
	--Atk
	local e3=e2:Clone()
	e3:SetCode(EFFECT_UPDATE_ATTACK)
	e3:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
	e3:SetValue(200)
	c:RegisterEffect(e3)
	--Def
	local e4=e3:Clone()
	e4:SetCode(EFFECT_UPDATE_DEFENSE)
	c:RegisterEffect(e4)
end
