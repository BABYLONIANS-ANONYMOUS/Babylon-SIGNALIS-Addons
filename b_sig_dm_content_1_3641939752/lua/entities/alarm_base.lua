AddCSLuaFile()

if WireLib then
	DEFINE_BASECLASS("base_wire_entity")
else
	DEFINE_BASECLASS("base_anim")
end

ENT.Spawnable				=  false
ENT.AdminSpawnable			=  false
ENT.PrintName				=  "Base siren"
ENT.Category				=  "Alarms"
ENT.WireDebugName			=  "Alarm"

ENT.Model					=  ""
ENT.AlarmType				= 1
ENT.AlarmSND				= ""
ENT.AlarmSNDPath			= ""
ENT.AlarmVolume				= 1
ENT.AlarmDBLvl				= 75
ENT.AlarmPitch				= 100

if SERVER then

function ENT:Initialize()
	if self.AlarmSNDPath ~= "" then
		sound.Add( {
			name = tostring(self.AlarmSND),
			channel = CHAN_STATIC,
			volume = self.AlarmVolume,
			level = self.AlarmDBLvl,
			pitch = self.AlarmPitch,
			sound = "^"..tostring(self.AlarmSNDPath)
		} )
	else
		sound.Add( {
			name = tostring(self.AlarmSND),
			channel = CHAN_STATIC,
			volume = self.AlarmVolume,
			level = self.AlarmDBLvl,
			pitch = self.AlarmPitch,
			sound = "alarms/"..tostring(self.AlarmSND)..".wav"
		} )
	end

	self:SetModel(self.Model)
	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetSolid( SOLID_VPHYSICS )
	self:SetMoveType( MOVETYPE_VPHYSICS )
	--self:SetUseType( ONOFF_USE )
	
	self:SetUseType(SIMPLE_USE)

	self.Activated = false
	
	local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then	
		phys:Wake()
	end
	
	if WireLib and WireLib.CreateInputs then
		self.Inputs = WireLib.CreateSpecialInputs(self, {"Activate", "Deactivate"}, {"NORMAL", "NORMAL"})
	end
	
	self:StartMotionController()
end

function ENT:TriggerInput(iname, value)
	if iname == "Activate" then
		if value > 0 then
			if self.Activated ~= true then
				self:Havok()
				self:EmitSound( "buttons/lever4.wav", 62, 100 )
				self.Activated = true
			end
		end
	elseif iname == "Deactivate" then
		if value > 0 then
			if self.Activated == true then
				self:EndHavok()
				self:EmitSound( "buttons/lever5.wav", 72, 100 )
				self.Activated = false
			end
		end
	end
end 

function ENT:Use( activator, caller )
	if timer.TimeLeft( "maxusedelay"..self:EntIndex() ) == nil then
		if self.Activated ~= true and (self.AdminOnly ~= true or activator:IsAdmin() or !WireLib) then
			self:Havok()
			self:EmitSound( "buttons/button1.wav", 62, 100 )
			self.Activated = true
			timer.Create( "maxusedelay"..self:EntIndex(), 1, 1, function() end )	
		elseif self.Activated == true and (self.AdminOnly ~= true or activator:IsAdmin() or !WireLib) then
			self:EndHavok() 
			self:EmitSound( "buttons/button1.wav", 72, 100 )
			self.Activated = false
			timer.Create( "maxusedelay"..self:EntIndex(), 1, 1, function() end )	
		end
	end
end

function ENT:Think()
	if self.Activated == true then

	end
	if WireLib then
		self:SetOverlayText("Active: "..tostring(self.Activated))
	end
end

function ENT:Havok()	
	if self.AlarmType == 2 then
		if !IsValid(self.sound) then
			self.sound = ents.Create("ambient_generic")
			self.sound:SetPos(self:GetPos())
			--self.sound:SetKeyValue( "targetname", "alarm"..tostring(self:EntIndex()) )
			self.sound:SetKeyValue( "message" , tostring(self.AlarmSND))
			self.sound:SetKeyValue( "spawnflags", "17" )
			self.sound:SetKeyValue( "radius", "1250" )
			self.sound:SetKeyValue( "pitch", "120" )
			self.sound:SetKeyValue( "pitchstart", "100" )
			self.sound:SetKeyValue( "health", "10" ) -- volume
			self.sound:SetParent(self)
			self.sound:Spawn()
			self.sound:Activate()
			self.sound.DoNotDuplicate = true
			self.sound:Fire("PlaySound","",0.1)
			--self:DeleteOnRemove(self.sound)
		end
	else
		self:EmitSound(tostring(self.AlarmSND))
	end
end

function ENT:EndHavok()
	if IsValid(self.sound) then
		self.sound:Fire("volume","0",0)
		self.sound:Fire("stop","",0.1)
		self.sound:Fire("kill","",0.2)
	end
	
	self:StopSound(tostring(self.AlarmSND))
end

function ENT:OnTakeDamage( damage )
	self:TakePhysicsDamage(damage)
end

function ENT:PhysicsCollide(data, phys)
	if data.DeltaTime > 0.2 then
		if data.Speed > 250 then
			self:EmitSound("physics/metal/paintcan_impact_hard" .. math.random(1, 3) .. ".wav", 75, math.random(90,110), 0.5)
		else
			self:EmitSound("physics/metal/metal_computer_impact_soft" .. math.random(1, 3) .. ".wav", 75, math.random(90,110), 0.5)
		end
	end
end

function ENT:OnRemove()
	self:EndHavok()
	self:EmitSound("physics/metal/metal_box_break" .. math.random(1, 2) .. ".wav",75,100,0.5)
	
	if WireLib then
		Wire_Remove(self)
	end
end

function ENT:UpdateTransmitState()
	return TRANSMIT_ALWAYS
end

--[[function ENT:OnRestore()
    WireLib.Restored(self)
end

function ENT:BuildDupeInfo()
	return WireLib.BuildDupeInfo(self)
end

function ENT:ApplyDupeInfo(ply, ent, info, GetEntByID)
	WireLib.ApplyDupeInfo(ply, ent, info, GetEntByID)
end

function ENT:PreEntityCopy()
	duplicator.ClearEntityModifier(self, "WireDupeInfo") 
	-- build the DupeInfo table and save it as an entity mod
	local DupeInfo = self:BuildDupeInfo()
	if DupeInfo then
		duplicator.StoreEntityModifier(self, "WireDupeInfo", DupeInfo)
	end
end

function ENT:OnEntityCopyTableFinish(dupedata)
	-- Called by Garry's duplicator, to modify the table that will be saved about an ent

	-- Remove anything with non-string keys, or util.TableToJSON will crash the game
	dupedata.OverlayData_UpdateTime = nil
end

local function EntityLookup(CreatedEntities)
	return function(id, default)
		if id == nil then return default end
		if id == 0 then return game.GetWorld() end
		local ent = CreatedEntities[id]
		if IsValid(ent) then return ent else return default end
	end
end

function ENT:OnDuplicated()
	self.DuplicationInProgress = true
end

function ENT:PostEntityPaste(Player,Ent,CreatedEntities)
	-- We manually apply the entity mod here rather than using a
	-- duplicator.RegisterEntityModifier because we need access to the
	-- CreatedEntities table.
	if Ent.EntityMods and Ent.EntityMods.WireDupeInfo then
		Ent:ApplyDupeInfo(Player, Ent, Ent.EntityMods.WireDupeInfo, EntityLookup(CreatedEntities))
	end
	self.DuplicationInProgress = nil
end]]
end