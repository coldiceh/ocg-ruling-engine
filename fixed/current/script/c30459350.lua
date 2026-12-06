--王宮の鉄壁
function c30459350.initial_effect(c)
	--activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetHintTiming(0,TIMINGS_CHECK_MONSTER+TIMING_END_PHASE)
	c:RegisterEffect(e1)
	--its own effect stops applying to it once it leaves the field: from the moment it is destroyed it can be banished
	--itself, while the other cards still cannot be banished
	local e4=Effect.CreateEffect(c)
	e4:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e4:SetCode(EVENT_DESTROY)
	e4:SetOperation(function(e) e:GetHandler():RegisterFlagEffect(30459350,RESET_EVENT+RESETS_STANDARD+RESET_CHAIN+RESET_PHASE+PHASE_END,0,1) end)
	c:RegisterEffect(e4)
	local e5=Effect.CreateEffect(c)
	e5:SetType(EFFECT_TYPE_FIELD)
	e5:SetCode(EFFECT_CANNOT_REMOVE)
	e5:SetRange(LOCATION_SZONE)
	e5:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e5:SetTargetRange(1,1)
	e5:SetCondition(function(e) return e:GetHandler():GetFlagEffect(30459350)>0 end)
	e5:SetTarget(function(e,c) return c~=e:GetHandler() end)
	c:RegisterEffect(e5)
	--cannot remove
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetCode(EFFECT_CANNOT_REMOVE)
	e2:SetCondition(function(e) return e:GetHandler():GetFlagEffect(30459350)==0 end)
	e2:SetRange(LOCATION_SZONE)
	e2:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e2:SetTargetRange(1,1)
	c:RegisterEffect(e2)
	--this card's own effect stops applying to it once it leaves the field, so while an effect that banishes cards
	--sent to the GY instead applies to it (e.g. Macro Cosmos), it cannot be sent to the GY as a cost
	local e3=Effect.CreateEffect(c)
	e3:SetType(EFFECT_TYPE_SINGLE)
	e3:SetProperty(EFFECT_FLAG_SINGLE_RANGE+EFFECT_FLAG_CANNOT_DISABLE)
	e3:SetCode(EFFECT_CANNOT_TO_GRAVE_AS_COST)
	e3:SetRange(LOCATION_SZONE)
	e3:SetCondition(c30459350.costcon)
	c:RegisterEffect(e3)
end
function c30459350.costcon(e)
	for _,te in ipairs({e:GetHandler():IsHasEffect(EFFECT_TO_GRAVE_REDIRECT)}) do
		local v=te:GetValue()
		if type(v)=="number" and v&LOCATION_REMOVED~=0 then return true end
	end
	return false
end
