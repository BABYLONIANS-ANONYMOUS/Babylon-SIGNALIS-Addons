AddCSLuaFile()

--[[
	EU-K720 "Titan"
	ARC9 Poly Arms minigun with MNHR Green Duplex ADS overlay + hit prediction.
	Ammo is drawn only from a worn MNHRSuitRack munitions module loaded with
	7.62x51mm — no magazine reload. Damage 30/shot.

	Requires: ARC9 Base, ARC9 Poly Arms (UPLP), MNHRSuitRack (existing ammo-bearer APIs),
	TFA scope materials (gdcw_closedsight + gdcw_nvgilluminatedduplex).
]]

SWEP.Base = "arc9_uplp_minigun"
SWEP.Category = "ARC9 - Havens"
SWEP.Spawnable = true
SWEP.AdminOnly = true

SWEP.PrintName = "EU-K720 \"Titan\""
SWEP.Description = "Heavy rotary cannon with parallax-corrected impact prediction optics."

-- Hide GMod c_arms (viewmodel hands). Gun mesh stays.
SWEP.UseHands = false

-- ~3x more accurate, half recoil vs stock UPLP minigun.
SWEP.SpreadMult = 1 / 3
SWEP.RecoilMult = 0.5
SWEP.VisualRecoilMult = 0.5

-- Make bullets follow the recoiling gun (not just the camera).
-- Without this, GetShootPos ≈ EyeAngles and any "hit marker" sticks to screen center.
SWEP.PhysicalVisualRecoil = true
SWEP.PhysicalVisualRecoilForce = true

-- No minigun spool-up — fire immediately on trigger.
SWEP.TriggerDelay = false
SWEP.TriggerDelayTime = 0

-- Feeds exclusively from a worn MNHR munitions module (7.62x51mm only). No mag reload.
SWEP.Ammo = "762x51mm"
SWEP.ChamberSize = 0
SWEP.ClipSize = 25000
SWEP.SupplyLimit = 0
SWEP.ForceDefaultAmmo = 0
SWEP.InfiniteAmmo = false
SWEP.BottomlessClip = false
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false
SWEP.ReloadInSights = false
SWEP.DamageMax = 30
SWEP.DamageMin = 30
SWEP.HavensAmmoType = "762x51mm"

SWEP.IronSights = {
	Pos = Vector(-3.09, -5, 0.15),
	Ang = Angle(0, 0, 0),
	Magnification = 1,
	ViewModelFOV = 65,
	CrosshairInSights = false,
}

SWEP.HavensScopeOverlayThreshold = 0.875
SWEP.HavensScopeScale = 1
SWEP.HavensReticleScale = 0.6
SWEP.HavensMarkerSize = 10
SWEP.HavensMarkerThickness = 2
SWEP.HavensTraceDistance = 32768

SWEP.HavensZoomMin = 1
SWEP.HavensZoomMax = 5
SWEP.HavensZoomStep = 0.5
SWEP.HavensZoomLevel = 1
-- Helix wepselect skips invprev/invnext while ADS when this is set.
SWEP.BlockWeaponSelectWhileAiming = true

local function GetMNHRSuitRack()
	if not (ix and ix.plugin and ix.plugin.Get) then
		return nil
	end

	return ix.plugin.Get("mnhrsuitrack")
end

local function NormalizeAmmoType(ammoType)
	ammoType = tostring(ammoType or "")

	if ix and ix.itemforge and ix.itemforge.NormalizeAmmoType then
		return ix.itemforge.NormalizeAmmoType(ammoType) or string.lower(ammoType)
	end

	return string.lower(ammoType)
end

local function GetRequiredAmmoType(wep)
	return NormalizeAmmoType(wep.HavensAmmoType or "762x51mm")
end

--- Rounds available for this gun from the worn munitions module (0 if missing/wrong type).
function SWEP:GetHavensBearerRounds()
	local owner = self:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() then
		return 0
	end

	local plugin = GetMNHRSuitRack()
	if not plugin or not plugin.IsWearingAmmoBearer or not plugin:IsWearingAmmoBearer(owner) then
		return 0
	end

	local rounds, ammoType

	if SERVER then
		local character = owner.GetCharacter and owner:GetCharacter() or nil
		if not character or not plugin.GetAmmoBearerCharacterAmmo then
			return 0
		end

		rounds, ammoType = plugin:GetAmmoBearerCharacterAmmo(character)
	else
		rounds = math.max(math.floor(tonumber(owner:GetNetVar("mnhrAmmoBearerRounds", 0)) or 0), 0)
		ammoType = owner:GetNetVar("mnhrAmmoBearerType", "") or ""

		if rounds <= 0 then
			ammoType = ""
		else
			ammoType = NormalizeAmmoType(ammoType)
		end
	end

	if NormalizeAmmoType(ammoType) ~= GetRequiredAmmoType(self) then
		return 0
	end

	return math.max(math.floor(tonumber(rounds) or 0), 0)
end

function SWEP:SyncClipFromMunitionsBearer()
	local rounds = self:GetHavensBearerRounds()
	local clip = self:Clip1()

	if clip ~= rounds then
		self:SetClip1(rounds)
		if self.SetLoadedRounds then
			self:SetLoadedRounds(rounds)
		end
	end

	return rounds
end

function SWEP:CanReload()
	return false
end

function SWEP:Reload()
	return
end

function SWEP:GetMagnification()
	local zoom = self.HavensZoomLevel or 1
	return zoom, 1
end

function SWEP:TakeAmmo(amt)
	amt = amt or self:GetProcessedValue("AmmoPerShot") or 1
	amt = math.max(math.floor(tonumber(amt) or 1), 1)

	local owner = self:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() then
		return
	end

	if SERVER then
		local plugin = GetMNHRSuitRack()
		local character = owner.GetCharacter and owner:GetCharacter() or nil

		if not plugin or not character
			or not plugin.IsWearingAmmoBearer or not plugin:IsWearingAmmoBearer(owner)
			or not plugin.GetAmmoBearerCharacterAmmo or not plugin.SetAmmoBearerCharacterAmmo then
			self:SetClip1(0)
			if self.SetLoadedRounds then
				self:SetLoadedRounds(0)
			end
			return
		end

		local rounds, ammoType = plugin:GetAmmoBearerCharacterAmmo(character)
		ammoType = NormalizeAmmoType(ammoType)

		if ammoType ~= GetRequiredAmmoType(self) or rounds < amt then
			self:SetClip1(0)
			if self.SetLoadedRounds then
				self:SetLoadedRounds(0)
			end
			return
		end

		plugin:SetAmmoBearerCharacterAmmo(character, rounds - amt, ammoType)
		self:SyncClipFromMunitionsBearer()
	else
		-- Client prediction; authoritative count comes from munitions NetVars / Think sync.
		self:TakePrimaryAmmo(amt)
	end
end

SWEP.HookP_BlockFire = function(wep)
	local need = wep:GetProcessedValue("AmmoPerShot") or 1
	if wep:GetHavensBearerRounds() < need then
		return true
	end
end

SWEP.Hook_Think = function(wep)
	local owner = wep:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() then
		return
	end

	wep:SyncClipFromMunitionsBearer()

	if SERVER then
		local ammoName = wep:GetProcessedValue("Ammo") or wep.Ammo or "762x51mm"
		if owner:GetAmmoCount(ammoName) > 0 then
			owner:SetAmmo(0, ammoName)
		end
	end
end

local function ApplyHavensZoom(wep, zoom)
	zoom = math.Clamp(zoom, wep.HavensZoomMin or 1, wep.HavensZoomMax or 5)
	wep.HavensZoomLevel = zoom

	if wep.IronSights then
		wep.IronSights.Magnification = zoom
	end

	local sight = wep.MultiSightTable and wep.MultiSightTable[wep:GetMultiSight()]
	if sight then
		sight.Magnification = zoom
	end
end

if CLIENT then
	local COL_WORLD = Color(255, 48, 48, 230)
	local COL_TARGET = Color(48, 255, 80, 230)
	local CLASS_NAME = "arc9_havens_mnhr_minigun"

	local SCOPE_TEX = surface.GetTextureID("scope/gdcw_closedsight")
	local RETICLE_TEX = surface.GetTextureID("scope/gdcw_nvgilluminatedduplex")
	local TFA_SCOPE_SCOPESCALE = 4
	local TFA_SCOPE_RETICLESCALE = 1

	local function IsCombatant(ent)
		if not IsValid(ent) then return false end
		if ent:IsPlayer() then return ent:Alive() end
		if ent:IsNPC() then return true end
		if ent.IsNextBot and ent:IsNextBot() then return true end
		return false
	end

	local function DrawHollowSquare(x, y, size, thickness, col)
		local half = size * 0.5
		local t = math.max(1, thickness)
		local inner = size - (t * 2)
		if inner < 1 then return end

		surface.SetDrawColor(col)
		surface.DrawRect(x - half, y - half, size, t)
		surface.DrawRect(x - half, y + half - t, size, t)
		surface.DrawRect(x - half, y - half + t, t, inner)
		surface.DrawRect(x + half - t, y - half + t, t, inner)
	end

	-- Mining laser Green Duplex (screen-centered scope tunnel).
	local function DrawGreenDuplexOverlay(wep)
		local w, h = ScrW(), ScrH()
		local scopeScale = wep.HavensScopeScale or 1
		local reticleScale = wep.HavensReticleScale or 0.6
		local cx, cy = w * 0.5, h * 0.5

		local layers = {
			{
				tex = SCOPE_TEX,
				dim = h * (scopeScale ^ 2) * TFA_SCOPE_SCOPESCALE,
			},
			{
				tex = RETICLE_TEX,
				dim = h * (reticleScale ^ 2) * TFA_SCOPE_RETICLESCALE,
			},
		}

		for _, layer in ipairs(layers) do
			local dim = layer.dim
			draw.TexturedQuad({
				texture = layer.tex,
				color = color_white,
				x = cx - dim * 0.5,
				y = cy - dim * 0.5,
				w = dim,
				h = dim,
			})
		end
	end

	-- Exact ARC9 spread sample (from sh_shoot.lua CalcSpreadDir).
	local function CalcSpreadDir(seed, ang, spread)
		local ang2 = Angle(ang)
		local a = util.SharedRandom("arc9_physbullet", 0, 360, seed)
		local angleRand = Angle(math.sin(a), math.cos(a), 0)
		angleRand:Mul(spread * util.SharedRandom("arc9_physbullet2", 0, 45, seed) * 1.4142135623730)
		ang2:Add(angleRand)
		return ang2:Forward()
	end

	-- Opacities for next 5 shots (nearest → farthest): 100%, 80%, 60%, 50%, 40%.
	local SHOT_ALPHAS = { 1.0, 0.8, 0.6, 0.5, 0.4 }

	-- Hit prediction for a specific engine tick (matches DoProjectileAttack seeds).
	local function PredictBulletImpact(wep, tick)
		local owner = wep:GetOwner()
		if not IsValid(owner) then return nil end

		local sp, sa = wep:GetShootPos()
		if not sp or not sa then return nil end

		local ang = Angle(sa)
		local spread = math.max(0, wep:GetProcessedValue("Spread") or 0)
		local entIndex = wep:EntIndex()
		tick = tick or engine.TickCount()

		if wep:GetProcessedValue("UseDispersion", true) then
			local seed = 1337 + entIndex + tick
			local a = util.SharedRandom("arc9_physbullet3", 0, 360, seed)
			local angleRand = Angle(math.sin(a), math.cos(a), 0)
			local disp = math.max(0, wep:GetProcessedValue("DispersionSpread") or 0)
			angleRand:Mul(disp * util.SharedRandom("arc9_physbullet4", 0, 45, seed) * 1.4142135623730)
			ang:Add(angleRand)
		end

		local dir = CalcSpreadDir(1 + entIndex + tick, ang, spread)

		local maxDist = wep:GetProcessedValue("Distance") or wep.HavensTraceDistance or 32768
		if maxDist <= 0 then
			maxDist = wep.HavensTraceDistance or 32768
		end

		local tr = util.TraceLine({
			start = sp,
			endpos = sp + dir * maxDist,
			mask = MASK_SHOT,
			filter = owner,
		})

		cam.Start3D()
		local scr = tr.HitPos:ToScreen()
		cam.End3D()

		return scr, tr
	end

	local function GetPredictedShotTick(wep, shotIndex)
		local rpm = math.max(1, wep:GetProcessedValue("RPM") or 600)
		local delay = 60 / rpm
		local tickInterval = engine.TickInterval()
		local baseTime = math.max(CurTime(), wep:GetNextPrimaryFire() or 0)
		local shotTime = baseTime + shotIndex * delay
		local ticksAhead = math.max(0, math.floor((shotTime - CurTime()) / tickInterval))
		return engine.TickCount() + ticksAhead
	end

	local function DrawImpactMarkers(wep)
		local size = wep.HavensMarkerSize or 10
		local thickness = wep.HavensMarkerThickness or 2

		-- Draw farthest first so nearer (more opaque) markers sit on top.
		for shotIndex = #SHOT_ALPHAS - 1, 0, -1 do
			local tick = GetPredictedShotTick(wep, shotIndex)
			local scr, tr = PredictBulletImpact(wep, tick)
			if scr and tr then
				local base = IsCombatant(tr.Entity) and COL_TARGET or COL_WORLD
				local alpha = math.floor((base.a or 255) * SHOT_ALPHAS[shotIndex + 1])
				DrawHollowSquare(scr.x, scr.y, size, thickness, Color(base.r, base.g, base.b, alpha))
			end
		end
	end

	SWEP.Hook_HUDPaint = function(wep)
		local amount = wep:GetSightAmount()
		if amount <= (wep.HavensScopeOverlayThreshold or 0.875) then return end
		if wep:GetCustomize() then return end

		DrawGreenDuplexOverlay(wep)
		DrawImpactMarkers(wep)
	end

	local function SuppressHelixWeaponWheel()
		if not (ix and ix.plugin and ix.plugin.Get) then return end

		local wepSelect = ix.plugin.Get("wepselect")
		if not istable(wepSelect) then return end

		wepSelect.alpha = 0
		wepSelect.alphaDelta = 0
		wepSelect.infoAlpha = 0
	end

	hook.Add("PlayerBindPress", "HavensTitanZoom", function(ply, bind, pressed)
		if not pressed then return end
		if ply ~= LocalPlayer() then return end

		bind = string.lower(tostring(bind or ""))
		if not bind:find("invprev", 1, true) and not bind:find("invnext", 1, true) then
			return
		end

		local wep = ply:GetActiveWeapon()
		if not IsValid(wep) or wep:GetClass() ~= CLASS_NAME then return end
		if wep:GetSightAmount() <= 0.5 then return end
		if wep:GetCustomize() then return end

		SuppressHelixWeaponWheel()

		local step = wep.HavensZoomStep or 0.5
		local zoom = wep.HavensZoomLevel or 1

		if bind:find("invnext", 1, true) then
			ApplyHavensZoom(wep, zoom + step)
			return true
		elseif bind:find("invprev", 1, true) then
			ApplyHavensZoom(wep, zoom - step)
			return true
		end
	end)
end
