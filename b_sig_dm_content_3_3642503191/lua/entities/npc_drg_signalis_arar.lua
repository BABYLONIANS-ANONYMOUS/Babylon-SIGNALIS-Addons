if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "npc_drg_signalis_star" -- DO NOT TOUCH (obviously)

-- Misc --
ENT.PrintName = "Corrupted ARAR"
ENT.Category = "Signalis"
ENT.Models = {"models/signalis/monsters/arar.mdl"}
ENT.CollisionBounds = Vector(22, 22, 60)

ENT.SpawnHealth = 1200

ENT.UseWalkframes = false
ENT.RunSpeed = 40
ENT.WalkSpeed = 40

ENT.RunAnimation = "walk"
ENT.WalkAnimation = "walk"

ENT.DownAnim = "dead"
ENT.StandAnim = "wakeup"
ENT.DyingAnim = false

ENT.IdleSND=""

if SERVER then
	function ENT:CustomInitialize()
		self:EmitSound(self.IdleSND)
		self:SetSkin(math.random(0,1))
		self:SequenceEvent("walk",{.45,.9},function()self:EmitFootstep()end)
		self:SequenceEvent("attack",{.05},function()
			self:Attack({damage=40,range=self.MeleeAttackRange,type=DMG_SLASH,delay=0,radius=60},
			function(self,hit)
				if #hit>0 then
					for _,h in pairs(hit)do
						if isentity(hit)and hit:Health()<=0 then return end
						h:EmitSound("npc/zombie/claw_strike3.wav")
					end
				else
					self:EmitSound("signalis/monsters/arar_swing.ogg")
				end
			end)
		end)
	end
	function ENT:AfterStand()
	end
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)