if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "npc_drg_signalis_star" -- DO NOT TOUCH (obviously)

-- Misc --
ENT.PrintName = "Corrupted EULR"
ENT.Category = "Signalis"
ENT.Models = {"models/signalis/monsters/eulr.mdl"}
ENT.CollisionBounds = Vector(11, 11, 90)

ENT.SpawnHealth = 800

ENT.RunSpeed = 40
ENT.WalkSpeed = 30

ENT.DownAnim = "die"
ENT.StandAnim = "wakeup"
ENT.DyingAnim = false

ENT.IdleSND="signalis/monsters/eulr_idle.wav"

if SERVER then
	function ENT:CustomInitialize()
		self:EmitSound(self.IdleSND)
		self:SetSkin(math.random(0,1))
		self:SequenceEvent("walk_calm",{.4,1},function()self:EmitFootstep()end)
		self:SequenceEvent("walk_agressive",{.4,.9},function()self:EmitFootstep()end)
		self:SequenceEvent("attack",{.15,.3},function()
			self:Attack({damage=30,range=self.MeleeAttackRange,type=DMG_SLASH,delay=0,radius=60},
			function(self,hit)
				if #hit>0 then
					for _,h in pairs(hit)do
						if isentity(hit)and hit:Health()<=0 then return end
						h:EmitSound("weapons/knife/knife_hit"..math.random(4)..".wav")
					end
				else
					self:EmitSound("signalis/monsters/arar_swing.ogg")
				end
			end)
		end)
	end
	function ENT:AfterStand()
		if self.Woke>0 then return end
		self:SetSkin(self:GetSkin()+2)
	end
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)