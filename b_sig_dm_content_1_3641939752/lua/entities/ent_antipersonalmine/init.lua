--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:DrawShadow(false)
	self.detonating = false
end

function ENT:SetMineDamage( dmg )
	self.damage = dmg
end

function ENT:Think()
	if !self.detonating then
		local entsinratio = ents.FindInSphere(self:GetPos(), 45)
		for k,ent in pairs(entsinratio) do
			if ent:IsNPC() || ent:IsPlayer() then
				self:EmitSound("beamtrip1.wav", 100, 100)
				self.detonating = true
				timer.Simple(0.8, function()
					if IsValid(self) then
						util.BlastDamage( self, self, (self:GetPos() + Vector(0,0,25) ), 300, self.damage )
						local blargity = EffectData()
					  	blargity:SetStart(self:GetPos() + Vector(0,0,25))
					  	blargity:SetOrigin(self:GetPos() + Vector(0,0,25))
					  	blargity:SetScale(10)
					  	util.Effect("HelicopterMegaBomb",blargity)
					  	util.Effect( "Explosion", blargity )
					  	if file.Exists("particles/explodey.pcf", "GAME") && file.Exists("particles/vman_explosion.pcf", "GAME") then
							local lottery = math.random(1,2)
							if lottery == 1 && small_exp then
								if math.random(1,2) == 1 then
									ParticleEffect("dusty_explosion_rockets", self:GetPos()+v, Angle(0,0,0), nil)
								else
									ParticleEffect("dusty_explosion_rocket2", self:GetPos()+v, Angle(0,0,0), nil)
								end
								sound.Play("weapons/explodey" .. math.random(3,5) .. ".wav",self:GetPos(),100,100,1)
							end
						end
						self:Remove()
					end
				end)
			end
		end
	end
end