local maxbound = Vector(2, 2, 2)
local minbound = maxbound * -1

function EFFECT:Init(data)
	local pos = data:GetOrigin()
	local norm = data:GetNormal()

	self.NextEmit = CurTime() + 0.3
	self.DieTime = CurTime() + 6
	self.Gibs = {}
	self.GibEmit = 0

	sound.Play("Rock.Hit",data:GetOrigin())

	for i = 1, 4 do
		local dir = (norm * 4 + VectorRand()) / 3
		dir:Normalize()

		local ent = ClientsideModel( string.format("models/ageofchivalry/catapult_ammo_gib0%u.mdl",i), RENDERGROUP_OPAQUE)
		if ent:IsValid() then
			ent:SetModelScale(math.Rand(0.2, 0.5), 0)
			ent:SetPos(pos + dir)
			ent:PhysicsInitBox(minbound, maxbound)
			ent:SetCollisionBounds(minbound, maxbound)
			ent:SetCollisionGroup(COLLISION_GROUP_INTERACTIVE_DEBRIS)

			local phys = ent:GetPhysicsObject()
			if phys:IsValid() then
				phys:SetMaterial("rock")
				phys:EnableMotion(true)
				phys:Wake()
				phys:SetVelocityInstantaneous(dir * 5000)
			end

			SafeRemoveEntityDelayed(ent, math.Rand(6, 10))
		end
		self.Gibs[i] = ent
	end
end

function EFFECT:Think()
	if CurTime() >= self.DieTime then return false end

	self.GibEmit = (self.GibEmit % 5) + 1

	local gib = self.Gibs[self.GibEmit]

	if CurTime() >= self.NextEmit and gib:IsValid() and gib:WaterLevel() < 2 then
		local emitter = ParticleEmitter(gib:GetPos())
		emitter:SetNearClip(16, 24)

		local smoke = emitter:Add("particles/smokey", gib:GetPos())
		smoke:SetVelocity(VectorRand():GetNormalized() * math.Rand(2,14))
		smoke:SetDieTime(math.Rand(1,2))
		smoke:SetStartAlpha(math.Rand(200,220))
		smoke:SetEndAlpha(0)
		smoke:SetStartSize(1)
		smoke:SetEndSize(math.Rand(8,10))
		smoke:SetRoll(math.Rand(-0.2,0.2))
		smoke:SetColor(50,50,50)
		smoke:SetGravity(Vector(0,0,20))

		local flame = emitter:Add("sprites/flamelet"..math.Round(math.Rand(1,5)), gib:GetPos())
		flame:SetVelocity(VectorRand():GetNormalized() * math.Rand(9,14))
		flame:SetDieTime(math.Rand(1,2))
		flame:SetStartAlpha(255)
		flame:SetEndAlpha(0)
		flame:SetStartSize(5)
		flame:SetEndSize(2)
		flame:SetColor(255,255,255)
		flame:SetGravity(Vector(0,0,50))

		emitter:Finish()

		self.NextEmit = CurTime() + FrameTime()
	end

	return true
end


function EFFECT:Render()
end
