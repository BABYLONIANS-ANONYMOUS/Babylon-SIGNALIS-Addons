--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Explosive Cars Tool"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_ExplosiveCar_model", "models/props_vehicles/car004a_physics.mdl")
TOOL.ClientConVar["skin"] = "1"
TOOL.ClientConVar["alarms"] = "1"
TOOL.ClientConVar["lights"] = "1"

if ( CLIENT ) then
	language.Add( "Tool.Automatic_ExplosiveCar.name", "Explosive Car Tool" )
	language.Add( "Tool.Automatic_ExplosiveCar.desc", "Creates cars that can explode if damaged." )--Crea carros que pueden explotar si son dañados.
	language.Add( "Tool.Automatic_ExplosiveCar.0", "Choose the model and skin in the tool's menu." )--Elije el modelo y el skin en el menu de la herramienta.
end

cleanup.Register( "myexplosivecar" )

if SERVER then
    local ExplosiveCar = {}
	
	local function Save( save )
		saverestore.WriteTable( ExplosiveCar, save )
	end
	
	local function Restore( restore )
		ExplosiveCar = saverestore.ReadTable( restore )
	end
	
	saverestore.AddSaveHook( "ExplosiveCar", Save )
	saverestore.AddRestoreHook( "ExplosiveCar", Restore )

	function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end
		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		self.hitpos = trace.HitPos           
		                        
		local model = tblClientCMDs["Automatic_ExplosiveCar_model"]:GetString()
		local skinc = self:GetClientNumber("skin")
		local soundalarm = self:GetClientNumber("alarms")
		local lightalarm = self:GetClientNumber("lights")
		local myexplosivecar = ents.Create("ent_explosivecar")
		myexplosivecar:SetModel( model )
		myexplosivecar:SetPos(self.hitpos+Vector(0,0,25))
		myexplosivecar:SetAngles( Angle( 0,ply:GetAngles().y,0 ) )
		myexplosivecar:SetSkinColor(skinc)
		myexplosivecar:SetAlarmSound(soundalarm)
		myexplosivecar:SetAlarmLight(lightalarm)
		myexplosivecar:Spawn()
		myexplosivecar:Activate()

		undo.Create("myexplosivecar");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myexplosivecar);
		undo.SetCustomUndoText("Undone Explosive Car")
		undo.Finish();

		ply:AddCount( "ExplosiveCar", myexplosivecar )
		ply:AddCleanup( "ExplosiveCar", myexplosivecar )
				
		local index = ply:UniqueID()
		ExplosiveCar[ index ] 			= ExplosiveCar[ index ] or {}
		ExplosiveCar[ index ][1] 	= ExplosiveCar[ index ][1] or {}
		table.insert( ExplosiveCar[ index ][1], myexplosivecar )
		return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<<<<"})
	local model = vgui.Create( "PropSelect", self )
		model:SetConVar( "Automatic_ExplosiveCar_model" )
		for k, v in pairs( list.Get( "CarsModels" ) ) do
			model:AddModel( k )
		end
	self:AddItem( model )
	local combobox1 = {Label = "Skin Color", MenuButton = "0", Options = {}}
		combobox1.Options["Color 1"] = {Automatic_ExplosiveCar_skin = "1"}
		combobox1.Options["Color 2"] = {Automatic_ExplosiveCar_skin = "2"}
		combobox1.Options["Color 3"] = {Automatic_ExplosiveCar_skin = "3"}
		combobox1.Options["Color 4"] = {Automatic_ExplosiveCar_skin = "4"}
		combobox1.Options["Color 5"] = {Automatic_ExplosiveCar_skin = "5"}
		combobox1.Options["Color 6"] = {Automatic_ExplosiveCar_skin = "6"}
	self:AddControl("ComboBox", combobox1)
	self:AddControl("CheckBox", {Label = "Alarm sounds", Type = "Integer", Command = "Automatic_ExplosiveCar_alarms"})
	self:AddControl("CheckBox", {Label = "Alarm lights", Type = "Integer", Command = "Automatic_ExplosiveCar_lights"})
	self:AddControl("Label", {Text = "=========TOOL REQUIREMENTS========="})
	self:AddControl("Label", {Text = ">>>BMS-CSS MiniPack models by TR@VIESO/Krinifes (for vehicles models))"})
end

list.Set( "CarsModels", "models/props_vehicles/car004a_physics.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/rena_crysis2/civil_car_d.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/rena_crysis2/civil_car_a.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/rena_crysis2/civil_car_c.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/rena_crysis2/civil_car_e.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/rena_crysis2/semi_truck.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/props_vehicles/hummer.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/props_vehicles/m35woodback.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/props_vehicles/jeep01.mdl", Vector( 0, 0, -11 ) )
list.Set( "CarsModels", "models/props_vehicles/crownvic_static.mdl", Vector( 0, 0, -11 ) )
