--サクリファイス
function c64631466.initial_effect(c)
	aux.AddCodeList(c,41426869)
	c:EnableReviveLimit()
	--equip
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(64631466,0))
	e1:SetType(EFFECT_TYPE_IGNITION)
	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCountLimit(1)
	e1:SetCondition(c64631466.eqcon)
	e1:SetTarget(c64631466.eqtg)
	e1:SetOperation(c64631466.eqop)
	c:RegisterEffect(e1)
	--atk/def (a field effect on this card itself: the engine applies a card's own single "set ATK" effects before
	--every other one, but this effect applies in the order the effects started to apply, e.g. after "Megamorph")
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetRange(LOCATION_MZONE)
	e2:SetTargetRange(LOCATION_MZONE,0)
	e2:SetTarget(c64631466.adtg)
	e2:SetCode(EFFECT_SET_ATTACK)
	e2:SetCondition(c64631466.adcon)
	e2:SetValue(c64631466.atkval)
	c:RegisterEffect(e2)
	local e3=e2:Clone()
	e3:SetCode(EFFECT_SET_DEFENSE)
	e3:SetValue(c64631466.defval)
	c:RegisterEffect(e3)
	--damage
	local e4=Effect.CreateEffect(c)
	e4:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e4:SetCode(EVENT_BATTLE_DAMAGE)
	e4:SetRange(LOCATION_MZONE)
	e4:SetCondition(c64631466.damcon)
	e4:SetOperation(c64631466.damop)
	c:RegisterEffect(e4)
	--marks that this card can keep monsters equipped by the effect above (see eqlimit); a copy of this card's
	--effects copies it too, and it goes away when the copy ends
	local e5=Effect.CreateEffect(c)
	e5:SetType(EFFECT_TYPE_SINGLE)
	e5:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e5:SetCode(64631466)
	c:RegisterEffect(e5)
end
function c64631466.eqcon(e,tp,eg,ep,ev,re,r,rp)
	return c64631466.can_equip_monster(e:GetHandler())
end
function c64631466.eqfilter(c)
	return c:GetFlagEffect(64631466)~=0
end
function c64631466.can_equip_monster(c)
	local g=c:GetEquipGroup():Filter(c64631466.eqfilter,nil)
	return g:GetCount()==0
end
function c64631466.eqtg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and chkc:IsAbleToChangeControler() end
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>0
		and Duel.IsExistingTarget(Card.IsAbleToChangeControler,tp,0,LOCATION_MZONE,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EQUIP)
	local g=Duel.SelectTarget(tp,Card.IsAbleToChangeControler,tp,0,LOCATION_MZONE,1,1,nil)
end
function c64631466.eqlimit(e,c)
	return e:GetOwner()==c and c:IsHasEffect(64631466)~=nil
end
function c64631466.equip_monster(c,tp,tc)
	if c:IsLocation(LOCATION_MZONE) and c:IsFaceup() and not c64631466.can_equip_monster(c) then
		Duel.SendtoGrave(tc,REASON_RULE)
		return
	end
	if not Duel.Equip(tp,tc,c,false) then return end
	--Add Equip limit
	tc:RegisterFlagEffect(64631466,RESET_EVENT+RESETS_STANDARD,0,0)
	--check its ATK/DEF now: the engine dates an "ATK/DEF become" effect from the moment it first sees it apply,
	--and this card's values apply from this moment (after a "Megamorph" equipped before, before one equipped later)
	c:GetAttack()
	c:GetDefense()
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_OWNER_RELATE)
	e1:SetCode(EFFECT_EQUIP_LIMIT)
	e1:SetReset(RESET_EVENT+RESETS_STANDARD)
	e1:SetValue(c64631466.eqlimit)
	tc:RegisterEffect(e1)
	--substitute
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_EQUIP)
	e2:SetCode(EFFECT_DESTROY_SUBSTITUTE)
	e2:SetProperty(EFFECT_FLAG_SET_AVAILABLE)
	e2:SetReset(RESET_EVENT+RESETS_STANDARD)
	e2:SetValue(c64631466.repval)
	tc:RegisterEffect(e2)
end
function c64631466.eqop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local tc=Duel.GetFirstTarget()
	if tc:IsRelateToEffect(e) and tc:IsType(TYPE_MONSTER) and tc:IsControler(1-tp) then
		c64631466.equip_monster(c,tp,tc)
	end
end
function c64631466.repval(e,re,r,rp)
	return bit.band(r,REASON_BATTLE)~=0
end
function c64631466.damcon(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local g=c:GetEquipGroup():Filter(c64631466.eqfilter,nil)
	return g:GetCount()>0 and ep==tp
		and (Duel.GetAttacker()==e:GetHandler() or Duel.GetAttackTarget()==e:GetHandler())
end
function c64631466.damop(e,tp,eg,ep,ev,re,r,rp)
	Duel.Damage(1-tp,ev,REASON_EFFECT)
end
function c64631466.adtg(e,c)
	return c==e:GetHandler()
end
function c64631466.adcon(e)
	local c=e:GetHandler()
	local g=c:GetEquipGroup():Filter(c64631466.eqfilter,nil)
	return g:GetCount()>0
end
function c64631466.atkval(e,c)
	local c=e:GetHandler()
	local g=c:GetEquipGroup():Filter(c64631466.eqfilter,nil)
	local atk=g:GetFirst():GetTextAttack()
	if g:GetFirst():IsFacedown() or bit.band(g:GetFirst():GetOriginalType(),TYPE_MONSTER)==0 or atk<0 then
		return 0
	else
		return atk
	end
end
function c64631466.defval(e,c)
	local c=e:GetHandler()
	local g=c:GetEquipGroup():Filter(c64631466.eqfilter,nil)
	local def=g:GetFirst():GetTextDefense()
	if g:GetFirst():IsFacedown() or bit.band(g:GetFirst():GetOriginalType(),TYPE_MONSTER)==0 or def<0 then
		return 0
	else
		return def
	end
end
