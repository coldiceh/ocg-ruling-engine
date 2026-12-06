--心眼の祭殿
function c92481084.initial_effect(c)
	--Activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--battle damage
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetCode(EFFECT_CHANGE_BATTLE_DAMAGE)
	e2:SetRange(LOCATION_FZONE)
	e2:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	e2:SetTargetRange(1,0)
	e2:SetLabel(0)
	e2:SetValue(c92481084.damval)
	c:RegisterEffect(e2)
	local e3=e2:Clone()
	e3:SetTargetRange(0,1)
	e3:SetLabel(1)
	c:RegisterEffect(e3)
end
--a player who gains LP instead of taking the battle damage (e.g. "Rainbow Life") takes no damage: the value is not changed
function c92481084.damval(e)
	local p=e:GetHandlerPlayer()
	if e:GetLabel()==1 then p=1-p end
	for _,te in ipairs({Duel.IsPlayerAffectedByEffect(p,EFFECT_REVERSE_DAMAGE)}) do
		local v=te:GetValue()
		if type(v)=="function" then
			if v(te,nil,REASON_BATTLE,1-p,Duel.GetAttacker()) then return -1 end
		elseif v and v~=0 then return -1 end
	end
	return 1000
end
