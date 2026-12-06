--虚無魔人
function c47084486.initial_effect(c)
	--cannot special summon
	local e1=Effect.CreateEffect(c)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetCode(EFFECT_SPSUMMON_CONDITION)
	e1:SetValue(aux.FALSE)
	c:RegisterEffect(e1)
	--disable spsummon
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetRange(LOCATION_MZONE)
	e2:SetCode(EFFECT_CANNOT_SPECIAL_SUMMON)
	--official Q&A 7965: also checked as if the cost/material cards of a Special Summon had already left the field
	e2:SetProperty(EFFECT_FLAG_PLAYER_TARGET,EFFECT_FLAG2_REAPPLY_AFTER_LEAVE)
	e2:SetTargetRange(1,1)
	c:RegisterEffect(e2)
end
