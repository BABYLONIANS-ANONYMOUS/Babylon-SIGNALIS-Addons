--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Antlion Guard Summons"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar["model"] = "0"
TOOL.ClientConVar["rangeactivate"] = "1"
TOOL.ClientConVar["range"] = "300"
TOOL.ClientConVar["onlyplayers"] = "1"
TOOL.ClientConVar["unburrowkey"] = ""

if ( CLIENT ) then

language.Add( "Tool.Automatic_AntlionGuardSummons.name", "AntlionGuard Summons Tool" )
language.Add( "Tool.Automatic_AntlionGuardSummons.desc", "Generates Antlions guards capable of summoning antlions." )--Genera Antlions guards capaces de convocar antlions.
language.Add( "Tool.Automatic_AntlionGuardSummons.0", "Choose the model and options in the tool's menu." )--Elige el modelo y opciones en el menu de la herramienta.

end

cleanup.Register( "myantsummon" )

if SERVER then
        local AntGuardSummon = {}
	
	local function Save( save )
	
		saverestore.WriteTable( AntGuardSummon, save )
		
	end
	
	local function Restore( restore )
	
		AntGuardSummon = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "AntGuardSummon", Save )
	saverestore.AddRestoreHook( "AntGuardSummon", Restore )

function makeantsummon(myantsummon,ply,model,rangeactivate,range,onlyplayers,unburrowkey)
	myantsummon:SetModelAntGuard( model )
	myantsummon:SetRangeAlert( range )
	myantsummon:SetActivateRange( rangeactivate )
	myantsummon:SetPlayersOnly( onlyplayers )
	myantsummon:BindingNumpads(ply:EntIndex(), unburrowkey)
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
                         
		local model = self:GetClientNumber("model")
		local rangeactivate = self:GetClientNumber("rangeactivate")
		local range = self:GetClientNumber("range")
		local onlyplayers = self:GetClientNumber("onlyplayers")
		local unburrowkey = self:GetClientNumber("unburrowkey")

		local myantsummon = ents.Create("antguardsummon")
		myantsummon:SetPos(trace.HitPos + Vector(0,0,12))
		myantsummon:SetAngles(ply:GetAngles())
		makeantsummon(myantsummon,ply,model,rangeactivate,range,onlyplayers,unburrowkey)
		myantsummon:Spawn()
	    myantsummon:Activate()
        
        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myantsummon");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myantsummon);
		undo.SetCustomUndoText("Undone Antlion Guard")
		undo.Finish();

                ply:AddCount( "AntGuardSummon", myantsummon )
		ply:AddCleanup( "AntGuardSummon", myantsummon )
		
		local index = ply:UniqueID()
		AntGuardSummon[ index ] 			= AntGuardSummon[ index ] or {}
		AntGuardSummon[ index ][1] 	= AntGuardSummon[ index ][1] or {}
		table.insert( AntGuardSummon[ index ][1], myantsummon )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<"})
	local combobox1 = {Label = "Guardian class", MenuButton = "0", Options = {}}--Clase de Guardiana
		combobox1.Options["Antlion Guard"] = {Automatic_AntlionGuardSummons_model = "0"}
		combobox1.Options["Antlion CaveGuard"] = {Automatic_AntlionGuardSummons_model = "1"}
		combobox1.Options["Antlion Guard Wasted"] = {Automatic_AntlionGuardSummons_model = "2"}
		combobox1.Options["Antlion Guard Artic"] = {Automatic_AntlionGuardSummons_model = "3"}
		combobox1.Options["Antlion CaveGuard Blue"] = {Automatic_AntlionGuardSummons_model = "4"}
		combobox1.Options["Antlion Guard Black"] = {Automatic_AntlionGuardSummons_model = "5"}
		combobox1.Options["Antlion Guard Aracnid"] = {Automatic_AntlionGuardSummons_model = "6"}
	self:AddControl("ComboBox", combobox1)
	self:AddControl("CheckBox", {Label = "Activate by distance (No Numpad)", Type = "Integer", Command = "Automatic_AntlionGuardSummons_rangeactivate"})--Activar por rango (No Numpad)
	self:AddControl("Slider", {Label = "Detection range", min = 100, max = 2000, Type = "Integer", Command = "Automatic_AntlionGuardSummons_range"})--Rango de deteccion
	self:AddControl("Label", {Text = "Normal range: 300"})--Rango Normal: 300
	self:AddControl("CheckBox", {Label = "Only activate by players near", Type = "Integer", Command = "Automatic_AntlionGuardSummons_onlyplayers"})--Solo activar por jugadores cerca
	self:AddControl("Numpad", {Label = "#Emerge", Command = "Automatic_AntlionGuardSummons_unburrowkey", ButtonSize = 22})--Emerger

	self:AddControl("Label", {Text = "=========TOOL REQUIREMENTS========="})
	self:AddControl("Label", {Text = ">>>NPC Variants by TR@VIESO/Krinifes (For skins of ant-guards)"})
end