--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:SetEntityFading(ent)
	self.entity = ent
	self:SetEntClass(ent:GetClass())
	self:SetEntModel(ent:GetModel())
	self:SetEntPos(ent:GetPos())
end

function ENT:Initialize()
	self:DrawShadow(false)
	self:SetModel("models/blackout.mdl")
	self.change = false
	self.Active = false
	self.initent = false
end

function ENT:InitActions()
	self.change = false
	self.Active = false
	self.initent = false

	if(!IsValid(self.entity)) then
		t = ents.FindInSphere(self:GetEntPos(),50)
		for k,v in pairs(t) do
			if v:GetClass() == self:GetEntClass() && v:GetModel() == self:GetEntModel() then
				self.entity = v
				break
			end
		end
	end
end

function ENT:Think()
	if !IsValid(self.entity) then
		self:OnRemove()
	end
	
	if self.initent == false then
		self.entity:DrawShadow(false)
		self.entity.FadingDoor = 0
		if self:GetInverse() == 1 then
			self:ActivateFading()
		end
		self.initent = true
	end

	if self.change == true then
		if self.Active == true then
			self:DeactivateFading()
		else
			self:ActivateFading()
		end
		self.change = false
	end
end

function ENT:SetCollides(ent)
	if !IsValid(ent) then return end
	if self:GetNoCollideCombines() == 1 then
		local combines = {"npc_combine_s", "npc_cscanner", "npc_hunter", "npc_manhack", "npc_mortarsynth", "npc_rollermine", "npc_clawscanner", "npc_combinegunship", "npc_helicopter", "npc_combine_assassin", "npc_metropolice", "npc_stalker", "npc_strider", "monster_alien_controller", "monster_alien_grunt", "monster_alien_slave", "monster_alien_tor", "monster_babygarg", "monster_gargantua"}
		for k, class in pairs(combines) do
			if ent:GetClass() == class then
				constraint.NoCollide(self.entity,ent,0,0)
			end
		end
	end

	if self:GetNoCollideCombineGrenades() == 1 then
		local combinegrenades = {"npc_grenade_frag", "monster_hornet", "prop_combine_ball", "obj_grenade_flechette", "obj_con_projectile_energy", "obj_con_projectile_energy_large", "obj_garg_tracer", "obj_nil_projectile_energy", "obj_nil_projectile_energy_large", "obj_tor_projectile"}
		for k, class in pairs(combinegrenades) do
			if ent:GetClass() == class then
				constraint.NoCollide(self.entity,ent,0,0)
			end
		end
	end

	if self:GetNoCollideGrenades() == 1 then
		// no agregar otras entidades distintas a estas ya que ocacionan errores fatales
		local grenades = {"rpg_missile", "ai_rpg", "obj_bullsquid_spit", "obj_crossbow_bolt", "obj_firesphere", "obj_grenade", "obj_handgrenade", "obj_gonarch_spit", "obj_gonome_acid", "obj_hybridsquid_spit", "obj_icesphere", "obj_kingpin_projectile_energy", "obj_pitdrone_spike", "obj_poisonsquid_spit", "obj_rpg", "obj_satchel", "obj_voltigore_beam", "obj_spore"}
		for k, class in pairs(grenades) do
			if ent:GetClass() == class then
				constraint.NoCollide(self.entity,ent,0,0)
			end
		end
	end

	// Specific classes nocollide
	if (self:GetNoCollideClass1() != "" && ent:GetClass() == self:GetNoCollideClass1()) ||
	   (self:GetNoCollideClass2() != "" && ent:GetClass() == self:GetNoCollideClass2()) ||
	   (self:GetNoCollideClass3() != "" && ent:GetClass() == self:GetNoCollideClass3()) ||
	   (self:GetNoCollideClass4() != "" && ent:GetClass() == self:GetNoCollideClass4()) ||
	   (self:GetNoCollideClass5() != "" && ent:GetClass() == self:GetNoCollideClass5()) ||
	   (self:GetNoCollideClass6() != "" && ent:GetClass() == self:GetNoCollideClass6()) ||
	   (self:GetNoCollideClass7() != "" && ent:GetClass() == self:GetNoCollideClass7()) ||
	   (self:GetNoCollideClass8() != "" && ent:GetClass() == self:GetNoCollideClass8()) ||
	   (self:GetNoCollideClass9() != "" && ent:GetClass() == self:GetNoCollideClass9()) ||
	   (self:GetNoCollideClass10() != "" && ent:GetClass() == self:GetNoCollideClass10()) 
	then
		constraint.NoCollide(self.entity,ent,0,0)
	end
end

function ENT:ActivateFading()
	if self:GetOnHeatwave() == 1 then
		self.Material = self.entity:GetMaterial()
		self.entity:SetMaterial("sprites/heatwave")
	else
		self.entity:SetColor( Color(0, 0, 0, 0) )
	end
	if self:GetAlwaysSolid() == 0 then
		self.entity:SetNotSolid(true)
		self.entity:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
	end
	self.Active = true
end

function ENT:DeactivateFading()
	if self:GetOnHeatwave() == 1 then
		local Material = self.Material || ""
		self.entity:SetMaterial(Material)
	else
		self.entity:SetColor( Color(255, 255, 255, 255) )
	end
	if self:GetAlwaysSolid() == 0 then
		self.entity:SetNotSolid(false)
	end
	self.entity:SetCollisionGroup(COLLISION_GROUP_NONE)
	self.Active = false
end

function firefadingfunction( pl, ent )
	ent.change = true
end

function ENT:OnRemove()
      if IsValid(self.entity) then
      	numpad.Remove(self.Keypad1)
      	self.entity:Remove()
      end
end

function ENT:MyRestore()
	self:InitActions()
	self:BindingNumpads(self.plyIndex)
end

function ENT:BindingNumpads(plyIndex, key1)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1) then
		self.key1 = key1
	end

	local EntPly = player.GetByID(plyIndex)
	if(self.key1) then
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "firefadingdoor", self)
	end

end

numpad.Register("firefadingdoor", firefadingfunction )

hook.Add("OnEntityCreated", "SetCollidesToFaddingDoor", function( ent ) 
	timer.Simple(0.2,function() 
		local faddingdoors = ents.FindByClass("sent_fadingdoor")
		for key,faddingdoor in pairs(faddingdoors) do
			faddingdoor:SetCollides(ent)
		end
	end)
end)
