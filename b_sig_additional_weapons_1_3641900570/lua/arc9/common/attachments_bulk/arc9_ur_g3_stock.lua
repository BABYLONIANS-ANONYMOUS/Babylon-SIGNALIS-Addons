local ATT={}
ATT = {}
ATT.PrintName = "G3 Padded Stock" 
ATT.CompactName = "Padded Stock"



ATT.Icon = Material("entities/ATT/ur_g3/stock_sg.png","smooth mips")
ATT.Description = [[Padded stock found on the marksman rifle variant of the rifle. The cheek padding reduces sway but weighs the stock down.]]
ATT.AutoStats = true
ATT.Category = {"ur_g3_stock"}

ATT.SortOrder = 11


ATT.SwayMult = .75

ATT.ActivateElements = {"ur_g3_stock_sg"}
ATT.AimDownSightsTimeMult  = 1.075
ARC9.LoadAttachment(ATT, "ur_arc9_g3_stpadddd")

/////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "RU556 Fixed-Adjustable Stock"
ATT.CompactName = "Fixed-Adjustable Stock"
ATT.Icon = Material("entities/ATT/ur_g3/stock_ar.png","smooth mips")


ATT.Description = [[AR-style buffer tube adapter fit with an adjustable aftermarket stock. Improves weapon control on the move, but lacks weight.]] -- i suggest you use settings from m16's fixed-adjustable stock
ATT.AutoStats = true
ATT.Category = {"ur_g3_stock"}

ATT.SortOrder = 9

ATT.SpeedMult = 1.05
ATT.SpreadMultMove= .6
ATT.AimDownSightsTimeMult  = .9
ATT.ActivateElements = {"ur_g3_stock_rucar"}
ATT.SwayMult = 1.5
ATT.RecoilSideMult = 1.5
ARC9.LoadAttachment(ATT, "ur_arc9_g3_stadj")

////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "PSG-1 Sniper Stock" 
ATT.CompactName = "Sniper Stock"


ATT.Icon = Material("entities/ATT/ur_g3/stock_psg.png","smooth mips")
ATT.Description = [[Heavy-duty marksman stock made for the sniper variant of the rifle. Cumbersome, but very comfortable to shoot with.]]
ATT.AutoStats = true
ATT.Category = {"ur_g3_stock"}

ATT.SortOrder = 11

ATT.RecoilMult = 0.85
ATT.SwayMult = .6
ATT.ActivateElements = {"ur_g3_stock_psg"}
ATT.AimDownSightsTimeMult  = 1.1
ATT.SpeedMult = 0.8
ARC9.LoadAttachment(ATT, "ur_arc9_g3_stpsg")

/////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "G3 Collapsible Stock" 
ATT.CompactName = "Collapsible Stock"



ATT.Icon = Material("entities/ATT/ur_g3/stock_colap.png","smooth mips")
ATT.Description = "Lightweight collapsable stock that significantly shortens the rifle when collapsed. Though sturdy for a collapsing stock, acquiring a proper cheek weld is practically impossible, and its felt recoil reduction is poor.\n\nToggling the stock modifies performance accordingly."
ATT.AutoStats = true
ATT.Category = {"ur_g3_stock"}

ATT.SortOrder = 10

ATT.AimDownSightsTimeMult  = 0.75

ATT.ToggleLockDefault = true
ATT.ToggleSound = "arccw_uc/common/stockslide.ogg"
ATT.ToggleStats = {
    {
        PrintName = "Extended",
        ActivateElements = {"stock_g3_collapsible"},
        AutoStats = true,
        RecoilMult = 1.2,
    },
    {
        PrintName = "Collapsed",
        ActivateElements = {"stock_g3_collapsed"},
        AutoStats = true,
        SpreadMultHipFire = .8,
        DrawTimeMult = 0.85,
        AimDownSightsTimeMult  = 0.1,
        --Mult_HolsterTime = 0.85,
        --Mult_ShootSpeedMult = 1.15,
        BarrelLengthAdd = -5,
        RecoilMult = 3,
        RecoilSideMult = 1.25,
        SwayMult = 3,
    }
}
ARC9.LoadAttachment(ATT, "ur_arc9_g3_st")