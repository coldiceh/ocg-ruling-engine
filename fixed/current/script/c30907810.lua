--魔弾の悪魔 ザミエル
function c30907810.initial_effect(c)
	--normal summon with 1 tribute
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(30907810,0))
	e1:SetType(EFFECT_TYPE_SINGLE)
	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE)
	e1:SetCode(EFFECT_SUMMON_PROC)
	e1:SetCondition(c30907810.otcon)
	e1:SetOperation(c30907810.otop)
	e1:SetValue(SUMMON_TYPE_ADVANCE)
	c:RegisterEffect(e1)
	--activate from hand
	local e3=Effect.CreateEffect(c)
	e3:SetDescription(aux.Stringid(30907810,2))
	e3:SetType(EFFECT_TYPE_FIELD)
	e3:SetCode(EFFECT_QP_ACT_IN_NTPHAND)
	e3:SetRange(LOCATION_MZONE)
	e3:SetTarget(aux.TargetBoolFunction(Card.IsSetCard,0x108))
	e3:SetTargetRange(LOCATION_HAND,0)
	e3:SetValue(32841045)
	c:RegisterEffect(e3)
	local e4=e3:Clone()
	e4:SetCode(EFFECT_TRAP_ACT_IN_HAND)
	c:RegisterEffect(e4)
	--draw
	local e5=Effect.CreateEffect(c)
	e5:SetCategory(CATEGORY_DRAW)
	e5:SetDescription(aux.Stringid(30907810,1))
	e5:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_O)
	e5:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e5:SetCode(EVENT_PHASE+PHASE_END)
	e5:SetRange(LOCATION_MZONE)
	e5:SetCountLimit(1,30907810)
	e5:SetCondition(c30907810.drcon)
	e5:SetTarget(c30907810.drtg)
	e5:SetOperation(c30907810.drop)
	c:RegisterEffect(e5)
	--the count only covers the player who controlled this card: keep each player's count apart
	local e9=Effect.CreateEffect(c)
	e9:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
	e9:SetCode(EVENT_CONTROL_CHANGED)
	e9:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e9:SetOperation(c30907810.ctrlop)
	c:RegisterEffect(e9)
	local e6=Effect.CreateEffect(c)
	e6:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e6:SetCode(EVENT_CHAINING)
	e6:SetRange(LOCATION_MZONE)
	e6:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e6:SetOperation(c30907810.regop)
	c:RegisterEffect(e6)
	local e7=e6:Clone()
	e7:SetCode(EVENT_CHAIN_NEGATED)
	e7:SetOperation(c30907810.regop2)
	c:RegisterEffect(e7)
end
function c30907810.otfilter(c,tp)
	return c:IsSetCard(0x108) and (c:IsControler(tp) or c:IsFaceup())
end
function c30907810.otcon(e,c,minc)
	if c==nil then return true end
	local tp=c:GetControler()
	local mg=Duel.GetMatchingGroup(c30907810.otfilter,tp,LOCATION_MZONE,LOCATION_MZONE,nil,tp)
	return c:IsLevelAbove(7) and minc<=1 and Duel.CheckTribute(c,1,1,mg)
end
function c30907810.otop(e,tp,eg,ep,ev,re,r,rp,c)
	local mg=Duel.GetMatchingGroup(c30907810.otfilter,tp,LOCATION_MZONE,LOCATION_MZONE,nil,tp)
	local sg=Duel.SelectTribute(tp,c,1,1,mg)
	c:SetMaterial(sg)
	Duel.Release(sg,REASON_SUMMON+REASON_MATERIAL)
end
function c30907810.ctrlop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local cur=c:GetFlagEffectLabel(30907810)
	local saved=c:GetFlagEffectLabel(30907811+tp)
	c:ResetFlagEffect(30907810)
	c:ResetFlagEffect(30907811+tp)
	c:ResetFlagEffect(30907811+1-tp)
	if cur then
		c:RegisterFlagEffect(30907811+1-tp,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1,cur)
	end
	if saved then
		c:RegisterFlagEffect(30907810,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1,saved)
	end
end
function c30907810.regop(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	if re:GetHandler():IsSetCard(0x108) and rp==tp and re:IsHasType(EFFECT_TYPE_ACTIVATE) then
		local flag=c:GetFlagEffectLabel(30907810)
		if flag then
			c:SetFlagEffectLabel(30907810,flag+1)
		else
			c:RegisterFlagEffect(30907810,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1,1)
		end
	end
end
function c30907810.regop2(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	if re:GetHandler():IsSetCard(0x108) and rp==tp and re:IsHasType(EFFECT_TYPE_ACTIVATE) then
		local flag=c:GetFlagEffectLabel(30907810)
		if flag and flag>0 then
			c:SetFlagEffectLabel(30907810,flag-1)
		end
	end
end
function c30907810.drcon(e,tp,eg,ep,ev,re,r,rp)
	return Duel.GetTurnPlayer()~=tp
end
function c30907810.drtg(e,tp,eg,ep,ev,re,r,rp,chk)
	local d=e:GetHandler():GetFlagEffectLabel(30907810) or 0
	if chk==0 then return d>0 and Duel.IsPlayerCanDraw(tp,d) end
	Duel.SetTargetPlayer(tp)
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,d)
end
function c30907810.drop(e,tp,eg,ep,ev,re,r,rp)
	if not e:GetHandler():IsRelateToEffect(e) then return end
	local p=Duel.GetChainInfo(0,CHAININFO_TARGET_PLAYER)
	local d=e:GetHandler():GetFlagEffectLabel(30907810) or 0
	if d>0 then
		Duel.Draw(p,d,REASON_EFFECT)
	end
end
