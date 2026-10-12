--Source Code by TR@VIESO/Krinifes--
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Gunship AirStrike"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_AirStrikeGunship_gunship", "")
NewConVar("Automatic_AirStrikeGunship_target", "")
TOOL.ClientConVar["targetplayer"] = "0"
TOOL.ClientConVar["percentactivate"] = "0"
TOOL.ClientConVar["fireon"] = "0"
TOOL.ClientConVar["fireoff"] = "0"
TOOL.ClientConVar["counts"] = "0"
TOOL.ClientConVar["time"] = "0"
TOOL.ClientConVar["mintime"] = "0"
TOOL.ClientConVar["maxtime"] = "1"

if ( CLIENT ) then

	language.Add( "Tool.Automatic_AirStrikeGunship.name", "Automatic AirStrike Gunship Tool" )
	language.Add( "Tool.Automatic_AirStrikeGunship.desc", "It generates a laser trigger from a specific gunship." )--Genera un disparador del laser de una gunship especifica
	language.Add( "Tool.Automatic_AirStrikeGunship.0", "Appoints the Gunship and its target in the tool menu." )--Nombra a la Gunship y a su objetivo en el menu de la herramienta

	language.Add( "Tool.Automatic_AirStrikeGunship.percentactivate", "HP Percentage" )--Activation percentage (0% - 100%) Activacion por porcetaje de vida restante (No Numpad)
	language.Add( "Tool.Automatic_AirStrikeGunship.percentactivate.help", "Activation by percentage of remaining hp (No Numpad). 0% is deactivated, 100% is activated instantaneously (0% - 100%)") ---0% es desactivado, 100% es activar instantaneamente

	language.Add( "Tool.Automatic_AirStrikeGunship.time", "Static time" )---Static time between shots
	language.Add( "Tool.Automatic_AirStrikeGunship.time.help", "Static time between laser shots, so that the attacks are at a constant rate (0 = Use Min/Max Time)")

	language.Add( "Tool.Automatic_AirStrikeGunship.mintime", "Min time" )--Minimun time between shots
	language.Add( "Tool.Automatic_AirStrikeGunship.mintime.help", "Minimun time between laser shots")

	language.Add( "Tool.Automatic_AirStrikeGunship.maxtime", "Max time" )---Maximum time between shots
	language.Add( "Tool.Automatic_AirStrikeGunship.maxtime.help", "Maximum time between laser shots")

	language.Add( "Tool.Automatic_AirStrikeGunship.counts", "Repetitions" )--Amount of repetitions
	language.Add( "Tool.Automatic_AirStrikeGunship.counts.help", "Repetitions laser amount")
end

cleanup.Register( "myairstrikecontrol" )

if SERVER then
        local Airstrike = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Airstrike, save )
		
	end
	
	local function Restore( restore )
	
		Airstrike = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Airstrike", Save )
	saverestore.AddRestoreHook( "Airstrike", Restore )

function makeairstrikecontrol(ply,myairstrikecontrol,gunshipname,percentactivate,targetname,targetply,fireon,fireoff,counts,time,mintime,maxtime)

	myairstrikecontrol:SetGunship( gunshipname )
	myairstrikecontrol:SetTargetName( targetname )
	myairstrikecontrol:SetTargetPlayer( targetply )
	myairstrikecontrol:SetPercent ( percentactivate )
	myairstrikecontrol:SetTime ( time )
	myairstrikecontrol:SetCounts( counts )
	myairstrikecontrol:SetMinTime( mintime )
	myairstrikecontrol:SetMaxTime( maxtime )

	myairstrikecontrol:BindingNumpads(ply:EntIndex(), fireon, fireoff)
end


function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end

		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		local time = self:GetClientNumber("time")
		local mintime = self:GetClientNumber("mintime")
        local maxtime = self:GetClientNumber("maxtime")
		local percentactivate = self:GetClientNumber("percentactivate")

		if percentactivate > 100 || percentactivate < 0 then
		   ply:PrintMessage(HUD_PRINTTALK, "Error: The Percentage can only be from 0 to 100 (0 = disable percentage)")--El Porcentaje solo puede ser de 0 a 100 (0 = desactivar porcentaje)
		   return
		end		

		if time == 0 then
		  if mintime >= maxtime  then
		        ply:PrintMessage(HUD_PRINTTALK, "Error: The minimum time can not exceed or equal to the maximum time")--El tiempo minimo no puede exceder o igualar al tiempo maximo
			return
		  end
		end

                self.hitpos = trace.HitPos
                self.hitpos = hitpos             
                         
		local gunshipname = tblClientCMDs["Automatic_AirStrikeGunship_gunship"]:GetString()
		local targetname = tblClientCMDs["Automatic_AirStrikeGunship_target"]:GetString()
		local targetply = self:GetClientNumber("targetplayer")
		local fireon = self:GetClientNumber("fireon")
		local fireoff = self:GetClientNumber("fireoff")
		local counts = self:GetClientNumber("counts")

		local myairstrikecontrol = ents.Create("airstrikecontrol")
		myairstrikecontrol:SetPos(trace.HitPos + Vector(0,0,12))
		myairstrikecontrol:SetAngles(ply:GetAngles())

		makeairstrikecontrol(ply,myairstrikecontrol,gunshipname,percentactivate,targetname,targetply,fireon,fireoff,counts,time,mintime,maxtime)

		myairstrikecontrol:Spawn()
	    myairstrikecontrol:Activate()

        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myairstrikecontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myairstrikecontrol);
		undo.SetCustomUndoText("Undone Automatic AirStrike Gunship")
		undo.Finish();

                ply:AddCount( "Airstrike", myairstrikecontrol )
		ply:AddCleanup( "Airstrike", myairstrikecontrol )
		
		local index = ply:UniqueID()
		Airstrike[ index ] 			= Airstrike[ index ] or {}
		Airstrike[ index ][1] 	= Airstrike[ index ][1] or {}
		table.insert( Airstrike[ index ][1], myairstrikecontrol )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "Gunship name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_AirStrikeGunship_gunship"})--Nombre del gunship
	self:AddControl("TextBox", {Label = "Objective name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_AirStrikeGunship_target"})--Nombre del objetivo
	self:AddControl("CheckBox", {Label = "Shoot players", Type = "Integer", Command = "Automatic_AirStrikeGunship_targetplayer"})--Disparar a jugadores
	
	self:AddControl("Label", {Text = "============ACTIVATION==========="})
	self:AddControl("Slider", {Label = "#Tool.Automatic_AirStrikeGunship.percentactivate", min = 0, max = 100, Type = "Integer", Command = "Automatic_AirStrikeGunship_percentactivate", Help = true})--Porcentaje de activacion (0% - 100%)
	self:AddControl("Numpad", {Label = "#Fire", Label2 = "#Stop the fire", Command = "Automatic_AirStrikeGunship_fireon", Command2 = "Automatic_AirStrikeGunship_fireoff", ButtonSize = 22})--Fuego , Alto el fuego
	self:AddControl("Slider", {Label = "#Tool.Automatic_AirStrikeGunship.time", min = 0, max = 60, Type = "Integer", Command = "Automatic_AirStrikeGunship_time", Help = true})--Tiempo fijo entre disparos
	self:AddControl("Slider", {Label = "#Tool.Automatic_AirStrikeGunship.mintime", min = 0, max = 60, Type = "Integer", Command = "Automatic_AirStrikeGunship_mintime", Help = true})--Tiempo minimo entre disparos
	self:AddControl("Slider", {Label = "#Tool.Automatic_AirStrikeGunship.maxtime", min = 0, max = 60, Type = "Integer", Command = "Automatic_AirStrikeGunship_maxtime", Help = true})--Tiempo maximo entre disparos
	self:AddControl("Slider", {Label = "#Tool.Automatic_AirStrikeGunship.counts", min = 0, max = 60, Type = "Integer", Command = "Automatic_AirStrikeGunship_counts", Help = true})--Cantidad de repeticiones
end