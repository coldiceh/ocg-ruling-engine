--無効
function c80863132.initial_effect(c)
	--change effect
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_CHAINING)
	e1:SetCondition(c80863132.condition)
	e1:SetOperation(c80863132.activate)
	c:RegisterEffect(e1)
end
function c80863132.condition(e,tp,eg,ep,ev,re,r,rp)
	if Duel.GetOperationCount(ev)~=1 then return false end
	local ex,cg,cc,cp,cv=Duel.GetOperationInfo(ev,CATEGORY_DRAW)
	return ex and cv>0
end
function c80863132.activate(e,tp,eg,ep,ev,re,r,rp)
	if re:IsHasProperty(EFFECT_FLAG_PLAYER_TARGET) then
		Duel.ChangeChainOperation(ev,c80863132.repop)
	else
		--the number of cards and who draws them is only worked out when that effect resolves (for example "both
		--players draw until they have 6 cards"): let it resolve as written, with every draw replaced by
		--"both players check those cards and they are sent to the GY"
		local op=re:GetOperation()
		Duel.ChangeChainOperation(ev,function(e,tp,eg,ep,ev,re,r,rp)
			local draw=Duel.Draw
			Duel.Draw=function(p,ct,reason)
				Duel.ConfirmDecktop(p,ct)
				Duel.DiscardDeck(p,ct,REASON_EFFECT)
				return 0
			end
			local ok,err=pcall(op,e,tp,eg,ep,ev,re,r,rp)
			Duel.Draw=draw
			if not ok then error(err,0) end
		end)
	end
end
function c80863132.repop(e,tp,eg,ep,ev,re,r,rp)
	local ex,cg,cc,cp,cv=Duel.GetOperationInfo(ev,CATEGORY_DRAW)
	if cp<2 then
		Duel.DiscardDeck(cp,cv,REASON_EFFECT)
	end
end
