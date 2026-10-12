--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Automatic Search"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_Search_type", "")
NewConVar("Automatic_Search_name", "")
TOOL.ClientConVar["model"] = "0"
TOOL.ClientConVar["numdestroy"] = "0"

if ( CLIENT ) then

language.Add( "Tool.Automatic_Search.name", "Automatic Search Tool" )
language.Add( "Tool.Automatic_Search.desc", "Generates an object that is destroyed when the specified NPC dies." )--Genera un objeto que se destruye al morir el NPC especificado
language.Add( "Tool.Automatic_Search.0", "Name the type of entity, name and model of the search engine in the tool menu." )--Nombra el tipo de entidad, el nombre y el modelo del buscador en el menu de la herramienta

end

cleanup.Register( "mysearcher" )

if SERVER then
        local Searcher = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Searcher, save )
		
	end
	
	local function Restore( restore )
	
		Searcher = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Searcher", Save )
	saverestore.AddRestoreHook( "Searcher", Restore )

function makesearcher(mysearcher,type,name,numdestroy,ply)
	mysearcher:SetEntityType( type )
	mysearcher:SetEntityName( name )

	mysearcher:BindingNumpads(ply:EntIndex(), numdestroy)
end

function TOOL:LeftClick(trace)

		if trace.HitSky then return false end

		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		local type = tblClientCMDs["Automatic_Search_type"]:GetString()
		local name = tblClientCMDs["Automatic_Search_name"]:GetString()
		local numdestroy = self:GetClientNumber("numdestroy")
		local model = self:GetClientNumber("model")

                self.hitpos = trace.HitPos
                self.hitpos = hitpos             

		local mysearcher = ents.Create("searcher_entity")
		mysearcher:SetPos(trace.HitPos + Vector(0,0,80))
		mysearcher:SetAngles(ply:GetAngles())
		if model == 0 then
			mysearcher:SetModel("models/props_c17/streetsign001c.mdl")
		elseif model == 1 then
			mysearcher:SetModel("models/props_borealis/bluebarrel001.mdl")
		elseif model == 2 then
			mysearcher:SetModel("models/props_building_details/Storefront_Template001a_Bars.mdl")
		elseif model == 3 then
			mysearcher:SetModel("models/props_c17/concrete_barrier001a.mdl")
		elseif model == 4 then
			mysearcher:SetModel("models/props_c17/door01_left.mdl")
		elseif model == 5 then
			mysearcher:SetModel("models/props_c17/fence01a.mdl")
		elseif model == 6 then
			mysearcher:SetModel("models/props_c17/fence01b.mdl")
		elseif model == 7 then
			mysearcher:SetModel("models/props_c17/fence03a.mdl")
		elseif model == 8 then
			mysearcher:SetModel("models/props_c17/oildrum001.mdl")
		elseif model == 9 then
			mysearcher:SetModel("models/props_debris/metal_panel01a.mdl")
		elseif model == 10 then
			mysearcher:SetModel("models/props_doors/door03_slotted_left.mdl")
		elseif model == 11 then
			mysearcher:SetModel("models/props_junk/TrashDumpster02b.mdl")
		elseif model == 12 then
			mysearcher:SetModel("models/props_lab/blastdoor001a.mdl")
		elseif model == 13 then
			mysearcher:SetModel("models/props_lab/blastdoor001b.mdl")
		elseif model == 14 then
			mysearcher:SetModel("models/props_lab/blastdoor001c.mdl")
		elseif model == 15 then
			mysearcher:SetModel("models/props_wasteland/interior_fence001g.mdl")
		elseif model == 16 then
			mysearcher:SetModel("models/props_wasteland/interior_fence002d.mdl")
		end
		mysearcher:Spawn()
	    mysearcher:Activate()

		makesearcher(mysearcher,type,name,numdestroy,ply)

                self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mysearcher");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mysearcher);
		undo.SetCustomUndoText("Undone Searcher")
		undo.Finish();

                ply:AddCount( "Searcher", mysearcher )
		ply:AddCleanup( "Searcher", mysearcher )
		
		local index = ply:UniqueID()
		Searcher[ index ] 			= Searcher[ index ] or {}
		Searcher[ index ][1] 	= Searcher[ index ][1] or {}
		table.insert( Searcher[ index ][1], mysearcher )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("Label", {Text = "Examples of NPC classes: npc_antlionguard, npc_strider."})
	self:AddControl("TextBox", {Label = "NPC Class", MaxLength = 30, WaitForEnter = false, Command = "Automatic_Search_type"})
	self:AddControl("TextBox", {Label = "NPC name", MaxLength = 30, WaitForEnter = false, Command = "Automatic_Search_name"})
	local combobox1 = {Label = "Model", MenuButton = "0", Options = {}}
		combobox1.Options["Sign"] = {Automatic_Search_model = "0"}
		combobox1.Options["Blue barrel"] = {Automatic_Search_model = "1"}
		combobox1.Options["Fence bars"] = {Automatic_Search_model = "2"}
		combobox1.Options["Concrete barrier"] = {Automatic_Search_model = "3"}
		combobox1.Options["Door"] = {Automatic_Search_model = "4"}
		combobox1.Options["Fence 1"] = {Automatic_Search_model = "5"}
		combobox1.Options["Fence 2"] = {Automatic_Search_model = "6"}
		combobox1.Options["Fence 3"] = {Automatic_Search_model = "7"}
		combobox1.Options["Oil barrel"] = {Automatic_Search_model = "8"}
		combobox1.Options["Metal panel"] = {Automatic_Search_model = "9"}
		combobox1.Options["Slotted door"] = {Automatic_Search_model = "10"}
		combobox1.Options["Trash dumpster"] = {Automatic_Search_model = "11"}
		combobox1.Options["Blast door 1"] = {Automatic_Search_model = "12"}
		combobox1.Options["Blast door 2"] = {Automatic_Search_model = "13"}
		combobox1.Options["Blast door 3"] = {Automatic_Search_model = "14"}
		combobox1.Options["Interior fence 1"] = {Automatic_Search_model = "15"}
		combobox1.Options["Interior fence 2"] = {Automatic_Search_model = "16"}
	self:AddControl("ComboBox", combobox1)
	self:AddControl("Numpad", {Label = "#Remove object with Numpad", Command = "Automatic_Search_numdestroy", ButtonSize = 22})--Remover objeto con Numpad
end