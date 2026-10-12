--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Advanced Paths Linker"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local NPCOptions = {
    ["Combine APCs"] = {Advanced_Paths_Linker_Unit = "apc"},
    ["Combine Dropships"] = {Advanced_Paths_Linker_Unit = "npc_combinedropship"},
    ["Combine Gunships"] = {Advanced_Paths_Linker_Unit = "npc_combinegunship"},
    ["Combine Helicopters"] = {Advanced_Paths_Linker_Unit = "npc_helicopter"},
    ["Combine Striders"] = {Advanced_Paths_Linker_Unit = "npc_strider"},
    ["M1A1 Abrahams UAFE"] = {Advanced_Paths_Linker_Unit = "npc_m1a1_uafe"},
    ["M1A1 Abrahams Black"] = {Advanced_Paths_Linker_Unit = "npc_m1a1"},
    ["AH-64 Apache Black"] = {Advanced_Paths_Linker_Unit = "npc_apache"},
    ["AH-64 Apache UAFE"] = {Advanced_Paths_Linker_Unit = "npc_apache_uafe"},
    ["M2 Bradley Black"] = {Advanced_Paths_Linker_Unit = "npc_m2bradley"},
    ["M2 Bradley UAFE"] = {Advanced_Paths_Linker_Unit = "npc_m2bradley_uafe"},
    ["V22 Osprey Black"] = {Advanced_Paths_Linker_Unit = "npc_v22osprey"},
    ["V22 Osprey UAFE"] = {Advanced_Paths_Linker_Unit = "npc_v22osprey_uafe"}
}

local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end
NewConVar("Advanced_Paths_Linker_Name", "")
NewConVar("Advanced_Paths_Linker_Identifier", "")
NewConVar("Advanced_Paths_Linker_Unit", "")
TOOL.ClientConVar["activate"] = "-1"
TOOL.ClientConVar["removeonkey"] = "0"

if ( CLIENT ) then

language.Add( "Tool.Advanced_Paths_Linker.name", "Set Path NPC Tool" )
language.Add( "Tool.Advanced_Paths_Linker.desc", "Order the NPCs to follow a Path, Created with Advanced Paths Tool." )--Ordena a los NPCs a seguir una ruta, Creada con Advanced Paths Tool
language.Add( "Tool.Advanced_Paths_Linker.0", "Write the name of the NPCs and the path in the tool menu." )--Escribe el nombre de los NPCs y de la ruta en el menu de la herramienta

end

cleanup.Register( "mylinkernpcpath" )

if SERVER then
    local AdvancedPathLinker = {}
	local function Save( save )
	
		saverestore.WriteTable( AdvancedPathLinker, save )
		
	end
	
	local function Restore( restore )
	
		AdvancedPathLinker = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "AdvancedPathLinker", Save )
	saverestore.AddRestoreHook( "AdvancedPathLinker", Restore )

	function makelinker(ply,mylinkernpcpath,unit,path,activate,removeonkey,name,pathidentifier)
		mylinkernpcpath:SetUnit(unit,name)
		mylinkernpcpath:SetPath(path, pathidentifier)
		mylinkernpcpath:SetRemoveOnKey(removeonkey)
		mylinkernpcpath:BindingNumpads(ply:EntIndex(), activate)
	end

	function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end

		if (CLIENT) then
			return true 
		end

		local pathidentifier = tblClientCMDs["Advanced_Paths_Linker_Identifier"]:GetString()
		local unit = tblClientCMDs["Advanced_Paths_Linker_Unit"]:GetString()
		local name = tblClientCMDs["Advanced_Paths_Linker_Name"]:GetString()
		local path
		if string.len(pathidentifier) <= 0 then
			self:GetOwner():SendLua("GAMEMODE:AddNotify(\"Enter the name identifier of the path!\", NOTIFY_HINT, 5);surface.PlaySound( \"buttons/button10.wav\" )")--Escriba el nombre identificador de la ruta!
			return false
		elseif string.len(unit) <= 0 then
			self:GetOwner():SendLua("GAMEMODE:AddNotify(\"Select an NPC class!\", NOTIFY_HINT, 5);surface.PlaySound( \"buttons/button10.wav\" )")--Selecione una clase de NPC!
			return false
		elseif string.len(name) <= 0 then
			self:GetOwner():SendLua("GAMEMODE:AddNotify(\"Write the name of the NPC!\", NOTIFY_HINT, 5);surface.PlaySound( \"buttons/button10.wav\" )")--Escriba el nombre de los NPC!
			return false
		else
			local t = ents.FindByClass("ent_pathdirector")
			local exist = false
			for k,v in pairs(t) do
				if v:GetUnit() == unit && v:GetIdentifier() == pathidentifier then
					exist = true
					path = v
					break
				end
			end
			if !exist then
				self:GetOwner():SendLua("GAMEMODE:AddNotify(\"The indicated path does not exist yet or is for another class of units!\", NOTIFY_HINT, 5);surface.PlaySound( \"buttons/button10.wav\" )")--La ruta indicada no existe aun o es para otra clase de unidades!
				return false
			end
		end

		local ply = self:GetOwner()

        self.hitpos = trace.HitPos
        self.hitpos = hitpos
        
		local activate = self:GetClientNumber("activate")
		local removeonkey = self:GetClientNumber("removeonkey")

		local mylinkernpcpath = ents.Create("ent_pathlinker")
		mylinkernpcpath:SetPos(trace.HitPos + Vector(0,0,12))
		mylinkernpcpath:SetAngles(ply:GetAngles())

		makelinker(ply,mylinkernpcpath,unit,path,activate,removeonkey,name,pathidentifier)

		mylinkernpcpath:Spawn()
        mylinkernpcpath:Activate()

        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mylinkernpcpath");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mylinkernpcpath);
		undo.SetCustomUndoText("Undone Paths Linker")
		undo.Finish();

        ply:AddCount( "AdvancedPathLinker", mylinkernpcpath )
		ply:AddCleanup( "AdvancedPathLinker", mylinkernpcpath )
		
		local index = ply:UniqueID()
		AdvancedPathLinker[ index ] 			= AdvancedPathLinker[ index ] or {}
		AdvancedPathLinker[ index ][1] 	= AdvancedPathLinker[ index ][1] or {}
		table.insert( AdvancedPathLinker[ index ][1], mylinkernpcpath )

        return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<"})
	self:AddControl("ComboBox", {Label = "Type of units", MenuButton = "0", Options = NPCOptions} )--Tipo de unidades
	self:AddControl("TextBox", {Label = "Units Name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Advanced_Paths_Linker_Name"})--Nombre de las unidades
	self:AddControl("TextBox", {Label = "Path identifier", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Advanced_Paths_Linker_Identifier"})--Identificador de ruta destino
	self:AddControl("CheckBox", {Label = "Remove the linker_entity when using numpad", Type = "Integer", Command = "Advanced_Paths_Linker_removeonkey"})--Eliminar entidad al usar numpad
	self:AddControl("Numpad", {Label = "#Activate", Command = "Advanced_Paths_Linker_activate", ButtonSize = 22})
end