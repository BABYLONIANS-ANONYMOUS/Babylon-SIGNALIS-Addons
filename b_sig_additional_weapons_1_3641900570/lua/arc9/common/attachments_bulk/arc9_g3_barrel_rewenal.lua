local ATT={}
ATT = {}
ATT.PrintName = "G3KA4 12\" Carbine Barrel"
ATT.CompactName = "12\" Carbine Barrel"

ATT.Icon = Material("entities/ATT/ur_g3/barrel_k.png","smooth mips")
ATT.Description = "Shortened barrel for the carbine variant of the rifle. Improves both fire rate and handling."
ATT.Category = "ur_g3_barrel"
ATT.AutoStats = true

ATT.SortOrder = 12

ATT.AimDownSightsTimeMult = 0.65
ATT.BarrelLengthAdd  = -4
--ATT.Mult_SightedSpeedMult = 1.05
ATT.SpreadMultHipFire = 0.9
ATT.SwayMult  = 0.7

ATT.RecoilMult = 1.15
ATT.SpreadMultSights = 1.5
ATT.RangeMult = 0.7
ATT.RPMMult = 1.1

ATT.ActivateElements  = {"g3_not8","ur_g3_barrel_12"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_barrelw")
//////////////////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "PSG-1 26\" Sniper Barrel"
ATT.CompactName = "26\" Sniper Barrel"
ATT.Icon = Material("entities/ATT/ur_g3/barrel_psg.png","smooth mips")
ATT.Description = "Long barrel and handguard assembly for the sniper variant of the rifle. Reduces fire rate, but enhances ranged performance greatly.\nDesigned purely for long range usage, this barrel lacks a front sight post."
ATT.Category = "ur_g3_barrel"
ATT.Desc_Cons = {
    "uc.nofs",
}
ATT.AutoStats = true

ATT.SortOrder = 26

ATT.AimDownSightsTimeMult = 1.2
ATT.BarrelLengthAdd  = 6
ATT.Mult_SightedSpeedMult = 0.85

ATT.RecoilMult = 0.75
ATT.SpreadMultSights = 0.5
ATT.RangeMinMult = 2
ATT.RangeMult = 1.25
ATT.RPMMult = 360 / 400

ATT.ActivateElements  = {"g3_nohg","g3_not8","ur_g3_barrel_26"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_barrele")

///////////////////////////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "HK33A2 15\" Assault Barrel"
ATT.CompactName = "15\" Assault Barrel"

ATT.Icon = Material("entities/ATT/ur_g3/barrel_33.png","smooth mips")
ATT.Description = "Standard barrel for the intermediate carbine variant of the rifle. Improves weapon handling while marginally reducing range."
ATT.Category = "ur_g3_barrel"
ATT.AutoStats = true

ATT.SortOrder = 15

ATT.AimDownSightsTimeMult = 0.8
ATT.BarrelLengthAdd  = -2
ATT.SwayMult  = 0.85

ATT.RecoilMult = 1.08
ATT.SpreadMultSights = 1.1
ATT.RangeMult = 0.85

ATT.ActivateElements  = {"g3_not8","ur_g3_barrel_15"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_barrelr")