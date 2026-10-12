--Source Code by TR@VIESO/Krinifes--
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Military Airstrike"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_Airstrike_model", "models/props_st/st_missile.mdl")
NewConVar("Automatic_Airstrike_jet", "models/props_vehicles/harrier.mdl")

TOOL.ClientConVar["direction"] = "0"
TOOL.ClientConVar["altitude"] = "6000"

TOOL.ClientConVar["amountmissilesmin"] = "1"
TOOL.ClientConVar["amountmissilesmax"] = "1"
TOOL.ClientConVar["airstrikeradius"] = "400"

TOOL.ClientConVar["activateradius"] = "0"
TOOL.ClientConVar["keyon"] = "0"
TOOL.ClientConVar["keyoff"] = "1"

TOOL.ClientConVar["airtime"] = "3"
TOOL.ClientConVar["jetsbypass"] = "0"
TOOL.ClientConVar["onlyjetspass"] = "0"

TOOL.ClientConVar["times"] = "1"
TOOL.ClientConVar["mininterval"] = "20"
TOOL.ClientConVar["maxinterval"] = "40"
TOOL.ClientConVar["deleteonfinish"] = "1"

NewConVar("Automatic_Airstrike_directorclass", "")
NewConVar("Automatic_Airstrike_directorname", "")
TOOL.ClientConVar["director"] = "0"
TOOL.ClientConVar["directornumber"] = "1"

if ( CLIENT ) then
	language.Add( "Tool.Automatic_Airstrike.name", "Military Missile Airstrikes" )
	language.Add( "Tool.Automatic_Airstrike.desc", "Launches Missiles at a specific point or NPC with the assigned key." )--Lanza Misiles en un punto especifico con la tecla asignada.
	language.Add( "Tool.Automatic_Airstrike.0", "Set orientation, missile type, etc, in the tool panel." )--Configura direccion, tipo de misil, etc, en el panel de la herramienta.

	language.Add( "Tool.Advanced_Paths.amountmissilesmin", "Min missiles" )--Minimun amount of missiles per attack
	language.Add( "Tool.Advanced_Paths.amountmissilesmin.help", "Minimun amount of missiles for each attack")

	language.Add( "Tool.Advanced_Paths.activateradius", "Player Radius" )---Activate per player in radius (0=disabled)
	language.Add( "Tool.Advanced_Paths.activateradius.help", "Activate by player in radius (0=disabled)")

	language.Add( "Tool.Advanced_Paths.amountmissilesmax", "Max missiles" )--Maximun amount of missiles per attack
	language.Add( "Tool.Advanced_Paths.amountmissilesmax.help", "Maximun amount of missiles for each attack")

	language.Add( "Tool.Advanced_Paths.times", "Attacks" )--Times the location will be attacked (0 = infinitely)
	language.Add( "Tool.Advanced_Paths.times.help", "Times the location will be attacked (0 = infinitely)")

	language.Add( "Tool.Advanced_Paths.mininterval", "Min Time" )--Minimum time between attacks
	language.Add( "Tool.Advanced_Paths.mininterval.help", "Minimum time between attacks")

	language.Add( "Tool.Advanced_Paths.maxinterval", "Max Time" )---Maximun time between attacks
	language.Add( "Tool.Advanced_Paths.maxinterval.help", "Maximun time between attacks")

	language.Add( "Tool.Advanced_Paths.directornumber", "Attacks" )---NPC number to attack (0 = all)
	language.Add( "Tool.Advanced_Paths.directornumber.help", "number of attacks on NPC (0 = infinitely)")
end

cleanup.Register( "auto_militaryairstrike" )

if SERVER then
   	local Miliairstrike = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Miliairstrike, save )
		
	end
	
	local function Restore( restore )
	
		Miliairstrike = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Miliairstrike", Save )
	saverestore.AddRestoreHook( "Miliairstrike", Restore )

function makeautoairstrike(activateradius,ply,model,jetmodel,direction,altitude,amountmissilesmin,amountmissilesmax,airstrikeradius,keyon,keyoff,airtime,jetsbypass,onlyjetspass,times,mininterval,maxinterval,deleteonfinish,auto_militaryairstrike,ent,director,directorclass,directorname,directornumber)
	auto_militaryairstrike:SetMissileModel( model )
	auto_militaryairstrike:SetJetModel( jetmodel )
	auto_militaryairstrike:SetDirection( direction )
	auto_militaryairstrike:SetAltitude( altitude )
	auto_militaryairstrike:SetAmountMissilesMin( amountmissilesmin )
	auto_militaryairstrike:SetAmountMissilesMax( amountmissilesmax )
	auto_militaryairstrike:SetAirstrikeRadius( airstrikeradius )
	auto_militaryairstrike:SetActivateInRadius( activateradius )
	auto_militaryairstrike:SetAirTime ( airtime )
	auto_militaryairstrike:SetJetsOn( jetsbypass ) 
	auto_militaryairstrike:SetOnlyJets( onlyjetspass )
	auto_militaryairstrike:SetTimes( times )
	auto_militaryairstrike:SetMinInterval( mininterval )
	auto_militaryairstrike:SetMaxInterval( maxinterval )
    auto_militaryairstrike:SetDeleteFinish( deleteonfinish )
    auto_militaryairstrike:SetJoinEntity( ent )
    auto_militaryairstrike:SetDirectorSettings(director, directorclass, directorname, directornumber)

    auto_militaryairstrike:BindingNumpads(ply:EntIndex(), keyon, keyoff)
end


function TOOL:LeftClick(trace)
	local ent
	if (trace.HitWorld) then
		ent = nil
	elseif IsValid(trace.Entity) then
		ent = trace.Entity
	else
		return false 
	end

	if (CLIENT) then
		return true 
	end

    self.hitpos = trace.HitPos
    self.hitpos = hitpos             

    local model = tblClientCMDs["Automatic_Airstrike_model"]:GetString()
    local jetmodel = tblClientCMDs["Automatic_Airstrike_jet"]:GetString()
	local direction = self:GetClientNumber("direction")
	local altitude = self:GetClientNumber("altitude")
	local amountmissilesmin = self:GetClientNumber("amountmissilesmin")
	local amountmissilesmax = self:GetClientNumber("amountmissilesmax")
	local airstrikeradius = self:GetClientNumber("airstrikeradius")
	local activateradius = self:GetClientNumber("activateradius")
	local keyon = self:GetClientNumber("keyon")
	local keyoff = self:GetClientNumber("keyoff")
    local airtime = self:GetClientNumber("airtime")
	local jetsbypass = self:GetClientNumber("jetsbypass")
	local onlyjetspass = self:GetClientNumber("onlyjetspass")
	local times = self:GetClientNumber("times")
	local mininterval = self:GetClientNumber("mininterval")
	local maxinterval = self:GetClientNumber("maxinterval")
	local deleteonfinish = self:GetClientNumber("deleteonfinish")

	local director = self:GetClientNumber("director")
	local directornumber = self:GetClientNumber("directornumber")
	local directorclass = tblClientCMDs["Automatic_Airstrike_directorclass"]:GetString()
    local directorname = tblClientCMDs["Automatic_Airstrike_directorname"]:GetString()

    local ply = self:GetOwner()

    if airtime <= 0 then
		ply:PrintMessage(3, "Error: The flight time can not be 0!")--El tiempo de vuelo no puede ser 0
		return
	elseif amountmissilesmin <= 0 then
		ply:PrintMessage(3, "Error: Missile quantity invalid!")--Cantidad de misiles inválida
		return
	elseif mininterval >= maxinterval then
		ply:PrintMessage(3, "Error: The minimum interval can not exceed or equal to the maximum interval!")--El tiempo minimo no puede exceder o igualar al tiempo maximo
		return 
	end

	if model == "models/props_st/st_missile.mdl" then
		if (amountmissilesmin != 1 || amountmissilesmax != 1) then
			ply:PrintMessage(3, "NOTE: Only one nuclear missile is allowed per attack.")--sólo un misil nuclear es permitido por ataque
			amountmissilesmin = 1
			amountmissilesmax = 1
		end
		if mininterval < 35 then
			mininterval = 35
		end
		if maxinterval < 36 then
			maxinterval = 36
		end
	end

	local auto_militaryairstrike = ents.Create("auto_militaryairstrike")
    self.auto_militaryairstrike = auto_militaryairstrike
    self.auto_militaryairstrike:SetPos(trace.HitPos)
    self.auto_militaryairstrike:SetAngles(Angle(0,ply:GetAngles().y,0))
    self.auto_militaryairstrike:SetPlayer(ply)
    makeautoairstrike(activateradius,ply,model,jetmodel,direction,altitude,amountmissilesmin,amountmissilesmax,airstrikeradius,keyon,keyoff,airtime,jetsbypass,onlyjetspass,times,mininterval,maxinterval,deleteonfinish,auto_militaryairstrike,ent,director,directorclass,directorname,directornumber)
    self.auto_militaryairstrike:Spawn()
	self.auto_militaryairstrike:Activate()

    self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)
	self.Weapon:SetNextSecondaryFire(CurTime() + 0.8)
	
	undo.Create("auto_militaryairstrike");
	undo.SetPlayer(self:GetOwner());
	undo.AddEntity(auto_militaryairstrike);
	undo.SetCustomUndoText("Undone Airstrike Point")
	undo.Finish();

    ply:AddCount( "Miliairstrike", auto_militaryairstrike )
	ply:AddCleanup( "Miliairstrike", auto_militaryairstrike )
		
	local index = ply:UniqueID()
	Miliairstrike[ index ] 			= Miliairstrike[ index ] or {}
	Miliairstrike[ index ][1] 	= Miliairstrike[ index ][1] or {}
	table.insert( Miliairstrike[ index ][1], auto_militaryairstrike )

    return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("Label", {Text = "===========MISSIL TYPE=========="})
	local model = vgui.Create( "PropSelect", self )
	model:SetConVar( "Automatic_Airstrike_model" )
	for k, v in pairs( list.Get( "AirtrikeMissiles" ) ) do
		model:AddModel( k )
	end
	self:AddItem( model )
	self:AddControl("Label", {Text = "The type of missile determines its impact strength, damage and radius of the explosion. CAUTION: The st_missile is nuclear bomb!"})

	self:AddControl("Label", {Text = "======JET MODEL AND SETTINGS========"})
	local model = vgui.Create( "PropSelect", self )
	model:SetConVar( "Automatic_Airstrike_jet" )
	for k, v in pairs( list.Get( "AirtrikeJets" ) ) do
		model:AddModel( k )
	end
	self:AddItem( model )
	self:AddControl("CheckBox", {Label = "Military jets flying over", Type = "Integer", Command = "Automatic_Airstrike_jetsbypass"})
	self:AddControl("CheckBox", {Label = "Only Military jets pass (No missiles)", Type = "Integer", Command = "Automatic_Airstrike_onlyjetspass"})
	

	self:AddControl("Label", {Text = "============ACTIVATION==========="})
	self:AddControl("Slider", {Label = "#Tool.Advanced_Paths.activateradius", min = 0, max = 10000, Type = "Integer", Command = "Automatic_Airstrike_activateradius", Help = true})
	self:AddControl("Numpad", {Label = "#Attack", Label2 = "#Stop", Command = "Automatic_Airstrike_keyon", Command2 = "Automatic_Airstrike_keyoff", ButtonSize = 22})
	

	self:AddControl("Label", {Text = "=============SETTINGS============"})
	local combobox1 = {Label = "Direction", MenuButton = "0", Options = {}}
	combobox1.Options["Attack from above and opposite"] = {Automatic_Airstrike_direction = "0"}
	combobox1.Options["Attack from above and back"] = {Automatic_Airstrike_direction = "1"}
	combobox1.Options["Attack directly from above"] = {Automatic_Airstrike_direction = "2"}
	self:AddControl( "ComboBox", combobox1 )
	self:AddControl("Slider", {Label = "Attack altitude", min = 1000, max = 8000, Type = "Integer", Command = "Automatic_Airstrike_altitude"})
	self:AddControl("Slider", {Label = "#Tool.Advanced_Paths.amountmissilesmin", min = 1, max = 15, Type = "Integer", Command = "Automatic_Airstrike_amountmissilesmin", Help = true})
	self:AddControl("Slider", {Label = "#Tool.Advanced_Paths.amountmissilesmax", min = 1, max = 15, Type = "Integer", Command = "Automatic_Airstrike_amountmissilesmax", Help = true})
	self:AddControl("Slider", {Label = "Bombing radius", min = 0, max = 8000, Type = "Integer", Command = "Automatic_Airstrike_airstrikeradius"})	
	self:AddControl("Slider", {Label = "Missile time flying", min = 0, max = 300, Type = "Integer", Command = "Automatic_Airstrike_airtime"})	
	self:AddControl("CheckBox", {Label = "Remove when attacks ends", Type = "Integer", Command = "Automatic_Airstrike_deleteonfinish"})
	
	
	self:AddControl("Label", {Text = "========NUMBER OF AIRSTRIKES========"})
	self:AddControl("Slider", {Label = "#Tool.Advanced_Paths.times", min = 0, max = 10, Type = "Integer", Command = "Automatic_Airstrike_times", Help = true})	
	self:AddControl("Slider", {Label = "#Tool.Advanced_Paths.mininterval", min = 10, max = 600, Type = "Integer", Command = "Automatic_Airstrike_mininterval", Help = true})	
	self:AddControl("Slider", {Label = "#Tool.Advanced_Paths.maxinterval", min = 20, max = 800, Type = "Integer", Command = "Automatic_Airstrike_maxinterval", Help = true})	


	self:AddControl("Label", {Text = "==========AIRSTRIKE DIRECTOR========"})
	self:AddControl("Label", {Text = "the airstrikes director will track NPCs identified with a class and a name to create airstrikes on top of them."})
	self:AddControl("CheckBox", {Label = "Airstrike Director", Type = "Integer", Command = "Automatic_Airstrike_director"})
	self:AddControl("TextBox", {Label = "NPC Target Class", MaxLength = 30, WaitForEnter = false, Command = "Automatic_Airstrike_directorclass"})
	self:AddControl("TextBox", {Label = "NPC Target Name", MaxLength = 30, WaitForEnter = false, Command = "Automatic_Airstrike_directorname"})
	self:AddControl("Slider", {Label = "#Tool.Advanced_Paths.directornumber", min = 0, max = 50, Type = "Integer", Command = "Automatic_Airstrike_directornumber", Help = true})


	self:AddControl("Label", {Text = "======TOOL REQUIREMENTS====="})
	self:AddControl("Label", {Text = ">>>BMS-CSS models MiniPack by TR@VIESO/Krinifes (for nuclear, harrier missiles, and jets models))"})
end

list.Set( "AirtrikeMissiles", "models/ill_hanger/vehicles/aim54.mdl", Vector( 0, 0, -11 ) )
list.Set( "AirtrikeMissiles", "models/ill_hanger/vehicles/aim7.mdl", Vector( 0, 0, -11 ) )
list.Set( "AirtrikeMissiles", "models/props_vehicles/harrier_bomb.mdl", Vector( 0, 0, -11 ) )
list.Set( "AirtrikeMissiles", "models/props_st/st_missile.mdl", Vector( 0, 0, -11 ) )

list.Set( "AirtrikeJets", "models/props_vehicles/harrier.mdl", Vector( 0, 0, -11 ) )
list.Set( "AirtrikeJets", "models/ill_hanger/vehicles/f16.mdl", Vector( 0, 0, -11 ) )
list.Set( "AirtrikeJets", "models/ill_hanger/vehicles/av.mdl", Vector( 0, 0, -11 ) )
list.Set( "AirtrikeJets", "models/COD4/mig29.mdl", Vector( 0, 0, -11 ) )

