TFA.INS2 = TFA.INS2 or {}

local rigmdl = Model("models/weapons/tfa_ins2/c_ins2_pmhands.mdl")

local function CleanINS2ProxyHands()
	if IsValid(TFA.INS2.HandsEnt) then
		TFA.INS2.HandsEnt:RemoveEffects(EF_BONEMERGE)
		TFA.INS2.HandsEnt:RemoveEffects(EF_BONEMERGE_FASTCULL)
		TFA.INS2.HandsEnt:SetParent(NULL)

		TFA.INS2.HandsEnt:Remove()
	end
end

local function tryParentHands(Hands, ViewModel, Player, Weapon) -- hey look no more drawmodel
	if not IsValid(ViewModel) or not IsValid(Weapon) or not Weapon.IsTFAWeapon then
		CleanINS2ProxyHands()

		return
	end

	if not IsValid(Hands) then return end -- Hi Gmod Can Hands ????

	if ViewModel:LookupBone("R ForeTwist") and not ViewModel:LookupBone("ValveBiped.Bip01_R_Hand") then -- assuming we are ins2 only skeleton
		if not IsValid(TFA.INS2.HandsEnt) then
			TFA.INS2.HandsEnt = ClientsideModel(rigmdl)
			TFA.INS2.HandsEnt:SetNoDraw(true)
		end

		local HandsEnt = TFA.INS2.HandsEnt

		HandsEnt:SetParent(ViewModel)
		HandsEnt:SetPos(ViewModel:GetPos())
		HandsEnt:SetAngles(ViewModel:GetAngles())

		if not HandsEnt:IsEffectActive(EF_BONEMERGE) then
			HandsEnt:AddEffects(EF_BONEMERGE)
			HandsEnt:AddEffects(EF_BONEMERGE_FASTCULL)
		end

		Hands:SetParent(HandsEnt)
	else
		CleanINS2ProxyHands()
	end
end

hook.Add("PreDrawPlayerHands", "TFA_INS2_HandsWhatTheFuck", tryParentHands)