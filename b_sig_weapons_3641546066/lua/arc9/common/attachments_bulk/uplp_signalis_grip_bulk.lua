local ATT = {}

local iconfolder = "entities/uplp_attachements/"

---------- uplp_signalis_grip_pistol


ATT = {}

ATT.PrintName = "Pistol Front Grip"
ATT.CompactName = "Pistol"
ATT.Description = ATT.PrintName

ATT.Icon = Material("entities/uplp_attachements/signalis_pistgrip.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/tac_grip_pistol.mdl"
ATT.ModelAngleOffset = Angle(90, 90, -90)
ATT.LHIK = true
ATT.LHIK_Priority = 8

ATT.ActivateElements = {"uplp_grip_used"}

ATT.Category = "uplp_signalis_grip_vert"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.RecoilRandomSideMult = 0.8
ATT.RecoilAutoControlMult = 1.1

-- Negatives
ATT.AimDownSightsTimeMult = 1.03
ATT.SprintToFireTimeMult = 1.05

ARC9.LoadAttachment(ATT, "uplp_signalis_grip_pistol")

---------- uplp_signalis_grip_assault


ATT = {}

ATT.PrintName = "Assault Vertical Grip"
ATT.CompactName = "Assault"
ATT.Description = ATT.PrintName

ATT.Icon = Material("entities/uplp_attachements/signalis_assgrip.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/tac_grip_assault.mdl"
ATT.ModelAngleOffset = Angle(90, 90, -90)
ATT.LHIK = true
ATT.LHIK_Priority = 8

ATT.ActivateElements = {"uplp_grip_used"}
ATT.ExcludeElements = {"uplp_grip_no_pdw"}

ATT.Category = "uplp_signalis_grip_vert"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.RecoilMult = 0.75

-- Negatives
ATT.AimDownSightsTimeMult = 1.05
ATT.SprintToFireTimeMult = 1.03
ATT.RecoilAutoControlMult = 0.85

ARC9.LoadAttachment(ATT, "uplp_signalis_grip_assault")