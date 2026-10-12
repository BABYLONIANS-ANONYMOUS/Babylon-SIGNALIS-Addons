local ATT={}
ATT={}
ATT.PrintName = "PSG-1 Receiver"


ATT.Description = "Infamously expensive semi-automatic receiver. Comes with sublime long-range performance and a comfortable wooden grip that improves handling."
ATT.Icon = Material("entities/ATT/ur_g3/rec_psg.png","smooth mips")
ATT.Category = "ur_g3_rec"
ATT.Desc_Cons = {
    "uc.semionly"
}
ATT.AutoStats = true

ATT.SortOrder = 13

ATT.RPMMult = 400 / 520
ATT.RecoilMult= 0.86
ATT.SpreadMultSights = 0.5
ATT.RangeMult = 1.25
--ATT.Mult_MoveDispersion = 0.5

ATT.PhysBulletMuzzleVelocityMult= 1.15

--ATT.Override_Firemodes_Priority = 0.5
ATT.Firemodes = {
    {
        Mode = 1,
    },
    {
        Mode = 0
    }
}
ATT.ShootSoundOverride = "weapons/arccw_ur/bo1_psg1/fire.wav"
--ATT.Override_Trivia_Class = "Sniper Rifle"
ATT.ActivateElements  = {"ur_g3_rec_psg"}

ARC9.LoadAttachment(ATT, "ur_ultimate_g3_psg1")

/////////////////////////////////////////////////////////////////
ATT={}
ATT.PrintName = "HK33 5.56x45mm Receiver"
ATT.CompactName = "HK33 5.56 Receiver"

ATT.Description = "Receiver and barrel group that accepts an intermediate cartridge, changing the weapon into an assault rifle."
ATT.Icon = Material("entities/ATT/ur_g3/rec_33.png","smooth mips")
ATT.Category = "ur_g3_rec"
ATT.AutoStats = true

ATT.SortOrder = 12


ATT.ClipSize = 30

ATT.AmmoOverride = "smg1"
--ATT.Override_Trivia_Calibre = "5.56x45mm NATO"
--ATT.Override_Trivia_Class = "Assault Rifle"

ATT.RPMMult = 650 / 520 -- 650 rpm
ATT.Mult_SightedSpeedMult = 1.05
ATT.Mult_ReloadTime = .95
ATT.RecoilMult= 0.45
ATT.SpreadMultHipFire = .75

ATT.PenetrationMult = 14 / 20
ATT.DamageMinMult = 20 / 35
ATT.DamageMult = 34 / 65
ATT.ShootPitchVariation = 1
ATT.ShellModelOverride = "models/weapons/arccw/uc_shells/556x45.mdl"
--ATT.Override_ShellScale = 1
--ATT.Attachments = {{
--        PrintName = "Ammo",
--        --Bone = "j_mag",
 --       Category = {"eft_ammo_556"},
 --       Pos = Vector(0, 0, -1.5),
 --       Ang = Angle(0, 0, 0),
 --   },}
--ATT.GivesFlags = {"cal_556"}
ATT.ActivateElements  = {"cal_556","ur_g3_rec_hk33"}
--ATT.Override_Firemodes_Priority = 0.5
--ATT.Firemodes = {
--    {
--        Mode = 2,
--    },
--    {
--        Mode = 1,
--    },
--    {
--        Mode = 0
--    }
--}

--local path = ")weapons/arccw_ur/g3/"
--local path1 = ")weapons/arccw_ur/ak/556/"

--local fire556 = {path .. "fire-556-01.ogg",path .. "fire-556-02.ogg",path .. "fire-556-03.ogg",path .. "fire-556-04.ogg",path .. "fire-556-05.ogg",path .. "fire-556-06.ogg"}
--local fire556sup = {path1 .. "fire-sup-01.ogg",path1 .. "fire-sup-02.ogg",path1 .. "fire-sup-03.ogg",path1 .. "fire-sup-04.ogg",path1 .. "fire-sup-05.ogg",path1 .. "fire-sup-06.ogg"}
--local tail = ")/arccw_uc/common/556x45/"
--local fire556dist = {tail .. "fire-dist-556x45-rif-ext-01.ogg", tail .. "fire-dist-556x45-rif-ext-02.ogg", tail .. "fire-dist-556x45-rif-ext-03.ogg", tail .. "fire-dist-556x45-rif-ext-04.ogg", tail .. "fire-dist-556x45-rif-ext-05.ogg", tail .. "fire-dist-556x45-rif-ext-06.ogg"}
local common = ")/arccw_uc/common/"

ATT.ShootSoundOverride = {"weapons/arccw_ur/g3/fire-556-01.ogg","weapons/arccw_ur/g3/fire-556-02.ogg","weapons/arccw_ur/g3/fire-556-03.ogg","weapons/arccw_ur/g3/fire-556-04.ogg","weapons/arccw_ur/g3/fire-556-05.ogg","weapons/arccw_ur/g3/fire-556-06.ogg"}

ATT.DistantShootSoundOverride = {
"/arccw_uc/common/556x45/fire-dist-556x45-rif-ext-01.ogg", "/arccw_uc/common/556x45/fire-dist-556x45-rif-ext-02.ogg", "/arccw_uc/common/556x45/fire-dist-556x45-rif-ext-03.ogg", "/arccw_uc/common/556x45/fire-dist-556x45-rif-ext-04.ogg", "/arccw_uc/common/556x45/fire-dist-556x45-rif-ext-05.ogg", "/arccw_uc/common/556x45/fire-dist-556x45-rif-ext-06.ogg"}

ATT.ShootSoundSilencedOverride =  {"weapons/arccw_ur/ak/556/fire-sup-01.ogg","weapons/arccw_ur/ak/556/fire-sup-02.ogg","weapons/arccw_ur/ak/556/fire-sup-03.ogg","weapons/arccw_ur/ak/556/fire-sup-04.ogg","weapons/arccw_ur/ak/556/fire-sup-05.ogg","weapons/arccw_ur/ak/556/fire-sup-06.ogg"}





 ATT.Hook_SelectReloadAnimation = function(wep, anim)
     return anim .. "_30rnd"
 end

ARC9.LoadAttachment(ATT, "ur_ultimate_g3_jk22")