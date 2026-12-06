--閃光を吸い込むマジック・ミラー
function c53341729.initial_effect(c)
	--activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--disable
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_CONTINUOUS+EFFECT_TYPE_FIELD)
	e2:SetRange(LOCATION_SZONE)
	e2:SetCode(EVENT_CHAIN_SOLVING)
	e2:SetOperation(c53341729.disop)
	c:RegisterEffect(e2)
	--the attribute a monster that activated in the Monster Zone had when it was last seen there (on each activation and
	--after each chain link resolves), for one moved to where the core keeps no record of it (Spell & Trap Zone, Xyz material)
	if not c53341729.global_check then
		c53341729.global_check=true
		c53341729.mzone_attr={}
		local ge1=Effect.CreateEffect(c)
		ge1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
		ge1:SetCode(EVENT_CHAINING)
		ge1:SetOperation(c53341729.attrop)
		Duel.RegisterEffect(ge1,0)
		local ge2=ge1:Clone()
		ge2:SetCode(EVENT_CHAIN_SOLVED)
		Duel.RegisterEffect(ge2,0)
		local ge3=ge1:Clone()
		ge3:SetCode(EVENT_CHAIN_END)
		ge3:SetOperation(c53341729.attrclear)
		Duel.RegisterEffect(ge3,0)
	end
end
function c53341729.attrop(e,tp,eg,ep,ev,re,r,rp)
	for i=1,Duel.GetCurrentChain() do
		local te,loc=Duel.GetChainInfo(i,CHAININFO_TRIGGERING_EFFECT,CHAININFO_TRIGGERING_LOCATION)
		local tc=te:GetHandler()
		if loc==LOCATION_MZONE and tc:IsLocation(LOCATION_MZONE) then
			c53341729.mzone_attr[tc]=tc:GetAttribute()
		end
	end
end
function c53341729.attrclear(e,tp,eg,ep,ev,re,r,rp)
	c53341729.mzone_attr={}
end
function c53341729.disop(e,tp,eg,ep,ev,re,r,rp)
	local loc=Duel.GetChainInfo(ev,CHAININFO_TRIGGERING_LOCATION)
	local rc=re:GetHandler()
	-- a monster that activated in the Monster Zone and is no longer there: judged by its attribute as that monster,
	-- i.e. the attribute it had when it was last in the Monster Zone
	local attr=rc:GetAttribute()
	if loc==LOCATION_MZONE and not rc:IsLocation(LOCATION_MZONE) then
		if not rc:IsOnField() and not rc:IsLocation(LOCATION_OVERLAY) and rc:IsPreviousLocation(LOCATION_MZONE) then
			attr=rc:GetPreviousAttributeOnField()
		else
			attr=c53341729.mzone_attr[rc] or Duel.GetChainInfo(ev,CHAININFO_TRIGGERING_ATTRIBUTE)
		end
	end
	if re:IsActiveType(TYPE_MONSTER) and (loc==LOCATION_MZONE or loc==LOCATION_GRAVE)
		and attr&ATTRIBUTE_LIGHT~=0 then
		Duel.NegateEffect(ev)
	end
end
