--巨神竜の遺跡
function c69868555.initial_effect(c)
	--activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--disable
	local e2=Effect.CreateEffect(c)
	e2:SetDescription(aux.Stringid(69868555,0))
	e2:SetCategory(CATEGORY_DISABLE)
	e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_F)
	--monsters Special Summoned by several effects in the same chain: it activates only once, for all of them
	e2:SetCode(EVENT_CUSTOM+69868555)
	e2:SetRange(LOCATION_SZONE)
	e2:SetCondition(c69868555.raisedcon)
	e2:SetTarget(c69868555.distg)
	e2:SetOperation(c69868555.disop)
	c:RegisterEffect(e2)
	--each Special Summon is checked when it happens (discon: a Level 7/8 Dragon is already on your field); the monsters
	--that qualify are collected while this card is face-up on the field, and the event for e2 is raised once after the chain
	local g=Group.CreateGroup()
	g:KeepAlive()
	local e5=Effect.CreateEffect(c)
	e5:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	--the collecting is not negated with this card: a negated card's trigger still activates, only its effect is not applied
	e5:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
	e5:SetCode(EVENT_SPSUMMON_SUCCESS)
	e5:SetRange(LOCATION_SZONE)
	e5:SetLabelObject(g)
	e5:SetOperation(c69868555.regop)
	c:RegisterEffect(e5)
	local e6=Effect.CreateEffect(c)
	e6:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
	e6:SetCode(EVENT_CHAIN_END)
	e6:SetLabelObject(e5)
	e6:SetOperation(c69868555.raiseop)
	Duel.RegisterEffect(e6,0)
	e2:SetLabelObject(e5)
	--token
	local e3=Effect.CreateEffect(c)
	e3:SetDescription(aux.Stringid(69868555,1))
	e3:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e3:SetType(EFFECT_TYPE_IGNITION)
	e3:SetCountLimit(1)
	e3:SetRange(LOCATION_SZONE)
	e3:SetCost(c69868555.tkcost)
	e3:SetTarget(c69868555.tktg)
	e3:SetOperation(c69868555.tkop)
	c:RegisterEffect(e3)
	--to hand
	local e4=Effect.CreateEffect(c)
	e4:SetDescription(aux.Stringid(69868555,2))
	e4:SetCategory(CATEGORY_TOHAND)
	e4:SetType(EFFECT_TYPE_IGNITION)
	e4:SetRange(LOCATION_GRAVE)
	e4:SetCost(c69868555.thcost)
	e4:SetTarget(c69868555.thtg)
	e4:SetOperation(c69868555.thop)
	c:RegisterEffect(e4)
end
function c69868555.cfilter(c)
	return not c:IsSummonLocation(LOCATION_GRAVE) or (c:GetOriginalType()&TYPE_TRAP~=0)
end
function c69868555.dfilter(c,eg)
	return c:IsFaceup() and c:IsRace(RACE_DRAGON) and c:IsLevel(7,8) and not eg:IsContains(c)
end
function c69868555.discon(e,tp,eg,ep,ev,re,r,rp)
	return eg:IsExists(c69868555.cfilter,1,nil) and Duel.IsExistingMatchingCard(c69868555.dfilter,tp,LOCATION_MZONE,0,1,nil,eg)
end
function c69868555.distg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return e:GetHandler():GetFlagEffect(69868555)==0 end
	e:GetHandler():RegisterFlagEffect(69868555,RESET_CHAIN,0,1)
	local g=eg:Filter(c69868555.cfilter,nil)
	Duel.SetTargetCard(g)
	Duel.SetOperationInfo(0,CATEGORY_DISABLE,g,g:GetCount(),0,0)
end
function c69868555.filter(c,e)
	return c:IsFaceup() and c:IsType(TYPE_EFFECT) and c69868555.cfilter(c) and c:IsRelateToEffect(e)
end
function c69868555.disop(e,tp,eg,ep,ev,re,r,rp)
	local g=eg:Filter(c69868555.filter,nil,e)
	local tc=g:GetFirst()
	while tc do
		local e1=Effect.CreateEffect(e:GetHandler())
		e1:SetType(EFFECT_TYPE_SINGLE)
		e1:SetCode(EFFECT_DISABLE)
		e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
		tc:RegisterEffect(e1)
		local e2=Effect.CreateEffect(e:GetHandler())
		e2:SetType(EFFECT_TYPE_SINGLE)
		e2:SetCode(EFFECT_DISABLE_EFFECT)
		e2:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
		tc:RegisterEffect(e2)
		tc=g:GetNext()
	end
end
function c69868555.tkcostfilter(c,tp)
	--the card sent must leave a Main Monster Zone free for the Token (not a monster in the Extra Monster Zone, nor a Spell/Trap, when all 5 are full)
	return c:IsFaceup() and c:IsAbleToGraveAsCost() and Duel.GetMZoneCount(tp,c)>0
end
function c69868555.tkcost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(c69868555.tkcostfilter,tp,LOCATION_ONFIELD,0,1,e:GetHandler(),tp) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
	local g=Duel.SelectMatchingCard(tp,c69868555.tkcostfilter,tp,LOCATION_ONFIELD,0,1,1,e:GetHandler(),tp)
	Duel.SendtoGrave(g,REASON_COST)
end
function c69868555.tktg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanSpecialSummonMonster(tp,69868556,0,TYPES_TOKEN_MONSTER,0,0,1,RACE_DRAGON,ATTRIBUTE_LIGHT) end
	Duel.SetOperationInfo(0,CATEGORY_TOKEN,nil,1,0,0)
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,0,0)
end
function c69868555.tkop(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 or not e:GetHandler():IsRelateToEffect(e) then return end
	if not Duel.IsPlayerCanSpecialSummonMonster(tp,69868556,0,TYPES_TOKEN_MONSTER,0,0,1,RACE_DRAGON,ATTRIBUTE_LIGHT) then return end
	local token=Duel.CreateToken(tp,69868556)
	Duel.SpecialSummon(token,0,tp,tp,false,false,POS_FACEUP)
end
function c69868555.thcostfilter(c)
	return c:IsRace(RACE_DRAGON) and c:IsLevel(7,8) and c:IsAbleToGraveAsCost()
		and (c:IsLocation(LOCATION_HAND) or c:IsFaceup())
end
function c69868555.thcost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(c69868555.thcostfilter,tp,LOCATION_MZONE+LOCATION_HAND,0,1,e:GetHandler()) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
	local g=Duel.SelectMatchingCard(tp,c69868555.thcostfilter,tp,LOCATION_MZONE+LOCATION_HAND,0,1,1,e:GetHandler())
	Duel.SendtoGrave(g,REASON_COST)
end
function c69868555.thtg(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return e:GetHandler():IsAbleToHand() end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,e:GetHandler(),1,0,0)
end
function c69868555.thop(e,tp,eg,ep,ev,re,r,rp)
	if e:GetHandler():IsRelateToEffect(e) then
		Duel.SendtoHand(e:GetHandler(),nil,REASON_EFFECT)
		Duel.ConfirmCards(1-tp,e:GetHandler())
	end
end
function c69868555.regop(e,tp,eg,ep,ev,re,r,rp)
	if not c69868555.discon(e,tp,eg,ep,ev,re,r,rp) then return end
	local c=e:GetHandler()
	local g=e:GetLabelObject()
	--a group left over from before this card was moved or turned face-down belongs to an earlier card
	if e:GetLabel()~=c:GetFieldID() then
		g:Clear()
		e:SetLabel(c:GetFieldID())
	end
	g:Merge(eg:Filter(c69868555.cfilter,nil))
	if Duel.GetCurrentChain()==0 and not Duel.CheckEvent(EVENT_CHAIN_END) then
		c69868555.raise(e)
	end
end
function c69868555.raiseop(e,tp,eg,ep,ev,re,r,rp)
	c69868555.raise(e:GetLabelObject())
end
function c69868555.raise(ce)
	local c=ce:GetHandler()
	local g=ce:GetLabelObject()
	if #g>0 and c:IsLocation(LOCATION_SZONE) and c:IsFaceup() and c:GetFieldID()==ce:GetLabel() then
		Duel.RaiseEvent(g:Clone(),EVENT_CUSTOM+69868555,ce,0,c:GetControler(),c:GetControler(),0)
	end
	g:Clear()
end
function c69868555.raisedcon(e,tp,eg,ep,ev,re,r,rp)
	return re==e:GetLabelObject()
end
