--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Helicopter Bombs"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_BombsHelicopter_helicopter", "")
TOOL.ClientConVar["percentactivate"] = "0"
TOOL.ClientConVar["fireon"] = "0"
TOOL.ClientConVar["fireoff"] = "0"
TOOL.ClientConVar["counts"] = "0"
TOOL.ClientConVar["time"] = "0"
TOOL.ClientConVar["mintime"] = "0"
TOOL.ClientConVar["maxtime"] = "1"
TOOL.ClientConVar["bombs"] = "3"
TOOL.ClientConVar["minbombs"] = "0"
TOOL.ClientConVar["maxbombs"] = "1"
TOOL.ClientConVar["bombsinterval"] = "1.0"

cleanup.Register( "myhelibombcontrol" )

if SERVER then
        local Helibombs = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Helibombs, save )
		
	end
	
	local function Restore( restore )
	
		Helibombs = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Helibombs", Save )
	saverestore.AddRestoreHook( "Helibombs", Restore )

function makehelibombcontrol(ply,myhelibombcontrol,heliname,percentactivate,fireon,fireoff,counts,time,mintime,maxtime,bombs,minbombs,maxbombs,interval)

	myhelibombcontrol:SetHelicopter( heliname )
	myhelibombcontrol:SetPercent ( percentactivate )
	myhelibombcontrol:SetTime ( time )
	myhelibombcontrol:SetCounts( counts )
	myhelibombcontrol:SetMinTime( mintime )
	myhelibombcontrol:SetMaxTime( maxtime )
	myhelibombcontrol:SetBombs( bombs )
	myhelibombcontrol:SetMinBombs( minbombs )
	myhelibombcontrol:SetMaxBombs( maxbombs )
	myhelibombcontrol:SetInterval ( interval )
	myhelibombcontrol:BindingNumpads(ply:EntIndex(), fireon, fireoff)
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
		local minbombs = self:GetClientNumber("minbombs")
		local maxbombs = self:GetClientNumber("maxbombs")
		local interval = self:GetClientNumber("bombsinterval")
		local bombs = self:GetClientNumber("bombs")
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
		if bombs == 0 then
		 if minbombs >= maxbombs then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Minimum bombs can not exceed or equal to the maximum bombs")--Las bombas minimas no pueden exceder o igualar a las bombas maximas
			return
		 end
		end


		if time == 0 then
		  if bombs == 0 then
		     if (interval*maxbombs) >= mintime then
				ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between the maximum bombs exceeds the minimum time between attacks.")--El intervalo sumado entre las bombas maximas supera el tiempo minimo entre ataques
			return
		     end
		  else
		     if (interval*bombs) >= mintime then
		        ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between bombs exceeds the minimum time between attacks.")--El intervalo sumado entre bombas supera el tiempo minimo entre ataques
			return
		     end
		  end
		else
		  if bombs == 0 then
		    if (interval*maxbombs) >= time then
		        ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between maximum bombs exceeds the static time between attacks.")--El intervalo sumado entre bombas maximas supera el tiempo fijo entre ataques.
			return
		    end
		  else
		    if (interval*bombs) >= time then
			ply:PrintMessage(HUD_PRINTTALK, "Error: The summed interval between bombs exceeds the static time between attacks.")--El intervalo sumado entre bombas supera el tiempo fijo entre ataques.
			return
		    end
		  end
		end

                self.hitpos = trace.HitPos
                self.hitpos = hitpos             
                     
		local heliname = tblClientCMDs["Automatic_BombsHelicopter_helicopter"]:GetString()
	        local fireon = self:GetClientNumber("fireon")
		local fireoff = self:GetClientNumber("fireoff")
		local counts = self:GetClientNumber("counts")

		local myhelibombcontrol = ents.Create("helibombcontrol")
		myhelibombcontrol:SetPos(trace.HitPos + Vector(0,0,12))
		myhelibombcontrol:SetAngles(ply:GetAngles())

		makehelibombcontrol(ply,myhelibombcontrol,heliname,percentactivate,fireon,fireoff,counts,time,mintime,maxtime,bombs,minbombs,maxbombs,interval)

		myhelibombcontrol:Spawn()
	        myhelibombcontrol:Activate()

                self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myhelibombcontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myhelibombcontrol);
		undo.SetCustomUndoText("Undone Automatic Heli Bombs")
		undo.Finish();

                ply:AddCount( "Helibombs", myhelibombcontrol )
		ply:AddCleanup( "Helibombs", myhelibombcontrol )
		
		local index = ply:UniqueID()
		Helibombs[ index ] 			= Helibombs[ index ] or {}
		Helibombs[ index ][1] 	= Helibombs[ index ][1] or {}
		table.insert( Helibombs[ index ][1], myhelibombcontrol )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<<<<"})
	self:AddControl("TextBox", {Label = "Helicopter name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_BombsHelicopter_helicopter"})--Nombre del helicoptero
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.percentactivate", min = 0, max = 100, Type = "Integer", Command = "Automatic_BombsHelicopter_percentactivate", Help = true})
	self:AddControl("Numpad", {Label = "#Start", Label2 = "#Stop", Command = "Automatic_BombsHelicopter_fireon", Command2 = "Automatic_BombsHelicopter_fireoff", ButtonSize = 22})-- Comenzar lanzamientos , Detener lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.time", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsHelicopter_time", Help = true})--Tiempo fijo entre ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.mintime", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsHelicopter_mintime", Help = true})--Tiempo minimo entre ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.maxtime", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsHelicopter_maxtime", Help = true})--Tiempo maximo entre ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.counts", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsHelicopter_counts", Help = true})--Cantidad de ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.bombs", min = 0, max = 20, Type = "Integer", Command = "Automatic_BombsHelicopter_bombs", Help = true})--Cantidad de bombas por ataque
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.minbombs", min = 0, max = 20, Type = "Integer", Command = "Automatic_BombsHelicopter_minbombs", Help = true})--Cantidad de bombas minimas por ataque
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.maxbombs", min = 0, max = 20, Type = "Integer", Command = "Automatic_BombsHelicopter_maxbombs", Help = true})--Cantidad de bombas maximas por ataque
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsHelicopter.bombsinterval", min = 0.1, max = 10, Type = "Float", Command = "Automatic_BombsHelicopter_bombsinterval", Help = true})--Intervalo de tiempo entre bombas

end

if ( CLIENT ) then
	language.Add( "Tool.Automatic_BombsHelicopter.name", "Automatic Helicopter Bombs Tool" )
	language.Add( "Tool.Automatic_BombsHelicopter.desc", "Generates a bombshot of a specific helicopter." )--Genera un disparador de bombas de un helicoptero especifico.
	language.Add( "Tool.Automatic_BombsHelicopter.0", "Name the helicopter and in the tool menu." )--Nombra al helicoptero y en el menu de la herramienta

	language.Add( "Tool.Automatic_BombsHelicopter.percentactivate", "HP Percentage" )
	language.Add( "Tool.Automatic_BombsHelicopter.percentactivate.help", "Activation by percentage of remaining HP (No Numpad) (0% - 100%), 0% is deactivated, 100% is activated instantaneously")--Porcentaje de activacion (0% - 100%)

	language.Add( "Tool.Automatic_BombsHelicopter.time", "Static Time" )
	language.Add( "Tool.Automatic_BombsHelicopter.time.help", "Static time between attacks")--Tiempo fijo entre ataques

	language.Add( "Tool.Automatic_BombsHelicopter.mintime", "Min Time" )
	language.Add( "Tool.Automatic_BombsHelicopter.mintime.help", "Minimun time between attacks")--Tiempo minimo entre ataques

	language.Add( "Tool.Automatic_BombsHelicopter.maxtime", "Max Time" )
	language.Add( "Tool.Automatic_BombsHelicopter.maxtime.help", "Maximum time between attacks")--Tiempo maximo entre ataques

	language.Add( "Tool.Automatic_BombsHelicopter.counts", "Attacks" )
	language.Add( "Tool.Automatic_BombsHelicopter.counts.help", "Attacks amount")----Cantidad de ataques

	language.Add( "Tool.Automatic_BombsHelicopter.bombs", "Bombs" )
	language.Add( "Tool.Automatic_BombsHelicopter.bombs.help", "Bomb amount per attack")--Cantidad de bombas por ataque

	language.Add( "Tool.Automatic_BombsHelicopter.minbombs", "Bombs (Min)" )
	language.Add( "Tool.Automatic_BombsHelicopter.minbombs.help", "Amount of minimum bombs per attack")--Cantidad de bombas minimas por ataque

	language.Add( "Tool.Automatic_BombsHelicopter.maxbombs", "Bombs (Max)" )
	language.Add( "Tool.Automatic_BombsHelicopter.maxbombs.help", "Amount of maximum bombs per attack")--Cantidad de bombas maximas por ataque

	language.Add( "Tool.Automatic_BombsHelicopter.bombsinterval", "Bombs Interval" )
	language.Add( "Tool.Automatic_BombsHelicopter.bombsinterval.help", "Time interval between bombs")--Porcentaje de activacion (0% - 100%)

end