--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Bullseye (Targets)"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_NpcBullseye_name", "")
TOOL.ClientConVar["takedamage"] = "0"

if ( CLIENT ) then

language.Add( "Tool.Automatic_NpcBullseye.name", "Npc_Bullseye Target Tool" )
language.Add( "Tool.Automatic_NpcBullseye.desc", "Generates a target to be attacked, useful for NPCs that only attack other NPCs." )--Genera un objetivo para ser atacado, util para NPCs que solo atacan otros NPCs
language.Add( "Tool.Automatic_NpcBullseye.0", "Appoints the target and its parameters in the Tool menu." )--Nombra al objetivo y sus parametros en el menu de la herramienta

end

cleanup.Register( "mybullseye" )

if SERVER then
        local Bullseye = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Bullseye, save )
		
	end
	
	local function Restore( restore )
	
		Bullseye = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Bullseye", Save )
	saverestore.AddRestoreHook( "Bullseye", Restore )

function TOOL:LeftClick(trace)

		if trace.HitSky then return false end

		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		local name = tblClientCMDs["Automatic_NpcBullseye_name"]:GetString()
		local takedamage = self:GetClientNumber("takedamage")

                self.hitpos = trace.HitPos
                self.hitpos = hitpos             

		local mybullseye = ents.Create("auto_bullseye")
		mybullseye:SetPos(trace.HitPos + Vector(0,0,12))
		mybullseye:SetAngles(ply:GetAngles())
		mybullseye:SetTakeDmg(takedamage)
		mybullseye:Spawn()
	    mybullseye:Activate()
		mybullseye:SetName(name)

        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mybullseye");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mybullseye);
		undo.SetCustomUndoText("Undone Bullseye")
		undo.Finish();

                ply:AddCount( "Bullseye", mybullseye )
		ply:AddCleanup( "Bullseye", mybullseye )
		
		local index = ply:UniqueID()
		Bullseye[ index ] 			= Bullseye[ index ] or {}
		Bullseye[ index ][1] 	= Bullseye[ index ][1] or {}
		table.insert( Bullseye[ index ][1], mybullseye )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "Bullseye name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_NpcBullseye_name"})
	self:AddControl("CheckBox", {Label = "Take damage", Type = "Integer", Command = "Automatic_NpcBullseye_takedamage"})--Recibir daño
end