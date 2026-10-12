local ATT={}
ATT = {}
ATT.PrintName = "G3 10-Round Marksman Mag"
ATT.CompactName = "10-Round Marksman Mag"
ATT.Icon = Material("entities/ATT/ur_g3/mag10.png","smooth mips")
ATT.Description = "Magazine with a very low capacity. The lighter load reduces the weapon's weight significantly."
ATT.Category = {"ur_g3_mag"}
ATT.AutoStats = true

ATT.SortOrder = 14

ATT.ClipSizeOverride = 10

ATT.AimDownSightsTimeMult = 0.9
ATT.ReloadTimeMult  = 0.8 
ATT.SwayMult= 0.7

ATT.SpeedMult = 1.025
--ATT.Mult_ShootSpeedMult = 1.05

ATT.SpreadMultHipFire  = 0.85

ATT.ExcludeElements = {"cal_556"}
ATT.ActivateElements  = {"ur_g3_mag_10"}
ATT.Hook_SelectReloadAnimation = function(wep, anim)
     return anim .. "_10rnd"
 end
ARC9.LoadAttachment(ATT, "arc9_uc_g3_mag10")
//////////////////////////////////////////////////////

ATT = {}
ATT.PrintName = "HK33 20-Round Compact Mag"
ATT.CompactName = "20-Round Compact Mag"
ATT.Icon = Material("entities/ATT/ur_g3/mag556_20.png","smooth mips")
ATT.Description = "Low-capacity magazine for the 5.56 variant of the rifle. The lighter load makes the weapon more ergonomic."
ATT.Category = {"ur_g3_mag"}
ATT.AutoStats = true

ATT.SortOrder = 10

ATT.ClipSizeOverride = 20
ATT.ClipSizeOverride_Priority = 2

ATT.AimDownSightsTimeMult = 0.85
ATT.ReloadTimeMult  = 0.9
ATT.SwayMult= 0.75

ATT.SpeedMult = 1.025
ATT.SpeedMultSights= 1.05
--ATT.Mult_ShootSpeedMult = 1.05

ATT.RequireElements = {"cal_556"}
ATT.ActivateElements  = {"ur_g3_mag_20_556"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_mag20_556")
////////////////////////////////////
ATT = {}
ATT.PrintName = "HK33 40-Round Extended Mag"
ATT.CompactName = "40-Round Extended Mag"

ATT.Icon = Material("entities/ATT/ur_g3/mag556_40.png","smooth mips")
ATT.Description = "Extended magazine for the 5.56 variant of the rifle. Though very reliable, its oblong design makes it awkward to load."
ATT.Category = {"ur_g3_mag"}
ATT.AutoStats = true

ATT.SortOrder = 10

ATT.ClipSizeOverride = 40
ATT.ClipSizeOverride_Priority = 2

ATT.AimDownSightsTimeMult = 1.1
ATT.ReloadTimeMult  = 1.15
ATT.SwayMult= 1.5

ATT.SpeedMult = 0.975
--ATT.Mult_ShootSpeedMult = 0.95

ATT.RequireElements = {"cal_556"}

 ATT.Hook_SelectReloadAnimation = function(wep, anim)
     return anim .. "_30rnd"
 end
ATT.ActivateElements  = {"ur_g3_mag_40_556"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_mag40_556")
////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "G3 50-Round Drum Mag"
ATT.CompactName = "50-Round Drum Mag"

ATT.Icon = Material("entities/ATT/ur_g3/mag50.png","smooth mips")
ATT.Description = "50 round drum-style magazine. Though highly cumbersome and unreliable, it more than doubles the standard capacity of the rifle."
ATT.Category = {"ur_g3_mag"}
ATT.AutoStats = true
ATT.Desc_Cons = {
    "uc.jam"
}

ATT.SortOrder = 15

ATT.Override_Malfunction = true
ATT.Mult_MalfunctionMean = 0.75
ATT.Mult_MalfunctionVariance = 1.5

ATT.ClipSizeOverride = 50

ATT.AimDownSightsTimeMult = 1.1
ATT.ReloadTimeMult  = 1.2
ATT.SwayMult= 1.1

ATT.SpeedMult = 0.9
--ATT.Mult_ShootSpeedMult = 0.85

ATT.SpreadMultHipFire  = 1.5

ATT.ExcludeElements = {"cal_556"}

 ATT.Hook_SelectReloadAnimation = function(wep, anim)
     return anim .. "_50rnd"
 end
ATT.ActivateElements  = {"ur_g3_mag_50"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_mag50")