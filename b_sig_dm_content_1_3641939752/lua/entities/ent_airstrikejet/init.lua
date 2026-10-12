--Source Code by TR@VIESO/Krinifes--
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include( 'shared.lua' )

function ENT:Initialize()
	self:SetCollisionBounds(Vector(200,200,100), Vector(-200,-200,-100))
	self.LifeTime = CurTime() + 16
	self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self.mylastpos = nil
	self.mycheckpos = CurTime()

	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()
		phys:SetMass(1)
		phys:EnableDrag(false)
		phys:EnableGravity(false)
		phys:SetBuoyancyRatio(0)
	end

	self.soundsbypass = {"flyby_air/Jet_FlyBy 0 0 0.wav", 
						 "flyby_air/Jet_FlyBy 1 0 0.wav",
						 "flyby_air/Jet_FlyBy 2 0 0.wav",
						 "flyby_air/Jet_FlyBy 3 0 0.wav",
						 "flyby_air/Jet_FlyBy 4 0 0.wav",
						 "flyby_air/Jet_FlyBy 5 0 0.wav",
						 "flyby_air/Jet_FlyBy 6 0 0.wav"}

	for k,ply in pairs(player:GetAll()) do
		self:SetNWInt(ply:GetName(),self:GetPos():Distance(ply:GetPos()))
		//print("seteando a player distancia inicial: ", ply:GetName())
	end
end

function ENT:PhysicsCollide(data, physobj)
	//print("avion removido por colicion")
	self:OnRemove()
	return true
end

function ENT:CheckPos()
	if self.mylastpos == nil then
		self.mylastpos = self:GetPos()
	elseif self.mylastpos == self:GetPos() then
		//print("avion removido por checkpos")
		self:OnRemove()
	end
end

function ENT:Think()
	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		local selfang = self:GetAngles()
		if self:GetModel() == "models/ill_hanger/vehicles/f16.mdl" || self:GetModel() == "models/ill_hanger/vehicles/av.mdl" then
			phys:SetVelocity(selfang:Forward() *-20000)
		else
			phys:SetVelocity(selfang:Forward() *20000)
		end
	end

	if self.mycheckpos <= CurTime() then
		self:CheckPos()
		self.mycheckpos = CurTime() + 1
	end

	if self.LifeTime && self.LifeTime < CurTime() then
		//print("avion removido por LifeTime")
		self:OnRemove()
	end
	
	for k,ply in pairs(player:GetAll()) do
		//print("player dist: ", self:GetNWInt(ply:GetName(),0) ,ply:GetName())
		if self:GetNWInt(ply:GetName(),0) != 0 then
			//print("player no tiene cero: ", ply:GetName())
			local dist = self:GetPos():Distance(ply:GetPos())
			//print("Jet distance al jugador: ", dist)
			//print("Jet GetNWInt al jugador: ", self:GetNWInt(ply:GetName(),0))
			if self:GetNWInt(ply:GetName(),0) > dist then
				self:SetNWInt(ply:GetName(),dist)
			end
			
			if dist <= 5000 || (self:GetNWInt(ply:GetName(),0) != 0 && (self:GetNWInt(ply:GetName(),0) +2) < dist) then
				//print("reproduciendo jet en: ", ply:GetName())
				self:SetNWInt(ply:GetName(),0)

				sound.Play(self.soundsbypass[math.random(1,7)],ply:GetPos(),500,100,1)
			end
		end
	end
	
	local vectors = {self:GetForward() *250}
	local hit
    for k, v in pairs(vectors) do
		local tracedata = {}
		tracedata.start = self:GetPos()
		tracedata.endpos = self:GetPos() + v
		tracedata.filter = self
		local trace = util.TraceLine(tracedata)
		if trace.HitWorld || (IsValid(trace.Entity) && !trace.Entity:IsWeapon() && trace.Entity:GetClass() != "ent_airstrikejet" && trace.Entity:GetClass() != "ent_airstrikemissile") then
			hit = true
			break
		end
	end
	if hit then
		//print("avion removido por hit")
		self:OnRemove()
	end
	self:NextThink(CurTime())
	return true
end

function ENT:OnRemove()
	self:Remove()
end