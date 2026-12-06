--次元幽閉
function c70342110.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_REMOVE)
	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_ATTACK_ANNOUNCE)
	e1:SetCondition(c70342110.condition)
	e1:SetTarget(c70342110.target)
	e1:SetOperation(c70342110.activate)
	c:RegisterEffect(e1)
end
function c70342110.condition(e,tp,eg,ep,ev,re,r,rp)
	return tp~=Duel.GetTurnPlayer()
end
function c70342110.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	local tg=Duel.GetAttacker()
	if chkc then return chkc==tg end
	if chk==0 then return tg:IsOnField() and tg:IsAbleToRemove() and tg:IsCanBeEffectTarget(e) end
	Duel.SetTargetCard(tg)
	Duel.SetOperationInfo(0,CATEGORY_REMOVE,tg,1,0,0)
end
function c70342110.activate(e,tp,eg,ep,ev,re,r,rp)
	local tc=Duel.GetFirstTarget()
	if tc:IsRelateToEffect(e) and c70342110.attacking(tc) then
		Duel.Remove(tc,POS_FACEUP,REASON_EFFECT)
	end
end
--still the attacking monster. An effect applied during this chain that only makes it unable to attack (such as
--"Fiendish Chain") does not stop it from being the attacking monster until the chain has resolved, although the
--attack is already marked as cancelled after that chain link; anything else that ends the attack still counts
function c70342110.attacking(c)
	if c:IsHasEffect(EFFECT_CANNOT_ATTACK) then
		return c:IsControler(Duel.GetTurnPlayer())
			and (c:IsPosition(POS_FACEUP_ATTACK) or c:IsPosition(POS_FACEUP_DEFENSE) and c:IsHasEffect(EFFECT_DEFENSE_ATTACK))
			and not c:IsStatus(STATUS_FORBIDDEN) and not c:IsHasEffect(EFFECT_ATTACK_DISABLED)
			and not Duel.IsPlayerAffectedByEffect(Duel.GetTurnPlayer(),EFFECT_SKIP_BP)
	end
	return c:IsAttackable() and not c:IsStatus(STATUS_ATTACK_CANCELED)
end
