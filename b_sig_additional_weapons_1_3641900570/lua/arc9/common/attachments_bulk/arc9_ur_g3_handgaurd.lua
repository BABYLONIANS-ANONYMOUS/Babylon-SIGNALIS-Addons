local ATT={}
ATT = {}
ATT.PrintName = "HK51 Surefire Handguard"

ATT.Description = "Surefire handguard, custom-fitted for the HK51."
ATT.Desc_Cons = {
    "uc.noubs"
}
ATT.AutoStats = true

ATT.Category = "ur_g3_handguard"

ATT.SortOrder = 3

--ATT.HideIfBlocked = true

--ATT.Model = "models/weapons/arccw/ATTs/ud_flashlight_1.mdl"
--ATT.ModelOffset = Vector(0,0,.1)
--ATT.OffsetAng = Angle(0,0,180)
--ATT.ModelScale = Vector(.01,.01,.01) -- THIS IS TEMPORARY UNTIL THE MODEL GETS THE --BONE WE NEED, DO NOT RELEASE WITH A TINY FLASHLIGHT INSIDE THE MODEL

-- ATT.Flashlight = false
-- ATT.FlashlightFOV = 50
-- ATT.FlashlightFarZ = 1024 -- how far it goes
-- ATT.FlashlightNearZ = 1 -- how far away it starts
-- ATT.FlashlightATTenuationType = ArcCW.FLASH_ATT_LINEAR -- LINEAR, CONSTANT, QUADRATIC are available
-- ATT.FlashlightColor = Color(255, 242, 229)
-- ATT.FlashlightTexture = "effects/flashlight001"
-- ATT.FlashlightBrightness = 3
-- ATT.FlashlightBone = "light"

-- ATT.ToggleStats = {
--     {
--         PrintName = "On",
--         Flashlight = true
--     },
--     {
--         PrintName = "Off",
--         Flashlight = false,
--     }
-- }

--ATT.GivesElements = {"g3_noub"}
ATT.RequireElements = {"g3_hk51hg"}

--ATT.Ignore = true


ATT.ActivateElements  = {"ur_g3_hg_51_flash"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_51flash")
/////////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "HK51 MLOK Handguard"
ATT.Description = "Aftermarket hanguard designed for the HK51 Carbine. Light but unwieldy."
ATT.Desc_Cons = {
    "uc.noubs"
}
ATT.AutoStats = true

ATT.Category = "ur_g3_handguard"

ATT.SortOrder = 2

--ATT.ModelOffset = Vector(-21, -2.2, 4.3)
--ATT.Model = "models/weapons/arccw/ur_g3_lhik_slim.mdl"
ATT.LHIK = true

--ATT.HideIfBlocked = true

ATT.SwayMult = .85
ATT.AimDownSightsTimeMult  = 1.05
ATT.RecoilMult= .9
ATT.Attachments = {
    
    {
        PrintName = "M-LOK R",
        Category = {"eft_mount_mlok", "eft_mount_mlokcanti", "eft_mount_mlokoffset"},
        Pos = Vector(0.85, 0.1, -8),
        Ang = Angle(90, 0, 90),
        Icon_Offset = Vector(0, 0, 0),
    },
    {
        PrintName = "M-LOK L",
        Category = {"eft_mount_mlok", "eft_mount_mlokcanti", "eft_mount_mlokoffset"},
        Pos = Vector(-0.85, 0.1, -8),
        Ang = Angle(90, 0, -90),
        Icon_Offset = Vector(0, 0, 0),
    },
    {
        PrintName = "M-LOK B",
        Category = {"eft_mount_mlok41", "eft_foregrip_mlok"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 0, 180),
        Icon_Offset = Vector(0, 0, 0),
    },
}

--ATT.GivesElements = {"g3_noub"}
ATT.RequireElements = {"g3_hk51hg"}

--ATT.Ignore = true

ATT.ActivateElements  = {"ur_g3_hg_51_mlok"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_51mlok")
//////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "RIS Handguard"
ATT.Icon = Material("entities/ATT/ur_g3/hg_pica.png","smooth mips")
ATT.Description = "A handguard with three picatinny rails extending down the barrel, enabling higher modularity."
ATT.AutoStats = true
ATT.Desc_Neutrals = {
    "uc.cosmetic"
}

ATT.Category = "ur_g3_handguard"

ATT.SortOrder = 5
ATT.Attachments = {   
    {
        PrintName = "Top Tactical",
        Category = {"eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(0, -1, -12.5),
        Ang = Angle(90, 0, -90),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "R Tactical",
        Category = {"eft_tactical", "eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(0.85, 0.1, -12),
        Ang = Angle(90, 0, 0),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "L Tactical",
        Category = {"eft_tactical", "eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(-0.85, 0.1, -12),
        Ang = Angle(90, 0, 180),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "Grips",
        Category = {"grip","cod2019_grip"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 90, 0),
        Icon_Offset = Vector(0, 0, 0.5),
    },
}
ATT.ExcludeElements = {"ur_g3_barrel_12","ur_g3_barrel_15","ur_g3_barrel_8","ur_g3_barrel_26"}
ATT.ActivateElements  = {"ur_g3_hg_pica"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgris")
//////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "RIS Handguard for G3K"
ATT.Icon = Material("entities/ATT/ur_g3/hg_pica.png","smooth mips")
ATT.Description = "A handguard with three picatinny rails extending down the barrel, enabling higher modularity."
ATT.AutoStats = true
ATT.Desc_Neutrals = {
    "uc.cosmetic"
}

ATT.Category = "ur_g3_handguard"
ATT.RequireElements = {"ur_g3_barrel_12","ur_g3_barrel_15",}
ATT.SortOrder = 6
ATT.Attachments = {   
    {
        PrintName = "Top Tactical",
        Category = {"eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(0, -1, -12.5),
        Ang = Angle(90, 0, -90),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "R Tactical",
        Category = {"eft_tactical", "eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(0.85, 0.1, -12),
        Ang = Angle(90, 0, 0),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "L Tactical",
        Category = {"eft_tactical", "eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(-0.85, 0.1, -12),
        Ang = Angle(90, 0, 180),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "Grips",
        Category = {"grip","cod2019_grip"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 90, 0),
        Icon_Offset = Vector(0, 0, 0.5),
    },
}

ATT.ActivateElements  = {"ur_g3_hg_k_pica"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgkris")
//////////////////////////////////////////////////////
ATT = {}
ATT.PrintName = "RIS Handguard for HK51"
ATT.Icon = Material("entities/ATT/ur_g3/hg_pica.png","smooth mips")
ATT.Description = "A handguard with three picatinny rails extending down the barrel, enabling higher modularity."
ATT.AutoStats = true
ATT.Desc_Neutrals = {
    "uc.cosmetic"
}

ATT.Category = "ur_g3_handguard"
ATT.Attachments = {   
    {
        PrintName = "Top Tactical",
        Category = {"eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(0, -1, -8.5),
        Ang = Angle(90, 0, -90),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "R Tactical",
        Category = {"eft_tactical", "eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(0.85, 0.1, -8),
        Ang = Angle(90, 0, 0),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "L Tactical",
        Category = {"eft_tactical", "eft_tactical_top", "eft_tactical_top_big"},
        Pos = Vector(-0.85, 0.1, -8),
        Ang = Angle(90, 0, 180),
        Icon_Offset = Vector(0, 0, 0.5),
    },
    {
        PrintName = "Grips",
        Category = {"grip","cod2019_grip"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 90, 0),
        Icon_Offset = Vector(0, 0, 0.5),
    },
}
ATT.SortOrder = 5
ATT.RequireElements = {"g3_hk51hg"}

ATT.ActivateElements  = {"ur_g3_hg_51_pica"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hg51ris")
///////////////////////////
ATT = {}
ATT.PrintName = "Slim Handguard"
ATT.Icon = Material("entities/ATT/ur_g3/hg_slim.png","smooth mips")
ATT.Description = "Alternative factory handguard influenced by older models. Lighter than the bulkier standard, but more difficult to brace." -- use mp5 slim hg stats --why didn't you copy them yourself
ATT.AutoStats = true

ATT.Category = "ur_g3_handguard"

ATT.SortOrder = 5

--ATT.ModelOffset = Vector(-21, -2.2, 4.3)
--ATT.Model = "models/weapons/arccw/ur_g3_lhik_slim.mdl"
--ATT.LHIK = true
ATT.Attachments = {   
    
    {
        PrintName = "Rail",
        Category = {"ur_g3_handguardrailsilm"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 90, 0),
        Icon_Offset = Vector(0, 0, 0),
        --InstalledElements = "ur_g3_hg_mountsilm",
    },
}
ATT.SwayMult = .85
ATT.AimDownSightsTimeMult  = .85
ATT.RecoilMult= 1.1
ATT.ExcludeElements = {"ur_g3_barrel_12","ur_g3_barrel_15","ur_g3_barrel_8","ur_g3_barrel_26"}
ATT.ActivateElements  = {"ur_g3_hg_slim"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgsilmorigin")
///////////////////////////
ATT = {}
ATT.PrintName = "Slim Handguard for G3K"
ATT.Icon = Material("entities/ATT/ur_g3/hg_slim.png","smooth mips")
ATT.Description = "Alternative factory handguard influenced by older models. Lighter than the bulkier standard, but more difficult to brace." -- use mp5 slim hg stats --why didn't you copy them yourself
ATT.AutoStats = true
ATT.Category = "ur_g3_handguard"
ATT.SortOrder = -5
ATT.RequireElements = {"ur_g3_barrel_15","ur_g3_barrel_12"}
ATT.LHIK = true
ATT.Attachments = {   
    
    {
        PrintName = "Rail",
        Category = {"ur_g3_handguardrailsilm"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 90, 0),
        Icon_Offset = Vector(0, 0, 0),
        --InstalledElements = "ur_g3_hg_mountsilm",
    },
}
ATT.SwayMult = .85
ATT.AimDownSightsTimeMult  = .85
ATT.RecoilMult= 1.1

ATT.ActivateElements  = {"ur_g3_hg_k_silm"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgksilmg3k")
///////////////////////////
ATT = {}
ATT.PrintName = "Slim Handguard for HK51"
ATT.Icon = Material("entities/ATT/ur_g3/hg_slim.png","smooth mips")
ATT.Description = "Alternative factory handguard influenced by older models. Lighter than the bulkier standard, but more difficult to brace." -- use mp5 slim hg stats --why didn't you copy them yourself
ATT.AutoStats = true

ATT.Category = "ur_g3_handguard"

ATT.SortOrder = 5
ATT.Attachments = {   
    
    {
        PrintName = "Rail",
        Category = {"ur_g3_handguardrailsilm"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 90, 0),
        Icon_Offset = Vector(0, 0, 0),
        --InstalledElements = "ur_g3_hg_mountsilm",
    },
}
--ATT.ModelOffset = Vector(-21, -2.2, 4.3)
--ATT.Model = "models/weapons/arccw/ur_g3_lhik_slim.mdl"
ATT.LHIK = true
ATT.RequireElements = {"g3_hk51hg"}
ATT.SwayMult = .85
ATT.AimDownSightsTimeMult  = .85
ATT.RecoilMult= 1.1

ATT.ActivateElements  = {"ur_g3_hg_51_slim"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hg51silm")


///////////////////////////
ATT = {}
ATT.PrintName = "G3K Handguard"
--ATT.Icon = Material("entities/ATT/ur_g3/hg_slim.png","smooth mips")
ATT.Description = "Original handguard for kurz barrels."
ATT.AutoStats = true
ATT.Category = "ur_g3_handguard"
ATT.SortOrder = 5
ATT.Attachments = {   
    {
        PrintName = "Rail",
        Category = {"ur_g3_handguardrail"},
        Pos = Vector(0, 1, -8.5),
        Ang = Angle(90, 90, 0),
        Icon_Offset = Vector(0, 0, 0),
        --InstalledElements = "ur_g3_hg_mountsilm",
    },
}
ATT.RequireElements = {"ur_g3_barrel_15","ur_g3_barrel_12"}
ATT.ActivateElements  = {"ur_g3_hg_k_def"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgk_def")


///////////////////////////
ATT = {}
ATT.PrintName = "HK51 Handguard"
--ATT.Icon = Material("entities/ATT/ur_g3/hg_slim.png","smooth mips")
ATT.Description = "Original handguard for Compact barrels."
ATT.AutoStats = true
ATT.Category = "ur_g3_handguard"
ATT.SortOrder = 5
ATT.RequireElements = {"g3_hk51hg"}
ATT.ActivateElements  = {"ur_g3_hg_51"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_hg51_def")


 ///////////////////////////
 ATT = {}
 ATT.PrintName = "G3 Handguard"
 --ATT.Icon = Material("entities/ATT/ur_g3/hg_slim.png","smooth mips")
 ATT.Description = "Original handguard."
 ATT.AutoStats = true
 ATT.Category = "ur_g3_handguard"
 ATT.SortOrder = 5
 ATT.ExcludeElements = {"ur_g3_barrel_15","ur_g3_barrel_12","ur_g3_barrel_8","ur_g3_barrel_26"}
 ATT.ActivateElements  = {"ur_g3_hg_def"}
 ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgori_def")


 ///////////////////////////
 ATT = {}
 ATT.PrintName = "hg rail def"
 ATT.Description = "Not only Comestic."
 ATT.AutoStats = true
 ATT.Category = "ur_g3_handguardrail"
 ATT.SortOrder = 5
 ATT.Attachments = {   
    
    {
        PrintName = "Grips",
        Category = {"grip","cod2019_grip"},
        Pos = Vector(0, 0, -0.5),
        Ang = Angle(0, 0, 0),
        Icon_Offset = Vector(0, 0, 1),
        --InstalledElements  = "ur_g3_hg_mountsilm",
    },
    
}
 ATT.ActivateElements  = {"ur_g3_hg_mountdef"}
 ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgrail_def")


 ///////////////////////////
 ATT = {}
 ATT.PrintName = "hg rail silm"
 ATT.Description = "Not only Comestic."
 ATT.AutoStats = true
 ATT.Category = "ur_g3_handguardrailsilm"
 ATT.SortOrder = 5
 ATT.Attachments = {   
    
    {
        PrintName = "Grips",
        Category = {"grip","cod2019_grip"},
        Pos = Vector(0, 0, 0),
        Ang = Angle(0, 0, 0),
        Icon_Offset = Vector(0, 0, 1),
        --InstalledElements  = "ur_g3_hg_mountsilm",
    },
    
}
 ATT.ActivateElements  = {"ur_g3_hg_mountsilm"}
 ARC9.LoadAttachment(ATT, "arc9_uc_g3_hgrail_silm")