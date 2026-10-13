local ATT = {}

local iconfolder = "entities/uplp_attachements/"


-------------------- BARRELS
---------- uplp_signalis_flaregun_ext

ATT = {}

ATT.PrintName = "Barrel Extension"
ATT.CompactName = "Barrel Ext."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "flaregun/barrel_ext.png", "mips smooth")
ATT.Category = "uplp_signalis_flaregun_barrel" -- on purpose spelled wrong to not load it
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.AimDownSightsTimeAdd = 0.03
ATT.SprintToFireTimeAdd = 0.03
ATT.SpreadAdd = -0.002

-- Negatives
ATT.RecoilMult = 1.2
ATT.ShootEntForceAdd = 1600
ATT.ReloadTimeMult = 1.12

ATT.Hook_TranslateAnimation = function(wep, anim)
    return anim .. "_long"
end

ARC9.LoadAttachment(ATT, "uplp_signalis_flaregun_ext")
---------- uplp_signalis_flaregun_double

ATT = {}

ATT.PrintName = "Double Barrel"
ATT.CompactName = "Double"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "flaregun/barrel_db.png", "mips smooth")
ATT.Category = "uplp_signalis_flaregun_barrel" -- on purpose spelled RIGHT to YES load it
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.CamQCA = 7

-- Positives
ATT.AimDownSightsTimeAdd = 0.03
ATT.SprintToFireTimeAdd = 0.03
ATT.SpeedAdd = -0.02
ATT.RPMAdd = -20
ATT.ClipSizeOverride = 2
ATT.ShootEntForceAdd = -1600

ATT.ActivePos = Vector(-1, 2, 1)
ATT.SprintPos = Vector(2.5, 0.7, -7)
ATT.PeekPos = Vector(-2.25, 3, -2.5)
ATT.PeekAng = Angle(-1, 0.4, -15)

ATT.IronSights = {
     Pos = Vector(-1.5, 4, 1.5),
     Ang = Angle(0, 0, -3),
	 CrosshairInSights = true,
     Magnification = 1.15,
     ViewModelFOV = 65,
}

ATT.SuppressEmptySuffix = true

ATT.Hook_TranslateAnimation = function(wep, anim)
    if !IsValid(wep:GetOwner()) then return end

    local clip = wep:Clip1()
    local empty = clip == 0
	local eles = wep:GetElements()
    local isdouble = eles["uplp_signalis_flaregun_double"]
	
	if anim == "reload_empty" or (anim == "reload" and wep:GetEmptyReload()) then
    if isdouble then
            return "reload_empty_db"
        end
	end
	
	if isdouble then return anim .. "_db" end
end

ATT.TPIKAlternativePos = true

-- Negatives
ATT.SpreadAdd = 0.002
ATT.RangeMaxAdd = -10 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.9

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(2.5, -1, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(2.5, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_flaregun_double")

-------------------- GRIP
---------- uplp_signalis_flaregun_gripik

ATT = {}

ATT.PrintName = "Grip" 
ATT.CompactName = "Grip"
ATT.Icon = Material(iconfolder .. "m203.png", "mips smooth")
ATT.Description = ">GIVE FLAKGUN"
ATT.SortOrder = -99

ATT.Model = "models/weapons/arc9/signalis/uplp/flaregun_ik.mdl"
ATT.ModelBodygroups = "0"
ATT.LHIK = true
ATT.RHIK = true
ATT.LHIK_Priority = 100
ATT.RHIK_Priority = 100

ATT.Category = {"uplp_signalis_flaregun_grip"}

ATT.ModelOffset = Vector(-14.25, -1.8, 1.5)
ATT.ModelAngleOffset = Angle(0, 90, 0)

ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ARC9.LoadAttachment(ATT, "uplp_signalis_flaregun_gripik")

-------------------------------------------

ATT = {}

ATT.PrintName = "HE Shell"
ATT.CompactName = "HE"
ATT.Description = ATT.PrintName

ATT.Category = "uplp_signalis_flaregun_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Icon = Material(iconfolder .. "flaregun/flak_he.png", "mips smooth")

ATT.Ammo = "265x100mmhe"
ATT.ShootEnt = "arc9_uplp_signalis_flare_he"
ATT.ShootEntForce = 8000
ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_flare_he.mdl"

local pathSG = "uplp_urban_temp/signalis_flaregun/he/"
ATT.VisualRecoilMult = 4
ATT.RecoilMult = 4

ATT.ShootSound = {
    pathSG .. "flaregun-1.wav",
    pathSG .. "flaregun-2.wav",
    pathSG .. "flaregun-3.wav",
    pathSG .. "flaregun-4.wav"
}

ATT.MuzzleParticle = "muzzleflash_m79"

ARC9.LoadAttachment(ATT, "uplp_signalis_flaregun_he")


