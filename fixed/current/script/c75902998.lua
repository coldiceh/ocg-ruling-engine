--串刺しの落とし穴
function c75902998.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_DESTROY+CATEGORY_DAMAGE)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_ATTACK_ANNOUNCE)
	e1:SetCondition(c75902998.condition)
	e1:SetTarget(c75902998.target)
	e1:SetOperation(c75902998.activate)
	c:RegisterEffect(e1)
end
function c75902998.condition(e,tp,eg,ep,ev,re,r,rp)
	local at=Duel.GetAttacker()
	return at:IsControler(1-tp) and at:IsStatus(STATUS_SUMMON_TURN+STATUS_SPSUMMON_TURN)
end
function c75902998.target(e,tp,eg,ep,ev,re,r,rp,chk)
	local at=Duel.GetAttacker()
	if chk==0 then return at:IsRelateToBattle() end
	local dam=math.max(math.floor(at:GetBaseAttack()/2),0)
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,at,1,0,0)
	Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,dam)
end
function c75902998.activate(e,tp,eg,ep,ev,re,r,rp)
	--an attack negated by another effect leaves it no longer the attacking monster: nothing is applied
	if Duel.GetAttacker():IsStatus(STATUS_ATTACK_CANCELED) then return end
	local at=Duel.GetAttacker()
	--once its control has switched it is no longer treated as the attacking monster: nothing is applied
	if at:IsRelateToBattle() and at:IsControler(1-tp) and Duel.Destroy(at,REASON_EFFECT)~=0 then
		local atk=math.floor(at:GetBaseAttack()/2)
		if atk>0 then
			Duel.Damage(1-tp,atk,REASON_EFFECT)
		end
	end
end
