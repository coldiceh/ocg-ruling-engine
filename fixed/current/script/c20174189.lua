--ナチュル・バンブーシュート
function c20174189.initial_effect(c)
	--mat check
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetCode(EFFECT_MATERIAL_CHECK)
	e1:SetValue(c20174189.valcheck)
	c:RegisterEffect(e1)
	--summon success
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e2:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e2:SetCode(EVENT_SUMMON_SUCCESS)
	e2:SetCondition(c20174189.regcon)
	e2:SetOperation(c20174189.regop)
	c:RegisterEffect(e2)
	e2:SetLabelObject(e1)
	--a card Tribute Set is treated as Tribute Summoned with those Tributes once it is flipped face-up for the first time
	local e3=e2:Clone()
	e3:SetCode(EVENT_FLIP)
	e3:SetCondition(c20174189.regcon2)
	e3:SetLabelObject(e1)
	c:RegisterEffect(e3)
end
function c20174189.valcheck(e,c)
	local g=c:GetMaterial()
	local flag=0
	if g:IsExists(Card.IsSetCard,1,nil,0x2a) then flag=1 end
	e:SetLabel(flag)
end
function c20174189.regcon(e,tp,eg,ep,ev,re,r,rp)
	return e:GetHandler():IsSummonType(SUMMON_TYPE_ADVANCE)
		and e:GetLabelObject():GetLabel()~=0
end
function c20174189.regcon2(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	return c:IsSummonType(SUMMON_TYPE_ADVANCE) and e:GetLabelObject():GetLabel()~=0 and c:GetFlagEffect(20174189)==0
end
function c20174189.regop(e,tp,eg,ep,ev,re,r,rp)
	--it has been face-up on the field: kept while it is face-down, cleared when it leaves the field
	e:GetHandler():RegisterFlagEffect(20174189,RESET_EVENT+RESETS_STANDARD-RESET_TURN_SET,0,1)
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCode(EFFECT_CANNOT_ACTIVATE)
	e1:SetTargetRange(0,1)
	e1:SetValue(c20174189.aclimit)
	e1:SetReset(RESET_EVENT+RESETS_STANDARD)
	e:GetHandler():RegisterEffect(e1)
end
function c20174189.aclimit(e,re,tp)
	return re:IsHasType(EFFECT_TYPE_ACTIVATE)
end
