--ゴーレム
function c17313545.initial_effect(c)
	--disable
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCode(EFFECT_DISABLE)
	e1:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
	e1:SetTarget(c17313545.distg)
	c:RegisterEffect(e1)
	--chain attack
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(17313545,0))
	e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
	e2:SetCode(EVENT_BATTLE_DESTROYING)
	e2:SetCondition(c17313545.atcon)
	e2:SetOperation(c17313545.atop)
	c:RegisterEffect(e2)
	--while this card itself is LIGHT, its own effect negates it (and so stops negating the others)
	local e3=Effect.CreateEffect(c)
	e3:SetType(EFFECT_TYPE_SINGLE)
	e3:SetProperty(EFFECT_FLAG_SINGLE_RANGE+EFFECT_FLAG_CANNOT_DISABLE)
	e3:SetRange(LOCATION_MZONE)
	e3:SetCode(EFFECT_DISABLE)
	e3:SetCondition(c17313545.selfcon)
	c:RegisterEffect(e3)
end
function c17313545.distg(e,c)
	return c:IsAttribute(ATTRIBUTE_LIGHT) and c:IsType(TYPE_EFFECT) and c~=e:GetHandler()
end
function c17313545.selfcon(e)
	return e:GetHandler():IsAttribute(ATTRIBUTE_LIGHT)
end
function c17313545.atcon(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local bc=c:GetBattleTarget()
	--the Attribute the destroyed monster had on the field counts, not what it is after leaving
	local att=bc:IsLocation(LOCATION_MZONE) and bc:GetAttribute() or bc:GetPreviousAttributeOnField()
	return aux.bdcon(e,tp,eg,ep,ev,re,r,rp) and c:IsChainAttackable()
		and bit.band(att,ATTRIBUTE_LIGHT)~=0
end
function c17313545.atop(e,tp,eg,ep,ev,re,r,rp)
	Duel.ChainAttack()
end
