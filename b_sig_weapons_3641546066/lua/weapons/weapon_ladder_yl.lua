if SERVER then
	AddCSLuaFile()
	SWEP.Weight = 20
	SWEP.AutoSwitchTo = false
	SWEP.AutoSwitchFrom = false
end
if CLIENT then
	SWEP.PrintName = "Ladder tool"
	SWEP.Slot = 0
	SWEP.SlotPos = 1
	SWEP.DrawAmmo = false
	SWEP.DrawCrosshair = true
end

SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.AdminOnly = false
SWEP.Base = "weapon_base"
SWEP.HoldType = "duel"
SWEP.Category = "Other"
SWEP.ViewModel = "models/weapons/c_ladder.mdl"
SWEP.WorldModel = "models/weapons/w_ladder.mdl"

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Delay = 0.05
SWEP.Primary.Ammo = "none"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.UseHands = true
SWEP.ViewModelFOV = 90

local function RemoveWeaponFromPlayer(player, weaponClass)
    if SERVER and IsValid(player) and player:HasWeapon(weaponClass) then
        player:StripWeapon(weaponClass)
    end
end

function SWEP:Initialize()
	self.SwayBounds = 6
end

function SWEP:Deploy()
	self:SetNextPrimaryFire(CurTime() +.5)
	self:SendWeaponAnim(ACT_VM_DRAW)
	self:GetOwner():EmitSound("weapons/ladder/extend.wav")
	self:SetHoldType(self.HoldType)
	return true
end

function SWEP:LadderBlocked()
	self:SetNextPrimaryFire(CurTime() +1)
	self:SendWeaponAnim(ACT_VM_RELOAD)
	self:GetOwner():EmitSound("physics/metal/metal_computer_impact_soft2.wav")

	timer.Simple(0.7, function()
		if IsValid(self) and self.Owner:GetActiveWeapon():GetClass() == self:GetClass() then
			self.Owner:EmitSound("LadderTool_Extend")
		end
	end)
	self:SetHoldType(self.HoldType)
end

function SWEP:CheckBlock(Pos, Height)
    -- 定义检测的起始和结束位置
    local startPos = Pos
    local endPos = Pos + Vector(0, 0, Height)

    -- 创建投射线并进行检测
    local trace = util.TraceLine({
        start = startPos,
        endpos = endPos,
        filter = function(ent)
            -- 过滤掉世界
            return ent:GetClass() ~= "worldspawn"
        end
    })

    -- 如果没有碰撞到任何物体，返回 true
    if not trace.Hit then
        return true
    else
        return false
    end
end
 
function SWEP:PrimaryAttack()
	local ply = self:GetOwner()
	self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
	self:SetNextPrimaryFire(CurTime() +3)
	timer.Simple(0.3, function()
		if IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() then
			ply:EmitSound("LadderTool_Grab", 75, 100, 0.4)
			ply:SetAnimation(PLAYER_ATTACK1)
		end
	end)
	timer.Simple(0.5, function()
		if IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() then
			ply:EmitSound("LadderTool_Extend")
			self:SetHoldType("pistol")
			-- ply:SetAnimation(PLAYER_ATTACK1)
		end
	end)

	timer.Simple(0.6, function()
		local deployPos = ply:GetPos()+ply:GetForward()*25+Vector(0,0,5)
		local plyPos = ply:GetPos()  -- 玩家眼睛的位置
		local aimVector = ply:GetEyeTrace().HitPos  -- 玩家瞄准的方向
		if plyPos:Distance(aimVector) < 80 then
			deployPos = ply:GetPos()
		end

		if IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() and self:CheckBlock(deployPos, 170) then
			timer.Simple(0.7, function()
				if IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() then
					ply:EmitSound("LadderTool_Grab")
				end
			end)
			timer.Simple(1.4, function()
				if SERVER and IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() then
					local deployPos = ply:GetPos()+ply:GetForward()*25+Vector(0,0,5)
					local plyPos = ply:GetPos()  -- 玩家眼睛的位置
					local aimVector = ply:GetEyeTrace().HitPos  -- 玩家瞄准的方向
					if plyPos:Distance(aimVector) < 80 then
						deployPos = ply:GetPos()
					end
					if self:CheckBlock(deployPos, 170) then
						RemoveWeaponFromPlayer(ply, self:GetClass())
						local LadderEnt = ents.Create("ladder_alu")
					    LadderEnt:SetPos(deployPos)
					    
					    LadderEnt:SetAngles(ply:GetAngles()+Angle(-10,-180,0))
					    LadderEnt:Spawn()
						LadderEnt:EmitSound("physics/metal/metal_barrel_impact_soft3.wav")
						LadderEnt.Owner = ply

				        local phys = LadderEnt:GetPhysicsObject()
				        if IsValid(phys) then
				            phys:Wake()
				        	phys:EnableMotion(true)
							if GetConVar("ladder_freeze"):GetInt() == 1 then
					        	-- phys:AddVelocity(ply:GetForward()*5 + Vector(0,0,-20))
					        	-- phys:AddAngleVelocity(Vector(0,ply:GetForward().y*10,0)) 
								timer.Simple(GetConVar("ladder_freezetime"):GetFloat(), function()
									if IsValid(phys) then
										if math.abs(LadderEnt:GetAngles().z) < 20 then
											phys:EnableMotion(false)
										end
									end
								end)
							end
				        end
				    else
				    	self:LadderBlocked()
				    end
				end
			end)
		else
			self:LadderBlocked()
		end
	end)
end

function SWEP:SecondaryAttack() 
	if CurTime() >= self:GetNextPrimaryFire() then
		local ply = self:GetOwner()
		self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
		self:SetNextPrimaryFire(CurTime() +3)
		ply:EmitSound("LadderTool_Grab", 75, 100, 0.4)
		timer.Simple(0.3, function()
			if IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() then
				ply:EmitSound("LadderTool_Extend")
				ply:SetAnimation(PLAYER_ATTACK1)
				self:SetHoldType("pistol")
			end
			timer.Simple(0.2, function()
    			local deployPos = ply:GetPos()+ply:GetForward()*25+Vector(0,0,5)
				local plyPos = ply:GetPos()  -- 玩家眼睛的位置
    			local aimVector = ply:GetEyeTrace().HitPos  -- 玩家瞄准的方向
    			if plyPos:Distance(aimVector) < 80 then
    				deployPos = ply:GetPos()
    			end

				if IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() and self:CheckBlock(deployPos, 120) then
					timer.Simple(0.2, function()
						if SERVER and IsValid(self) and ply:GetActiveWeapon():GetClass() == self:GetClass() then
							if self:CheckBlock(deployPos, 120) then
								local LadderEnt = ents.Create("ladder_alu_short")

				    			local deployPos = ply:GetPos()+ply:GetForward()*25+Vector(0,0,5)
								local plyPos = ply:GetPos()  -- 玩家眼睛的位置
				    			local aimVector = ply:GetEyeTrace().HitPos  -- 玩家瞄准的方向
				    			if plyPos:Distance(aimVector) < 80 then
				    				deployPos = ply:GetPos()
				    			end
							    LadderEnt:SetPos(deployPos)

							    LadderEnt:SetAngles(ply:GetAngles()+Angle(-10,-180,0))

							    LadderEnt:Spawn()
								LadderEnt:EmitSound("physics/metal/metal_barrel_impact_soft3.wav")
								LadderEnt.Owner = ply

						        local phys = LadderEnt:GetPhysicsObject()
						        if IsValid(phys) then
						            phys:Wake()
									phys:EnableMotion(true)
						        	-- phys:AddVelocity(ply:GetForward()*5 + Vector(0,0,-20))
						        	-- phys:AddAngleVelocity(Vector(0,ply:GetForward().y*10,0)) 
									if GetConVar("ladder_freeze"):GetInt() == 1 then
							        	-- phys:AddVelocity(ply:GetForward()*5 + Vector(0,0,-20))
							        	-- phys:AddAngleVelocity(Vector(0,ply:GetForward().y*10,0)) 
										timer.Simple(GetConVar("ladder_freezetime"):GetFloat(), function()
											if IsValid(phys) then
												if math.abs(LadderEnt:GetAngles().z) < 20 then
													phys:EnableMotion(false)
												end
											end
										end)
									end
						        end
								RemoveWeaponFromPlayer(ply, self:GetClass())
							else
								self:LadderBlocked()
							end
						end
					end)
				else
					self:LadderBlocked()
				end
			end)
		end)
		
	end
end

-- function SWEP:Reload() 
-- end

if CLIENT then
	local allEntities = {}
	local bounds1, bounds2
	local position
	local boundsWidth
	local boundsHeight
	local middle
	local mx, my
	local ts
	local name
	local distance
	local stenmat = Material("scanned") 
	
	local mouseX, mouseY = 0, 0
	local elevation = 0
	local compass = 0

	local SwayOldAng = Angle()
	local t = 1
	local BobTime = 0
	local BobTimeLast = RealTime()
	function SWEP:CalcViewModelView(vm, oldpos, oldang, pos, ang)
		if !IsValid(vm) or !IsValid(self:GetOwner()) then return end
		local reg = debug.getregistry()
		local GetVelocity = reg.Entity.GetVelocity
		local Length = reg.Vector.Length2D
		local vel = Length(GetVelocity(self:GetOwner()))
		
		local bob
		local RT = RealTime()
		if game.SinglePlayer() then RT = CurTime() end
		
		local cl_bobmodel_side = .3
		local cl_bobmodel_up = .05
		local cl_viewmodel_scale = 3.5

		local xyspeed = math.Clamp(vel, 0, 800)

		BobTime = BobTime + (RT - BobTimeLast) * (math.min(xyspeed, 400)/40)
		BobTimeLast = RT
		if (!game.SinglePlayer() and IsFirstTimePredicted()) or game.SinglePlayer() then
			if self:GetOwner():IsOnGround() then
				t = Lerp(FrameTime()*16, t, 1)
			else
				t = math.max(Lerp(FrameTime()*6, t, 0.01), 0)
			end
		end
		
		local swayangles = SwayOldAng
		if !game.SinglePlayer() and IsFirstTimePredicted() or game.SinglePlayer() then
			swayangles = LerpAngle(FrameTime()*8, swayangles, oldang)
		end
		SwayOldAng = swayangles	
		local sway = oldang - swayangles
		local swayscale = self.SwayBounds*.1
		
		oldang:RotateAroundAxis(oldang:Up() * swayscale, -sway[2])
		oldang:RotateAroundAxis(oldang:Right() * swayscale, sway[1])
		
		local bspeed = xyspeed * 0.01
		
		local idle = math.sin(CurTime()) * math.Clamp(vel*.01, .25, 8)	
		
		bob = bspeed * cl_bobmodel_side * cl_viewmodel_scale * math.sin(BobTime) * t
		oldang:RotateAroundAxis(oldang:Up(), bob + idle)
		oldang:RotateAroundAxis(oldang:Forward(), bob/3 + idle)
		bob = bspeed * cl_bobmodel_up * cl_viewmodel_scale * math.cos(BobTime * 2) * t
		oldang:RotateAroundAxis(oldang:Right(), bob - idle)

		return oldpos, oldang
	end

end
