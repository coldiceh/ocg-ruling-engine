--城壁壊しの大槍
function c242146.initial_effect(c)
	aux.AddEquipSpellEffect(c,true,true,Card.IsFaceup,nil)
	--atk up
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_EQUIP)
	e2:SetCode(EFFECT_UPDATE_ATTACK)
	e2:SetCondition(c242146.atkcon)
	e2:SetValue(1500)
	c:RegisterEffect(e2)
	--remember that the equipped monster declared its attack on a face-down Defense Position monster
	local e3=Effect.CreateEffect(c)
	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e3:SetCode(EVENT_ATTACK_ANNOUNCE)
	e3:SetRange(LOCATION_SZONE)
	e3:SetOperation(c242146.regop)
	c:RegisterEffect(e3)
end
function c242146.regop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local d=Duel.GetAttackTarget()
	c:ResetFlagEffect(242146)
	if d and Duel.GetAttacker()==c:GetEquipTarget() and d:IsPosition(POS_FACEDOWN_DEFENSE) then
		c:RegisterFlagEffect(242146,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_DAMAGE,0,1,d:GetRealFieldID())
	end
end
function c242146.atkcon(e)
	if Duel.GetCurrentPhase()~=PHASE_DAMAGE_CAL then return false end
	local eqc=e:GetHandler():GetEquipTarget()
	local a=Duel.GetAttacker()
	local d=Duel.GetAttackTarget()
	return d and a==eqc and (d:GetBattlePosition()==POS_FACEDOWN_DEFENSE or e:GetHandler():GetFlagEffectLabel(242146)==d:GetRealFieldID())
end
