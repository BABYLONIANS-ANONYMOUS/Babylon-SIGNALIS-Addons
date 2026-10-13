function EFFECT:Init(data)
	self.EmitPos = data:GetOrigin()

	self.NextEmit = CurTime() + 0.05
	self.DeathTime = CurTime() + data:GetMagnitude()
end

function EFFECT:Think()
	if CurTime() >= self.DeathTime then return false end

	if CurTime() < self.NextEmit then return true end

	self.NextEmit = CurTime() + FrameTime() * 10

	local emitter = ParticleEmitter(self.EmitPos)
    emitter:SetNearClip(16, 24)

	local clr = math.random(50,120)

    local smoke = emitter:Add( "particle/particle_smokegrenade", self.EmitPos + Vector(math.Rand(-100, 100), math.Rand(-100, 100), 0) )
    smoke:SetVelocity(VectorRand() * math.Rand(100, 350))
    smoke:SetGravity(Vector((math.Rand(-100, 100)),(math.Rand(-100, 100)),(math.Rand(0, 100))))
    smoke:SetDieTime(25)
    smoke:SetStartAlpha(math.Rand(245, 255))
    smoke:SetEndAlpha(0)
    smoke:SetStartSize(math.Rand(100, 300))
    smoke:SetEndSize(700)
    smoke:SetRoll(math.Rand(-180, 180))
    smoke:SetRollDelta(math.Rand(-0.2,0.2))
    smoke:SetColor(clr,clr,clr)
    smoke:SetAirResistance(550)

    emitter:Finish()

	return true
end

function EFFECT:Render()
end
