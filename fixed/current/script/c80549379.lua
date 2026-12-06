--ドラグニティ－ジャベリン
function c80549379.initial_effect(c)
	--send replace
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetCategory(CATEGORY_EQUIP)
	e1:SetCode(EFFECT_TO_GRAVE_REDIRECT_CB)
	e1:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e1:SetCondition(c80549379.repcon)
	e1:SetOperation(c80549379.repop)
	c:RegisterEffect(e1)
end
--the monster to equip to is selected as a target, by this card's controller tp (checked for tp explicitly:
--this condition is checked while the other player's destruction is being processed)
function c80549379.tgcheck(c,e,tp)
	if c:IsStatus(STATUS_SUMMONING) or c:IsStatus(STATUS_BATTLE_DESTROYED) then return false end
	for _,te in ipairs({c:IsHasEffect(EFFECT_CANNOT_BE_EFFECT_TARGET)}) do
		local v=te:GetValue()
		if type(v)=="function" then
			if v(te,e,tp) then return false end
		elseif v~=0 then
			return false
		end
	end
	for _,te in ipairs({e:GetHandler():IsHasEffect(EFFECT_CANNOT_SELECT_EFFECT_TARGET)}) do
		local v=te:GetValue()
		if type(v)=="function" then
			if v(te,e,c) then return false end
		elseif v~=0 then
			return false
		end
	end
	return true
end
function c80549379.filter(c,e,tp)
	return c:IsFaceup() and c:IsSetCard(0x29) and c:IsRace(RACE_WINDBEAST) and c80549379.tgcheck(c,e,tp)
end
function c80549379.repcon(e)
	local c=e:GetHandler()
	local tp=c:GetControler()
	return c:IsFaceup() and c:IsLocation(LOCATION_MZONE) and c:IsReason(REASON_DESTROY)
		and Duel.IsExistingMatchingCard(c80549379.filter,tp,LOCATION_MZONE,0,1,c,e,tp)
end
function c80549379.repop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EQUIP)
	local g=Duel.SelectMatchingCard(tp,c80549379.filter,tp,LOCATION_MZONE,0,1,1,e:GetHandler(),e,tp)
	local tc=g:GetFirst()
	if Duel.Equip(tp,c,tc,false) then
		local e1=Effect.CreateEffect(c)
		e1:SetType(EFFECT_TYPE_SINGLE)
		e1:SetCode(EFFECT_EQUIP_LIMIT)
		e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
		e1:SetReset(RESET_EVENT+RESETS_STANDARD)
		e1:SetValue(c80549379.eqlimit)
		e1:SetLabelObject(tc)
		c:RegisterEffect(e1)
	end
end
function c80549379.eqlimit(e,c)
	return c==e:GetLabelObject()
end
