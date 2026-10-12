--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Dinamic Light Tool"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar["sound"] = "0"
TOOL.ClientConVar["dinamic"] = "0"
TOOL.ClientConVar["changeinterval"] = "5"
TOOL.ClientConVar["radius"] = "50"
TOOL.ClientConVar[ "r1" ] = "255"
TOOL.ClientConVar[ "g1" ] = "255"
TOOL.ClientConVar[ "b1" ] = "255"
TOOL.ClientConVar[ "r2" ] = "255"
TOOL.ClientConVar[ "g2" ] = "255"
TOOL.ClientConVar[ "b2" ] = "255"
TOOL.ClientConVar["brightness"] = "5"
TOOL.ClientConVar["glow"] = "1"
TOOL.ClientConVar["glowsize"] = "512"
TOOL.ClientConVar["glowintensity"] = "200"
TOOL.ClientConVar["key"] = ""

if ( CLIENT ) then
	language.Add( "Tool.automatic_dinamiclight.name", "Dinamic Light Tool" )
	language.Add( "Tool.automatic_dinamiclight.desc", "Creates dynamic lights that emit sounds and change colors." )
	language.Add( "Tool.automatic_dinamiclight.0", "Choose colors and other options in tool menu." )


	language.Add( "Tool.automatic_dinamiclight.changeinterval", "Change interval" )--Dinamic color change interval
	language.Add( "Tool.automatic_dinamiclight.changeinterval.help", "Dinamic color change interval")
end

cleanup.Register( "mydinamiclight" )

if SERVER then
    local DinamicLight = {}
	
	local function Save( save )
		saverestore.WriteTable( DinamicLight, save )
	end
	
	local function Restore( restore )
		DinamicLight = saverestore.ReadTable( restore )
	end
	
	saverestore.AddSaveHook( "DinamicLight", Save )
	saverestore.AddRestoreHook( "DinamicLight", Restore )

	function TOOL:LeftClick(trace)
		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		                        
		local mydinamiclight = ents.Create("auto_dinamic_light")
		if trace.Entity:IsValid() then
			mydinamiclight:SetSolid(0)
			local phys = mydinamiclight:GetPhysicsObject() 
			if phys:IsValid() then phys:Wake() phys:EnableDrag(true) end 
			mydinamiclight:SetCollisionGroup(COLLISION_GROUP_WEAPON)
			mydinamiclight:DrawShadow(false)
			mydinamiclight:SetParent(trace.Entity)
			constraint.Weld(mydinamiclight,trace.Entity,0,0,0,true,true)
		end
		local sound = self:GetClientNumber("sound")
		local radius = self:GetClientNumber("radius")
		local alternate = self:GetClientNumber("dinamic")
		local interval = self:GetClientNumber("changeinterval")
		local brigh = self:GetClientNumber("brightness")
		local glow = self:GetClientNumber("glow")
		local glowsize = self:GetClientNumber("glowsize")
		local glowintensity = self:GetClientNumber("glowintensity")
		local key = self:GetClientNumber("key")

		local colors = {}
		colors[0] = self:GetClientNumber("r1")
		colors[1] = self:GetClientNumber("g1")
		colors[2] = self:GetClientNumber("b1")
		colors[3] = self:GetClientNumber("r2")
		colors[4] = self:GetClientNumber("g2")
		colors[5] = self:GetClientNumber("b2")

		mydinamiclight:SetModel( "models/blackout.mdl" )
		mydinamiclight:SetPos( trace.HitPos )
		mydinamiclight:SetAmbSound(sound)
		mydinamiclight:SetTableColors(colors)
		mydinamiclight:SetLightSize(radius)
		mydinamiclight:SetLightAlternate(alternate)
		mydinamiclight:SetLightAlternateInterval(interval)
		mydinamiclight:SetBrightness(brigh)
		mydinamiclight:SetGlow(glow)
		mydinamiclight:SetGlowSize(glowsize)
		mydinamiclight:SetGlowIntensity(glowintensity)
		mydinamiclight:IsShining(true)
		mydinamiclight:SetmyOwner(ply)
		mydinamiclight:BindingNumpads(ply:EntIndex(), key)

        mydinamiclight.myBrightness = brigh
		mydinamiclight.myLightSize = radius
		mydinamiclight.myGlow = glow
		mydinamiclight.myGlowSize = glowsize
		mydinamiclight.myGlowIntensity = glowintensity

		mydinamiclight:Spawn()
		mydinamiclight:Activate()

		undo.Create("mydinamiclight");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mydinamiclight);
		undo.SetCustomUndoText("Undone Dinamic Light")
		undo.Finish();

		ply:AddCount( "DinamicLight", mydinamiclight )
		ply:AddCleanup( "DinamicLight", mydinamiclight )
				
		local index = ply:UniqueID()
		DinamicLight[ index ] 			= DinamicLight[ index ] or {}
		DinamicLight[ index ][1] 	= DinamicLight[ index ][1] or {}
		table.insert( DinamicLight[ index ][1], mydinamiclight )
		return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<<"})
	self:AddControl("Label", {Text = ""})
	local combobox = {Label = "Sound", MenuButton = "0", Options = {}}
	combobox.Options["None"] = {automatic_dinamiclight_sound = "0"}
	combobox.Options["Small Fire"] = {automatic_dinamiclight_sound = "1"}
	combobox.Options["Medium Fire"] = {automatic_dinamiclight_sound = "2"}
	combobox.Options["Big Fire"] = {automatic_dinamiclight_sound = "3"}
	combobox.Options["Police siren"] = {automatic_dinamiclight_sound = "4"}
	combobox.Options["Alien defense siren"] = {automatic_dinamiclight_sound = "5"}
	combobox.Options["Ambulance siren"] = {automatic_dinamiclight_sound = "6"}
	combobox.Options["Fire truck siren"] = {automatic_dinamiclight_sound = "7"}
	self:AddControl( "ComboBox", combobox )
	
	self:AddControl("Label", {Text = ""})
	self:AddControl( "Color",  { Label	= "#Color 1",
		Red			= "automatic_dinamiclight_r1",
		Green		= "automatic_dinamiclight_g1",
		Blue		= "automatic_dinamiclight_b1",
		ShowAlpha	= 0,
		ShowHSV		= 1,
		ShowRGB 	= 1,
		Multiplier	= 255 } )
	self:AddControl("Label", {Text = ""})
	self:AddControl( "Color",  { Label	= "#Color 2",
		Red			= "automatic_dinamiclight_r2",
		Green		= "automatic_dinamiclight_g2",
		Blue		= "automatic_dinamiclight_b2",
		ShowAlpha	= 0,
		ShowHSV		= 1,
		ShowRGB 	= 1,
		Multiplier	= 255 } )
	self:AddControl("Label", {Text = ""})
	self:AddControl("Label", {Text = "=======LIGHT SETTINGS======="})
	local combobox = {Label = "Dinamic light mode", MenuButton = "0", Options = {}}
	combobox.Options["Static"] = {automatic_dinamiclight_dinamic = "0"}
	combobox.Options["Gradual"] = {automatic_dinamiclight_dinamic = "1"}
	combobox.Options["Instantly"] = {automatic_dinamiclight_dinamic = "2"}
	self:AddControl( "ComboBox", combobox )
	self:AddControl("Slider", {Label = "#Tool.automatic_dinamiclight.changeinterval", min = 0.1, max = 120, Type = "Float", Command = "automatic_dinamiclight_changeinterval", Help = true})
	
	self:AddControl( "Slider",  { Label	= "#Brightness",
									Type	= "Float",
									Min		= 0,
									Max		= 10,
									Command = "automatic_dinamiclight_brightness" }	 )

	self:AddControl("Slider", {Label = "Light radius",
								min = 0,
								max = 500, 
								Type = "Integer", 
								Command = "automatic_dinamiclight_radius"})
	self:AddControl("Label", {Text = ""})
	self:AddControl("Label", {Text = "=========LIGHT GLOW========="})
	self:AddControl("CheckBox", {Label = "Glow", Type = "Integer", Command = "automatic_dinamiclight_glow"})
	self:AddControl("Slider", {Label = "Glow size", min = 10, max = 512, Type = "Integer", Command = "automatic_dinamiclight_glowsize"})	
	self:AddControl("Slider", {Label = "Glow intensity", min = 0, max = 255, Type = "Integer", Command = "automatic_dinamiclight_glowintensity"})	
	self:AddControl("Label", {Text = ""})
	self:AddControl("Label", {Text = "===========CONTROL=========="})
	self:AddControl("Numpad", {Label = "#Control by numpad", Command = "automatic_dinamiclight_key", ButtonSize = 22})	
end