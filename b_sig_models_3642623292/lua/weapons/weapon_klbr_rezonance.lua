
SWEP.PrintName = "NPC Биорезонанс"
SWEP.Author = "Крыжовник"
SWEP.Instructions = "ГОООООООООЛ"
--SWEP.Category = "SIGNALIS"

SWEP.Spawnable = false
SWEP.AdminOnly = true

SWEP.ViewModel = ""
SWEP.WorldModel = ""
SWEP.Weight = 2

/*

SWEP.Primary.ClipSize = 3
SWEP.Primary.DefaultClip = 0
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"
SWEP.HoldType = "magic"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = 0
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"

*/

SWEP.Primary = {
	Ammo = "Rezonance",
	ClipSize = 3,
	DefaultClip = 0,
	Automatic = true,
}

SWEP.Secondary = {
	Ammo = "None",
	ClipSize = -1,
	DefaultClip = -1,
}

function SWEP:Initialize()
	self:SetHoldType("magic")
	
	if CLIENT then self:SetNoDraw(true) end
end

function SWEP:Think()
    if self:Clip1() < self.Primary.ClipSize then
        if CurTime() >= self.nextAmmoRegen then
            self:SetClip1(self:Clip1() + 1)
            self.nextAmmoRegen = CurTime() + 1
        end
    end
end

function SWEP:CanPrimaryAttack()
	return CurTime()>=self:GetNextPrimaryFire() and self:Clip1()>0
end

function SWEP:SecondaryAttack()
	if !self:CanSecondaryAttack() then return end
end

function SWEP:PrimaryAttack()
    if not self:CanPrimaryAttack() then return end

    self:EmitSound("npc/advisor/advisorscreenvx01.wav")

    if SERVER then
        local shootPos = self.Owner:GetShootPos()
        local endShootPos = shootPos + self.Owner:GetAimVector() * 5000
        local t = util.TraceLine({start = shootPos, endpos = endShootPos, filter = self.Owner})

        if t.HitNonWorld then
            local target = t.Entity
            if IsValid(target) and target:IsPlayer() or target:IsNPC() then
                local dmg = DamageInfo()
                dmg:SetDamage(1)
                dmg:SetAttacker(self.Owner)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_SHOCK)
                dmg:SetDamagePosition(target:GetPos())
                target:TakeDamageInfo(dmg)
					if target:IsPlayer() then
						--target:ScreenFade(SCREENFADE.IN, Color(255, 0, 0, 120), 1, 3)
                        local blinkImageNumber = math.random(1, 41)
                        local tickCount = 0
                        timer.Create("BlinkingScreamer", 0.1, 20, function()
                            if (IsValid(target)) then
                                net.Start("ShowScreamerImage2")
                                net.WriteUInt((tickCount % 2 == 0) and blinkImageNumber or 27, 6)
                                net.WriteBool(tickCount >= 19) -- передаем состояние скримера
                                net.Send(target)
                                tickCount = tickCount + 1        
                            end
                        end)
					end
            end
        end
    end
	
	self:TakePrimaryAmmo(1)
    self:SetNextPrimaryFire(CurTime() + 1.2)
end

function SWEP:Equip()
end

function SWEP:OwnerChanged()
end

function SWEP:OnDrop()
end

function SWEP:Reload()
	return
end

function SWEP:CanBePickedUpByNPCs()
	return false
end

function SWEP:GetNPCBulletSpread(prof)
	local spread = {3,2.5,2,1.5,1}
	return spread[prof+1]
end

function SWEP:GetNPCBurstSettings()
	return 1,1,0.75
end

function SWEP:GetNPCRestTimes()
	return 0.75,0.75
end

function SWEP:GetCapabilities()
	return CAP_WEAPON_RANGE_ATTACK1
end

function SWEP:DrawWorldModel()
end