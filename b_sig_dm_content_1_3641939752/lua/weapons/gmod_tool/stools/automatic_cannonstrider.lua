--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Strider Cannon"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_CannonStrider_strider", "")
NewConVar("Automatic_CannonStrider_target", "")
TOOL.ClientConVar["targetplayer"] = "0"
TOOL.ClientConVar["percentactivate"] = "0"
TOOL.ClientConVar["fireon"] = "0"
TOOL.ClientConVar["fireoff"] = "0"
TOOL.ClientConVar["counts"] = "0"
TOOL.ClientConVar["time"] = "0"
TOOL.ClientConVar["mintime"] = "0"
TOOL.ClientConVar["maxtime"] = "1"



cleanup.Register( "mycannoncontrol" )

if SERVER then
        local Cannon = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Cannon, save )
		
	end
	
	local function Restore( restore )
	
		Cannon = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Cannon", Save )
	saverestore.AddRestoreHook( "Cannon", Restore )

function makecannoncontrol(ply,mycannoncontrol,stridername,percentactivate,targetname,targetply,fireon,fireoff,counts,time,mintime,maxtime)
	mycannoncontrol:SetStrider( stridername )
	mycannoncontrol:SetTarget( targetname )
	mycannoncontrol:SetTargetPlayer( targetply )
	mycannoncontrol:SetPercent ( percentactivate )
	mycannoncontrol:SetTime ( time )
	mycannoncontrol:SetCounts( counts )
	mycannoncontrol:SetMinTime( mintime )
	mycannoncontrol:SetMaxTime( maxtime )

	mycannoncontrol:BindingNumpads(ply:EntIndex(), fireon, fireoff)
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

		if time <= 5 then
		  	time = 5
		  	if mintime <= 5 || maxtime <= 5 then
		  		ply:PrintMessage(HUD_PRINTTALK, "Error: The time can not less to 6")--Los tiempos no pueden ser menores a 6
				return
			end
		  	if mintime >= maxtime  then
		    	ply:PrintMessage(HUD_PRINTTALK, "Error: The minimum time can not exceed or equal to the maximum time")--El tiempo minimo no puede exceder o igualar al tiempo maximo
				return
		 	end
		end

                self.hitpos = trace.HitPos
                self.hitpos = hitpos             
                         
		local stridername = tblClientCMDs["Automatic_CannonStrider_strider"]:GetString()
		local targetname = tblClientCMDs["Automatic_CannonStrider_target"]:GetString()
		local targetply = self:GetClientNumber("targetplayer")
		local fireon = self:GetClientNumber("fireon")
		local fireoff = self:GetClientNumber("fireoff")
		local counts = self:GetClientNumber("counts")

		local mycannoncontrol = ents.Create("cannoncontrol")
		mycannoncontrol:SetPos(trace.HitPos + Vector(0,0,12))
		mycannoncontrol:SetAngles(ply:GetAngles())

		makecannoncontrol(ply,mycannoncontrol,stridername,percentactivate,targetname,targetply,fireon,fireoff,counts,time,mintime,maxtime)

		mycannoncontrol:Spawn()
	        mycannoncontrol:Activate()

                self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mycannoncontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mycannoncontrol);
		undo.SetCustomUndoText("Undone Automatic FireCannon Strider ")
		undo.Finish();

                ply:AddCount( "Cannon", mycannoncontrol )
		ply:AddCleanup( "Cannon", mycannoncontrol )
		
		local index = ply:UniqueID()
		Cannon[ index ] 			= Cannon[ index ] or {}
		Cannon[ index ][1] 	= Cannon[ index ][1] or {}
		table.insert( Cannon[ index ][1], mycannoncontrol )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "Strider name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_CannonStrider_strider"})--Nombre del strider
	self:AddControl("TextBox", {Label = "Objetive name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_CannonStrider_target"})--Nombre del objetivo
	self:AddControl("CheckBox", {Label = "Shoot players", Type = "Integer", Command = "Automatic_CannonStrider_targetplayer"})--Disparar a jugadores
	self:AddControl("Slider", {Label = "#Tool.Automatic_CannonStrider.percentactivate", min = 0, max = 100, Type = "Integer", Command = "Automatic_CannonStrider_percentactivate", Help = true})--Porcentaje de activacion (0% - 100%)
	self:AddControl("Numpad", {Label = "#Fire", Label2 = "#Stop", Command = "Automatic_CannonStrider_fireon", Command2 = "Automatic_CannonStrider_fireoff", ButtonSize = 22})-- Fuego , Alto el fuego
	self:AddControl("Slider", {Label = "#Tool.Automatic_CannonStrider.time", min = 5, max = 60, Type = "Integer", Command = "Automatic_CannonStrider_time", Help = true})--Tiempo fijo entre disparos
	self:AddControl("Slider", {Label = "#Tool.Automatic_CannonStrider.mintime", min = 6, max = 60, Type = "Integer", Command = "Automatic_CannonStrider_mintime", Help = true})--Tiempo minimo entre disparos
	self:AddControl("Slider", {Label = "#Tool.Automatic_CannonStrider.maxtime", min = 6, max = 60, Type = "Integer", Command = "Automatic_CannonStrider_maxtime", Help = true})--Tiempo maximo entre disparos
	self:AddControl("Slider", {Label = "#Tool.Automatic_CannonStrider.counts", min = 1, max = 60, Type = "Integer", Command = "Automatic_CannonStrider_counts", Help = true})--Cantidad de repeticiones
end

if ( CLIENT ) then
	language.Add( "Tool.Automatic_CannonStrider.name", "Automatic Cannon Strider Tool" )
	language.Add( "Tool.Automatic_CannonStrider.desc", "Generates a cannon trigger from a specific Strider." )--Genera un disparador de cannon de una Strider especifica.
	language.Add( "Tool.Automatic_CannonStrider.0", "Appoints the strider and his goal in the tool menu." )--Nombra a la strider y a su objetivo en el menu de la herramienta.

	language.Add( "Tool.Automatic_CannonStrider.percentactivate", "HP Percentage" )--Activation percentage (0% - 100%) Activacion por porcetaje de vida restante (No Numpad)
	language.Add( "Tool.Automatic_CannonStrider.percentactivate.help", "Activation by percentage of remaining hp (No Numpad). 0% is deactivated, 100% is activated instantaneously (0% - 100%)") ---0% es desactivado, 100% es activar instantaneamente

	language.Add( "Tool.Automatic_CannonStrider.time", "Static time" )--
	language.Add( "Tool.Automatic_CannonStrider.time.help", "Static time between shots (5 = Disable static time)")

	language.Add( "Tool.Automatic_CannonStrider.mintime", "Min time" )
	language.Add( "Tool.Automatic_CannonStrider.mintime.help", "Minimun time between shots")

	language.Add( "Tool.Automatic_CannonStrider.maxtime", "Max time" )--
	language.Add( "Tool.Automatic_CannonStrider.maxtime.help", "Maximun time between shots") ---Number of maximum mines per launches

	language.Add( "Tool.Automatic_CannonStrider.counts", "Repetitions" )--
	language.Add( "Tool.Automatic_CannonStrider.counts.help", "Amount of repetitions") ---Custom interval between mines
end