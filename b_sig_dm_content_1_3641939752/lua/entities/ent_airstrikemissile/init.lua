--Source Code by TR@VIESO/Krinifes--
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include( 'shared.lua' )

function ENT:Initialize()
	self:SetCollisionBounds(Vector(40,40,40), Vector(-40,-40,-40))
	self.LifeTime = CurTime() + 16
	ParticleEffectAttach("rocket_smoke_trail", PATTACH_ABSORIGIN_FOLLOW, self, 0)
	self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_BBOX)
	self.Exploded = false
	self.mylastpos = nil
	self.mycheckpos = CurTime()
	self.cspSound = CreateSound(self, "weapons/rpg/rocket1.wav")
	self.cspSound:Play()

	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()
		phys:SetMass(1)
		phys:EnableDrag(false)
		phys:EnableGravity(false)
		phys:SetBuoyancyRatio(0)
	end

	self.glow = ents.Create("env_sprite")
	if self:GetModel() == "models/ill_hanger/vehicles/aim7.mdl" || self:GetModel() == "models/ill_hanger/vehicles/aim54.mdl" then
		self.glow:SetPos(self:GetPos() + self:GetForward()*120)
	elseif self:GetModel() == "models/props_st/st_missile.mdl" then
		self.exploduration = 0
		self.glow:SetPos(self:GetPos() + self:GetUp()*-120)
		for dir,ply in pairs(player:GetAll()) do
			ply.Traviesonuclearattack_pre = CreateSound(ply,"pre_nuclear_explosion.wav")
			ply.Traviesonuclearattack_pre:Play()
		end
	else
		self.glow:SetPos(self:GetPos() + self:GetForward()*-120)
   	end
   	self.glow:SetKeyValue("rendercolor", "255 180 80") 
	self.glow:SetKeyValue("model", "sprites/glow01.spr")
	self.glow:SetKeyValue("rendermode", "5") 
	if self:GetModel() == "models/ill_hanger/vehicles/aim7.mdl" then
		self.glow:SetKeyValue("scale", "2.0") 
	else
		self.glow:SetKeyValue("scale", "5.0") 
	end
	self.glow:SetKeyValue("spawnflags", "1")
	self.glow:SetParent(self)
	self.glow:Spawn()
	self.glow:Activate()
	self:DeleteOnRemove(self.glow)
end

function ENT:SetPosTarget(pos)
	self.postarget = pos
end

function ENT:PhysicsCollide(data, physobj)
	self:Explosion()
	return true
end

function ENT:OnTakeDamage(dmginfo)
	if self.Exploded then return end
	if dmginfo:GetAttacker():GetClass() == "ent_airstrikemissile" then return end
	self:Explosion()
end

function ENT:CheckPos()
	if self.mylastpos == nil then
		self.mylastpos = self:GetPos()
	elseif self.mylastpos == self:GetPos() then
		self:Explosion()
	end
end
 
function ENT:MegabombEffect()
	for k, v in pairs(ents.FindInSphere(self:GetPos(), 4000)) do
		local phys = v:GetPhysicsObject()
		if v != self && (v:IsNPC() || (phys:IsValid() && (v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll")) || v:IsPlayer()) && self:HasLOS(v) then
			//print("empujando a clase: ", v:GetClass(), " y modelo: ", v:GetModel())
			local dmg = DamageInfo()
			if v:IsPlayer() then
				local value
				if v:GetPos():Distance(self:GetPos()) <= 3000 then
					value = math.Round(v:Health()/6,0)
					if value < 2 then 
						value = 2 
					end
				else
					value = 0
				end
				dmg:SetDamage(value)
			elseif v:IsNPC() then
				dmg:SetDamage(50)
			end
			dmg:SetDamageType(DMG_SLASH)
			dmg:SetAttacker(self)
			dmg:SetInflictor(self)
			v:TakeDamageInfo(dmg)
  			if v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll" then
  				v:SetVelocity(v:GetUp():GetNormal()*500 + (v:GetPos() - self:GetPos()):GetNormal()*3000)
  				phys:SetVelocity(v:GetUp():GetNormal()*500 + (v:GetPos() - self:GetPos()):GetNormal()*3000)
  			elseif v:GetClass() != "ent_airstrikemissile" && v:GetClass() != "npc_strider" && v:GetClass() != "monster_gargantua" && v:GetClass() != "monster_geneworm" && v:GetClass() != "monster_pitworm_up" && v:GetClass() != "monster_tentacle" && v:GetClass() != "monster_nihilanth" then
  				v:SetVelocity(v:GetUp()*150)
  			end
		end
	end

	for i=1,4 do
		self.phys_explosion = ents.Create("env_physexplosion")
		self.phys_explosion:SetPos(self:GetPos())
		self.phys_explosion:SetAngles(self:GetAngles())
		self.phys_explosion:SetParent(self)
		self.phys_explosion:SetKeyValue("magnitude",100)
		self.phys_explosion:SetKeyValue("radius",4000)
		local flags = 1 + 2
		self.phys_explosion:SetKeyValue("spawnflags",flags)
		self.phys_explosion:Spawn()
		self.phys_explosion:Activate()
		self.phys_explosion:Fire("Explode")
		self.phys_explosion:Remove()
	end
end

function ENT:NuclearEffect()
	for k, v in pairs(ents.FindInSphere(self:GetPos(), 14000)) do
		local phys = v:GetPhysicsObject()
		if v != self && (v:IsNPC() || (phys:IsValid() && (v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll")) || v:IsPlayer()) && self:HasLOS(v) then
			//print("empujando a clase: ", v:GetClass(), " y modelo: ", v:GetModel())
			local dmg = DamageInfo()
			if v:IsPlayer() then
				local value
				if v:GetPos():Distance(self:GetPos()) <= 10000 then
					value = math.Round(v:Health()/8,0)
					if value < 2 then 
						value = 2 
					end
				else
					value = 0
				end
				dmg:SetDamage(value)
			elseif v:IsNPC() then
				dmg:SetDamage(100)
			end
			dmg:SetDamageType(DMG_SLASH)
			dmg:SetAttacker(self)
			dmg:SetInflictor(self)
			v:TakeDamageInfo(dmg)
  			if v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll" then
  				v:SetVelocity(v:GetUp():GetNormal()*6000 + (v:GetPos() - self:GetPos()):GetNormal()*30000)
  				phys:SetVelocity(v:GetUp():GetNormal()*6000 + (v:GetPos() - self:GetPos()):GetNormal()*30000)
  			elseif v:GetClass() != "ent_airstrikemissile" && v:GetClass() != "ent_airstrikejet" && v:GetClass() != "monster_geneworm" && v:GetClass() != "monster_pitworm_up" && v:GetClass() != "monster_tentacle" then
  				v:SetVelocity(v:GetUp()*250)
  			end
		end
	end

	for i=1,4 do
		self.phys_explosion = ents.Create("env_physexplosion")
		self.phys_explosion:SetPos(self:GetPos())
		self.phys_explosion:SetAngles(self:GetAngles())
		self.phys_explosion:SetParent(self)
		self.phys_explosion:SetKeyValue("magnitude",100)
		self.phys_explosion:SetKeyValue("radius",14000)
		local flags = 1 + 2
		self.phys_explosion:SetKeyValue("spawnflags",flags)
		self.phys_explosion:Spawn()
		self.phys_explosion:Activate()
		self.phys_explosion:Fire("Explode")
		self.phys_explosion:Remove()
	end
end

function ENT:Think()
	if self.exploduration != 0 && self.Exploded && (self:GetModel() == "models/props_st/st_missile.mdl" || self:GetModel() == "models/props_vehicles/harrier_bomb.mdl") then
		if self.exploduration >= CurTime() then
			self:SetNoDraw(true)
			if self:GetModel() == "models/props_st/st_missile.mdl" then
				self:NuclearEffect()
			else
				self:MegabombEffect()
			end
		else
			self:Remove()
		end
	end

	if self.mycheckpos <= CurTime() then
		self:CheckPos()
		self.mycheckpos = CurTime() + 1
	end

	if self.Exploded then return end

	if self.LifeTime && self.LifeTime < CurTime() then
		self:Explosion()
	end
	local vectors = {self:GetForward() *30, self:GetUp() *25, self:GetUp() *-25}
	
	local effectdata = EffectData() 
	effectdata:SetOrigin( self:GetPos() ) 
	effectdata:SetAngles( self:GetForward():Angle() ) 
	effectdata:SetScale( 2.5 ) 
	util.Effect( "MuzzleEffect", effectdata ) 
	local hit
    for k, v in pairs(vectors) do
		local tracedata = {}
		tracedata.start = self:GetPos()
		tracedata.endpos = self:GetPos() + v
		tracedata.filter = {self,self.Owner}
		local trace = util.TraceLine(tracedata)
		if trace.HitWorld || (IsValid(trace.Entity) && !trace.Entity:IsWeapon() && trace.Entity:GetClass() != "ent_airstrikejet" && trace.Entity:GetClass() != "ent_airstrikemissile") then
			hit = true
			break
		end
	end
	if hit then
		self:Explosion()
	end
	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		local ang
		local selfang = self:GetAngles()
		if self:GetModel() == "models/ill_hanger/vehicles/aim7.mdl" || self:GetModel() == "models/ill_hanger/vehicles/aim54.mdl" then
        	ang = (self:GetPos() - self.postarget):Angle()
        	selfang.p = math.ApproachAngle(selfang.p,ang.p,2)
			selfang.y = math.ApproachAngle(selfang.y,ang.y,2)
			phys:SetVelocity(selfang:Forward() *-20000)
        elseif self:GetModel() == "models/props_st/st_missile.mdl" then
        	phys:SetVelocity(selfang:Up() *2000)
        else
        	ang = (self.postarget - self:GetPos()):Angle()
			selfang.p = math.ApproachAngle(selfang.p,ang.p,2)
			selfang.y = math.ApproachAngle(selfang.y,ang.y,2)
			phys:SetVelocity(selfang:Forward() *20000)
		end
		self:NextThink(CurTime())
		return true
	end
end

function ENT:Explosion()
	if !self.Exploded then
		self.Exploded = true
		if self.cspSound then self.cspSound:Stop() end
		local pos = self:GetPos()

		local explosions = {}
		
        if self:GetModel() == "models/props_st/st_missile.mdl" then	
        	for dir,ply in pairs(player:GetAll()) do
				ply.Traviesonuclearattack_pre:Stop()
			end
        	if file.Exists("particles/marine123_moab_fx.pcf", "GAME") then
				ParticleEffect("moab_blast", pos, Angle(0,0,0), nil)
				local lottery = math.random(1,2)
				for dir,ply in pairs(player:GetAll()) do
					if lottery == 1 then
						ply.Traviesonuclearattack = CreateSound(ply,"nuclear_explosion_final.wav")
						ply.Traviesonuclearattack:Play()
						timer.Simple(24.5, function()
							if IsValid(ply) then
								ply.Traviesonuclearattack:Stop()
							end
						end)
					else
						ply.Traviesonuclearattack = CreateSound(ply,"nuclear_explosion_final_siren.wav")
						ply.Traviesonuclearattack:Play()
						timer.Simple(34.5, function()
							if IsValid(ply) then
								ply.Traviesonuclearattack:Stop()
							end
						end)
					end
					
				end
			else
				error("The required effects/particles of explosions are not installed (New Explosions Pack by TR@VIESO/Krinifes)!!!")
			end

			util.BlastDamage(self, self, pos, 8000, 10000)
			
			local bigshake = ents.Create("env_shake")
		    bigshake:SetPos(pos)
		    bigshake:SetKeyValue("amplitude","16")
			bigshake:SetKeyValue("radius","10000")
			bigshake:SetKeyValue("duration","20.0")
		    bigshake:SetKeyValue("frequency","255")
		    local flags = 1 + 4 + 8 + 16
		    bigshake:SetKeyValue("spawnflags", flags)
		    bigshake:Fire( "StartShake", 0, 0 )
		    bigshake:Remove()

		    for k, v in pairs(ents.FindInSphere(self:GetPos(), 4000)) do
				local phys = v:GetPhysicsObject()
				if v != self && (v:IsNPC() || (phys:IsValid() && (v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll")) || v:IsPlayer()) then
					//print("empujando a clase: ", v:GetClass(), " y modelo: ", v:GetModel())
					local dmg = DamageInfo()
					dmg:SetDamage(2000)
					dmg:SetDamageType(DMG_BLAST)
					dmg:SetAttacker(self)
					dmg:SetInflictor(self)
					v:TakeDamageInfo(dmg)
		  			if v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll" then
		  				v:SetVelocity(v:GetUp():GetNormal()*6000 + (v:GetPos() - self:GetPos()):GetNormal()*30000)
		  				phys:SetVelocity(v:GetUp():GetNormal()*6000 + (v:GetPos() - self:GetPos()):GetNormal()*30000)
		  			else
		  				v:SetVelocity(v:GetUp()*250)
		  			end
				end
			end
			local myphys = self:GetPhysicsObject()
			myphys:EnableMotion(false)
		    self.exploduration = CurTime() + 3
        elseif self:GetModel() == "models/ill_hanger/vehicles/aim7.mdl" then
			explosions = {self:GetForward()*-150+self:GetUp()*30, self:GetForward()*150, self:GetRight()*150, self:GetRight()*-150, self:GetUp()*-100, self:GetUp()*100}
        	for k,v in pairs(explosions) do
				local effectdata = EffectData()
				effectdata:SetStart( pos+v )
				effectdata:SetOrigin( pos+v )
				util.Effect( "Explosion", effectdata )

				self.phys_explosion = ents.Create("env_physexplosion")
				self.phys_explosion:SetPos(pos+v)
				self.phys_explosion:SetAngles(self:GetAngles())
				self.phys_explosion:SetParent(self)
				self.phys_explosion:SetKeyValue("magnitude","80")
				self.phys_explosion:SetKeyValue("radius","800")
				local flags = 2 + 8 + 10
				self.phys_explosion:SetKeyValue("spawnflags",flags)
				self.phys_explosion:Spawn()
				self.phys_explosion:Activate()
				self.phys_explosion:Fire("Explode")
				self.phys_explosion:Remove()
				util.BlastDamage(self, self, pos+v, 300, 400)
			end

			sound.Play("weapons/explodey" .. math.random(3,5) .. ".wav",pos,75,100,1)
			local bigshake = ents.Create("env_shake")
		    bigshake:SetPos(pos)
	        bigshake:SetKeyValue("amplitude","8")
			bigshake:SetKeyValue("radius","1000")
			bigshake:SetKeyValue("duration","1.5")
		    bigshake:SetKeyValue("frequency","128")
		    local flags = 4 + 8 + 16
		    bigshake:SetKeyValue("spawnflags", flags)
		    bigshake:Fire( "StartShake", 0, 0 )
		    bigshake:Remove()

	    elseif self:GetModel() == "models/ill_hanger/vehicles/aim54.mdl" then
        	explosions = {self:GetForward()*150+self:GetUp()*55, self:GetForward()*-200, self:GetRight()*250, self:GetRight()*-250, self:GetUp()*-200, self:GetUp()*200}
    		for k,v in pairs(explosions) do
				if file.Exists("particles/explodey.pcf", "GAME") && file.Exists("particles/vman_explosion.pcf", "GAME") then
					if math.random(1,2) == 1 then
						ParticleEffect("dusty_explosion_rockets", pos+v, Angle(0,0,0), nil)
					else
						ParticleEffect("dusty_explosion_rocket2", pos+v, Angle(0,0,0), nil)
					end
					sound.Play("weapons/explodey" .. math.random(3,5) .. ".wav",pos,75,100,1)
				else
					local effectdata = EffectData()
					effectdata:SetStart( pos+v )
					effectdata:SetOrigin( pos+v )
					util.Effect( "Explosion", effectdata )
					sound.Play("weapons/explodey" .. math.random(3,5) .. ".wav",pos,75,100,1)
				end
				self.phys_explosion = ents.Create("env_physexplosion")
				self.phys_explosion:SetPos(pos+v)
				self.phys_explosion:SetAngles(self:GetAngles())
				self.phys_explosion:SetParent(self)
				self.phys_explosion:SetKeyValue("magnitude","100")
				self.phys_explosion:SetKeyValue("radius","1500")
				local flags = 2 + 8 + 10
				self.phys_explosion:SetKeyValue("spawnflags",flags)
				self.phys_explosion:Spawn()
				self.phys_explosion:Activate()
				self.phys_explosion:Fire("Explode")
				self.phys_explosion:Remove()
				util.BlastDamage(self, self, pos+v, 500, 800)
			end
			sound.Play("missile_explode_short.wav",pos,500,100,1)
			local bigshake = ents.Create("env_shake")
		    bigshake:SetPos(pos)
	        bigshake:SetKeyValue("amplitude","13")
			bigshake:SetKeyValue("radius","2000")
			bigshake:SetKeyValue("duration","3.0")
		    bigshake:SetKeyValue("frequency","255")
		    local flags = 4 + 8 + 16
		    bigshake:SetKeyValue("spawnflags", flags)
		    bigshake:Fire( "StartShake", 0, 0 )
		    bigshake:Remove()

		    if file.Exists("lua/effects/cinematic_explosion/init.lua", "GAME") then
				sound.Play("weapons/explode" .. math.random(7,9) .. ".wav", pos, 110, 100,1)
				local effectdata = EffectData()
				effectdata:SetStart( pos )
				effectdata:SetOrigin( pos )
				util.Effect( "cinematic_explosion", effectdata )
			end
        else
        	if file.Exists("lua/effects/C4_explosion/init.lua", "GAME") then
				local effectdata = EffectData()
				effectdata:SetStart( pos )
				effectdata:SetOrigin( pos )
				util.Effect( "C4_explosion", effectdata )
			else
				error("The required effects/particles of explosions are not installed (New Explosions Pack by TR@VIESO/Krinifes)!!!")
			end

			for i = 1, 2 do
				self.phys_explosion = ents.Create("env_physexplosion")
				self.phys_explosion:SetPos(pos)
				self.phys_explosion:SetAngles(self:GetAngles())
				self.phys_explosion:SetParent(self)
				self.phys_explosion:SetKeyValue("magnitude","3000")
				self.phys_explosion:SetKeyValue("radius","2000")
				local flags = 2 + 8 + 16
				self.phys_explosion:SetKeyValue("spawnflags",flags)
				self.phys_explosion:Spawn()
				self.phys_explosion:Activate()
				self.phys_explosion:Fire("Explode")
				self.phys_explosion:Remove()
				sound.Play("weapons/explodey" .. math.random(3,5) .. ".wav",pos,75,100,1)
			end

			util.BlastDamage(self, self, pos, 1600, 3000)
			
			local bigshake = ents.Create("env_shake")
		    bigshake:SetPos(pos)
	        bigshake:SetKeyValue("amplitude","13")
			bigshake:SetKeyValue("radius","4000")
			bigshake:SetKeyValue("duration","6.0")
		    bigshake:SetKeyValue("frequency","255")
		    local flags = 4 + 8 + 16
		    bigshake:SetKeyValue("spawnflags", flags)
		    bigshake:Fire( "StartShake", 0, 0 )
		    bigshake:Remove()

		    for k, v in pairs(ents.FindInSphere(self:GetPos(), 1000)) do
				local phys = v:GetPhysicsObject()
				if v != self && (v:IsNPC() || (phys:IsValid() && (v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll")) || v:IsPlayer()) then
					local dmg = DamageInfo()
					dmg:SetDamage(1500)
					dmg:SetDamageType(DMG_BLAST)
					dmg:SetAttacker(self)
					dmg:SetInflictor(self)
					v:TakeDamageInfo(dmg)
		  			if v:GetClass() == "prop_physics" || v:GetClass() == "prop_ragdoll" then
		  				v:SetVelocity(v:GetUp():GetNormal()*6000 + (v:GetPos() - self:GetPos()):GetNormal()*30000)
		  				phys:SetVelocity(v:GetUp():GetNormal()*6000 + (v:GetPos() - self:GetPos()):GetNormal()*30000)
		  			elseif v:GetClass() != "ent_airstrikemissile" then
		  				v:SetVelocity(v:GetUp()*250)
		  			end
				end
			end

		    sound.Play("weapons/c4/c4_explode1.wav",self:GetPos(),500,80,1)
			sound.Play("weapons/c4/c4_exp_deb" .. math.random(1,2) .. ".wav",self:GetPos(),500,80,1)
			if file.Exists("particles/explodey.pcf", "GAME") then
				sound.Play("weapons/explodey" .. math.random(3,5) .. ".wav",self:GetPos(),500,80,1)
			end
			sound.Play("missile_explode.wav",self:GetPos(),500,90,1)
			local myphys = self:GetPhysicsObject()
			myphys:EnableMotion(false)
			self.exploduration = CurTime() + 1.8
		end

		local iDistMin = 200
		local tr
		for i = 1, 6 do
			local posEnd = pos
			if i == 1 then posEnd = posEnd +Vector(0,0,200)
			elseif i == 2 then posEnd = posEnd -Vector(0,0,200)
			elseif i == 3 then posEnd = posEnd +Vector(0,200,0)
			elseif i == 4 then posEnd = posEnd -Vector(0,200,0)
			elseif i == 5 then posEnd = posEnd +Vector(200,0,0)
			elseif i == 6 then posEnd = posEnd -Vector(200,0,0) end
			local tracedata = {}
			tracedata.start = pos
			tracedata.endpos = posEnd
			tracedata.filter = self
			local trace = util.TraceLine(tracedata)
			local iDist = pos:Distance(trace.HitPos)
			if trace.HitWorld && iDist < iDistMin then
				iDistMin = iDist
				tr = trace
			end
		end
		if tr then
			util.Decal("Scorch",tr.HitPos +tr.HitNormal,tr.HitPos -tr.HitNormal)  
		end
		if self:GetModel() != "models/props_st/st_missile.mdl" && self:GetModel() != "models/props_vehicles/harrier_bomb.mdl" then
			self:Remove()
		end
	end
end

function ENT:HasLOS(ent)
	local tracedata = {}
	tracedata.start = self:GetPos() + self:GetUp()*100
	tracedata.endpos = ent:GetPos()
	tracedata.filter = self
	local trace = util.TraceLine(tracedata)
	if trace.HitWorld then
		return false
	else 
		return true
	end
end