AddCSLuaFile()

if SERVER then
	resource.AddWorkshop( "2872294382" )
	util.AddNetworkString( "CreedBroomSweep" )
	util.AddNetworkString( "CreedBroomSweep2" )
else -- CLIENT
	net.Receive("CreedBroomSweep",function()
		local ply = LocalPlayer()
		local wep = ply:GetActiveWeapon()
		if IsValid( wep ) and wep:GetClass() == "weapon_cbroom" then
			wep:PrimaryAttack(true)
		end
	end)
	
	net.Receive("CreedBroomSweep2",function()
		local ownr = net.ReadEntity()

		if IsValid( ownr ) and IsValid(ownr:GetActiveWeapon()) and ownr:GetActiveWeapon():GetClass() == "weapon_cbroom" then
			local tr = ownr:GetEyeTrace()
			if ownr:GetPos():Distance(tr.HitPos) > 100 then return end
			
			util.RemoveDecalsAt( tr.HitPos, 18, GetConVar("broom_clearamount"):GetInt(), false)
		end
	end)
end

SWEP.Base				= "weapon_base"
SWEP.Spawnable			= true
SWEP.AdminSpawnable		= true
SWEP.PrintName			= "Broom"
SWEP.Author				= "Creed"
SWEP.Instructions		= "Hold left click to sweep decals."
SWEP.ViewModel			= "models/props_c17/pushbroom.mdl"
SWEP.WorldModel			= "models/props_c17/pushbroom.mdl"
SWEP.HoldType			= "passive"
SWEP.Primary.Automatic 	= true
SWEP.Primary.Ammo 		= "none"
SWEP.Secondary.Ammo 	= "none"

SWEP.ViewModelDefPos = Vector(2,25,30) -- viewmodel
SWEP.ViewModelDefAng = Vector(22,12,140)
SWEP.MoveToPos = Vector(2,25,30)
SWEP.MoveToAng = Vector(45,20,150)

SWEP.Pos = Vector(-3,-3,3) -- worldmodel
SWEP.Ang = Angle(70, 180, 0)

CreateConVar("broom_clearamount", 2, FCVAR_ARCHIVE, "The amount of decals to wipe for Creed's Broom SWEP" )
--game.AddDecal("transparent", "decals/transparent")

function SWEP:Initialize()
	self:SetHoldType(self.HoldType)
	self:SetWeaponHoldType(self.HoldType)
	
	self.mul = 1
	self.sweepmul = 0.1
	self.sweep = false
	self.raise = false
	self.flip = false
end

function SWEP:PrimaryAttack(bool)
	if math.sin(CurTime()*5) > math.Rand(0.5,0.7) or bool then

		if SERVER then
			net.Start( "CreedBroomSweep" )
			net.Send( self.Owner )
			
			net.Start( "CreedBroomSweep2" )
			net.WriteEntity(self.Owner)
			net.Broadcast()
		end
	
		local tr = self.Owner:GetEyeTrace()
		if self:GetOwner():GetPos():Distance(tr.HitPos) > 100 then return end
		
		if CLIENT then
			util.RemoveDecalsAt( tr.HitPos, 18, GetConVar("broom_clearamount"):GetInt(), false)
		
			if self.sweep ~= true then
				self.mul = self.mul - 0.5
				self.sweep = true
			else
				self.mul = self.mul + 0.5
				self.sweep = false
			end
		else
			sound.Play("weapons/broom/sweep"..tostring(math.random(1,5))..".mp3", tr.HitPos, 70, 100, 1 )
		end

		if IsValid(tr.Entity) then
			tr.Entity:RemoveAllDecals()
		end
		
		local info = EffectData();
		info:SetNormal( tr.HitNormal );
		for i=0, 4 do
			info:SetOrigin( tr.HitPos + VectorRand()*10 )
			info:SetScale(math.random( 0.01, 0.5))
			util.Effect( "WheelDust", info );
		end
		
		for k, v in pairs(ents.FindInSphere(tr.HitPos,math.random(45,64))) do 
			local phys = v:GetPhysicsObject()
			if IsValid(phys) then
				phys:ApplyForceCenter(self.Owner:GetForward()*math.random(20,50)*10)
			end
		end
	end
	self:SetNextPrimaryFire( CurTime() + 0.1 )
end

--[[
function SWEP:Think()
	if self.sweep ~= true then
		if self.sweepmul < 0.1 then
			self.sweepmul = self.sweepmul + 0.01
			self.mul = self.mul + self.sweepmul
		end
	else
		if self.sweepmul > -0.1 then
			self.sweepmul = self.sweepmul - 0.01
			self.mul = self.mul - self.sweepmul
		end
	end
end]]

function SWEP:SecondaryAttack()
end

function SWEP:Deploy()
	self.mul = 0.7
	self.sweepmul = 0.1
	self.sweep = false
	self.raise = true
	
	self:SetNextPrimaryFire( CurTime() + 1 )
	self:SetNextSecondaryFire( CurTime() + 1 )
	return true
end

--[[

if ( SERVER ) then

	function SWEP:OnDrop()

		if ( ValidEntity( self.Weapon ) ) then
			self.Owner = nil
		end

	end

end
]]

function SWEP:GetViewModelPosition(pos, ang) -- no swep construction kit code this time
	local vel = math.Clamp(self.Owner:GetVelocity():Length()/500000,0,100)
	
	if self.flip == true then
		if self.raise == true then
			self.mul = self.mul + 0.01*math.Rand(0.1,1)+vel
		else
			self.mul = self.mul + 0.000005*math.Rand(0.1,1)+vel
		end
		
		if self.mul > 1.05 then
			self.flip = false
			self.raise = false
		end
	else
		self.mul = self.mul - 0.000005*math.Rand(0.1,1)-vel
		if self.mul < 1 then
			self.flip = true
		end
	end
    
    --this is always applied
    local DefPos = self.ViewModelDefPos
    local DefAng = self.ViewModelDefAng
    
    if DefAng then
        ang = ang * 1
        ang:RotateAroundAxis (ang:Right(),         DefAng.x)
        ang:RotateAroundAxis (ang:Up(),         DefAng.y)
        ang:RotateAroundAxis (ang:Forward(),     DefAng.z)
    end

    if DefPos then
        local Right     = ang:Right()
        local Up         = ang:Up()
        local Forward     = ang:Forward()
    
        pos = pos + DefPos.x * Right
        pos = pos + DefPos.y * Forward
        pos = pos + DefPos.z * Up
    end
    
    --and some more
    local AddPos = self.MoveToPos - self.ViewModelDefPos
    local AddAng = self.MoveToAng - self.ViewModelDefAng
    
    if AddAng then
        ang = ang * 1
        ang:RotateAroundAxis (ang:Right(),         AddAng.x * self.mul)
        ang:RotateAroundAxis (ang:Up(),         AddAng.y * self.mul)
        ang:RotateAroundAxis (ang:Forward(),     AddAng.z * self.mul)
    end

    if AddPos then
        local Right     = ang:Right()
        local Up         = ang:Up()
        local Forward     = ang:Forward()
    
        pos = pos + AddPos.x * Right * self.mul
        pos = pos + AddPos.y * Forward * self.mul
        pos = pos + AddPos.z * Up * self.mul
    end
    
    return pos, ang
end

function SWEP:CreateWorldModel()
	if !self.WModel then
		self.WModel = ClientsideModel(self.WorldModel, RENDERGROUP_OPAQUE)
		self.WModel:SetNoDraw(true)
		self.WModel:SetBodygroup(1, 1)
	end
	return self.WModel
end

function SWEP:DrawWorldModel()
	local wm = self:CreateWorldModel()
	if self.Owner != NULL then
		local bone = self.Owner:LookupBone("ValveBiped.Bip01_L_Hand")
		local pos, ang = self.Owner:GetBonePosition(bone)
			
		if bone then
			ang:RotateAroundAxis(ang:Right(), self.Ang.p)
			ang:RotateAroundAxis(ang:Forward(), self.Ang.y)
			ang:RotateAroundAxis(ang:Up(), self.Ang.r)
			wm:SetRenderOrigin(pos + ang:Right() * self.Pos.x + ang:Forward() * self.Pos.y + ang:Up() * self.Pos.z)
			wm:SetRenderAngles(ang)
			wm:DrawModel()
			wm:SetModelScale( 0.8, 0 )
		end
	else
		wm:DrawModel()
	end
end