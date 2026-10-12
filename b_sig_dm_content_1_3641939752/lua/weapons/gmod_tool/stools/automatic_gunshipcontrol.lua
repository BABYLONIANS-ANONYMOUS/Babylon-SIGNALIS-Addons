--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Gunship Control"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_GunshipControl_gunship", "")
TOOL.ClientConVar["ragdoll"] = "1"
TOOL.ClientConVar["crashpoint"] = "0"

if ( CLIENT ) then

language.Add( "Tool.Automatic_GunshipControl.name", "Gunship Control Tool" )
language.Add( "Tool.Automatic_GunshipControl.desc", "Make a gunship crash by dying without exploding." )--Haz estrellar una gunship al morir sin explotar
language.Add( "Tool.Automatic_GunshipControl.0", "Appoints the Gunship on the menu tool." )--Nombra a la Gunship en el menu de la herramienta

end

cleanup.Register( "mygunshipcontrol" )

if SERVER then
    local GunshipControl = {}
	
	local function Save( save )
	
		saverestore.WriteTable( GunshipControl, save )
		
	end
	
	local function Restore( restore )
	
		GunshipControl = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "GunshipControl", Save )
	saverestore.AddRestoreHook( "GunshipControl", Restore )

function makegunshipcontrol(mygunshipcontrol,gunshipname,ragdoll,crashpoint)
	mygunshipcontrol:SetGunship( gunshipname )
	mygunshipcontrol:SetOnRagdoll( ragdoll )
	mygunshipcontrol:SetCrashPoint( crashpoint )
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
                         
		local gunshipname = tblClientCMDs["Automatic_GunshipControl_gunship"]:GetString()
		local ragdoll = self:GetClientNumber("ragdoll")
		local crashpoint = self:GetClientNumber("crashpoint")

		local mygunshipcontrol = ents.Create("gunshipcontrol")
		mygunshipcontrol:SetPos(trace.HitPos + Vector(0,0,12))
		mygunshipcontrol:SetAngles(ply:GetAngles())

		makegunshipcontrol(mygunshipcontrol,gunshipname,ragdoll,crashpoint)

		mygunshipcontrol:Spawn()
	        mygunshipcontrol:Activate()

                self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mygunshipcontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mygunshipcontrol);
		undo.SetCustomUndoText("Undone Gunship Control")
		undo.Finish();

                ply:AddCount( "GunshipControl", mygunshipcontrol )
		ply:AddCleanup( "GunshipControl", mygunshipcontrol )
		
		local index = ply:UniqueID()
		GunshipControl[ index ] 			= GunshipControl[ index ] or {}
		GunshipControl[ index ][1] 	= GunshipControl[ index ][1] or {}
		table.insert( GunshipControl[ index ][1], mygunshipcontrol )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "Gunship name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_GunshipControl_gunship"})--Nombre del gunship
	self:AddControl("CheckBox", {Label = "Do not explode", Type = "Integer", Command = "Automatic_GunshipControl_ragdoll"})--No explotar
	self:AddControl("CheckBox", {Label = "Crash in this position", Type = "Integer", Command = "Automatic_GunshipControl_crashpoint"})--Estrellarse en esta posicion
end