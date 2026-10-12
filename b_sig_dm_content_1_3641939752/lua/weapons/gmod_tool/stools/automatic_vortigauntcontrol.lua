--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Vortigaunt Control"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_VortigauntControl_vortigaunt", "")
TOOL.ClientConVar["endgame"] = "0"
TOOL.ClientConVar["regen"] = "0"
TOOL.ClientConVar["extractkey"] = "-1"

if ( CLIENT ) then

language.Add( "Tool.Automatic_VortigauntControl.name", "Vortigaunt Control Tool" )
language.Add( "Tool.Automatic_VortigauntControl.desc", "Vortigaunts that regenerate and extract bugbait." )--Vortigaunts que se regeneran y extraen bugbait
language.Add( "Tool.Automatic_VortigauntControl.0", "Appoints Vortigaunt in the tool menu." )--Nombra al Vortigaunt en el menu de la herramienta

end

cleanup.Register( "myVortigauntcontrol" )

if SERVER then
        local VortigauntControl = {}
	
	local function Save( save )
	
		saverestore.WriteTable( VortigauntControl, save )
		
	end
	
	local function Restore( restore )
	
		VortigauntControl = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "VortigauntControl", Save )
	saverestore.AddRestoreHook( "VortigauntControl", Restore )

	function makeVortigauntcontrol(ply,myVortigauntcontrol,Vortigauntname,endgame,regen,key)
		myVortigauntcontrol:SetVortigaunt( Vortigauntname )
		myVortigauntcontrol:SetVitalAlly( endgame )
		myVortigauntcontrol:SetRegen( regen )
		myVortigauntcontrol:BindingNumpads(ply:EntIndex(), key)
	end
	
	function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end
		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		self.hitpos = trace.HitPos
		self.hitpos = hitpos             
		                        
		local Vortigauntname = tblClientCMDs["Automatic_VortigauntControl_vortigaunt"]:GetString()
		local endgame = self:GetClientNumber("endgame")
		local regen = self:GetClientNumber("regen")
		local key = self:GetClientNumber("extractkey")
		local myVortigauntcontrol = ents.Create("vortigauntcontrol")
		myVortigauntcontrol:SetPos(trace.HitPos + Vector(0,0,12))
		myVortigauntcontrol:SetAngles(ply:GetAngles())
		makeVortigauntcontrol(ply,myVortigauntcontrol,Vortigauntname,endgame,regen,key)

		myVortigauntcontrol:Spawn()
		myVortigauntcontrol:Activate()

		self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myVortigauntcontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myVortigauntcontrol);
		undo.SetCustomUndoText("Undone Vortigaunt Control")
		undo.Finish();

		ply:AddCount( "VortigauntControl", myVortigauntcontrol )
		ply:AddCleanup( "VortigauntControl", myVortigauntcontrol )
				
		local index = ply:UniqueID()
		VortigauntControl[ index ] 			= VortigauntControl[ index ] or {}
		VortigauntControl[ index ][1] 	= VortigauntControl[ index ][1] or {}
		table.insert( VortigauntControl[ index ][1], myVortigauntcontrol )
		return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "Vortigaunt name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_VortigauntControl_vortigaunt"})--Nombre del Vortigaunt
	self:AddControl("CheckBox", {Label = "Restart the game if this Vortigaunt dies", Type = "Integer", Command = "Automatic_VortigauntControl_endgame"})--Reiniciar el juego si este Vortigaunt muere
	self:AddControl("CheckBox", {Label = "Activate regeneration in combat", Type = "Integer", Command = "Automatic_VortigauntControl_regen"})--Activar regeneracion en combate
	self:AddControl("Numpad", {Label = "#Extract Bugbait", Command = "Automatic_VortigauntControl_extractkey", ButtonSize = 22})--Extraer Bugbait
	self:AddControl("Label", {Text = "When activated, the vortigaunt will look for the dead bodies in its surroundings that are from an Antlion Guard, and go to perform the extraction. If it does not make any movement, it is because the body is too far away or there is none"})--Al activarlo, el vortigaunt buscara los cadaveres en sus alrededores que sean de un Antlion Guard, e ira a realizar la extraccion. Sino realiza ningun movimiento, es por que el cadaver se encuentra demasiado lejos o no existe ninguno
end