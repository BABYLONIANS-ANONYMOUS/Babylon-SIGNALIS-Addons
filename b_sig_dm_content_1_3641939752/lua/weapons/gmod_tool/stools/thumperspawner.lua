--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Thumper Control"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar[ "thumpertype" ] = "0"
TOOL.ClientConVar[ "key_activate" ] = "4"
TOOL.ClientConVar[ "key_deactivate" ] = "5"

cleanup.Register( "ThumperControl" )

if SERVER then
        local Thumpers = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Thumpers, save )
		
	end
	
	local function Restore( restore )
	
		Thumpers = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Thumpers", Save )
	saverestore.AddRestoreHook( "Thumpers", Restore )

	function makethumper(ply,thumper)
		local index = ply:UniqueID()
		Thumpers[ index ] 			= Thumpers[ index ] or {}
		Thumpers[ index ][1] 	= Thumpers[ index ][1] or {}
		table.insert( Thumpers[ index ][1], thumper )

		undo.Create("Thumper Control")
		undo.AddEntity( thumper )
		undo.SetPlayer( ply )
	    undo.Finish()
	end
end

if (CLIENT) then
	language.Add("Tool.ThumperSpawner.name", "Thumper Control")
	language.Add("Tool.ThumperSpawner.desc", "Spawn a Thumper")
	language.Add("Tool.ThumperSpawner.0", "Left click to spawn a Thumper")

	language.Add( "Undone_Thumper Control", "Undone Thumper" )
	language.Add( "Cleanup_ThumperSpawner", "Thumper Control" )
	language.Add( "Cleaned_ThumperSpawner", "Cleaned up all Thumpers" )
	language.Add( "SBoxLimit_thumpers", "Maximum Thumpers Reached" )
end

function TOOL:LeftClick(trace)
    local thumpertype = self:GetClientNumber("thumpertype")
	local activate = self:GetClientNumber("key_activate" ) 
	local deactivate = self:GetClientNumber("key_deactivate")
    local ply = self:GetOwner()
    local ang = ply:GetAimVector():Angle()
    local thumper = ents.Create("auto_thumper")
	thumper:SetAngles(Angle(0,ang.y,0))
	thumper:SetThumperType(thumpertype)
	thumper:BindingNumpads(ply:EntIndex(), activate, deactivate)
	thumper:SetPos(trace.HitPos - trace.HitNormal + Vector(0, 0, 0))
	thumper:Spawn()
	thumper:Activate()
	thumper:CreateThumper()
    ply:AddCount( "Thumpers", thumper )
	ply:AddCleanup( "ThumperControl", thumper )
    makethumper(ply,thumper)
    return true
end

function TOOL.BuildCPanel( CPanel )
	CPanel:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	local combobox1 = {Label = "Thumper Type", MenuButton = "0", Description = "Thumper Type", Options = {}}
	combobox1.Options["Dust Scale - Small"] = {ThumperSpawner_thumpertype = "0"}
	combobox1.Options["Dust Scale - Large"] = {ThumperSpawner_thumpertype = "1"}
	CPanel:AddControl( "ComboBox", combobox1 )
	CPanel:AddControl( "Numpad", {
			Label = "#Activate Thumper",
			Label2 = "#Deactivate Thumper",
			Command = "ThumperSpawner_key_activate",
			Command2 = "ThumperSpawner_key_deactivate",
			ButtonSize = 22
	} )
end