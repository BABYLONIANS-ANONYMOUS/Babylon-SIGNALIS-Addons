
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include( 'shared.lua' )

/*---------------------------------------------------------
   Name: Initialize
---------------------------------------------------------*/
function ENT:Initialize()
	self:InitActions()
end

function ENT:InitActions()
	if self:GetModel() == "models/rena_crysis2/semi_truck.mdl" then
		self.StartHealth = 800
		self.DestroyedModel = "models/rena_crysis2/semi_truck_destroyed.mdl"
		self.tires = 0
	elseif self:GetModel() == "models/props_vehicles/m35woodback.mdl" then
		self.StartHealth = 800
		self.DestroyedModel = "models/props_vehicles/m35_blown.mdl"
		self.tires = 0
	else
		self.StartHealth = 400
		if self:GetModel() == "models/rena_crysis2/civil_car_a.mdl" then
			self.DestroyedModel = "models/rena_crysis2/civil_car_destroyed.mdl"
			self.tires = 3
		elseif self:GetModel() == "models/rena_crysis2/civil_car_c.mdl" then
			self.DestroyedModel = "models/rena_crysis2/civil_car_c_destroyed.mdl"
			self.tires = 3
		elseif self:GetModel() == "models/rena_crysis2/civil_car_d.mdl" then
			self.DestroyedModel = "models/rena_crysis2/civil_car_d_destroyed.mdl"
			self.tires = 4
		elseif self:GetModel() == "models/rena_crysis2/civil_car_e.mdl" then
			self.DestroyedModel = "models/rena_crysis2/civil_car_e_destroyed.mdl"
			self.tires = 4
		elseif self:GetModel() == "models/props_vehicles/car004a_physics.mdl" then
			self.DestroyedModel = "models/props_vehicles/car005b_physics.mdl"
			self.tires = 4
			self.light = 0
			self.alarm = 0
		elseif self:GetModel() == "models/props_vehicles/hummer.mdl" then
			self.DestroyedModel = "models/props_vehicles/hummer_destroyed.mdl"
			self.tires = 0
		elseif self:GetModel() == "models/props_vehicles/jeep01.mdl" then
			self.DestroyedModel = "models/props_vehicles/jeep01_burnt.mdl"
			self.tires = 0
		elseif self:GetModel() == "models/props_vehicles/crownvic_static.mdl" then
			self.DestroyedModel = "models/props_vehicles/crownvic_destroyed.mdl"
			self.tires = 0
		end
	end

	self:SetSkin(self.skin || 0)
	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetMoveType( MOVETYPE_VPHYSICS )
	self:SetSolid( SOLID_VPHYSICS )
	local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
		phys:SetMass(2000)
	end

	self:SetMaxHealth(self.StartHealth)
	self:SetHealth(self.StartHealth)
	self.BombActive = true
	self.Smoking = false
	self.Flaming = false
	self.DieTime = 0

	self.lastdamagetime = CurTime() + 1
	self.lastalarmtime = CurTime() + 1
	self.playingalarm = false
	self.istruck = self:GetModel() == "models/rena_crysis2/semi_truck.mdl" || self:GetModel() == "models/props_vehicles/m35woodback.mdl"

	if self.light == 1 then
	   	self.lighttickdelay = 0
	   	self.lighttickon = false
	   	local positions 
		if self:GetModel() == "models/rena_crysis2/semi_truck.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*-166 + self:GetRight()*74 + self:GetUp()*55,
		   		self:GetPos() + self:GetForward()*-166 + self:GetRight()*-26 + self:GetUp()*55
		   	}
		elseif self:GetModel() == "models/rena_crysis2/civil_car_a.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*94 + self:GetRight()*23 + self:GetUp()*31,
		   		self:GetPos() + self:GetForward()*94 + self:GetRight()*-30 + self:GetUp()*31,
		   		self:GetPos() + self:GetForward()*-96 + self:GetRight()*-30 + self:GetUp()*37,
		   		self:GetPos() + self:GetForward()*-96 + self:GetRight()*23 + self:GetUp()*37
		   	}
		elseif self:GetModel() == "models/rena_crysis2/civil_car_c.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*79 + self:GetRight()*24 + self:GetUp()*25,
		   		self:GetPos() + self:GetForward()*79 + self:GetRight()*-24 + self:GetUp()*25,
		   		self:GetPos() + self:GetForward()*-80 + self:GetRight()*-23 + self:GetUp()*37,
		   		self:GetPos() + self:GetForward()*-80 + self:GetRight()*23 + self:GetUp()*37
		   	}
		elseif self:GetModel() == "models/rena_crysis2/civil_car_d.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*-90 + self:GetRight()*-22 + self:GetUp()*37,
		   		self:GetPos() + self:GetForward()*-90 + self:GetRight()*21 + self:GetUp()*37,
		   		self:GetPos() + self:GetForward()*95 + self:GetRight()*25 + self:GetUp()*43,
		   		self:GetPos() + self:GetForward()*95 + self:GetRight()*-27 + self:GetUp()*43
		   	}
		elseif self:GetModel() == "models/rena_crysis2/civil_car_e.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*-79 + self:GetRight()*-21 + self:GetUp()*31,
		   		self:GetPos() + self:GetForward()*-79 + self:GetRight()*26 + self:GetUp()*31,
		   		self:GetPos() + self:GetForward()*102 + self:GetRight()*25 + self:GetUp()*39,
		   		self:GetPos() + self:GetForward()*102 + self:GetRight()*-20 + self:GetUp()*39
		   	}
		elseif self:GetModel() == "models/props_vehicles/hummer.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*120 + self:GetRight()*-21 + self:GetUp()*45,
		   		self:GetPos() + self:GetForward()*120 + self:GetRight()*24 + self:GetUp()*45,
		   		self:GetPos() + self:GetForward()*-120 + self:GetRight()*40 + self:GetUp()*50,
		   		self:GetPos() + self:GetForward()*-120 + self:GetRight()*-40 + self:GetUp()*50,
		   		self:GetPos() + self:GetForward()*118 + self:GetRight()*-48 + self:GetUp()*52,
		   		self:GetPos() + self:GetForward()*118 + self:GetRight()*48 + self:GetUp()*52
		   	}
		elseif self:GetModel() == "models/props_vehicles/jeep01.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*102 + self:GetRight()*-28 + self:GetUp()*-2,
		   		self:GetPos() + self:GetForward()*102 + self:GetRight()*28 + self:GetUp()*-2,
		   		self:GetPos() + self:GetForward()*-92 + self:GetRight()*33 + self:GetUp()*-2,
		   		self:GetPos() + self:GetForward()*-92 + self:GetRight()*-33 + self:GetUp()*-2
		   	}
		elseif self:GetModel() == "models/props_vehicles/crownvic_static.mdl" then
			positions = { // GetRight es hacia adelante en este modelo, GetForward hacia los lados
		   		self:GetPos() + self:GetForward()*25 + self:GetRight()*100 + self:GetUp()*22,
		   		self:GetPos() + self:GetForward()*-25 + self:GetRight()*100 + self:GetUp()*22,
		   		self:GetPos() + self:GetForward()*33 + self:GetRight()*-132 + self:GetUp()*25,
		   		self:GetPos() + self:GetForward()*-33 + self:GetRight()*-132 + self:GetUp()*25,
		   		self:GetPos() + self:GetForward()*40 + self:GetRight()*86 + self:GetUp()*20,
		   		self:GetPos() + self:GetForward()*-40 + self:GetRight()*86 + self:GetUp()*20
		   	}
		elseif self:GetModel() == "models/props_vehicles/m35woodback.mdl" then
			positions = {
		   		self:GetPos() + self:GetForward()*140 + self:GetRight()*-20 + self:GetUp()*65,
		   		self:GetPos() + self:GetForward()*140 + self:GetRight()*20 + self:GetUp()*65,
		   		self:GetPos() + self:GetForward()*-158 + self:GetRight()*30 + self:GetUp()*42,
		   		self:GetPos() + self:GetForward()*-158 + self:GetRight()*-30 + self:GetUp()*42,
		   		self:GetPos() + self:GetForward()*130 + self:GetRight()*-40 + self:GetUp()*55,
		   		self:GetPos() + self:GetForward()*130 + self:GetRight()*40 + self:GetUp()*55
		   	}
		end
		self.mylights = {}

		local lights
		if self:GetModel() == "models/rena_crysis2/semi_truck.mdl" then 
			lights = 2
		elseif self:GetModel() == "models/props_vehicles/hummer.mdl" || self:GetModel() == "models/props_vehicles/m35woodback.mdl" || self:GetModel() == "models/props_vehicles/crownvic_static.mdl" then
			lights = 6
		else
			lights = 4
		end

		for i=1,lights do
			local light = ents.Create("env_sprite")
			light:SetPos( positions[i] )
			light:SetKeyValue("rendercolor", "0 0 0")
	   		light:SetKeyValue("model", "sprites/glow01.spr")
			light:SetKeyValue("rendermode", "5")
			light:SetKeyValue("scale", "0.6")
			light:SetKeyValue("spawnflags", "1")
			light:SetParent(self)
			light:Spawn()
			light:Activate()
			self:DeleteOnRemove(light)
			table.insert(self.mylights,light)
	   	end
	end
end

function ENT:SetSkinColor(number)
	self.skin = number
end

function ENT:SetAlarmSound(bool)
	self.alarm = bool
end

function ENT:SetAlarmLight(bool)
	self.light = bool
end

function ENT:SystemAlarmControl()
	if self.playingalarm then
		if self.playingalarm < CurTime() then
			self.playingalarm = false
			for i=1,table.Count(self.mylights) do
				self.mylights[i]:SetKeyValue("rendercolor", "0 0 0")
			end
			self.lighttickon = false 
		else
			if self.lighttickdelay <= CurTime() then
				self.lighttickdelay = CurTime() + 0.5
				if self.lighttickon then 
					for i=1,table.Count(self.mylights) do
						self.mylights[i]:SetKeyValue("rendercolor", "0 0 0")
					end
					self.lighttickon = false 
				else 
					for i=1,table.Count(self.mylights) do
						if i <= 2 then
							self.mylights[i]:SetKeyValue("rendercolor", "255 255 255")
						elseif i <= 4 then
							self.mylights[i]:SetKeyValue("rendercolor", "255 0 0")
						else
							self.mylights[i]:SetKeyValue("rendercolor", "255 130 0")
						end
					end
					self.lighttickon = true 
				end
			end
		end
	elseif (self.lastdamagetime + 2 < CurTime() || self.lastalarmtime + 10 < CurTime()) then 
		if math.random(1,5) == 4 && self.alarm == 1 then
			self.longalarm = CreateSound(self, "car_alarm.mp3")
	   		self.longalarm:PlayEx(500,100)
			self.playingalarm = CurTime() + 49
			timer.Simple(49,function()
	   				if IsValid(self) then
	   					self.longalarm:Stop()
	   					self.lastalarmtime = CurTime()
	   					self.playingalarm = false
	   				end
	   			end)
		elseif math.random(1,6) <= 3 then
			if self.alarm == 1 then
				self:EmitSound("hitalarm.mp3", 500, 100)
				self.lastalarmtime = CurTime()
			end
			if self.light == 1 then
				for i=1,table.Count(self.mylights) do
					if i <= 2 then
						self.mylights[i]:SetKeyValue("rendercolor", "255 255 255")
					elseif i <= 4 then
							self.mylights[i]:SetKeyValue("rendercolor", "255 0 0")
						else
							self.mylights[i]:SetKeyValue("rendercolor", "255 130 0")
					end
				end
				timer.Simple(0.6,function()
	   				if IsValid(self) then
	   					for i=1,table.Count(self.mylights) do
							self.mylights[i]:SetKeyValue("rendercolor", "0 0 0")
						end
	   				end
	   			end)
	   		end
		end
	end

	if !self.playingalarm && self.lighttickon then 
		for i=1,table.Count(self.mylights) do
			self.mylights[i]:SetKeyValue("rendercolor", "0 0 0")
		end
		self.lighttickon = false 
	end
	self.lastdamagetime = CurTime()
end

function ENT:OnTakeDamage( dmginfo )
	if self:WaterLevel() > 1 then return end
	if dmginfo:GetInflictor():GetClass() == "env_fire" && IsValid(self.fire) && dmginfo:GetInflictor() == self.fire then return end

	self:TakePhysicsDamage( dmginfo )
	if !self.BombActive then return end

	if dmginfo:IsExplosionDamage() && dmginfo:GetDamage() >= 140 && dmginfo:GetInflictor():GetClass() != "ent_explosivecar" then
		self:Detonate()
	end

	if self:Health() - dmginfo:GetDamage() <= 0 then
		self:Detonate()
	else
		self:SetHealth(self:Health() - dmginfo:GetDamage())
	end

	if dmginfo:IsBulletDamage() then
		self:EmitSound("hitcar".. math.random(1,5) ..".WAV", 500, 70, 1)
	end

	if !self.playingalarm && (self.alarm == 1 || self.light == 1) then
		self:SystemAlarmControl()
	end

	if !self.Smoking && self:Health() <= (self.StartHealth / 2) then
		self:CalculateParticlePos("smoke")
		self.smoke = ents.Create("env_smokestack")
		self.smoke:SetPos(self.particlePos)
		self.smoke:SetKeyValue("InitialState", "1")
		self.smoke:SetKeyValue("Speed", "8")
		self.smoke:SetKeyValue("Rate", "5")
		self.smoke:SetKeyValue("StartSize", "15")
		self.smoke:SetKeyValue("EndSize", "30")
		self.smoke:SetKeyValue("JetLength", "35")
		self.smoke:SetKeyValue("SpreadSpeed", "5")
		self.smoke:SetKeyValue("rendercolor", "100 100 100")
		self.smoke:SetKeyValue("renderamt", tostring(math.Clamp(2.5 * self:Health(), 0, 255)))
		self.smoke:SetKeyValue("SmokeMaterial", "particles/smokey")
		self.smoke:Spawn()
		self.smoke:SetParent(self)
		self:DeleteOnRemove(self.smoke)
		self.Smoking = true
	elseif !self.Flaming && (self:IsOnFire() || self:Health() <= (self.StartHealth / 3)) then
		self:CalculateParticlePos("fire")
		if IsValid(self.smoke) then
			self.smoke:Fire("TurnOff")
		end
		timer.Simple(5,function()
			if IsValid(self) then
				if IsValid(self.smoke) then
					self.smoke:Fire("kill", "", 0)
				end
			end
		end)
		self.fire = ents.Create("env_fire")
		self.fire:SetPos(self.particlePos)
		self.fire:SetKeyValue("startdisabled", "0")
		self.fire:SetKeyValue("health", "15")
		self.fire:SetKeyValue("firesize", "55")
		self.fire:SetKeyValue("fireattack", "2")
		self.fire:SetKeyValue("firetype", "0")
		self.fire:SetKeyValue("ignitionpoint", "0")
		self.fire:SetKeyValue("damage", "0")
		self.fire:SetKeyValue("spawnflags", 1 + 4 + 16 + 128 + 256)
		self.fire:SetParent(self)
		self.fire:Spawn()
		self.fire:Activate()
		self.fire:Fire("enable", "", 0)
		self.fire:Fire("startfire", "", 0)
		self:DeleteOnRemove(self.fire)
		self.Flaming = true
		self.DieTime = CurTime() + math.random(8.3,18.7)
		self.FireLoop = CreateSound(self, "ambient/fire/fire_med_loop1.wav")
   		self.FireLoop:PlayEx(500,100)
	end
end

function ENT:CalculateParticlePos(Type)
	local h
	if(Type == "smoke") then
		h = 10
	else
		h = 30
	end

	if self:GetModel() == "models/rena_crysis2/civil_car_d.mdl" || self:GetModel() == "models/rena_crysis2/civil_car_e.mdl" then
		self.particlePos = self:GetPos() + self:GetForward() * -55 + self:GetUp() * h
	elseif self:GetModel() == "models/rena_crysis2/semi_truck.mdl" then
		if(Type == "smoke") then
			self.particlePos = self:GetPos() + self:GetForward()*-170 + self:GetRight() * 17 + self:GetUp()*75
		else
			self.particlePos = self:GetPos() + self:GetForward()*-155 + self:GetRight() * 17 + self:GetUp()*70
		end
	elseif self:GetModel() == "models/rena_crysis2/civil_car_a.mdl" || self:GetModel() == "models/rena_crysis2/civil_car_c.mdl" then
		self.particlePos = self:GetPos() + self:GetForward() * 55 + self:GetUp() * h
	elseif self:GetModel() == "models/props_vehicles/car004a_physics.mdl" then
		self.particlePos = self:GetPos() + self:GetForward() * 55 + self:GetUp() * 5
	elseif self:GetModel() == "models/props_vehicles/hummer.mdl" then
		self.particlePos = self:GetPos() + self:GetForward() * 100 + self:GetUp() * 50
	elseif self:GetModel() == "models/props_vehicles/m35woodback.mdl" then
		self.particlePos = self:GetPos() + self:GetForward()*125 + self:GetUp() * 70
	elseif self:GetModel() == "models/props_vehicles/jeep01.mdl" then
		self.particlePos = self:GetPos() + self:GetForward()*90 + self:GetUp()*-5
	elseif self:GetModel() == "models/props_vehicles/crownvic_static.mdl" then
		// GetRight es hacia adelante en este modelo, GetForward hacia los lados
		self.particlePos = self:GetPos() + self:GetRight()*90 + self:GetUp()*18
	end
end

function ENT:Detonate()
	if !self.BombActive then return end
	self.BombActive = false

	if !file.Exists("particles/slv_explosion.pcf", "GAME") && !file.Exists("lua/effects/cinematic_explosion/init.lua", "GAME") then
		error("The required effects/particles of explosions are not installed (Better Explosions Pack by TR@VIESO/Krinifes)!!!")
		local eplx = ents.Create("env_explosion")
		eplx:SetPos(self:GetPos())
		eplx:SetKeyValue("iMagnitude", "0")
		eplx:SetOwner(dmginfo:GetAttacker() || self)
		eplx:Spawn()
		eplx:Fire("explode", "", 0)
		eplx:Fire("kill", "", 0)
	elseif file.Exists("particles/slv_explosion.pcf", "GAME") then
		local entParticle = ents.Create("info_particle_system")
		entParticle:SetKeyValue("start_active", "1")
		entParticle:SetKeyValue("effect_name", "svl_explosion")
		entParticle:SetPos(self:GetPos())
		entParticle:SetAngles(self:GetAngles())
		entParticle:Spawn()
		entParticle:Activate()
		timer.Simple(1, function() if IsValid(entParticle) then entParticle:Remove() end end)
	end
	
	sound.Play("ambient/explosions/explode_5.wav",self:GetPos(),400,100,1)
	
	if self.istruck then
		util.BlastDamage( self, self, self:GetPos(), 680, 600 )
	else
		util.BlastDamage( self, self, self:GetPos(), 340, 300 )
	end
	if self.Smoking && IsValid(self.smoke) then
		self.smoke:Fire("kill", "", 0)
	end
	
	if self.Flaming then
		self.FireLoop:Stop()
		self.fire:Fire("kill", "", 0)
	end

	//print("revisando alarma")
	if self.playingalarm then
		//print("quitando alarma")
		self.longalarm:Stop()
		self.playingalarm = false
	end

	local car = ents.Create( "prop_physics" )
	car:SetModel( self.DestroyedModel )
	car:SetPos( self:GetPos() )
	if self:GetModel() == "models/rena_crysis2/civil_car_a.mdl" || self:GetModel() == "models/rena_crysis2/civil_car_c.mdl" then
		car:SetAngles( Angle(self:GetAngles().p, self:GetAngles().y+180, self:GetAngles().r) )
	elseif self:GetModel() == "models/props_vehicles/crownvic_static.mdl" then
		car:SetAngles( Angle(self:GetAngles().p, self:GetAngles().y-90, self:GetAngles().r) )
	else
		car:SetAngles( self:GetAngles() )
	end
	constraint.NoCollide(car,self,0,0)
	car:Spawn()
	car:SetSkin( self:GetSkin() )
	car:SetColor( self:GetColor() )
	car:SetMaterial( self:GetMaterial() )
	
	undo.ReplaceEntity(self,car)
	cleanup.ReplaceEntity(self,car)

	local firetime
	for i=1,2 do
		car.fire = ents.Create("env_fire")
		if i == 1 then
			firetime = math.random(130,300)
			
			if self:GetModel() == "models/rena_crysis2/civil_car_a.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*10)
			elseif self:GetModel() == "models/rena_crysis2/civil_car_c.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*4)
			elseif self:GetModel() == "models/rena_crysis2/civil_car_d.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*8 + car:GetForward()*15)
			elseif self:GetModel() == "models/rena_crysis2/civil_car_e.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetForward()*50)
			elseif self:GetModel() == "models/props_vehicles/car004a_physics.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetForward()*-10 + car:GetUp()*4)
			elseif self:GetModel() == "models/rena_crysis2/semi_truck.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetForward()*-100 + car:GetUp()*52)
			elseif self:GetModel() == "models/props_vehicles/hummer.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetForward()*10 + car:GetUp()*42)
			elseif self:GetModel() == "models/props_vehicles/jeep01.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetForward()*0 + car:GetUp()*-15)
			elseif self:GetModel() == "models/props_vehicles/crownvic_static.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetForward()*5 + car:GetUp()*0)
			elseif self:GetModel() == "models/props_vehicles/m35woodback.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetForward()*40 + car:GetUp()*52)
			end
			
			car.fire:SetKeyValue("health",firetime)
			if self.istruck then
				car.fire:SetKeyValue("firesize",math.random(250,270))
			elseif self:GetModel() == "models/props_vehicles/hummer.mdl" then
				car.fire:SetKeyValue("firesize",math.random(230,260))
			else
				car.fire:SetKeyValue("firesize",math.random(190,220))
			end
			car.FireLoop = CreateSound(car, "ambient/fire/fire_big_loop1.wav")
   			car.FireLoop:PlayEx(500,100)
   			timer.Simple(firetime,function()
   				if IsValid(car) then
   					car.FireLoop:Stop()
   				end
   			end)

   			car.smoketrail = ents.Create("env_smoketrail")
   			car.smoketrail:SetPos(car.fire:GetPos())
   			//if self.istruck then
				//car.smoketrail:SetPos(car:GetPos() + car:GetForward()*-100 + car:GetUp()*52)
			//else
				//car.smoketrail:SetPos(car:GetPos() + car:GetUp()*20)
			//end
			car.smoketrail:SetAngles(car:GetAngles())
			car.smoketrail:SetParent(car)
			car.smoketrail:SetKeyValue("startcolor","50 50 50")
			car.smoketrail:SetKeyValue("endcolor","50 50 50")
			local a = firetime-20
			car.smoketrail:SetKeyValue("emittime",a)
			car.smoketrail:SetKeyValue("opacity",1.0)
			car.smoketrail:SetKeyValue("lifetime",8.0)
			car.smoketrail:SetKeyValue("spawnrate",20.0)
			car.smoketrail:SetKeyValue("spawnradius",50.5)
			car.smoketrail:SetKeyValue("minspeed",10.0)
			car.smoketrail:SetKeyValue("maxspeed",22.0)
			car.smoketrail:SetKeyValue("startsize",15.5)
			car.smoketrail:SetKeyValue("endsize",50.5)
			car.smoketrail:Spawn()
			car.smoketrail:Activate()
			car:DeleteOnRemove(car.smoketrail)
		else	
			if self:GetModel() == "models/rena_crysis2/civil_car_a.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*10 + car:GetForward()*-90 + car:GetRight()*(math.random(-30,30)))
			elseif self:GetModel() == "models/rena_crysis2/civil_car_c.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*10 + car:GetForward()*-60 + car:GetRight()*(math.random(-40,40)))
			elseif self:GetModel() == "models/rena_crysis2/civil_car_d.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*10 + car:GetForward()*-55 + car:GetRight()*(math.random(-40,40)))
			elseif self:GetModel() == "models/rena_crysis2/civil_car_e.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*5 + car:GetForward()*-15 +  car:GetRight()*(math.random(-40,40)))
			elseif self:GetModel() == "models/props_vehicles/car004a_physics.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*5 + car:GetForward()*65 + car:GetRight()*(math.random(-30,30)))
			elseif self:GetModel() == "models/rena_crysis2/semi_truck.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*48 + car:GetForward()*-160 + car:GetRight()*(math.random(-30,30)))
			elseif self:GetModel() == "models/props_vehicles/hummer.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*48 + car:GetForward()*100 + car:GetRight()*(math.random(-42,42)))
			elseif self:GetModel() == "models/props_vehicles/jeep01.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*-10 + car:GetForward()*80 + car:GetRight()*(math.random(-30,30)))
			elseif self:GetModel() == "models/props_vehicles/crownvic_static.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*15 + car:GetForward()*80 + car:GetRight()*(math.random(-30,30)))
			elseif self:GetModel() == "models/props_vehicles/m35woodback.mdl" then
				car.fire:SetPos(car:GetPos() + car:GetUp()*65 + car:GetForward()*(math.random(115,125)) + car:GetRight()*(math.random(-30,30)))
			end

			car.fire:SetKeyValue("health",math.random(80,225))

			if self.istruck then
				car.fire:SetKeyValue("firesize",math.random(70,100))
			elseif self:GetModel() == "models/props_vehicles/hummer.mdl" then
				car.fire:SetKeyValue("firesize",math.random(60,90))
			else
				car.fire:SetKeyValue("firesize",math.random(20,50))
			end
		end
		car.fire:SetAngles(self:GetAngles())
		local constraint = constraint.Weld(car, car.fire, 0, 0, 0, true)
		car.fire:SetParent(car)
		car.fire:SetKeyValue("firetype","Normal")
		car.fire:SetKeyValue("damagescale",5)
		car.fire:SetKeyValue("spawnflags",4 + 16 + 128)
		car.fire:Spawn()
		car.fire:Activate()
		car:DeleteOnRemove(car.fire)
	end

	local bar = ents.Create("env_shake")
	bar:SetPos(self:GetPos())
	bar:SetKeyValue("amplitude","8")
	bar:SetKeyValue("radius","1000")
	bar:SetKeyValue("duration","0.75")
	bar:SetKeyValue("frequency","128")
	bar:Fire( "StartShake", 0, 0 )

	self.phys_explosion = ents.Create("env_physexplosion")
	self.phys_explosion:SetPos(self:GetPos())
	self.phys_explosion:SetAngles(self:GetAngles())
	self.phys_explosion:SetParent(self)
	self.phys_explosion:SetKeyValue("magnitude",100)
	self.phys_explosion:SetKeyValue("radius",500)
	local flags = 1 + 2 + 8
	self.phys_explosion:SetKeyValue("spawnflags",flags)
	self.phys_explosion:Spawn()
	self.phys_explosion:Activate()
	self.phys_explosion:Fire("Explode")
	self.phys_explosion:Remove()

	local blargity = EffectData()
	blargity:SetStart(self:GetPos())
	blargity:SetOrigin(self:GetPos())
	blargity:SetScale(500)
	util.Effect("HelicopterMegaBomb",blargity)
	util.Effect("ThumperDust",blargity)
	if file.Exists("lua/effects/cinematic_explosion/init.lua", "GAME") then
		util.Effect( "cinematic_explosion", blargity )
    end

    sound.Play("car_crash.wav",self:GetPos(),500,100,1)

    if self:GetModel() != "models/props_vehicles/m35woodback.mdl" then
		local phys = car:GetPhysicsObject()
		phys:ApplyForceCenter( Vector(0,0,phys:GetMass() * math.random(100, 300)) )
		phys:AddAngleVelocity( Vector(math.random(-100, 100),math.random(-150, 150),math.random(-100, 100)) )
	end

	if !self.istruck && self.tires > 0 then
		for i=1,self.tires do
			local tire = ents.Create( "prop_physics" )
			tire:SetModel( "models/props_vehicles/carparts_wheel01a.mdl" )
			if i == 1 then
				tire:SetPos( self:GetPos() + self:GetForward()*30 +  self:GetRight()*70 + self:GetUp()*15)
			elseif i == 2 then
				tire:SetPos( self:GetPos() + self:GetForward()*30 + self:GetRight()*-70 + self:GetUp()*15)
			else
				tire:SetPos( self:GetPos() + self:GetForward()*-40 + self:GetRight()*70 + self:GetUp()*15)
			end
			tire:SetAngles( self:GetAngles() )
			constraint.NoCollide(tire,self,0,0)
			constraint.NoCollide(car,tire,0,0)
			tire:Spawn()
			car:DeleteOnRemove(tire)

			if math.random(1,3) != 2 then
				tire.fire = ents.Create("env_fire")
					tire.fire:SetPos(tire:GetPos() )
					tire.fire:SetKeyValue("health",math.random(80,160))
					tire.fire:SetKeyValue("firesize",math.random(10,30))
				tire.fire:SetAngles(self:GetAngles())
				local constraint = constraint.Weld(tire, tire.fire, 0, 0, 0, true)
				tire.fire:SetParent(tire)
				tire.fire:SetKeyValue("firetype","Normal")
				tire.fire:SetKeyValue("damagescale",2)
				tire.fire:SetKeyValue("spawnflags",4 + 16 + 32 + 128)
				tire.fire:Spawn()
				tire.fire:Activate()
				tire:DeleteOnRemove(tire.fire)
			end
		end
	end
	self:Remove()
end

function ENT:PhysicsCollide( data, physobj )
	if !self.playingalarm && (self.alarm == 1 || self.light == 1) then
		self:SystemAlarmControl()
	end
end

function ENT:Touch(ent)
	if !self.playingalarm && (self.alarm == 1 || self.light == 1) then
		self:SystemAlarmControl()
	end
end

function ENT:Use( activator, caller )
	if !self.playingalarm && (self.alarm == 1 || self.light == 1) then
		self:SystemAlarmControl()
	end
end

function ENT:Think()
	if self.Flaming then
		if self.DieTime < CurTime() then
			self:Detonate()
		end
	end

	if self.playingalarm then
		self:SystemAlarmControl()
	end
end

function ENT:OnRemove()
	if self.Flaming then
		//print("FireLoop stop")
		self.FireLoop:Stop()
	end

	if self.playingalarm then
		//print("quitando alarma")
		self.longalarm:Stop()
		self.playingalarm = false
	end
	self:Remove()
end

function ENT:MyRestore()
	self:InitActions()
	self:SetSkin(self.skin)
end