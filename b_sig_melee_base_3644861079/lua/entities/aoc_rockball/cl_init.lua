include("shared.lua")

function ENT:Initialize()
	self.NextEmit = RealTime()
end

function ENT:Think()
end

function ENT:Draw()
	self:DrawModel()
end

function ENT:Think()
	if RealTime() >= self.NextEmit and self:WaterLevel() < 2 then
		self.NextEmit = RealTime() + FrameTime() * 5

		local emitter = ParticleEmitter(self:GetPos())
		emitter:SetNearClip(16, 24)

		local smoke = emitter:Add("particles/smokey", self:GetPos())
		smoke:SetVelocity(VectorRand():GetNormalized() * math.Rand(2,14))
		smoke:SetDieTime(math.Rand(1,2))
		smoke:SetStartAlpha(math.Rand(200,220))
		smoke:SetEndAlpha(0)
		smoke:SetStartSize(1)
		smoke:SetEndSize(math.Rand(8,10))
		smoke:SetRoll(math.Rand(-0.2,0.2))
		smoke:SetColor(50,50,50)
		smoke:SetGravity(Vector(0,0,20))

		local flame = emitter:Add("sprites/flamelet"..math.Round(math.Rand(1,5)), self:GetPos())
		flame:SetVelocity(VectorRand():GetNormalized() * math.Rand(9,14))
		flame:SetDieTime(math.Rand(1,2))
		flame:SetStartAlpha(255)
		flame:SetEndAlpha(0)
		flame:SetStartSize(5)
		flame:SetEndSize(15)
		flame:SetColor(255,255,255)
		flame:SetGravity(Vector(0,0,50))

		emitter:Finish()
	end
end
