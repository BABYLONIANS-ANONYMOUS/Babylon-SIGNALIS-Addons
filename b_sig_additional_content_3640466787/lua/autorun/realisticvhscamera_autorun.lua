--[[
    Created by Adon1111222

    You can use any part of this code.
]]












AddCSLuaFile()

if CLIENT then
    -- convars

    CreateClientConVar("realisticcamera_crosshair",0,true,false,"Realistic Camera Crosshair(0-1)",0,1)
    CreateClientConVar("realisticcamera_shake",0,true,false,"Realistic Camera Shake(0-1)",0,1)
    CreateClientConVar("realisticcamera_bottom",0,true,false,"Realistic Camera Bottom. 0 - disabled,1 - legacy method, 2 - new method, 3 - new  method & glitch lines. 4 - new,glitch and color randomize(0-4)",0,4)
    CreateClientConVar("realisticcamera_left",0,true,false,"Realistic Camera Left(0-1)",0,1)
    CreateClientConVar("realisticcamera_blurscale",1,true,false,"Realistic Camera Blurscale(0-2)",0,2)
    CreateClientConVar("realisticcamera_hud",1,true,false,"Realistic Camera HUD(0-1)",0,1)
    CreateClientConVar("realisticcamera_hud2",0,true,false,"Realistic Camera HUD2(0-1)",0,1)
    CreateClientConVar("realisticcamera_zoomenabled",0,true,false,"Realistic Camera Zoom Enabled(0-1)",0,1)
    CreateClientConVar("realisticcamera_glitch",0,true,false,"Realistic Camera Glitch Line(0-1)",0,1)
    CreateClientConVar("realisticcamera_glitchspeed",18,true,false,"Realistic Camera Glitch Line Speed(1-25)",1,25)
    CreateClientConVar("realisticcamera_glitchchance",5,true,false,"Realistic Camera Glitch Line Chance(1-10)",1,10)
    CreateClientConVar("realisticcamera_viewanimation",1,true,false,"Realistic Camera View Animation(0-1)",0,1)
    CreateClientConVar("realisticcamera_frame",0,true,false,"Realistic Camera Frame Type. 0 - disabled, 1 - resize, 2 - crop.(0-2)",0,2)
    CreateClientConVar("realisticcamera_datestamp",0,true,false,"Realistic Camera Date Stamp Type. 0 - disabled, 1 - test, 2 - realtime, 3 - custom.(0-3)",0,3)
    CreateClientConVar("realisticcamera_pp_color",1,true,false,"Realistic Camera Post-Processing Color.(0-4)",0,4)
    CreateClientConVar("realisticcamera_pp_color_r",0,true,false,"Realistic Camera Post-Processing Color R.(-3-3)",-3,3)
    CreateClientConVar("realisticcamera_pp_color_g",0,true,false,"Realistic Camera Post-Processing Color G.(-3-3)",-3,3)
    CreateClientConVar("realisticcamera_pp_color_b",0,true,false,"Realistic Camera Post-Processing Color B.(-3-3)",-3,3)
    CreateClientConVar("realisticcamera_pp_brightness",0,true,false,"Realistic Camera Post-Processing Brightness.(-4-4)",-4,4)
    CreateClientConVar("realisticcamera_pp_contrast",1,true,false,"Realistic Camera Post-Processing Contrast.(1-3)",1,3)
    CreateClientConVar("realisticcamera_jitter",0,true,false,"Realistic Camera Jitter.(0-1)",0,1)
    CreateClientConVar("realisticcamera_jitter_algorithm",1,true,false,"Realistic Camera Jitter Algorithm type.(1-3)",1,3)
    CreateClientConVar("realisticcamera_jitter_freq",50,true,false,"Realistic Camera Jitter Freq.(-100-100)",-100,100)
    CreateClientConVar("realisticcamera_jitter_strength",25,true,false,"Realistic Camera Jitter Strength.(-100-100)",-100,100)
    CreateClientConVar("realisticcamera_jitter_random",0,true,false,"Realistic Camera Jitter Randomize.(0,1)",0,1)
    CreateClientConVar("realisticcamera_microjitter",0,true,false,"Realistic Camera Micro Jitter.(0-1)",0,1)
    CreateClientConVar("realisticcamera_badglitch",0,true,false,"Realistic Camera Bad Glitch.(0-1)",0,1)
    CreateClientConVar("realisticcamera_badglitch_chance",50,true,false,"Realistic Camera Bad Glitch Chance.(1-100)",1,100)
    CreateClientConVar("realisticcamera_badglitch_min",1,true,false,"Realistic Camera Bad Glitch Min.(1-9)",1,9)
    CreateClientConVar("realisticcamera_badglitch_max",4,true,false,"Realistic Camera Bad Glitch Max.(1-10)",1,10)
    CreateClientConVar("realisticcamera_blury",0,true,false,"Realistic Camera Blur Y.(0-1)",0,1)
    CreateClientConVar("realisticcamera_plume",0,true,false,"Realistic Camera Plume.(0-1)",0,1)
    CreateClientConVar("realisticcamera_interlaced",0,true,false,"Realistic Camera Interlaced. 0 - disabled;1 - full black.(0-1)",0,1)
    CreateClientConVar("realisticcamera_noise",0,true,false,"Realistic Camera Noise.(0-1)",0,1)
    CreateClientConVar("realisticcamera_noisealpha",55,true,false,"Realistic Camera Noise Alpha.1 - min; 255 - max(1-255)",1,255)
    CreateClientConVar("realisticcamera_focus",0,true,false,"Realistic Camera Focus.0 - disabled;1 - autofocus(0-1).",0,1)
    CreateClientConVar("realisticcamera_badcolor",0,true,false,"Realistic Camera Bad Color.(0-1).",0,1)
    CreateClientConVar("realisticcamera_verticallines",0,true,false,"Realistic Camera Vertical Lines.(0-1).",0,1)

    -- menu

    hook.Add("AddToolMenuCategories","RealisticVHSCameraMenu",function()
        spawnmenu.AddToolCategory("Utilities","Real VHS Camera","#Real VHS Camera")
    end)
    hook.Add("PopulateToolMenu","RealisticVHSCameraMenu",function()
        spawnmenu.AddToolMenuOption("Utilities","Real VHS Camera","Real VHS Camera Menu","#Real VHS Camera Menu","","",function(panel)
            panel:ClearControls()
             panel:Help("Tries to create a believable VHS camera effect")-- header
            panel:CheckBox("Crosshair","realisticcamera_crosshair")
            panel:CheckBox("View Animation","realisticcamera_viewanimation")
            panel:CheckBox("Shake Effect","realisticcamera_shake")
            local cb,_ = panel:ComboBox("Bottom line:","realisticcamera_bottom")
            cb:AddChoice("Disabled","0")
            cb:AddChoice("Legacy","1")
            cb:AddChoice("New","2")
            cb:AddChoice("New+glitch","3")
            panel:CheckBox("Left Line","realisticcamera_left")
            panel:CheckBox("Glitch Line","realisticcamera_glitch")
             panel:ControlHelp("Running line at the top of the screen")
            panel:NumSlider("Glitch Line Speed","realisticcamera_glitchspeed",1,25)
            panel:NumSlider("Glitch Line Chance","realisticcamera_glitchchance",1,10)
             panel:ControlHelp("Adjusts the chance of a glitch line appearing(1 - always)")
            panel:CheckBox("Zoom Enabled","realisticcamera_zoomenabled")
             panel:ControlHelp("Disables the ability to zoom using the RMB. Turning off this value will not return the picture to its default place.")
            panel:CheckBox("HUD Enabled","realisticcamera_hud")
             panel:ControlHelp("Turns off chat while holding the camera(you won't be able to use it)")
            panel:CheckBox("HUD2 Enabled","realisticcamera_hud2")
             panel:ControlHelp("Removes health, ammo and battery meter.")
            panel:NumSlider("Blur Scale","realisticcamera_blurscale",0,2,2)
             panel:ControlHelp("0 - disabled,2 - dynamic(the less hp - the more blur)")
            local cb,_ = panel:ComboBox("Frame type:","realisticcamera_frame")
            cb:AddChoice("None","0")
            cb:AddChoice("Resize","1")
            cb:AddChoice("Crop","2")
             panel:ControlHelp("Adds borders to the left and right in a 3:4 aspect ratio.")
            local cb,_ = panel:ComboBox("Date Stamp type:","realisticcamera_datestamp")
            cb:AddChoice("None","0")
            cb:AddChoice("Test","1")
            cb:AddChoice("Realtime","2")
            cb:AddChoice("Custom","3")
             panel:ControlHelp("Creates text with the date of shooting at the bottom left of the screen.")
            panel:Button("Custom Date Stamp Menu","realisticcamera_menucustomdatestamp")
             panel:Help("Post-Processing") -- header
            panel:NumSlider("Color","realisticcamera_pp_color",0,4,2)
            panel:NumSlider("R","realisticcamera_pp_color_r",-4,4,2)
            panel:NumSlider("G","realisticcamera_pp_color_g",-4,4,2)
            panel:NumSlider("B","realisticcamera_pp_color_b",-4,4,2)
            panel:NumSlider("Brightness","realisticcamera_pp_brightness",-4,4,2)
            panel:NumSlider("Contrast","realisticcamera_pp_contrast",1,3,2)

            panel:CheckBox("Jitter","realisticcamera_jitter")

             panel:Help("Image Jitter") -- jitter

             panel:ControlHelp("Jitter the picture using an algorithm with a certain frequency and strength.")

            local cb,_ = panel:ComboBox("Algorithm type:","realisticcamera_jitter_algorithm")
            cb:AddChoice("Cosinus","1")
            cb:AddChoice("Sinus","2")
            cb:AddChoice("Random","3")
             panel:ControlHelp("The algorithm to be used.")
             panel:ControlHelp("Formulas:")
             panel:ControlHelp("Cosinus: cos(ang = CurTime()*freq)*strength;")
             panel:ControlHelp("Sinus: sin(ang = CurTime()*freq)*strength;")
             panel:ControlHelp("Random: random(min = -freq/2,max = freq/2)*strength.")
            panel:NumSlider("Frequency","realisticcamera_jitter_freq",-100,100,2)
            panel:NumSlider("Strength","realisticcamera_jitter_strength",-100,100,2)
            panel:CheckBox("Randomize","realisticcamera_jitter_random")
             panel:ControlHelp("Internally changes strength at random times.")
            panel:CheckBox("Micro Jitter","realisticcamera_microjitter")
             panel:ControlHelp("Automatically adds a micro jitter. Works only with jitter enabled!")
            panel:CheckBox("Bad Glitch","realisticcamera_badglitch")
             panel:ControlHelp("Creates a bad glitch effect over the entire image. Its a little underdeveloped, so yeah.")
            panel:NumSlider("Chance","realisticcamera_badglitch_chance",1,100,2)
             panel:ControlHelp("Lines per frame:")
            panel:NumSlider("Minimum","realisticcamera_badglitch_min",1,9)
            panel:NumSlider("Maximum","realisticcamera_badglitch_max",1,10)
            panel:CheckBox("Noise enabled","realisticcamera_noise")
            panel:NumSlider("Noise alpha","realisticcamera_noisealpha",1,255)
            panel:CheckBox("Plume","realisticcamera_plume")
             panel:ControlHelp("Enables image plume. Softens the picture and the noise effect.")
            panel:NumSlider("Interlaced","realisticcamera_interlaced",0,1,2)
            panel:CheckBox("Blur Y","realisticcamera_blury")
             panel:ControlHelp("Creates a vertical blur. There are no parameters that determine the strength of the blur.")
            panel:CheckBox("Focus","realisticcamera_focus")
             panel:ControlHelp("Creates an extremely crooked auto focus effect.")
            panel:CheckBox("Bad Color","realisticcamera_badcolor")
             panel:ControlHelp("Creates the weird split color effect that you always see on TV's.")
        end)
    end)
end