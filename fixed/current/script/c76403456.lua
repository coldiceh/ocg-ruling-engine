--パワー・ウォール
function c76403456.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCategory(CATEGORY_DECKDES)
	e1:SetCode(EVENT_PRE_DAMAGE_CALCULATE)
	e1:SetCondition(c76403456.condition)
	e1:SetTarget(c76403456.target)
	e1:SetOperation(c76403456.activate)
	c:RegisterEffect(e1)
end
function c76403456.condition(e,tp,eg,ep,ev,re,r,rp)
	return Duel.GetAttacker():IsControler(1-tp)
end
function c76403456.target(e,tp,eg,ep,ev,re,r,rp,chk)
	local val=math.ceil(Duel.GetBattleDamage(tp)/500)
	if chk==0 then return val>0 and Duel.IsPlayerCanDiscardDeck(tp,val)
		and not Duel.IsPlayerAffectedByEffect(tp,EFFECT_AVOID_BATTLE_DAMAGE)
		and not c76403456.prevented(tp,Duel.GetBattleDamage(tp)) end
	Duel.SetOperationInfo(0,CATEGORY_DECKDES,nil,0,tp,0)
end
--the battle damage would become 0 when it is inflicted, by an effect that compares the final amount
--(EFFECT_REPLACE_DAMAGE, such as "Performage Trapeze Magician": no damage less than or equal to its ATK):
--this player would not take battle damage
function c76403456.prevented(tp,dam)
	for _,te in ipairs({Duel.IsPlayerAffectedByEffect(tp,EFFECT_REPLACE_DAMAGE)}) do
		local v=te:GetValue()
		if type(v)=="function" then
			dam=v(te,nil,dam,REASON_BATTLE,1-tp,Duel.GetAttacker()) or dam
		elseif v then
			dam=v
		end
		if dam==0 then return true end
	end
	return false
end
function c76403456.activate(e,tp,eg,ep,ev,re,r,rp)
	local val=math.ceil(Duel.GetBattleDamage(tp)/500)
	--if that many cards cannot be sent from the Deck, the effect is not applied at all
	if not Duel.IsPlayerCanDiscardDeck(tp,val) then return end
	Duel.DiscardDeck(tp,val,REASON_EFFECT)
	local og=Duel.GetOperatedGroup()
	--cards banished instead of going to the GY (e.g. by Macro Cosmos) still count: the battle damage still becomes 0
	if og:GetCount()<val then return end
	local e1=Effect.CreateEffect(e:GetHandler())
	e1:SetType(EFFECT_TYPE_FIELD)
	e1:SetCode(EFFECT_AVOID_BATTLE_DAMAGE)
	e1:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e1:SetTargetRange(1,0)
	e1:SetReset(RESET_PHASE+PHASE_DAMAGE)
	Duel.RegisterEffect(e1,tp)
end
