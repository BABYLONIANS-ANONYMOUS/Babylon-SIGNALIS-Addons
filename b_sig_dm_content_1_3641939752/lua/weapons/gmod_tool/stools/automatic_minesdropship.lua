--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Dropship Mines"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_MinesDropship_dropship", "")
TOOL.ClientConVar["fireon"] = "0"
TOOL.ClientConVar["fireoff"] = "0"
TOOL.ClientConVar["counts"] = "0"
TOOL.ClientConVar["time"] = "0"
TOOL.ClientConVar["mintime"] = "0"
TOOL.ClientConVar["maxtime"] = "1"
TOOL.ClientConVar["mines"] = "3"
TOOL.ClientConVar["minmines"] = "0"
TOOL.ClientConVar["maxmines"] = "1"
TOOL.ClientConVar["defaultinterval"] = "1"
TOOL.ClientConVar["interval"] = "0"

if ( CLIENT ) then
	language.Add( "Tool.Automatic_MinesDropship.name", "Automatic DropShip Mines Tool" )
	language.Add( "Tool.Automatic_MinesDropship.desc", "Generates a mine trigger from a specific dropship." )--Genera un disparador de minas de una dropship especifica
	language.Add( "Tool.Automatic_MinesDropship.0", "Appoints the dropship in the tool menu." )--Nombra a la dropship en el menu de la herramienta

	language.Add( "Tool.Automatic_MinesDropship.time", "Time" )--Static time between attacks
	language.Add( "Tool.Automatic_MinesDropship.time.help", "Static time between mine deployments (0 = Use Min time/Max time)")

	language.Add( "Tool.Automatic_MinesDropship.mintime", "Min time" )---Static time between shots
	language.Add( "Tool.Automatic_MinesDropship.mintime.help", "Minimun time between mine deployments")

	language.Add( "Tool.Automatic_MinesDropship.maxtime", "Max time" )--
	language.Add( "Tool.Automatic_MinesDropship.maxtime.help", "Maximun time between mine deployments")--

	language.Add( "Tool.Automatic_MinesDropship.counts", "Deployments" )--
	language.Add( "Tool.Automatic_MinesDropship.counts.help", "Number of mine deployments")

	language.Add( "Tool.Automatic_MinesDropship.mines", "Mines amount" )--
	language.Add( "Tool.Automatic_MinesDropship.mines.help", "Amount mines per deployments (0 = Use Min/Max amounts)")

	language.Add( "Tool.Automatic_MinesDropship.minmines", "Min. Mines" )
	language.Add( "Tool.Automatic_MinesDropship.minmines.help", "Amount of minimum mines per deployments")

	language.Add( "Tool.Automatic_MinesDropship.maxmines", "Max. Mines" )--
	language.Add( "Tool.Automatic_MinesDropship.maxmines.help", "Amount of maximum mines per deployments") ---Number of maximum mines per launches

	language.Add( "Tool.Automatic_MinesDropship.interval", "Custom interval" )--
	language.Add( "Tool.Automatic_MinesDropship.interval.help", "Custom interval between mines") ---Custom interval between mines

end

cleanup.Register( "mydropminescontrol" )

if SERVER then
        local Dropmines = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Dropmines, save )
		
	end
	
	local function Restore( restore )
	
		Dropmines = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Dropmines", Save )
	saverestore.AddRestoreHook( "Dropmines", Restore )

function makedropminescontrol(ply,mydropminescontrol,dropname,fireon,fireoff,counts,time,mintime,maxtime,mines,minmines,maxmines,defaultinterval,interval)

	mydropminescontrol:SetDropship( dropname )
	mydropminescontrol:SetTime ( time )
	mydropminescontrol:SetCounts( counts )
	mydropminescontrol:SetMinTime( mintime )
	mydropminescontrol:SetMaxTime( maxtime )
	mydropminescontrol:SetMines( mines )
	mydropminescontrol:SetMinMines( minmines )
	mydropminescontrol:SetMaxMines( maxmines )
	mydropminescontrol:SetDefaultInterval( defaultinterval )
	mydropminescontrol:SetInterval( interval )

	mydropminescontrol:BindingNumpads(ply:EntIndex(), fireon, fireoff)   
end


function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end

		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		local mintime = self:GetClientNumber("mintime")
                local maxtime = self:GetClientNumber("maxtime")
		local time = self:GetClientNumber("time")
		local minmines = self:GetClientNumber("minmines")
		local maxmines = self:GetClientNumber("maxmines")
		local mines = self:GetClientNumber("mines")
		local defaultinterval = self:GetClientNumber("defaultinterval")
		local interval = self:GetClientNumber("interval")

		if time == 0 then
		 if mintime >= maxtime  then
		    ply:PrintMessage(HUD_PRINTTALK, "Error: The minimum time can not exceed or equal to the maximum time")--El tiempo minimo no puede exceder o igualar al tiempo maximo
			return
		 end
		end
		if mines == 0 then
		 if minmines >= maxmines then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Minimum mines can not exceed or equalize maximum mines")--Las minas minimas no pueden exceder o igualar a las minas maximas
			return
		 end
		end

		if defaultinterval == 0 then
		 if time == 0 then
		  if mines == 0 then
		     if (interval*maxmines) >= mintime then
			ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between the maximum mines exceeds the minimum time between attacks.")--El intervalo sumado entre las minas maximas supera el tiempo minimo entre ataques
			return
		     end
		  else
		     if (interval*mines) >= mintime then
		        ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between mines exceeds the minimum time between attacks.")--El intervalo sumado entre minas supera el tiempo minimo entre ataques
			return
		     end
		  end
		 else
		  if mines == 0 then
		    if (interval*maxmines) >= time then
		        ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between the maximum mines exceeds the static time between attacks.")--El intervalo sumado entre las minas maximas supera el tiempo fijo entre ataques
			return
		    end
		  else
		    if (interval*mines) >= time then
			ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between mines exceeds the static time between attacks.")--El intervalo sumado entre minas supera el tiempo fijo entre ataques
			return
		    end
		  end
		 end
		end

                self.hitpos = trace.HitPos
                self.hitpos = hitpos             
                     
		local dropname = tblClientCMDs["Automatic_MinesDropship_dropship"]:GetString()
	    local fireon = self:GetClientNumber("fireon")
		local fireoff = self:GetClientNumber("fireoff")
		local counts = self:GetClientNumber("counts")

		local mydropminescontrol = ents.Create("dropminescontrol")
		mydropminescontrol:SetPos(trace.HitPos + Vector(0,0,12))
		mydropminescontrol:SetAngles(ply:GetAngles())

		makedropminescontrol(ply,mydropminescontrol,dropname,fireon,fireoff,counts,time,mintime,maxtime,mines,minmines,maxmines,defaultinterval,interval)

		mydropminescontrol:Spawn()
	        mydropminescontrol:Activate()

                self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mydropminescontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mydropminescontrol);
		undo.SetCustomUndoText("Undone Automatic Dropship Mines")
		undo.Finish();

                ply:AddCount( "Dropmines", mydropminescontrol )
		ply:AddCleanup( "Dropmines", mydropminescontrol )
		
		local index = ply:UniqueID()
		Dropmines[ index ] 			= Dropmines[ index ] or {}
		Dropmines[ index ][1] 	= Dropmines[ index ][1] or {}
		table.insert( Dropmines[ index ][1], mydropminescontrol )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "Dropship name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_MinesDropship_dropship"})
	self:AddControl("Numpad", {Label = "#Activate launches", Label2 = "#Stop launches", Command = "Automatic_MinesDropship_fireon", Command2 = "Automatic_MinesDropship_fireoff", ButtonSize = 22})--Activar lanzamientos , Detener lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.time", min = 0, max = 60, Type = "Integer", Command = "Automatic_MinesDropship_time", Help = true})--Tiempo fijo entre lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.mintime", min = 0, max = 60, Type = "Integer", Command = "Automatic_MinesDropship_mintime", Help = true})--Tiempo minimo entre lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.maxtime", min = 0, max = 60, Type = "Integer", Command = "Automatic_MinesDropship_maxtime", Help = true})--Tiempo maximo entre lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.counts", min = 0, max = 60, Type = "Integer", Command = "Automatic_MinesDropship_counts", Help = true})--Cantidad de lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.mines", min = 0, max = 20, Type = "Integer", Command = "Automatic_MinesDropship_mines", Help = true})--Cantidad de minas por lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.minmines", min = 0, max = 20, Type = "Integer", Command = "Automatic_MinesDropship_minmines", Help = true})--Cantidad de minas minimas por lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.maxmines", min = 0, max = 20, Type = "Integer", Command = "Automatic_MinesDropship_maxmines", Help = true})--Cantidad de minas maximas por lanzamientos
	self:AddControl("CheckBox", {Label = "Default interval between mines?", Command = "Automatic_MinesDropship_defaultinterval"})--Intervalos entre minas default
	self:AddControl("Slider", {Label = "#Tool.Automatic_MinesDropship.interval", min = 0, max = 10, Type = "Float", Command = "Automatic_MinesDropship_interval", Help = true})--Intervalo entre minas personalizado
end