--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Helicopter Control"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_HelicopterControl_helicopter", "")

TOOL.ClientConVar["fastshot"] = "0"
TOOL.ClientConVar["extendedshot"] = "0"
TOOL.ClientConVar["percentactivatefast"] = "0"
TOOL.ClientConVar["timeonfast"] = "0"
TOOL.ClientConVar["timeofffast"] = "0"
TOOL.ClientConVar["onfast"] = "0"
TOOL.ClientConVar["offfast"] = "0"
TOOL.ClientConVar["countsfast"] = "0"

TOOL.ClientConVar["deadlyshot"] = "0"
TOOL.ClientConVar["percentactivatedeadly"] = "0"
TOOL.ClientConVar["timeondeadly"] = "0"
TOOL.ClientConVar["timeoffdeadly"] = "0"
TOOL.ClientConVar["ondeadly"] = "0"
TOOL.ClientConVar["offdeadly"] = "0"
TOOL.ClientConVar["countsdeadly"] = "0"

TOOL.ClientConVar["bombing"] = "0"
TOOL.ClientConVar["percentactivatebombing"] = "0"
TOOL.ClientConVar["timeonbombing"] = "0"
TOOL.ClientConVar["timeoffbombing"] = "0"
TOOL.ClientConVar["onbombing"] = "0"
TOOL.ClientConVar["offbombing"] = "0"
TOOL.ClientConVar["countsbombing"] = "0"

TOOL.ClientConVar["cfgbomb"] = "0"

cleanup.Register( "myhelicoptercontrol" )

if SERVER then
        local HelicopterControl = {}
	
	local function Save( save )
	
		saverestore.WriteTable( HelicopterControl, save )
		
	end
	
	local function Restore( restore )
	
		HelicopterControl = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "HelicopterControl", Save )
	saverestore.AddRestoreHook( "HelicopterControl", Restore )

function makehelicontrol(ply,myhelicoptercontrol,heliname,extshot,fastshot,percentactivatefast,onfast,offfast,timeonfast,timeofffast,countsfast,deadlyshot,percentactivatedeadly,ondeadly,offdeadly,timeondeadly,timeoffdeadly,countsdeadly,bombing,percentactivatebombing,onbombing,offbombing,timeonbombing,timeoffbombing,countsbombing,cfgbomb)

	myhelicoptercontrol:SetHelicopter( heliname )
	myhelicoptercontrol:SetExtendedShots( extshot )

	myhelicoptercontrol:SetFastShots( fastshot )
	myhelicoptercontrol:SetPercentFastShots( percentactivatefast )
	myhelicoptercontrol:SetTimeOnFastShots( timeonfast )
	myhelicoptercontrol:SetTimeOffFastShots( timeofffast )
	myhelicoptercontrol:SetCountsFastShots( countsfast )

	myhelicoptercontrol:SetDeadlyShots( deadlyshot )
	myhelicoptercontrol:SetPercentDeadlyShots( percentactivatedeadly )
	myhelicoptercontrol:SetTimeOnDeadlyShots( timeondeadly )
	myhelicoptercontrol:SetTimeOffDeadlyShots( timeoffdeadly )
	myhelicoptercontrol:SetCountsDeadlyShots( countsdeadly )
	
	myhelicoptercontrol:SetBombing( bombing )
	myhelicoptercontrol:SetPercentBombing( percentactivatebombing )
	myhelicoptercontrol:SetTimeOnBombing( timeonbombing )
	myhelicoptercontrol:SetTimeOffBombing( timeoffbombing )
	myhelicoptercontrol:SetCountsBombing( countsbombing )

	myhelicoptercontrol:SetBombsConfig( cfgbomb )

	myhelicoptercontrol:BindingNumpads(ply:EntIndex(), onfast, offfast, percentactivatefast, ondeadly, offdeadly, percentactivatedeadly, onbombing, offbombing, percentactivatebombing)
end


function TOOL:LeftClick(trace)
		if (CLIENT) then
			return true 
		end

        self.hitpos = trace.HitPos
        self.hitpos = hitpos             

		local ply = self:GetOwner()                         
		local heliname = tblClientCMDs["Automatic_HelicopterControl_helicopter"]:GetString()
		local extshot = self:GetClientNumber("extendedshot")

		local fastshot = self:GetClientNumber("fastshot")
		local percentactivatefast = self:GetClientNumber("percentactivatefast")
		local onfast = self:GetClientNumber("onfast")
		local offfast = self:GetClientNumber("offfast")
		local timeonfast = self:GetClientNumber("timeonfast")
		local timeofffast = self:GetClientNumber("timeofffast")
		local countsfast = self:GetClientNumber("countsfast")

		local deadlyshot = self:GetClientNumber("deadlyshot")
		local percentactivatedeadly = self:GetClientNumber("percentactivatedeadly")
		local ondeadly = self:GetClientNumber("ondeadly")
		local offdeadly = self:GetClientNumber("offdeadly")
		local timeondeadly = self:GetClientNumber("timeondeadly")
		local timeoffdeadly = self:GetClientNumber("timeoffdeadly")
		local countsdeadly = self:GetClientNumber("countsdeadly")

		local bombing = self:GetClientNumber("bombing")
		local percentactivatebombing = self:GetClientNumber("percentactivatebombing")
		local onbombing = self:GetClientNumber("onbombing")
		local offbombing = self:GetClientNumber("offbombing")
		local timeonbombing = self:GetClientNumber("timeonbombing")
		local timeoffbombing = self:GetClientNumber("timeoffbombing")
		local countsbombing = self:GetClientNumber("countsbombing")

		local cfgbomb = self:GetClientNumber("cfgbomb")

		local myhelicoptercontrol = ents.Create("helicoptercontrol")
		myhelicoptercontrol:SetPos(trace.HitPos + Vector(0,0,12))
		myhelicoptercontrol:SetAngles(ply:GetAngles())

		makehelicontrol(ply,myhelicoptercontrol,heliname,extshot,fastshot,percentactivatefast,onfast,offfast,timeonfast,timeofffast,countsfast,deadlyshot,percentactivatedeadly,ondeadly,offdeadly,timeondeadly,timeoffdeadly,countsdeadly,bombing,percentactivatebombing,onbombing,offbombing,timeonbombing,timeoffbombing,countsbombing,cfgbomb)

		myhelicoptercontrol:Spawn()
	    myhelicoptercontrol:Activate()

        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myhelicoptercontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myhelicoptercontrol);
		undo.SetCustomUndoText("Undone Helicopter Control")
		undo.Finish();

        ply:AddCount( "HelicopterControl", myhelicoptercontrol )
		ply:AddCleanup( "HelicopterControl", myhelicoptercontrol )
		
		local index = ply:UniqueID()
		HelicopterControl[ index ] 			= HelicopterControl[ index ] or {}
		HelicopterControl[ index ][1] 	= HelicopterControl[ index ][1] or {}
		table.insert( HelicopterControl[ index ][1], myhelicoptercontrol )

        return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>Encoded by TR@VIESO/Krinifes<<<<"})
	self:AddControl("TextBox", {Label = "HelicopterName", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_HelicopterControl_helicopter"})
	self:AddControl("Label", {Text = "============================="})
	self:AddControl("Label", {Text = "Parameters for faster and extended shots(R/E)"})--Parametros para disparos mas Rapidos y/o Extendidos
	self:AddControl("Label", {Text = "============================="})
	self:AddControl("CheckBox", {Label = "Rapid Shooting", Command = "Automatic_HelicopterControl_fastshot"})--Disparos Rapidos
	self:AddControl("CheckBox", {Label = "Extended Shots", Type = "Integer", Command = "Automatic_HelicopterControl_extendedshot"})--Disparos Extendidos
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.percentactivatefast", min = 0, max = 100, Type = "Integer", Command = "Automatic_HelicopterControl_percentactivatefast", Help = true})----Porcentaje de activacion (0% - 100%)
	self:AddControl("Numpad", {Label = "#Activate Shots R/E", Label2 = "#Deactivate Shots R/E", Command = "Automatic_HelicopterControl_onfast", Command2 = "Automatic_HelicopterControl_offfast", ButtonSize = 22})--Activar disp. R/E , Desactivar disp. R/E
	self:AddControl("Label", {Text = "Durations(0=R/E shots will not stop once active):"})--Duraciones(0 = Disparos R/E no se detendran una vez activos)
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.timeonfast", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_timeonfast", Help = true})--Duracion de disparos R/E
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.timeofffast", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_timeofffast", Help = true})--Duracion de disparos normales
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.countsfast", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_countsfast", Help = true})--Cantidad de cambios (R/E<->normales)

	self:AddControl("Label", {Text = "============================="})
	self:AddControl("Label", {Text = "Parameters for deadly shots:"})--Parametros para disparos letales
	self:AddControl("Label", {Text = "============================="})
	self:AddControl("CheckBox", {Label = "Deadly shots", Command = "Automatic_HelicopterControl_deadlyshot"})--Disparos Letales
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.percentactivatedeadly", min = 0, max = 100, Type = "Integer", Command = "Automatic_HelicopterControl_percentactivatedeadly", Help = true})--Porcentaje de activacion (0% - 100%)
	self:AddControl("Numpad", {Label = "#Activate deadly shots", Label2 = "#Deactivate deadly shots", Command = "Automatic_HelicopterControl_ondeadly", Command2 = "Automatic_HelicopterControl_offdeadly", ButtonSize = 22})--Activar disp. letales , Desactivar disp. letales
	self:AddControl("Label", {Text = "Durations(0=Deadly shots will not stop once active):"})--Duraciones(0 = Disparos letales no se detendran una vez activos)
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.timeondeadly", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_timeondeadly", Help = true})--Duracion de disparos letales activados
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.timeoffdeadly", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_timeoffdeadly", Help = true})--Duracion de disparos letales desactivados
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.countsdeadly", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_countsdeadly", Help = true})--Cantidad de cambios (activar/desactivar)

	self:AddControl("Label", {Text = "============================="})
	self:AddControl("Label", {Text = "Parameters for bombings:"})--Parametros para bombardeos
	self:AddControl("Label", {Text = "============================="})
	self:AddControl("CheckBox", {Label = "Bombings", Command = "Automatic_HelicopterControl_bombing"})--Bombardeos
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.percentactivatebombing", min = 0, max = 100, Type = "Integer", Command = "Automatic_HelicopterControl_percentactivatebombing", Help = true})--Porcentaje de activacion (0% - 100%)
	self:AddControl("Numpad", {Label = "#Start bombing", Label2 = "#Stop bombing", Command = "Automatic_HelicopterControl_onbombing", Command2 = "Automatic_HelicopterControl_offbombing", ButtonSize = 22})--Comenzar bombardeo , Detener bombardeo
	self:AddControl("Label", {Text = "Durations (0=Bombings will not stop once they are active):"})--Duraciones (0 = Bombardeos no se detendran una vez activos)
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.timeonbombing", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_timeonbombing", Help = true})--Duracion de bombardeo
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.timeoffbombing", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_timeoffbombing", Help = true})--Duracion de no bombardeo
	self:AddControl("Slider", {Label = "#Tool.Automatic_HelicopterControl.countsbombing", min = 0, max = 60, Type = "Integer", Command = "Automatic_HelicopterControl_countsbombing", Help = true})--Cantidad de bombardeos

	self:AddControl("Label", {Text = "============================="})
	self:AddControl("Label", {Text = "Configuration for bombs"})--Configuracion para las bombas
	self:AddControl("Label", {Text = "============================="})
	self:AddControl("CheckBox", {Label = "Explode when touching the ground", Command = "Automatic_HelicopterControl_cfgbomb"})--Explotar al tocar el suelo
end

if ( CLIENT ) then
	language.Add( "Tool.Automatic_HelicopterControl.name", "Helicopter Control Tool" )
	language.Add( "Tool.Automatic_HelicopterControl.desc", "Aggressive attacks, faster and bombing for a specific helicopter." )--Ataques agresivos, mas rapidos y bombardeos para un helicoptero especifico
	language.Add( "Tool.Automatic_HelicopterControl.0", "Appoints Helicopter in the menu tool." )--Nombra al helicoptero en el menu de la herramienta

	language.Add( "Tool.Automatic_HelicopterControl.percentactivatebombing", "HP Percentage" )
	language.Add( "Tool.Automatic_HelicopterControl.percentactivatebombing.help", "Activation by percentage of remaining HP (No Numpad) (0% - 100%), 0% is deactivated, 100% is activated instantaneously")--Porcentaje de activacion (0% - 100%)

	language.Add( "Tool.Automatic_HelicopterControl.timeonbombing", "Dur. bombing" )
	language.Add( "Tool.Automatic_HelicopterControl.timeonbombing.help", "Duration of bombing")

	language.Add( "Tool.Automatic_HelicopterControl.timeoffbombing", "Dur. no bombing" )
	language.Add( "Tool.Automatic_HelicopterControl.timeoffbombing.help", "Duration of no bombing")

	language.Add( "Tool.Automatic_HelicopterControl.countsbombing", "Bombings Amount" )
	language.Add( "Tool.Automatic_HelicopterControl.countsbombing.help", "Amount of bombings")


	language.Add( "Tool.Automatic_HelicopterControl.percentactivatedeadly", "HP Percentage" )
	language.Add( "Tool.Automatic_HelicopterControl.percentactivatedeadly.help", "Activation by percentage of remaining HP (No Numpad) (0% - 100%), 0% is deactivated, 100% is activated instantaneously")--Porcentaje de activacion (0% - 100%)

	language.Add( "Tool.Automatic_HelicopterControl.timeondeadly", "Dur. DS shots" )
	language.Add( "Tool.Automatic_HelicopterControl.timeondeadly.help", "Duration of Deadly Shots activated")

	language.Add( "Tool.Automatic_HelicopterControl.timeoffdeadly", "Dur. Normal shots" )
	language.Add( "Tool.Automatic_HelicopterControl.timeoffdeadly.help", "Duration of normal shots")

	language.Add( "Tool.Automatic_HelicopterControl.countsdeadly", "Changes Amount" )
	language.Add( "Tool.Automatic_HelicopterControl.countsdeadly.help", "Amount of changes (activate/deactivate)")

	language.Add( "Tool.Automatic_HelicopterControl.percentactivatefast", "HP Percentage" )
	language.Add( "Tool.Automatic_HelicopterControl.percentactivatefast.help", "Activation by percentage of remaining HP (No Numpad) (0% - 100%), 0% is deactivated, 100% is activated instantaneously")--Porcentaje de activacion (0% - 100%)

	language.Add( "Tool.Automatic_HelicopterControl.timeonfast", "Dur. R/E shots" )
	language.Add( "Tool.Automatic_HelicopterControl.timeonfast.help", "Duration of R/E shots")

	language.Add( "Tool.Automatic_HelicopterControl.timeofffast", "Dur. Normal shots" )
	language.Add( "Tool.Automatic_HelicopterControl.timeofffast.help", "Duration of normal shots")

	language.Add( "Tool.Automatic_HelicopterControl.countsfast", "Changes Amount" )
	language.Add( "Tool.Automatic_HelicopterControl.countsfast.help", "Amount of changes (R/E<->normals)")

end
