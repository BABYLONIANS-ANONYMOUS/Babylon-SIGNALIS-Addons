local ATT={}
ATT = {}
ATT.PrintName = "G3 Bipod"
ATT.CompactName = "Integrated Bipod"

ATT.ExcludeElements = {"ur_g3_barrel_12","ur_g3_barrel_15","ur_g3_barrel_8"}
--ATT.Icon = false
ATT.Description = "Bipod"
ATT.Category = "ur_g3_bayobipod"
ATT.Bipod = true
ATT.SortOrder = 998
ATT.ActivateElements  = {"ur_g3_bipod"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3_bipod")


/////////////////////////////////

ATT = {}
ATT.PrintName = "G3K Bipod"
ATT.CompactName = "Integrated Bipod"

ATT.RequireElements = {"ur_g3_barrel_12","ur_g3_barrel_15",}
--ATT.Icon = false
ATT.Description = "Bipod"
ATT.Category = "ur_g3_bayobipod"
ATT.Bipod = true
ATT.SortOrder = 997
ATT.ActivateElements  = {"ur_g3_bipod_k"}
ARC9.LoadAttachment(ATT, "arc9_uc_g3k_bipod")
/////////////////////////

ATT = {}
ATT.PrintName = "G3 Bayonet"
ATT.CompactName = "Muzzle Bayonet"
ATT.ExcludeElements = {"ur_g3_barrel_12","ur_g3_barrel_8"}
ATT.ActivateElements  = {"ur_g3_bay"}
--ATT.Icon = false
ATT.Description = "Bayonet"
ATT.Category = "ur_g3_bayobipod"
ATT.SortOrder = 999
ARC9.LoadAttachment(ATT, "arc9_uc_g3_bayot")

////////////////////

ATT = {}
ATT.PrintName = "G3K Bayonet"
ATT.CompactName = "Muzzle Bayonet"
ATT.ActivateElements  = {"ur_g3_bay_k"}
ATT.RequireElements = {"ur_g3_barrel_12","ur_g3_barrel_15",}
--ATT.Icon = false
ATT.Description = "Bayonet"
ATT.Category = "ur_g3_bayobipod"
ATT.SortOrder = 999
ARC9.LoadAttachment(ATT, "arc9_uc_g3kkk_bayot")