L = {}

local lineb = "\n"

local changeammo = {
pistol = lineb .. "Changes ammo type to <color=255,255,100>Pistol Ammo</color>.",
["357"] = lineb .. "Changes ammo type to <color=255,255,100>Magnum Ammo</color>.",
smg1 = lineb .. "Changes ammo type to <color=255,255,100>Carbine Ammo</color>.",
ar2 = lineb .. "Changes ammo type to <color=255,255,100>Rifle Ammo</color>.",
buckshot = lineb .. "Changes ammo type to <color=255,255,100>Shotgun Ammo</color>.",
sniperpenetratedround = lineb .. "Changes ammo type to <color=255,255,100>Sniper Ammo</color>.",
smg1_grenade = lineb .. "Changes ammo type to <color=255,255,100>Rifle Grenades</color>.",
xbowbolt = lineb .. "Changes ammo type to <color=255,255,100>Crossbow Bolts</color>.",
}

local desc_pistoloptic = "\nHas <color=100,255,100>minor handling penalties</color>."
local desc_smalloptic = "\nHas <color=100,255,100>no handling penalties</color>, but <color=255,200,100>reduces move speed while aiming</color>."
local desc_cqcoptic = "\nHas <color=100,255,100>minor handling penalities</color>."
local desc_magoptic = "\nHas <color=255,200,100>small handling penalities</color>. <color=100,255,100>Adjustable magnifier</color> provides zoom at the cost of <color=255,255,100>slight aim sway</color>."
local desc_midoptic = "\nHas <color=255,200,100>medium sway and handling penalties</color>."
local desc_midbigoptic = "\nHas <color=255,150,100>somewhat high sway and handling penalties</color>."

local desc_bigoptic = "\nHas <color=255,100,100>high sway and handling penalities</color>."
local desc_biggeroptic = "\nHas <color=255,100,100>very high sway and handling penalities</color>."

L["uplp_category_weapon_signalis_noncanon"] = "Non-Canon"

L["uplp_class_weapon_flaregun"] = "Flare Gun"
L["uplp_class_weapon_revolver"] = "Revolver"
L["uplp_class_weapon_huntingrifle"] = "Hunting Rifle"

L["uplp_country_eusan"] = "Eusan Nation"
L["uplp_weapon_signalis_manufacturer"] = "AEON"

/////////// Caliber

L["uplp_caliber_signalis_185mm"] = "12 gauge 18.5mm"
L["uplp_caliber_signalis_16mm"] = "16x80mm"
L["uplp_caliber_signalis_12mm"] = "12x40mm"
L["uplp_caliber_signalis_10mm"] = "10x20mm"
L["uplp_caliber_signalis_8mm"] = "8x22mm"
L["uplp_caliber_signalis_flare"] = "26.5x80mm Flare"
L["uplp_caliber_signalis_flare_he"] = "26.5x100mm HE"

L["uplp_caliber_signalis_7mm"] = "7x43mm"
L["uplp_caliber_signalis_8mmrifle"] = "8x40mm"
L["uplp_caliber_signalis_12mmshotgun"] = ".488 Bore"
L["uplp_caliber_signalis_23mm"] = "23x75mm"
L["uplp_caliber_signalis_10x24mmcaseless"] = "10x24mm Caseless"

/////////// Stats

L["uplp_signalis_stat_sweetspot"] = "Point-Blank Damage"
L["uplp_stat_tracerless"] = "Hides Tracers"
L["uplp_stat_manual"] = "When Manual-Action: "
L["uplp_stat_style"] = "Style"

/////////// Mechanism

L["uplp_mechanism_manualaction"] = "Manual-Action"
L["uplp_mechanism_lockedbreech"] = "Locked breech"
L["uplp_mechanism_breakaction"] = "Break-action"
L["uplp_mechanism_glockwtf"] = "Short recoil, locked breech"

////// Sights
L["uplp_signalis_1_25xscope.printname"] = "1.25x Short Scope"
L["uplp_signalis_1_25xscope.compactname"] = "Short Scope"
L["uplp_signalis_1_25xscope.description"] = "A short range scope made for the Einhorn revolver" .. desc_cqcoptic

L["uplp_signalis_2_5xscope.printname"] = "2.5x Pistol Sniper Scope"
L["uplp_signalis_2_5xscope.compactname"] = "Pistol Scope"
L["uplp_signalis_2_5xscope.description"] = "A sniper scope made for the Einhorn revolver" .. desc_midoptic

L["uplp_signalis_comp.printname"] = "Spec-Ops Red Dot"
L["uplp_signalis_comp.compactname"] = "Spec-Ops"
L["uplp_signalis_comp.description"] = "Reflex sight with a cylindrical design." .. desc_cqcoptic

L["uplp_signalis_comp_bl.printname"] = "Spec-Ops Red Dot (Black)"
L["uplp_signalis_comp_bl.compactname"] = "Spec-Ops (BL)"
L["uplp_signalis_comp_bl.description"] = "Reflex sight with a cylindrical design." .. desc_cqcoptic

////// Tactical
L["uplp_signalis_flashlight.printname"] = "Tactical Flashlight"
L["uplp_signalis_flashlight.compactname"] = "Flashlight"
L["uplp_signalis_flashlight.description"] = "A powerful LED flashlight."

L["uplp_signalis_flashlight_pistol.printname"] = "Pistol Flashlight"
L["uplp_signalis_flashlight_pistol.compactname"] = "Pistol Light"
L["uplp_signalis_flashlight_pistol.description"] = "A small but powerful LED flashlight."

L["uplp_signalis_laser.printname"] = "Laser Sight"
L["uplp_signalis_laser.compactname"] = "Laser"
L["uplp_signalis_laser.description"] = "A tactical Laser Aiming-module."

L["uplp_signalis_laser_pistol.printname"] = "Pistol Laser Sight"
L["uplp_signalis_laser_pistol.compactname"] = "Pistol Laser"
L["uplp_signalis_laser_pistol.description"] = "A compact tactical Laser Aiming-module."

////// Muzzle
L["uplp_signalis_8mm_supp.printname"] = "Type-84 Suppressor"
L["uplp_signalis_8mm_supp.compactname"] = "T-89 Supp."
L["uplp_signalis_8mm_supp.description"] = "Large suppressor made for the Type-84 Submachine gun."

L["uplp_signalis_10mm_supp.printname"] = "Type-75 Suppressor"
L["uplp_signalis_10mm_supp.compactname"] = "T-75 Supp."
L["uplp_signalis_10mm_supp.description"] = "Wide suppressor made for the Type-75-SD „Leiser Welpe“."

L["uplp_signalis_thread_prot.printname"] = "Thread Protector"
L["uplp_signalis_thread_prot.compactname"] = "Thread Prot."
L["uplp_signalis_thread_prot.description"] = "A small ring used to protect the barrel threads while not in use.\nPurely <color=150,150,255>cosmetic</color>."

////// Grips
L["uplp_signalis_grip_pistol.printname"] = "Pistol Front Grip"
L["uplp_signalis_grip_pistol.compactname"] = "Pistol"
L["uplp_signalis_grip_pistol.description"] = "Some rifle's pistol grip bolted on to make an improvised front grip."

L["uplp_signalis_grip_assault.printname"] = "Assault Grip"
L["uplp_signalis_grip_assault.compactname"] = "Assault"
L["uplp_signalis_grip_assault.description"] = "Vertical assault grip made for a machine gun."

//////////////////// CZ75
L["uplp_weapon_signalis_cz75"] = "Type-75 'Protektor'"
L["uplp_weapon_signalis_cz75_sd"] = "Type-75-SD 'Leiser Welpe'"
L["uplp_weapon_signalis_cz75_auto"] = "Type-75-Auto"
L["uplp_weapon_signalis_cz75_desc"] = "A semi-automatic pistol.\nFires 10mm ammunition from a 10-round magazine.\nEasy to use, high rate of fire."

L["uplp_weapon_signalis_cz75_real"] = "CZ-75 First Model"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_cz75_manufacturer_real"] = "ČZUB (Česká zbrojovka a.s.)"

/////////// Attachments
////// Mags
L["uplp_signalis_cz75_mag_ext.printname"] = "15-Round Extended Magazine"
L["uplp_signalis_cz75_mag_ext.compactname"] = "15R Ext."
L["uplp_signalis_cz75_mag_ext.description"] = "15-round extended magazine for the Type-75."

////// Trigger
L["uplp_signalis_cz75_trigger_auto.printname"] = "Automatic Action"
L["uplp_signalis_cz75_trigger_auto.compactname"] = "Automatic"
L["uplp_signalis_cz75_trigger_auto.description"] = "Converts the Type-75 to fire in <color=100,255,100>full auto</color>, sacrificing recoil control."

L["uplp_signalis_cz75_trigger_manual.printname"] = "Silencer Kit"
L["uplp_signalis_cz75_trigger_manual.compactname"] = "Silenced"
L["uplp_signalis_cz75_trigger_manual.description"] = "Converts the Type-75 to fire in <color=100,255,100>manual auto</color> and loads subsonic ammunition, sacrificing rate of fire and ballistic performance for better sound suppression.\n<color=255,100,100>Requires a suppressor.</color>"

////// Slides
L["uplp_signalis_cz75_sl_compact.printname"] = "Compact Slide"
L["uplp_signalis_cz75_sl_compact.compactname"] = "Compact"
L["uplp_signalis_cz75_sl_compact.description"] = "Shortened slide for slightly nimbler handling."

////// Optics
L["uplp_signalis_cz75_raised_ironsights.printname"] = "Raised Ironsights"
L["uplp_signalis_cz75_raised_ironsights.compactname"] = "Raised"
L["uplp_signalis_cz75_raised_ironsights.description"] = "Raised ironsights for use with muzzle attachments."

////// Grips
L["uplp_signalis_cz75_lasergrip.printname"] = "Type-75 Laser Grips"
L["uplp_signalis_cz75_lasergrip.compactname"] = "Laser"
L["uplp_signalis_cz75_lasergrip.description"] = "Standard issue grips with an integrated laser."

L["uplp_signalis_cz75_comfortgrip.printname"] = "Type-75 Comfort Grips"
L["uplp_signalis_cz75_comfortgrip.compactname"] = "Comfort"
L["uplp_signalis_cz75_comfortgrip.description"] = "Rubberized grips with finger grooves perfectly sized to fit STAR/STCR hands.\nGiven out in small batches to exemplary units."

L["uplp_signalis_cz75_mountgrip.printname"] = "Type-75 Railed Grips"
L["uplp_signalis_cz75_mountgrip.compactname"] = "Railed"
L["uplp_signalis_cz75_mountgrip.description"] = "An unserious looking grip panel with a rail adapter."

////// Foregrip
L["uplp_signalis_cz75_foremag.printname"] = "Magazine Front Grip"
L["uplp_signalis_cz75_foremag.compactname"] = "Front Grip"
L["uplp_signalis_cz75_foremag.description"] = "A spare magazine attached on a bottom rail to make an improvised front grip"

////// Barrels
L["uplp_signalis_cz75_shortbarrel.printname"] = "97mm Compact Barrel"
L["uplp_signalis_cz75_shortbarrel.compactname"] = "Compact Barrel"
L["uplp_signalis_cz75_shortbarrel.description"] = "Shortened barrel and slide for slightly nimbler handling."

L["uplp_signalis_cz75_threadbarrel.printname"] = "130mm Threaded Barrel"
L["uplp_signalis_cz75_threadbarrel.compactname"] = "Thread. Barrel"
L["uplp_signalis_cz75_threadbarrel.description"] = "Threaded barrel that allows the installation of muzzle devices."

L["uplp_signalis_cz75_autobarrel.printname"] = "146mm Ported Barrel"
L["uplp_signalis_cz75_autobarrel.compactname"] = "Ported Barrel"
L["uplp_signalis_cz75_autobarrel.description"] = "Long ported barrel that works as a recoil compensator.\n<color=255,100,100>Not compatible with muzzle devices.</color>"

//////////////////// SMG2
L["uplp_weapon_signalis_smg2"] = "Type-84 'Drache'"
L["uplp_weapon_signalis_smg2_desc"] = "An automatic submachine gun with a collapsible stock.\nFires 3-round bursts of 8mm compact ammo from a 30 round magazine."

L["uplp_weapon_signalis_smg2_real"] = "H&K SMG 2"

L["uplp_weapon_signalis_smg2_manufacturer_real"] = "Heckler and Koch GmbH"

////// Suppressors
L["uplp_signalis_smg2_supp_LV.printname"] = "Type-84 Suppressor (Low Velocity)"
L["uplp_signalis_smg2_supp_LV.compactname"] = "Suppressor (LV)"
L["uplp_signalis_smg2_supp_LV.description"] = "Large suppressor made for the Type-84 Submachine gun.\nSets your gun to low velocity (subsonic) mode for better sound suppression."

L["uplp_signalis_smg2_supp_HV.printname"] = "Type-84 Suppressor (High Velocity)"
L["uplp_signalis_smg2_supp_HV.compactname"] = "Suppressor (HV)"
L["uplp_signalis_smg2_supp_HV.description"] = "Large suppressor made for the Type-84 Submachine gun.\nKeeps your gun set to high velocity (supersonic) mode for better ballistic performance."

////// Stocks
L["uplp_signalis_smg2_stock_extended.printname"] = "Extended Stock"
L["uplp_signalis_smg2_stock_extended.compactname"] = "Extended"
L["uplp_signalis_smg2_stock_extended.description"] = "<color=100,255,100>Extends</color> the stock for improved recoil but worse handling."

L["uplp_signalis_smg2_stock_folding.printname"] = "Folding Stock"
L["uplp_signalis_smg2_stock_folding.compactname"] = "Folding"
L["uplp_signalis_smg2_stock_folding.description"] = "A heavier side-folding stock. Steadier, but at the cost of handling."

////// Handguard
L["uplp_signalis_smg2_foregrip.printname"] = "Type-84 Foregrip"
L["uplp_signalis_smg2_foregrip.compactname"] = "Foregrip"
L["uplp_signalis_smg2_foregrip.description"] = "Standard issue vertical grip for the Type-84."

L["uplp_signalis_smg2_grip_raw.printname"] = "Type-84 Handguard"
L["uplp_signalis_smg2_grip_raw.compactname"] = "Handguard"
L["uplp_signalis_smg2_grip_raw.description"] = "Smooth handguard for the Type-84.\nNimbler handling, but worse recoil."

////// Laser
L["uplp_signalis_smg2_laser.printname"] = "Type-84 Integrated Laser"
L["uplp_signalis_smg2_laser.compactname"] = "Laser"
L["uplp_signalis_smg2_laser.description"] = "Enables the integrated laser for improved per-shot recoil and hipfire spread."

////// Mags
L["uplp_signalis_smg2_mag_15.printname"] = "15-Round Magazine"
L["uplp_signalis_smg2_mag_15.compactname"] = "15R"
L["uplp_signalis_smg2_mag_15.description"] = "Shortened 15-round magazine for the Type-84."

//////////////////// AUG
L["uplp_weapon_signalis_aug"] = "Type-93 'Auskund'"
L["uplp_weapon_signalis_aug_desc"] = "A compact automatic submachine gun.\nFires 8mm compact ammo from a 20 round magazine.\n\nNon-canon weapon featured in Joetastic's FIKR/'Finch' video, an OC designed by Rookie_425 and nsjndd1."

L["uplp_weapon_signalis_aug_real"] = "Steyr AUG"

L["uplp_weapon_signalis_aug_556"] = "Type-94 'Auskunden'"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_aug_manufacturer_real"] = "Steyr-Daimler-Puch"

////// Mags
L["uplp_signalis_aug_mag_8mm.printname"] = "20-Round 8x22mm Magazine"
L["uplp_signalis_aug_mag_8mm.compactname"] = "20R 8x22mm"
L["uplp_signalis_aug_mag_8mm.description"] = "Default magazine.\nEquipped with a <color=175,175,255>20-round magazine</color>."

L["uplp_signalis_aug_mag_8mm_40.printname"] = "40-Round 8x22mm Magazine"
L["uplp_signalis_aug_mag_8mm_40.compactname"] = "40R 8x22mm"
L["uplp_signalis_aug_mag_8mm_40.description"] = "Equipped with a <color=175,175,255>40-round extended magazine</color>."

L["uplp_signalis_aug_mag_556.printname"] = "30-Round 6.65x35mm Magazine"
L["uplp_signalis_aug_mag_556.compactname"] = "30R 6.65x35mm"
L["uplp_signalis_aug_mag_556.description"] = "Converts the Type-93 'Auskund' into the Type-94 'Auskunden', a carbine variant chambered in 6.65x35mm.\nComes with a <color=175,175,255>30-round magazine</color> and a <color=100,255,100>bolt catch</color>, allowing for faster reloads.\nChanges ammo type to <color=255,255,100>6.65x35mm</color>."

////// Barrels
L["uplp_signalis_aug_brl_smg.printname"] = "Kurzfristig Barrel"
L["uplp_signalis_aug_brl_smg.compactname"] = "Kurz"
L["uplp_signalis_aug_brl_smg.description"] = "Short 508mm (20\") barrel used for the Type-93 'Auskund'."

////// Bottom Rail
L["uplp_signalis_aug_bot_alt.printname"] = "Extended Tac-Rail Mount"
L["uplp_signalis_aug_bot_alt.compactname"] = "Tac-Rail"
L["uplp_signalis_aug_bot_alt.description"] = "Alternative bottom rail that allows mounting of tactical laser sights."

//////////////////// SPAS12
L["uplp_weapon_signalis_spas12"] = "EIN-12"
L["uplp_weapon_signalis_pa8"] = "EIN-12/8"
L["uplp_weapon_signalis_spas12_desc"] = "A pump-action combat shotgun with a collapsible stock.\nFires 18.5mm flechette from a 5-shell internal magazine in a wide cone."

L["uplp_weapon_signalis_spas12_real"] = "SPAS-12"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_spas12_manufacturer_real"] = "Luigi Franchi S.p.A."

/////////// Ammunition
local shotgun_lp = "\n\nLow pressure shells like this typically can't be used in self-loading shotguns, but don't let that get in the way of your fun."

L["uplp_signalis_sg_shell_red.printname"] = "18.5mm 00 Buckshot"
L["uplp_signalis_sg_shell_red.compactname"] = "Buckshot"
L["uplp_signalis_sg_shell_red.description"] = "Standard shotshells loading medium-sized pellets."

L["uplp_signalis_sg_shell_flech.printname"] = "18.5mm Flechette"
L["uplp_signalis_sg_shell_flech.compactname"] = "Flechette"
L["uplp_signalis_sg_shell_flech.description"] = "12-gauge shotgun shells tightly packed with nail-like steel darts that spread out and rip into targets."

L["uplp_signalis_sg_shell_green.printname"] = "18.5mm Slug"
L["uplp_signalis_sg_shell_green.compactname"] = "Slug"
L["uplp_signalis_sg_shell_green.description"] = "Shotshells used to hunt prey at medium distances. Fires a single accurate pellet."

L["uplp_signalis_sg_shell_black.printname"] = "18.5mm Metal Piercing Slug"
L["uplp_signalis_sg_shell_black.compactname"] = "MPS"
L["uplp_signalis_sg_shell_black.description"] = "Shotshells loading a large saboted penetrating slug. Less stopping power than a regular slug, but is more accurate and offers armor piercing capabilities."

L["uplp_signalis_sg_shell_orange.printname"] = "18.5mm Drachenatem"
L["uplp_signalis_sg_shell_orange.compactname"] = "DB"
L["uplp_signalis_sg_shell_orange.description"] = "Shotshells filled with magnesium. Not very lethal on hit, but is likely to ignite targets." .. shotgun_lp

L["uplp_signalis_sg_shell_yellow.printname"] = "18.5mm Explosive Slug"
L["uplp_signalis_sg_shell_yellow.compactname"] = "Exp. Slug"
L["uplp_signalis_sg_shell_yellow.description"] = "Shotshells loading a small explosive warhead. Blasts a small area with shrapnel." .. shotgun_lp

////// Sights
L["uplp_signalis_spas12_rail.printname"] = "Side Rail"
L["uplp_signalis_spas12_rail.compactname"] = "Rail"
L["uplp_signalis_spas12_rail.description"] = "<color=160,160,255>COSMETIC ONLY</color>\nDisplays the side mounted rail."

////// Action
L["uplp_signalis_spas12_slamfire.printname"] = "Slamfire Action"
L["uplp_signalis_spas12_slamfire.compactname"] = "Slamfire"
L["uplp_signalis_spas12_slamfire.description"] = "Converts the EIN-12 to allow for <color=100,255,100>slam firing</color>, sacrificing recoil control."

////// Receiver
L["uplp_signalis_spas12_slimline.printname"] = "Ein-12/8 Receiver"
L["uplp_signalis_spas12_slimline.compactname"] = "Slimline"
L["uplp_signalis_spas12_slimline.description"] = "Lightweight receiver with a more traditional form factor.\nNimbler handling, but worse recoil."

////// Barrels
L["uplp_signalis_spas12_bar_mid.printname"] = "545mm Barrel"
L["uplp_signalis_spas12_bar_mid.compactname"] = "Medium Barrel"
L["uplp_signalis_spas12_bar_mid.description"] = "Shortened 545mm barrel for the EIN-12."

L["uplp_signalis_spas12_bar_short.printname"] = "460mm Barrel"
L["uplp_signalis_spas12_bar_short.compactname"] = "Short Barrel"
L["uplp_signalis_spas12_bar_short.description"] = "Short 460mm barrel for the EIN-12."

////// Magazine
L["uplp_signalis_spas12_magdef.printname"] = "5-Round Magazine (Long)"
L["uplp_signalis_spas12_magdef.compactname"] = "5R Long"
L["uplp_signalis_spas12_magdef.description"] = "Standard issue full length magazine tube with an internal 2 round limiter"

L["uplp_signalis_spas12_magshort.printname"] = "5-Round Magazine (Short)"
L["uplp_signalis_spas12_magshort.compactname"] = "5R Short"
L["uplp_signalis_spas12_magshort.description"] = "Short 5 round magazine tube\nCannot mount underbarrel attachments"

L["uplp_signalis_spas12_magmid.printname"] = "6-Round Magazine"
L["uplp_signalis_spas12_magmid.compactname"] = "6R Tube"
L["uplp_signalis_spas12_magmid.description"] = "6 round magazine tube\nCan only mount one underbarrel attachment"

L["uplp_signalis_spas12_maglong.printname"] = "7-Round Magazine"
L["uplp_signalis_spas12_maglong.compactname"] = "7R Tube"
L["uplp_signalis_spas12_maglong.description"] = "Standard issue 7-round magazine tube without the 2 round limiter"

////// Stocks
L["uplp_signalis_spas12_stock_folding.printname"] = "Underfolding Stock"
L["uplp_signalis_spas12_stock_folding.compactname"] = "Folding"
L["uplp_signalis_spas12_stock_folding.description"] = "Collapsible underfolding stock for the EIN-12.\nBetter hipfire recoil, but doesn't offer much when fired from the shoulder."

L["uplp_signalis_spas12_stock_solid.printname"] = "Solid Stock"
L["uplp_signalis_spas12_stock_solid.compactname"] = "Solid"
L["uplp_signalis_spas12_stock_solid.description"] = "Fixed rifle style stock for the EIN-12.\nBetter shouldered recoil, but doesn't offer much when fired from the hip."

////// TAC
L["uplp_signalis_spas12_laser.printname"] = "EIN-12 Laser"
L["uplp_signalis_spas12_laser.compactname"] = "Laser"
L["uplp_signalis_spas12_laser.description"] = "Green laser for the EIN-12.\nImproved per-shot recoil and hipfire spread."

L["uplp_signalis_spas12_bayomount.printname"] = "EIN-12 Bayonet Adapter"
L["uplp_signalis_spas12_bayomount.compactname"] = "Bayonet Lug"
L["uplp_signalis_spas12_bayomount.description"] = "Bayonet lug mount for the EIN-12.\n<color=255,100,100>Not compatible with muzzle devices.</color>"

//////////////////// Machete

L["uplp_weapon_signalis_machete"] = "Machete"
L["uplp_weapon_signalis_machete_desc"] = "A heavy, straight-edged survival blade.\nNothing of note."

//////////////////// Shield

L["uplp_weapon_signalis_shield"] = "Ballistic Shield"
L["uplp_weapon_signalis_shield_desc"] = "A lightweight riot shield capable of withstanding most small arms fire.\nNothing of note."

--charm
L["uplp_signalis_charm_stunprod.printname"] = "EIG-2 Disposable Stun Prod"
L["uplp_signalis_charm_stunprod.compactname"] = "Stun Prod"
L["uplp_signalis_charm_stunprod.description"] = "A single-use, short-range high-voltage electroshock weapon.\nCan be used one-handed."

/////////// cut	
-- model doesnt work in the knife anims and also i didnt want to make it work like a taser lol
L["uplp_weapon_signalis_stunprod"] = "EIG-2 Disposable Stun Prod"
L["uplp_weapon_signalis_stunprod_desc"] = "A single-use, short-range high-voltage electroshock weapon.\nCan be used one-handed."

//////////////////// Chiappa Rhino
L["uplp_weapon_signalis_rhino"] = "Eu-K508 S 'Einhorn'"
L["uplp_weapon_signalis_rhino_desc"] = "A short-barreled double-action 6-shot revolver that fires .357 high-power ammo.\nHigh recoil, strong knockback."

L["uplp_weapon_signalis_rhino_real"] = "Chiappa Rhino 200DS"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_rhino_manufacturer_real"] = "Chiappa Firearms"

////// Barrel
L["uplp_signalis_rhino_long.printname"] = "127mm Barrel"
L["uplp_signalis_rhino_long.compactname"] = "Medium Barrel"
L["uplp_signalis_rhino_long.description"] = "A longer 127mm barrel for the Einhorn revolver.\nImproved range, bullet velocity and spread, at the cost of handling and weight.\nCan attach optics."

L["uplp_signalis_rhino_longer.printname"] = "152mm Barrel"
L["uplp_signalis_rhino_longer.compactname"] = "Long Barrel"
L["uplp_signalis_rhino_longer.description"] = "A long 152mm barrel for the Einhorn revolver.\nMade for marksmanship, it can attach optics, underbarrel attachments and a bipod."

L["uplp_signalis_rhino_bipod.printname"] = "Bipod"
L["uplp_signalis_rhino_bipod.compactname"] = "Bipod"
L["uplp_signalis_rhino_bipod.description"] = "A bipod for the Einhorn revolver."

////// Laser
L["uplp_signalis_rhino_laser.printname"] = "Eu-K508 Integrated Laser"
L["uplp_signalis_rhino_laser.compactname"] = "Laser"
L["uplp_signalis_rhino_laser.description"] = "Enables the integrated laser for improved per-shot recoil and hipfire spread."

////// Grip
L["uplp_signalis_rhino_grip_mateba.printname"] = "Sharp Shooter Grip"
L["uplp_signalis_rhino_grip_mateba.compactname"] = "Sharpshoot"
L["uplp_signalis_rhino_grip_mateba.description"] = "Large grip for improved precision at the cost of handling and recoil."

////// Trigger
L["uplp_signalis_rhino_trig_heavy.printname"] = "Heavy Trigger"
L["uplp_signalis_rhino_trig_heavy.compactname"] = "Heavy"
L["uplp_signalis_rhino_trig_heavy.description"] = "Heavier double action trigger for slightly improved precision and recoil."

L["uplp_signalis_rhino_trig_light.printname"] = "Light Trigger"
L["uplp_signalis_rhino_trig_light.compactname"] = "Light"
L["uplp_signalis_rhino_trig_light.description"] = "Lighter double action trigger for improved firerate at the cost of worse recoil."

//////////////////// Shield

L["uplp_signalis_rhino_shield.printname"] = "Ballistic Shield"
L["uplp_signalis_rhino_shield.compactname"] = "Shield"
L["uplp_signalis_rhino_shield.description"] = "A lightweight riot shield capable of withstanding most small arms fire.\nNothing of note."

////// Ammo
L["uplp_signalis_rhino_ammo_shotgun.printname"] = "Buckshot"
L["uplp_signalis_rhino_ammo_shotgun.compactname"] = "Buckshot"
L["uplp_signalis_rhino_ammo_shotgun.description"] = "Shotshells fitted to the Einhorn's semi-rimmed cartridge dimensions.\nDue to the size of the shell, it only shoots <color=255,100,100>5 pellets</color>." .. changeammo.buckshot

L["uplp_signalis_rhino_ammo_fmj.printname"] = "12x41mmSR Full Metal Jacket"
L["uplp_signalis_rhino_ammo_fmj.compactname"] = "FMJ"
L["uplp_signalis_rhino_ammo_fmj.description"] = "12x41mmSR full metal jacket cartridges. Nothing of note."

L["uplp_signalis_rhino_ammo_hp.printname"] = "12x41mmSR Hollow Point"
L["uplp_signalis_rhino_ammo_hp.compactname"] = "HP"
L["uplp_signalis_rhino_ammo_hp.description"] = "Old Imperially-produced 12x41mmSR hollow-point cartridges. Deform and fracture on impact for immense impact power."

L["uplp_signalis_rhino_ammo_ap.printname"] = "12x41mmSR Armor Piercing"
L["uplp_signalis_rhino_ammo_ap.compactname"] = "AP"
L["uplp_signalis_rhino_ammo_ap.description"] = "12x41mmSR armor-piercing cartridges. Can penetrate armor plating, ballistic shields and through enemies."

L["uplp_signalis_rhino_ammo_match.printname"] = "12x41mmSR +P Match Grade"
L["uplp_signalis_rhino_ammo_match.compactname"] = "+P Match"
L["uplp_signalis_rhino_ammo_match.description"] = "12x41mmSR overpressure match-grade cartridges. For accurate shooting at longer ranges."

//////////////////// Nitro Express
L["uplp_weapon_signalis_nitro"] = "BW-5 'Nitro Express'"
L["uplp_weapon_signalis_nitro_desc"] = "A large-bore double-barreled hunting rifle. Fires armor-piercing 16mm 'Nitro Express' ammunition.\nThe recoil feels strong enough to break your shoulder."

L["uplp_weapon_signalis_nitro_real"] = "Multiple Over/Under Shotguns"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_nitro_manufacturer_real"] = "Multiple"

////// Laser
L["uplp_signalis_nitro_laser.printname"] = "BW-5 Handguard"
L["uplp_signalis_nitro_laser.compactname"] = "Laser"
L["uplp_signalis_nitro_laser.description"] = "Large handguard with an integrated laser for improved per-shot recoil, hipfire spread and sway."

////// Barrel
L["uplp_signalis_nitro_sawed.printname"] = "Sawed-off Barrel"
L["uplp_signalis_nitro_sawed.compactname"] = "Sawed"
L["uplp_signalis_nitro_sawed.description"] = "A cut down 398mm barrel for the BW-5 rifle. Lighter weight and recoil at the cost of range and accuracy."

L["uplp_signalis_nitro_short.printname"] = "563mm Barrel"
L["uplp_signalis_nitro_short.compactname"] = "Short"
L["uplp_signalis_nitro_short.description"] = "A shortened down 563mm barrel for the BW-5 rifle. Lighter overall weight and recoil at the cost of range and accuracy.\nIt can mount a suppressed barrel extension."

L["uplp_signalis_nitro_long.printname"] = "725mm Barrel"
L["uplp_signalis_nitro_long.compactname"] = "Long"
L["uplp_signalis_nitro_long.description"] = "Standard issue 725mm barrel for the BW-5 rifle.\nIt can mount a muzzle brake."

L["uplp_signalis_nitro_brake.printname"] = "Muzzle Brake"
L["uplp_signalis_nitro_brake.compactname"] = "Brake"
L["uplp_signalis_nitro_brake.description"] = "Ported muzzle brake for the BW-5 rifle. Slightly improves recoil."

L["uplp_signalis_nitro_suppr.printname"] = "BW-5 Suppressor"
L["uplp_signalis_nitro_suppr.compactname"] = "Supp."
L["uplp_signalis_nitro_suppr.description"] = "A suppressed barrel extension for the short barrel, bringing it back to full length.\nGreatly lowers muzzle velocity, sacrificing accuracy but improving recoil."

////// Stock
L["uplp_signalis_nitro_sawed_stock.printname"] = "Sawed-off Stock"
L["uplp_signalis_nitro_sawed_stock.compactname"] = "Obrez"
L["uplp_signalis_nitro_sawed_stock.description"] = "A cut down stock for the BW-5 rifle. Enables more compact usage at the cost of recoil."

L["uplp_signalis_nitro_skele_stock.printname"] = "Skeletonized Stock"
L["uplp_signalis_nitro_skele_stock.compactname"] = "Skeleton"
L["uplp_signalis_nitro_skele_stock.description"] = "A lightweight aluminum stock for the BW-5 rifle. Nimbler handling, but worse recoil."

/////////// Ammunition
L["uplp_signalis_nitro_explosive.printname"] = "16x80mm HEIAP Ammo"
L["uplp_signalis_nitro_explosive.compactname"] = "AP Inc/Exp."
L["uplp_signalis_nitro_explosive.description"] = "Multi-purpose high-explosive incendiary armor-piercing ammunition, usually used for bunker-busting and shooting down small aircraft.\nNot meant to be used against personnel."

L["uplp_signalis_nitro_dart.printname"] = "16x80mm APFSDS Ammo"
L["uplp_signalis_nitro_dart.compactname"] = "AP Dart"
L["uplp_signalis_nitro_dart.description"] = "Armor-piercing fin-stabilized discarding-sabot ammunition, depleted uranium darts that zip through targets but deal less damage at shorter ranges due to overpenetration.\nNot meant to be used against personnel, but works great on those behind cover."

L["uplp_signalis_nitro_shotshell.printname"] = "16mm Slug"
L["uplp_signalis_nitro_shotshell.compactname"] = "Slug"
L["uplp_signalis_nitro_shotshell.description"] = "Shotshells loading a full-bore slug for the BW-5 rifle, used to hunt prey at medium distances. Fires a single accurate pellet." .. changeammo.buckshot


//////////////////// Flare Gun
L["uplp_weapon_signalis_flaregun"] = "LP-265a Leuchtpistole"
L["uplp_weapon_signalis_flaregun_db"] = "LP-256L Flieger-Leuchtpistole"
L["uplp_weapon_signalis_flaregun_desc"] = "A single-shot gun for firing 26.5mm emergency signal flare cartridges that incinerate targets."

L["uplp_weapon_signalis_flaregun_real"] = "Leuchtpistole 42/Dianawerk 26.5mm Signalpistole"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_flaregun_manufacturer_real"] = "Dianawerks"

/////////// Ammunition
L["uplp_signalis_flaregun_he.printname"] = "26.5x100mm HE Shell"
L["uplp_signalis_flaregun_he.compactname"] = "HE"
L["uplp_signalis_flaregun_he.description"] = "26.5mm <color=255,175,100>grenade launcher</color> shells.\nDesigned to be fired from a Flare Gun.\n<color=255,100,100>Explode instantly on impact</color>."

/////////// Barrel
L["uplp_signalis_flaregun_ext.printname"] = "Barrel Extension"
L["uplp_signalis_flaregun_ext.compactname"] = "Barrel Ext."
L["uplp_signalis_flaregun_ext.description"] = "A short barrel extension for the LP-265a flare pistol.\nImproves ballistic performance at the cost of handling."

L["uplp_signalis_flaregun_double.printname"] = "Double Barrel"
L["uplp_signalis_flaregun_double.compactname"] = "Double"
L["uplp_signalis_flaregun_double.description"] = "Converts the LP-265a to a LP-256L Flieger-Leuchtpistole."


//////////////////// StG940
L["uplp_weapon_signalis_stg"] = "KMP-60 'Kolisch'"
L["uplp_weapon_signalis_stg_short"] = "KMP-60 S 'Kolisch'"
L["uplp_weapon_signalis_stg_machine"] = "KMG-60 'Kolisch'"
L["uplp_weapon_signalis_stg_desc"] = "A select-fire assault rifle.\nFires 8x40mm ammunition from a 30-round magazine.\nIncredibly outdated, but still useful."

L["uplp_weapon_signalis_stg_real"] = "Various Ak Variants"

/////////// Attachments
////// Mags
L["uplp_signalis_stg_mag_556.printname"] = "30-Round 8x40mm"
L["uplp_signalis_stg_mag_556.compactname"] = "30R 8mm"
L["uplp_signalis_stg_mag_556.description"] = "Standard 30-round magazine for the KMP-60."

L["uplp_signalis_stg_mag_komp.printname"] = "15-Round 8x40mm"
L["uplp_signalis_stg_mag_komp.compactname"] = "15R 8mm"
L["uplp_signalis_stg_mag_komp.description"] = "Shortened 15-round magazine for the KMP-60."

L["uplp_signalis_stg_mag_type88.printname"] = "75-Round 8x40mm"
L["uplp_signalis_stg_mag_type88.compactname"] = "75R 8mm"
L["uplp_signalis_stg_mag_type88.description"] = "Large 75-round helical magazine for the KMP-60."

////// Grips
L["uplp_signalis_stg_grip_def.printname"] = "KMP-60 Grip"
L["uplp_signalis_stg_grip_def.compactname"] = "Standard"
L["uplp_signalis_stg_grip_def.description"] = "Standard pistol grip used on the KMP-60."

L["uplp_signalis_stg_grip_poly.printname"] = "Modern Grip"
L["uplp_signalis_stg_grip_poly.compactname"] = "Modern"
L["uplp_signalis_stg_grip_poly.description"] = "Polymer pistol grip used on modernized variants of the KMP-60."

////// Barrels
L["uplp_signalis_stg_barrel_wieg.printname"] = "Heavy Barrel"
L["uplp_signalis_stg_barrel_wieg.compactname"] = "Heavy"
L["uplp_signalis_stg_barrel_wieg.description"] = "Heavy profile barrel used on modernized variants of the KMP-60."

L["uplp_signalis_stg_barrel_short.printname"] = "Short Barrel"
L["uplp_signalis_stg_barrel_short.compactname"] = "Short"
L["uplp_signalis_stg_barrel_short.description"] = "Shortened compact barrel used on tanker variants of the KMP-60."

////// Muzzle

L["uplp_signalis_stg_mz_silencer.printname"] = "KMP Suppressor"
L["uplp_signalis_stg_mz_silencer.compactname"] = "KMP Supp."
L["uplp_signalis_stg_mz_silencer.description"] = "Large vented suppressor made for tanker variants of the KMP-60.\nLowers muzzle velocity down to subsonic levels."

////// Stocks
L["uplp_signalis_stg_stock_fold.printname"] = "Folding Stock"
L["uplp_signalis_stg_stock_fold.compactname"] = "Folding"
L["uplp_signalis_stg_stock_fold.description"] = "Side-folding wire stock for the KMP-60."

L["uplp_signalis_stg_stock_poly.printname"] = "Modern Stock"
L["uplp_signalis_stg_stock_poly.compactname"] = "Modern"
L["uplp_signalis_stg_stock_poly.description"] = "Large overmolded polymer stock used on modernized variants of the KMP-60."

L["uplp_signalis_stg_stock_fixed.printname"] = "Fixed Stock"
L["uplp_signalis_stg_stock_fixed.compactname"] = "Fixed"
L["uplp_signalis_stg_stock_fixed.description"] = "Solid fixed stock for the KMP-60."

////// Handguards
L["uplp_signalis_stg_hg_grater.printname"] = "Heatshield Handguard"
L["uplp_signalis_stg_hg_grater.compactname"] = "Käsereibe"
L["uplp_signalis_stg_hg_grater.description"] = "A vented 'cheese grater' style sheet metal upper handguard.\nPurely <color=150,150,255>cosmetic</color>."

L["uplp_signalis_stg_hg_amd.printname"] = "Foregrip Handguard"
L["uplp_signalis_stg_hg_amd.compactname"] = "Foregrip"
L["uplp_signalis_stg_hg_amd.description"] = "A sheet metal handguard with an attached foregrip for the KMP-60."

L["uplp_signalis_stg_hg_rail.printname"] = "Railed Handguard"
L["uplp_signalis_stg_hg_rail.compactname"] = "Rail"
L["uplp_signalis_stg_hg_rail.description"] = "A sheet metal handguard with an accessory rail for the KMP-60."

L["uplp_signalis_stg_hg_poly.printname"] = "Modern Handguard"
L["uplp_signalis_stg_hg_poly.compactname"] = "Modern"
L["uplp_signalis_stg_hg_poly.description"] = "Large overmolded polymer handguard used on modernized variants of the KMP-60."

L["uplp_signalis_stg_hg_groza.printname"] = "Bullpup Handguard"
L["uplp_signalis_stg_hg_groza.compactname"] = "Bullpup"
L["uplp_signalis_stg_hg_groza.description"] = "A bullpup conversion for the KMP-60, allows for more a compact form factor without sacrificing barrel length."

//////////////////// Glock
L["uplp_weapon_signalis_glock"] = "P-33 'Platzen'"
L["uplp_weapon_signalis_glock_desc"] = "A 3-round burst pistol.\nFires 8mm ammunition from an 17-round magazine.\n\nA recreation of the cut Burst Pistol."

L["uplp_weapon_signalis_glock_real"] = "Glock 17/18/40"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_glock_manufacturer_real"] = "Glock Ges.m.b.H."

/////////// Attachments
////// Mags
L["uplp_signalis_glock_mag_comp.printname"] = "33-Round Extended Magazine"
L["uplp_signalis_glock_mag_comp.compactname"] = "33R Ext."
L["uplp_signalis_glock_mag_comp.description"] = "<color=175,175,255>33-round extended magazine</color> for the P-33."

////// Trigger
L["uplp_signalis_glock_trigger_semi.printname"] = "Fully-Automatic Action"
L["uplp_signalis_glock_trigger_semi.compactname"] = "Full-Auto"
L["uplp_signalis_glock_trigger_semi.description"] = "Converts the P-33 to fire in <color=100,255,100>full-auto</color>, sacrificing recoil control."

////// Slide
L["uplp_signalis_glock_slide_long.printname"] = "Long Slide"
L["uplp_signalis_glock_slide_long.compactname"] = "Long"
L["uplp_signalis_glock_slide_long.description"] = "A longer slide and barrel for the P-33, giving it improved recoil control and range."

L["uplp_signalis_glock_slide_comp.printname"] = "Compensator Slide"
L["uplp_signalis_glock_slide_comp.compactname"] = "Comp."
L["uplp_signalis_glock_slide_comp.description"] = "A ported slide and barrel for the P-33 that helps compensate muzzle rise."

L["uplp_signalis_glock_threadbarrel.printname"] = "Threaded Barrel"
L["uplp_signalis_glock_threadbarrel.compactname"] = "Thread"
L["uplp_signalis_glock_threadbarrel.description"] = "A threaded barrel for the P-33. Allows attachment of muzzle devices."

////// Laser
L["uplp_signalis_glock_laser.printname"] = "P-33 Integrated Laser"
L["uplp_signalis_glock_laser.compactname"] = "Laser"
L["uplp_signalis_glock_laser.description"] = "Enables the integrated laser for improved per-shot recoil and hipfire spread."

////// Stock
L["uplp_signalis_glock_stock.printname"] = "P-33 Stock"
L["uplp_signalis_glock_stock.compactname"] = "Stock"
L["uplp_signalis_glock_stock.description"] = "Collapsible underfolding stock for the P-33."

//////////////////// KS23
L["uplp_weapon_signalis_ks23"] = "KW-3"
L["uplp_weapon_signalis_ks23_desc"] = "A pump-action breaching and anti-materiel shotgun.\nFires 6 gauge pellets from a 3+1 internal magazine in a wide cone."

L["uplp_weapon_signalis_ks23_real"] = "KS-23"

-- doesnt work but im keeping it here incase they add this or smth
L["uplp_weapon_signalis_spas12_manufacturer_real"] = "TsNIITochMash"

L["uplp_signalis_auto_recoil.printname"] = "Recoil Control"

////// Trigger
L["uplp_signalis_ks23_semi.printname"] = "Semi-Automatic Action"
L["uplp_signalis_ks23_semi.compactname"] = "Semi-Auto"
L["uplp_signalis_ks23_semi.description"] = "Experimental conversion of the KW-3 to fire in <color=100,255,100>semi-auto</color>, equipped with a bolt catch and charging handle for faster reloading."

////// Barrel
L["uplp_signalis_ks23_sawed.printname"] = "510mm Breaching Barrel"
L["uplp_signalis_ks23_sawed.compactname"] = "Short"
L["uplp_signalis_ks23_sawed.description"] = "A compact barrel for the KW-3. Enables a lighter overall weight at the cost of range."

////// Magazine
L["uplp_signalis_ks23_mag4.printname"] = "4-Round Magazine Tube"
L["uplp_signalis_ks23_mag4.compactname"] = "4R Ext."
L["uplp_signalis_ks23_mag4.description"] = "A 4 round magazine tube."

L["uplp_signalis_ks23_mag5.printname"] = "5-Round Magazine Tube"
L["uplp_signalis_ks23_mag5.compactname"] = "5R Ext."
L["uplp_signalis_ks23_mag5.description"] = "A 5 round magazine tube."

////// Stock
L["uplp_signalis_ks23_stock.printname"] = "Solid Stock"
L["uplp_signalis_ks23_stock.compactname"] = "Solid"
L["uplp_signalis_ks23_stock.description"] = "A solid stock for the KW-3."

L["uplp_signalis_ks23_grip.printname"] = "Pistol Grip"
L["uplp_signalis_ks23_grip.compactname"] = "Grip"
L["uplp_signalis_ks23_grip.description"] = "A pistol grip for the KW-3.\nNimbler handling, but worse recoil."

L["uplp_signalis_ks23_wirestock.printname"] = "Wire Stock"
L["uplp_signalis_ks23_wirestock.compactname"] = "Wire"
L["uplp_signalis_ks23_wirestock.description"] = "A wire stock for the KW-3 pistol grip, providing a middle ground between a pistol grip and a solid stock."

/////////// Ammunition
L["uplp_signalis_ks23_shell_buckshot.printname"] = "Schrapnell-10"
L["uplp_signalis_ks23_shell_buckshot.compactname"] = "Buck-10"
L["uplp_signalis_ks23_shell_buckshot.description"] = "Standard low pressure shotshells loading 8 medium-sized pellets. Optimized for 10 meters range."

L["uplp_signalis_ks23_shell_buckshot25.printname"] = "Schrapnell-25"
L["uplp_signalis_ks23_shell_buckshot25.compactname"] = "Buck-25"
L["uplp_signalis_ks23_shell_buckshot25.description"] = "Low pressure shotshells loading 8 medium-sized pellets. Optimized for 25 meters range."

L["uplp_signalis_ks23_shell_killershot.printname"] = "Sperrfeuer"
L["uplp_signalis_ks23_shell_killershot.compactname"] = "Lethal"
L["uplp_signalis_ks23_shell_killershot.description"] = "High pressure shotshells loading 8 large-sized pellets. A decidedly lethal round that takes advantage of the KW-3's big bore nature."

L["uplp_signalis_ks23_shell_slug.printname"] = "Barrikade"
L["uplp_signalis_ks23_shell_slug.compactname"] = "Slug"
L["uplp_signalis_ks23_shell_slug.description"] = "Low pressure saboted shotshells used to penetrate barricades at long distances. Fires a single, large, accurate slug."

L["uplp_signalis_ks23_shell_hp.printname"] = "Riesenbaby"
L["uplp_signalis_ks23_shell_hp.compactname"] = "Frangible"
L["uplp_signalis_ks23_shell_hp.description"] = "High pressure full-bore jacketed frangible shotshells used to devastate soft targets at medium range.\nFires a single, large slug that disintegrates upon impact, minimizing collateral damage. Breaks apart at longer ranges."

L["uplp_signalis_ks23_shell_dbslug.printname"] = "Drachenatem"
L["uplp_signalis_ks23_shell_dbslug.compactname"] = "Inc. Slug"
L["uplp_signalis_ks23_shell_dbslug.description"] = "Shotshells used to light flammable objects. Fires a single, large, accurate slug that penetrates armor plating and incinerates enemies.\nCreated in response to an incident on Rotfront."

//////////////////// M41A Pulse Rifle
L["uplp_weapon_signalis_m41a"] = "M41A Pulse Rifle"
L["uplp_weapon_signalis_m41a_desc"] = "An iconic military-grade firearm, replacing the Harrington Assault rifle.\nDesigned by retired USCM (now UACM) Corporal Jonathan LaForce for the Marine 70 program. Similarly to it's old earth counterpart, the M16, the base variant of the M41 performed poorly and gained a negative reputation among soldiers.\nAn improved variant was made shortly thereafter, which you are currently holding."

L["uplp_weapon_signalis_m41a_manufacturer"] = "ARMAT"

//////////////////// Charms
L["uplp_signalis_charm_spray.printname"] = "Repair Spray"
L["uplp_signalis_charm_spray.compactname"] = "Spray"
L["uplp_signalis_charm_spray.description"] = "A single-use spray gun to fill damaged areas with polyurethane-based expanding foam.\nRestores a large amount of health over time."

L["uplp_signalis_charm_promise.printname"] = "Music Box"
L["uplp_signalis_charm_promise.compactname"] = "Music"
L["uplp_signalis_charm_promise.description"] = "A portable audio tape cassette player."

L["uplp_signalis_charm_stonch.printname"] = "Corrupted Storch"
L["uplp_signalis_charm_stonch.compactname"] = "Stonch"
L["uplp_signalis_charm_stonch.description"] = "A highly marketable creature."

//////////////////// Stickers

L["uplp_signalis_sticker_stonch.printname"] = "Corrupted Storch"
L["uplp_signalis_sticker_stonch.compactname"] = "Stonch"
L["uplp_signalis_sticker_stonch.description"] = "A highly marketable creature."

L["uplp_signalis_sticker_elster_smol.printname"] = "Elster"
L["uplp_signalis_sticker_elster_smol.compactname"] = "Elster"
L["uplp_signalis_sticker_elster_smol.description"] = "Ready for trouble."

L["uplp_signalis_sticker_s23.printname"] = "Sierpinski Emblem"
L["uplp_signalis_sticker_s23.compactname"] = "S23"
L["uplp_signalis_sticker_s23.description"] = "The emblem of the S-23 Sierpinski Production and Mining Facility on Leng"

//////////////////// Type89

L["uplp_weapon_signalis_type89"] = "Type-89 'Wächter'"
L["uplp_weapon_signalis_type89f"] = "Type-89-F 'Wächter'"
L["uplp_weapon_signalis_type89mp"] = "Type-89-MP 'Kumpel'"
L["uplp_weapon_signalis_type89_desc"] = "A select-fire assault rifle.\nFires 7.62x51mm ammunition from a 30-round magazine.\nThe recoil is overwhelming during prolonged fire."

L["uplp_weapon_signalis_type89_real"] = "Howa Type-89"

L["uplp_weapon_signalis_type89_manufacturer_real"] = "Howa Machinery, Ltd."

////// Muzzle
L["uplp_signalis_type89_comp.printname"] = "Type-89 Compensator"
L["uplp_signalis_type89_comp.compactname"] = "T-89 Comp."
L["uplp_signalis_type89_comp.description"] = "A compensator that redirects the propelled gases sideways to reduce overall recoil."

L["uplp_signalis_type89_bayo.printname"] = "Type-89 Bayonet"
L["uplp_signalis_type89_bayo.compactname"] = "Bayonet"
L["uplp_signalis_type89_bayo.description"] = "A dull bayonet made for stabbing and cutting wire."

////// Stocks
L["uplp_signalis_type89_stock_fixed.printname"] = "Fixed Stock"
L["uplp_signalis_type89_stock_fixed.compactname"] = "Fixed"
L["uplp_signalis_type89_stock_fixed.description"] = "Solid polymer stock that greatly improves recoil when fired from the shoulder."

L["uplp_signalis_type89_stock_para.printname"] = "Folding Stock"
L["uplp_signalis_type89_stock_para.compactname"] = "Folding"
L["uplp_signalis_type89_stock_para.description"] = "A side folding paratrooper stock that greatly improves recoil when fired from the hip."

////// Barrels
L["uplp_signalis_type89_bar_long.printname"] = "420mm 'Speer' Barrel"
L["uplp_signalis_type89_bar_long.compactname"] = "Long"
L["uplp_signalis_type89_bar_long.description"] = "Standard issue full-length 420mm barrel for the Type-89."

L["uplp_signalis_type89_bar_carbine.printname"] = "333mm Kurz Barrel"
L["uplp_signalis_type89_bar_carbine.compactname"] = "Short"
L["uplp_signalis_type89_bar_carbine.description"] = "Shortened 333mm carbine barrel for the Type-89.\n<color=255,100,100>Not compatible with the bipod.</color>"

L["uplp_signalis_type89_bar_sawn.printname"] = "240mm 'Blitz' Barrel"
L["uplp_signalis_type89_bar_sawn.compactname"] = "Sawn-Off"
L["uplp_signalis_type89_bar_sawn.description"] = "A 240mm barrel that was sawn-off and counterbored. Greatly improved recoil and handling, but at the cost of everything else.\nWhoever was responsible for this probably got their ass beat."

////// Frontstuffs
L["uplp_signalis_type89_laser.printname"] = "Type-89 Laser Module"
L["uplp_signalis_type89_laser.compactname"] = "Laser"
L["uplp_signalis_type89_laser.description"] = "Laser module mounted on the bayonet lug. It does not interfere with the bayonet."

L["uplp_signalis_type89_bipod.printname"] = "Type-89 Bipod"
L["uplp_signalis_type89_bipod.compactname"] = "Bipod"
L["uplp_signalis_type89_bipod.description"] = "Standard issue bipod for the Type-89."

////// Mags
L["uplp_signalis_type89_mag_20.printname"] = "20-Round 7.62x51mm"
L["uplp_signalis_type89_mag_20.compactname"] = "20R"
L["uplp_signalis_type89_mag_20.description"] = "Shortened 20-round magazine for the Type-89."

L["uplp_signalis_type89_mag_22.printname"] = "22-Round 10x20mm"
L["uplp_signalis_type89_mag_22.compactname"] = "22R 10mm"
L["uplp_signalis_type89_mag_22.description"] = "Converts the Type-89 into the Type-89-MP, a machine pistol variant chambered in 10x20mm.\nEquipped with a <color=175,175,255>22-round magazine</color>.\nChanges ammo type to <color=255,255,100>10x20mm</color>."