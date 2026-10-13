if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "npc_drg_signalis_star" -- DO NOT TOUCH (obviously)

-- Misc --
ENT.PrintName = "Corrupted STCR"
ENT.Category = "Signalis"
ENT.Models = {"models/signalis/monsters/stcr.mdl"}
ENT.CollisionBounds = Vector(20, 20, 102)

ENT.SpawnHealth = 2500
ENT.SightRange = 170

ENT.RunSpeed = 40
ENT.WalkSpeed = 30
ENT.MeleeAttackRange = 40
ENT.ReachEnemyRange = 40

ENT.AttackAnim = {"attack 1","attack 2"}

ENT.DownAnim = "die"
ENT.StandAnim = "stand up"

ENT.IdleSND="signalis/monsters/stcr_breath.wav"

if SERVER then
	function ENT:CustomInitialize()
		self:EmitSound(self.IdleSND)
		self:SequenceEvent("walk_calm",{.5,1},function()self:EmitFootstep()end)
		self:SequenceEvent("walk_agressive",{.5,.9},function()self:EmitFootstep()end)
		self:SequenceEvent("attack 1",{.6},function()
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
		self:SequenceEvent("attack 2",{.6},function()
			self:Attack({damage=40,range=self.MeleeAttackRange,type=DMG_SLASH,delay=0,radius=120},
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
		self:SetSkin(1)
	end
end

AddCSLuaFile()
DrGBase.AddNextbot(ENT)