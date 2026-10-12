local ATT={}
ATT = {}

ATT.MenuCategory = "ARC9 - ADIY Attachments"
ATT.PrintName = [[ALL Optics]]
ATT.CompactName = [[ALL Optics]]
ATT.Description = [[Lets you use optic attachments from Big packs.]]

ATT.SortOrder = 1000
ATT.AutoStats = true
ATT.Category = "csgo_optic"

ATT.Attachments = {
    {
        PrintName = "Optics",
        Pos = Vector(0, 0, 0),
        Ang = Angle(0, 0, 0),
        Icon_Offset = Vector(1, 0, 0),
        Category = {"csgo_optic","eft_optic_large", "eft_optic_medium", "eft_optic_small","uplp_optic_mid","uplp_optic_big","optic_picatinny_medium", "optic_picatinny", "optic_picatinny_pistol"},
		Scale = 1
    }
}

ARC9.LoadAttachment(ATT, "gsroptic_attach_support_optic")
///////////////////////////////
ATT = {}

ATT.PrintName = "EFT Grips"
ATT.CompactName = "EFTG"
ATT.Description = "Enables the ability to equip grips from the EFT packs.\n\nNote: Do remember that there are glitches/bugs/clipping."

ATT.SortOrder = 10000
ATT.Category = "grip"
ATT.MenuCategory = "ARC9 - ADIY Attachments"
ATT.Attachments = {
    {
        PrintName = "Grip",
        Category = {"eft_foregrip_small", "eft_foregrip_large","eft_grip_keymod","eft_foregrip_mlok"},
        Pos = Vector(0, 0, 0),
        Ang = Angle(0, 0, 180),
        Icon_Offset = Vector(1.5, 0, -1.75),
		--RejectAttachments = {["eft_foregrip_sturm"] = true}
    },
}

ARC9.LoadAttachment(ATT, "gsrsupporrt_eft_grips")