--コンビネーション・アタック
function c8964854.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e1:SetCondition(c8964854.condition)
	e1:SetTarget(c8964854.target)
	e1:SetOperation(c8964854.operation)
	c:RegisterEffect(e1)
	--remember the monsters that went through damage calculation while equipped with a Union monster ("equipped with a Union Monster and battled")
	if not c8964854.global_check then
		c8964854.global_check=true
		local ge1=Effect.CreateEffect(c)
		ge1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
		ge1:SetCode(EVENT_BATTLED)
		ge1:SetOperation(c8964854.checkop)
		Duel.RegisterEffect(ge1,0)
	end
end
--a monster battled while it was equipped with a Union monster: flag it until the end of the turn
function c8964854.checkop(e,tp,eg,ep,ev,re,r,rp)
	for _,bc in ipairs({Duel.GetAttacker(),Duel.GetAttackTarget()}) do
		if bc and bc:GetEquipGroup():IsExists(Card.IsHasEffect,1,nil,EFFECT_UNION_STATUS) then
			bc:RegisterFlagEffect(8964854,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
		end
	end
end
c8964854.has_text_type=TYPE_UNION
function c8964854.condition(e,tp,eg,ep,ev,re,r,rp)
	return (Duel.GetCurrentPhase()>=PHASE_BATTLE_START and Duel.GetCurrentPhase()<=PHASE_BATTLE)
end
function c8964854.filter(c,e,tp)
	if c:GetAttackAnnouncedCount()==0 then return false end
	--the equipped Union monsters that can be Special Summoned must all be summoned: there must be a free Monster Zone for each of them
	--the Union Monster equipped to the monster can be in either player's Spell & Trap Zone (the opponent's monster can be chosen)
	local g=Duel.GetMatchingGroup(c8964854.eqfilter,tp,LOCATION_SZONE,LOCATION_SZONE,nil,e,tp,c)
	if #g==0 then return false end
	if #g>1 and Duel.IsPlayerAffectedByEffect(tp,59822133) then return false end
	return Duel.GetLocationCount(c:GetOwner(),LOCATION_MZONE)>=#g
end
function c8964854.eqfilter(c,e,tp,ec)
	local op=c:GetOwner()
	return c:IsHasEffect(EFFECT_UNION_STATUS) and c:GetEquipTarget()==ec
		and Duel.GetLocationCount(op,LOCATION_MZONE)>0 and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP,op)
end
function c8964854.tgfilter(c,e,tp)
	--"a monster that battled": it must have gone through damage calculation this turn (an attack that was negated is not a battle)
	--and it must have been equipped with a Union monster at that damage calculation (not one equipped only afterwards)
	return c:GetFlagEffect(8964854)>0 and c8964854.filter(c,e,tp)
end
function c8964854.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsLocation(LOCATION_MZONE) and c8964854.tgfilter(chkc,e,tp) end
	if chk==0 then return Duel.IsExistingTarget(c8964854.tgfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,nil,e,tp) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
	Duel.SelectTarget(tp,c8964854.tgfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,nil,e,tp)
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_SZONE)
end
function c8964854.operation(e,tp,eg,ep,ev,re,r,rp)
	local tc=Duel.GetFirstTarget()
	local op=tc:GetOwner()
	if tc:IsFaceup() and tc:IsRelateToEffect(e) and Duel.GetLocationCount(op,LOCATION_MZONE)>0 then
		local g=Duel.GetMatchingGroup(c8964854.eqfilter,tp,LOCATION_SZONE,LOCATION_SZONE,nil,e,tp,tc)
		if Duel.SpecialSummon(g,0,tp,op,false,false,POS_FACEUP)>0 then
			local e1=Effect.CreateEffect(e:GetHandler())
			e1:SetType(EFFECT_TYPE_SINGLE)
			e1:SetCode(EFFECT_EXTRA_ATTACK)
			e1:SetValue(tc:GetAttackAnnouncedCount())
			e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
			tc:RegisterEffect(e1)
		end
	end
end
