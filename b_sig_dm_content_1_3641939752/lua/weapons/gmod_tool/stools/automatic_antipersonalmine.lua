--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Anti Personal Mine Tool"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_AntiPersonalMine_model", "models/roller_old_spikes.mdl")
TOOL.ClientConVar["dmg"] = "100"

if ( CLIENT ) then
	language.Add( "Tool.Automatic_AntiPersonalMine.name", "AntiPersonal Mine Tool" )
	language.Add( "Tool.Automatic_AntiPersonalMine.desc", "Anti-person mines buried in the ground." )--Minas anti-personas enterradas en el suelo.
	language.Add( "Tool.Automatic_AntiPersonalMine.0", "Choose the model and the damage in the tool's menu." )--Elije el modelo y el daño en el menu de la herramienta.
end

cleanup.Register( "myantipersonalmine" )

if SERVER then
    local AntiPersonalMine = {}
	
	local function Save( save )
		saverestore.WriteTable( AntiPersonalMine, save )
	end
	
	local function Restore( restore )
		AntiPersonalMine = saverestore.ReadTable( restore )
	end
	
	saverestore.AddSaveHook( "AntiPersonalMine", Save )
	saverestore.AddRestoreHook( "AntiPersonalMine", Restore )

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
		                        
		local model = tblClientCMDs["Automatic_AntiPersonalMine_model"]:GetString()
		local dmg = self:GetClientNumber("dmg")
		local myantipersonalmine = ents.Create("ent_antipersonalmine")
		myantipersonalmine:SetModel( model )
		if model == "models/magnet/submine/submine.mdl" then
			myantipersonalmine:SetPos( trace.HitPos + Vector(0,0,-22) )
			myantipersonalmine:SetAngles( Angle( math.random(-360,360),math.random(-360,360),math.random(-360,360) ) )
		elseif model == "models/roller_old_spikes.mdl" then
			myantipersonalmine:SetPos( trace.HitPos + Vector(0,0,-12) )
			myantipersonalmine:SetAngles( Angle( math.random(-360,360),math.random(-360,360),math.random(-360,360) ) )
		elseif model == "models/props_st/st_boundingmine.mdl" then
			myantipersonalmine:SetPos( trace.HitPos + Vector(0,0,-19) )
			myantipersonalmine:SetAngles( Angle(0, math.random(-360,360), 0) )
		end
		myantipersonalmine:SetMineDamage(dmg)
		myantipersonalmine:Spawn()
		myantipersonalmine:Activate()

		undo.Create("myantipersonalmine");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myantipersonalmine);
		undo.SetCustomUndoText("Undone AntiPersonal Mine")
		undo.Finish();

		ply:AddCount( "AntiPersonalMine", myantipersonalmine )
		ply:AddCleanup( "AntiPersonalMine", myantipersonalmine )
				
		local index = ply:UniqueID()
		AntiPersonalMine[ index ] 			= AntiPersonalMine[ index ] or {}
		AntiPersonalMine[ index ][1] 	= AntiPersonalMine[ index ][1] or {}
		table.insert( AntiPersonalMine[ index ][1], myantipersonalmine )
		return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>Encoded by TR@VIESO/Krinifes<<<<"})
	local model = vgui.Create( "PropSelect", self )
		model:SetConVar( "Automatic_AntiPersonalMine_model" )
		for k, v in pairs( list.Get( "MineModels" ) ) do
			model:AddModel( k )
		end
	self:AddItem( model )
	self:AddControl("Slider", {Label = "Damage", min = 10, max = 5000, Type = "Integer", Command = "Automatic_AntiPersonalMine_dmg"})
	self:AddControl("Label", {Text = "=========TOOL REQUIREMENTS========="})
	self:AddControl("Label", {Text = ">>>BMS-CSS Mini-Pack models by TR@VIESO/Krinifes (for mines models))"})
end

list.Set( "MineModels", "models/magnet/submine/submine.mdl", Vector( 0, 0, -28.5 ) )
list.Set( "MineModels", "models/roller_old_spikes.mdl", Vector( 0, 0, -11 ) )
list.Set( "MineModels", "models/props_st/st_boundingmine.mdl", Vector( 0, 0, -11 ) )