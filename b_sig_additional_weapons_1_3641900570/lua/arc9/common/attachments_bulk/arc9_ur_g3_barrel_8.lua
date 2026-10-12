ATT = {}
ATT.PrintName = "HK51 8\" Compact Barrel"
ATT.CompactName = "8\" Compact Barrel"



ATT.Icon = Material("entities/ATT/ur_g3/barrel_51.png","smooth mips")
ATT.Description = "Ridiculously short aftermarket barrel. Colloquially known as a \"flashbang dispenser,\" the tiny barrel drastically increases fire rate - for better and for worse.\n\nThe reduced dimensions are compatible with some MP5 furniture."
ATT.Category = "ur_g3_barrel"
ATT.MenuCategory = "ARC9 - UC Attachments"
ATT.AutoStats = true

ATT.SortOrder = 8

ATT.AimDownSightsTimeMult = 0.5
ATT.BarrelLengthAdd = -6

ATT.SpreadMultSights = 2
ATT.SwayMult = 0.5

ATT.RecoilMult = 1.35

ATT.RangeMult = 0.5
ATT.RPMMult = 1.2

ATT.ActivateElements = {"g3_hk51hg","ur_g3_barrel_8"}


ARC9.LoadAttachment(ATT, "arc9_uc_g3_barrelq")