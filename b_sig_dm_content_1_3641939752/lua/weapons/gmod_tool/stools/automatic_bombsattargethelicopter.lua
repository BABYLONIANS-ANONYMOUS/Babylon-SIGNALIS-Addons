--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Helicopter Bombs Target"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_BombsAtTargetHelicopter_helicopter", "")
NewConVar("Automatic_BombsAtTargetHelicopter_target", "")
TOOL.ClientConVar["targetplayer"] = "0"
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

cleanup.Register( "myhelibombtargetcontrol" )

if SERVER then
        local Helibombstarget = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Helibombstarget, save )
		
	end
	
	local function Restore( restore )
	
		Helibombstarget = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Helibombstarget", Save )
	saverestore.AddRestoreHook( "Helibombstarget", Restore )

function makehelibombtargetcontrol(ply,myhelibombtargetcontrol,heliname,percentactivate,targetname,targetply,fireon,fireoff,counts,time,mintime,maxtime,bombs,minbombs,maxbombs,interval)

	myhelibombtargetcontrol:SetHelicopter( heliname )
	myhelibombtargetcontrol:SetTarget( targetname )
	myhelibombtargetcontrol:SetTargetPlayer( targetply )
	myhelibombtargetcontrol:SetPercent ( percentactivate )
	myhelibombtargetcontrol:SetTime ( time )
	myhelibombtargetcontrol:SetCounts( counts )
	myhelibombtargetcontrol:SetMinTime( mintime )
	myhelibombtargetcontrol:SetMaxTime( maxtime )
	myhelibombtargetcontrol:SetBombs( bombs )
	myhelibombtargetcontrol:SetMinBombs( minbombs )
	myhelibombtargetcontrol:SetMaxBombs( maxbombs )
	myhelibombtargetcontrol:SetInterval ( interval )
	myhelibombtargetcontrol:BindingNumpads(ply:EntIndex(), fireon, fireoff)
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
                     
		local heliname = tblClientCMDs["Automatic_BombsAtTargetHelicopter_helicopter"]:GetString()
		local targetply = self:GetClientNumber("targetplayer")
		local targetname = tblClientCMDs["Automatic_BombsAtTargetHelicopter_target"]:GetString()
		local fireon = self:GetClientNumber("fireon")
		local fireoff = self:GetClientNumber("fireoff")
		local counts = self:GetClientNumber("counts")

		local myhelibombtargetcontrol = ents.Create("helibombtargetcontrol")
		myhelibombtargetcontrol:SetPos(trace.HitPos + Vector(0,0,12))
		myhelibombtargetcontrol:SetAngles(ply:GetAngles())

		makehelibombtargetcontrol(ply,myhelibombtargetcontrol,heliname,percentactivate,targetname,targetply,fireon,fireoff,counts,time,mintime,maxtime,bombs,minbombs,maxbombs,interval)

		myhelibombtargetcontrol:Spawn()
	        myhelibombtargetcontrol:Activate()

                self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myhelibombtargetcontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myhelibombtargetcontrol);
		undo.SetCustomUndoText("Undone Automatic Heli Bombs")
		undo.Finish();

                ply:AddCount( "Helibombstarget", myhelibombtargetcontrol )
		ply:AddCleanup( "Helibombstarget", myhelibombtargetcontrol )
		
		local index = ply:UniqueID()
		Helibombstarget[ index ] 			= Helibombstarget[ index ] or {}
		Helibombstarget[ index ][1] 	= Helibombstarget[ index ][1] or {}
		table.insert( Helibombstarget[ index ][1], myhelibombtargetcontrol )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<<<<"})
	self:AddControl("TextBox", {Label = "Helicopter name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_BombsAtTargetHelicopter_helicopter"})--Nombre del helicoptero
	self:AddControl("TextBox", {Label = "Objetive name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_BombsAtTargetHelicopter_target"})--Nombre del objetivo
	self:AddControl("CheckBox", {Label = "Throw towards players", Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_targetplayer"})--Lanzar hacia jugadores
	self:AddControl("Label", {Text = "==============================================================="})
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.percentactivate", min = 0, max = 100, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_percentactivate", Help = true})--Porcentaje de activacion (0% - 100%)
	self:AddControl("Numpad", {Label = "#Start", Label2 = "#Stop", Command = "Automatic_BombsAtTargetHelicopter_fireon", Command2 = "Automatic_BombsAtTargetHelicopter_fireoff", ButtonSize = 22})-- Comenzar lanzamientos , Detener lanzamientos
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.time", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_time", Help = true})--Tiempo fijo entre ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.mintime", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_mintime", Help = true})--Tiempo minimo entre ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.maxtime", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_maxtime", Help = true})--Tiempo maximo entre ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.counts", min = 0, max = 60, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_counts", Help = true})--Cantidad de ataques
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.bombs", min = 0, max = 20, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_bombs", Help = true})--Cantidad de bombas por ataque
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.minbombs", min = 0, max = 20, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_minbombs", Help = true})--Cantidad de bombas minimas por ataque
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.maxbombs", min = 0, max = 20, Type = "Integer", Command = "Automatic_BombsAtTargetHelicopter_maxbombs", Help = true})--Cantidad de bombas maximas por ataque
	self:AddControl("Slider", {Label = "#Tool.Automatic_BombsAtTargetHelicopter.bombsinterval", min = 0.1, max = 10, Type = "Float", Command = "Automatic_BombsAtTargetHelicopter_bombsinterval", Help = true})--Intervalo de tiempo entre bombas

end

if ( CLIENT ) then
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.name", "Automatic Helicopter Bombs at Target Tool" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.desc", "Generates a bomb trigger from a helicopter towards a target." )--Genera un disparador de bombas de un helicoptero hacia un objetivo.
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.0", "Name the helicopter and its target in the tool menu." )--Nombra al helicoptero y a su objetivo en el menu de la herramienta.

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.percentactivate", "HP Percentage" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.percentactivate.help", "Activation by percentage of remaining HP (No Numpad) (0% - 100%), 0% is deactivated, 100% is activated instantaneously")--Porcentaje de activacion (0% - 100%)

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.time", "Static Time" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.time.help", "Static time between attacks")--Tiempo fijo entre ataques

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.mintime", "Min Time" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.mintime.help", "Minimun time between attacks")--Tiempo minimo entre ataques

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.maxtime", "Max Time" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.maxtime.help", "Maximum time between attacks")--Tiempo maximo entre ataques

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.counts", "Attacks" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.counts.help", "Attacks amount")----Cantidad de ataques

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.bombs", "Bombs" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.bombs.help", "Bomb amount per attack")--Cantidad de bombas por ataque

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.minbombs", "Bombs (Min)" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.minbombs.help", "Amount of minimum bombs per attack")--Cantidad de bombas minimas por ataque

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.maxbombs", "Bombs (Max)" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.maxbombs.help", "Amount of maximum bombs per attack")--Cantidad de bombas maximas por ataque

	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.bombsinterval", "Bombs Interval" )
	language.Add( "Tool.Automatic_BombsAtTargetHelicopter.bombsinterval.help", "Time interval between bombs")--Porcentaje de activacion (0% - 100%)

end