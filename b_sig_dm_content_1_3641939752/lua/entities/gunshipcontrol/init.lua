--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004f.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);

	self.RotorCrashingLoop = CreateSound(self, "npc/combine_gunship/gunship_crashing1.wav")
   	self.MyPlayersPlayingCrashing = {}

	self.firstcomanddestroy = true
	self.timedestroy = nil
	self.myencounter = nil
	self.foundentity = false
	self:InitActions()
	
end

function ENT:InitActions()
	if self:GetCrashPoint() == 1 then
		self.mycrashpoint = ents.Create("info_target_gunshipcrash")
		self.mycrashpoint:SetPos(self:GetPos())
		self.mycrashpoint:Spawn()
		self.mycrashpoint:Activate()
		self:DeleteOnRemove(self.mycrashpoint)
	end
end

function ENT:Think()
	self:CheckEntityExist()
	if self:GetOnRagdoll() == 1 then
		gunships = ents.FindByClass("npc_combinegunship")
		for _, gunship in pairs(gunships) do
			if gunship:GetName() == self:GetGunship() then
				if gunship:Health() <= 0 then
			   		if self.firstcomanddestroy == true then
			     		self.RotorCrashingLoop:Play()
						for dir,ply in pairs(player:GetAll()) do
							if ply:GetPos():Distance(self:GetPos()) <= 4000 && !ply:GetNWBool("TraviesoGunship_IsPlayingCrashingRotor",false) then
								ply:SetNWBool("TraviesoGunship_IsPlayingCrashingRotor",true)
								ply.TraviesoGunship_CrashingRotorSound = CreateSound(ply,"npc/combine_gunship/gunship_crashing1.wav")
								ply.TraviesoGunship_CrashingRotorSound:Play()
								table.insert(self.MyPlayersPlayingCrashing, ply)
							end
						end
			     		gunship:Fire("selfdestruct")
			     		gunship:Ignite( 10, 0 )
			     		self.timedestroy = CurTime() + 2.9
			     		self.firstcomanddestroy = false
			   		end
			   		if self.timedestroy != nil && CurTime() >= self.timedestroy then
						local bar = ents.Create("env_shake")
					  	bar:SetPos(gunship:GetPos())
					  	bar:SetKeyValue("amplitude","8")
					  	bar:SetKeyValue("radius","4000")
					  	bar:SetKeyValue("duration","0.75")
					  	bar:SetKeyValue("frequency","128")
					  	bar:Fire( "StartShake", 0, 0 )

				   		local blargity = EffectData()
					  	blargity:SetStart(gunship:GetPos())
					  	blargity:SetOrigin(gunship:GetPos())
					  	blargity:SetScale(50)
					  	sound.Play("npc/combine_gunship/gunship_explode2.wav",gunship:GetPos(),500,100,1)
					  	util.Effect("HelicopterMegaBomb",blargity)
					  	util.Effect( "Explosion", blargity )

				        local body = ents.Create("prop_ragdoll")
					  	self.body = body
					  	self.body:SetModel("models/gunship.mdl")
					  	self.body:SetPos( gunship:GetPos() )
					  	self.body:SetAngles( gunship:GetAngles() )
					  	self.body:Spawn()
					  	self.body:Ignite( 45, 0 )

						local entVel
						local entPhys = gunship:GetPhysicsObject()
						if entPhys:IsValid() then
							entVel = entPhys:GetVelocity()
						else 
							entVel = gunship:GetVelocity() 
						end
						for i=0,body:GetPhysicsObjectCount() -1 do
							local bone = body:GetPhysicsObjectNum(i)
							if IsValid(bone) then
								local bonepos, boneang = gunship:GetBonePosition(body:TranslatePhysBoneToBone(i))
								bone:SetPos(bonepos)
								bone:SetAngles(boneang)
								bone:AddVelocity(entVel)
							end
						end
						self.timedestroy = nil
						gunship:Remove()
				        self:Remove()
			   		end
				end
		   	end
		end
	else
		gunships = ents.FindByClass("npc_combinegunship")
		for _, gunship in pairs(gunships) do
			if gunship:GetName() == self:GetGunship() then
				if gunship:Health() <= 0 then
					if self.firstcomanddestroy == true then
						self.RotorCrashingLoop:Play()
						for dir,ply in pairs(player:GetAll()) do
							if ply:GetPos():Distance(self:GetPos()) <= 4000 && !ply:GetNWBool("TraviesoGunship_IsPlayingCrashingRotor",false) then
								ply:SetNWBool("TraviesoGunship_IsPlayingCrashingRotor",true)
								ply.TraviesoGunship_CrashingRotorSound = CreateSound(ply,"npc/combine_gunship/gunship_crashing1.wav")
								ply.TraviesoGunship_CrashingRotorSound:Play()
								table.insert(self.MyPlayersPlayingCrashing, ply)
							end
						end
						self.firstcomanddestroy = false
					end
				end
			end
		end
	end
end

function ENT:CheckEntityExist()
	self.founds = 0
	gunships = ents.FindByClass("npc_combinegunship")
	for _, gunship in pairs(gunships) do
		if gunship:GetName() == self:GetGunship() then
			self.founds = self.founds +1
			if self.foundentity == false then
			   self.foundentity = true
			end
		end
	end
	if self.foundentity == true && self.founds == 0 then
		self:Remove()
	end
end

function ENT:OnRemove()
	if IsValid(self.mycrashpoint) then
		self.mycrashpoint:Remove()
	end
	if self.RotorCrashingLoop:IsPlaying() then
		self.RotorCrashingLoop:Stop()
	end
	if table.Count(self.MyPlayersPlayingCrashing) > 0 then
		for dir,ply in pairs(self.MyPlayersPlayingCrashing) do
			ply:SetNWBool("TraviesoGunship_IsPlayingCrashingRotor",false)
			if ply.TraviesoGunship_CrashingRotorSound then
				ply.TraviesoGunship_CrashingRotorSound:Stop()
			end
			self.MyPlayersPlayingCrashing[dir] = nil
		end
	end
    self:Remove()
end

function ENT:MyRestore()
	self:InitActions()
end