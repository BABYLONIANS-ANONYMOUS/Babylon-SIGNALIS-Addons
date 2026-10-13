ENT.Type = "anim"
ENT.Base = "base_entity"
ENT.PrintName = "Signalis Flare"
ENT.Author = ""
ENT.Information = ""
ENT.Spawnable = false
ENT.AdminSpawnable = false
---- smorg
ENT.Model = "models/th30/signalis/weapons/bullets/flare_gun/flare.mdl"
ENT.FuseTime = 15
ENT.ArmTime = 0

AddCSLuaFile()

function ENT:Initialize()
    if SERVER then
        self:SetModel( self.Model )
        self:SetMoveType( MOVETYPE_VPHYSICS )
        self:SetSolid( SOLID_VPHYSICS )
        self:PhysicsInit( SOLID_VPHYSICS )
        self:DrawShadow( true )

        local phys = self:GetPhysicsObject()
        if phys:IsValid() then
            phys:Wake()
            phys:SetBuoyancyRatio(0)
        end

        self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    end

    self.kt = CurTime() + self.FuseTime
    self.at = CurTime() + self.ArmTime
end

function ENT:PhysicsCollide(data, physobj)
    --if self.Collided then return end
    if IsValid(data.HitEntity) and data.Speed > 25 then
        --self.Collided = true
        local delta = math.Clamp((self.kt - CurTime()) / self.FuseTime, 0.1, 1)
        if delta <= 0.1 then return end
        if data.HitEntity:IsPlayer() then
            data.HitEntity:Ignite( delta * 5 )
        else
            data.HitEntity:Ignite( delta * 15 )
        end
    end
end

function ENT:Think()
    if SERVER then
        if CurTime() >= self.kt then
            self:Remove()
        end
    elseif CLIENT then
        local emitter = ParticleEmitter(self:GetPos())
        local delta = math.Clamp((self.kt - CurTime()) / self.FuseTime, 0.1, 1)

        if not self:IsValid() or self:WaterLevel() > 2 then return end

        local smoke = emitter:Add("particle/particle_smokegrenade", self:GetPos())
        smoke:SetVelocity(VectorRand() * 25)
        smoke:SetGravity(Vector(math.Rand(-5, 5), math.Rand(-5, 5), math.Rand(60, 85)))
        smoke:SetDieTime(math.Rand(0.5, 1.5))
        smoke:SetStartAlpha(255 * delta)
        smoke:SetEndAlpha(0)
        smoke:SetStartSize(12)
        smoke:SetEndSize(6)
        smoke:SetRoll(math.Rand(-180, 180))
        smoke:SetRollDelta(math.Rand(-0.2, 0.2))
        smoke:SetColor(200, 20, 40)
        smoke:SetAirResistance(10)
        smoke:SetPos(self:GetPos())
        smoke:SetLighting(false)
        emitter:Finish()
        local light = DynamicLight(self:EntIndex())
        if light then
            light.Pos = self:GetPos()
            light.r = 255
            light.g = 60
            light.b = 90
            light.Brightness = 2
            self:EmitSound( "weapons/flaregun/burn.wav", 50, 100, 1, CHAN_AUTO ) -- Same as below
            light.Decay = 300
            light.Size = 512
            light.DieTime = CurTime() + 5
        end
		if CurTime() >= self.kt then
			self:StopSound( "weapons/flaregun/burn.wav" )
			self:StopSound( "weapons/flaregun/burn.wav" )
			self:StopSound( "weapons/flaregun/burn.wav" )
		end
    end
end

function ENT:Detonate()
    self:Remove()
end
