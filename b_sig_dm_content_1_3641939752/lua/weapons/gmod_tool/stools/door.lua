local defaultlimit = 900

TOOL.ClientConVar[ "class" ] = "prop_dynamic"
TOOL.ClientConVar[ "model" ] = "models/props_combine/combine_door01.mdl"
TOOL.ClientConVar[ "open" ] = "1"
TOOL.ClientConVar[ "close" ] = "2"
TOOL.ClientConVar[ "autoclose" ] = "0"
TOOL.ClientConVar[ "closetime" ] = "5"
TOOL.ClientConVar[ "hardware" ] = "1"
cleanup.Register( "door" )

TOOL.Category		= "Travieso Tools"
TOOL.Name			= "Door Tool"		
TOOL.Command		= nil				
TOOL.ConfigName		= ""	

local GhostEntity

if SERVER then
	if !ConVarExists("sbox_maxdoors") then CreateConVar("sbox_maxdoors", defaultlimit, FCVAR_NOTIFY ) end

	function makedoor(ply,trace,ang,model,open,close,autoclose,closetime,class,hardware)
		local auto_door = ents.Create("auto_door")
		auto_door:SetPos( trace.HitPos )
		auto_door:SetAngles(Angle(0,ang.Yaw,0))
		auto_door:SetDoorPos(trace.HitPos)
		auto_door:SetDoorClass(class)
		auto_door:SetDoorModel(model)
		auto_door:SetAutoclose(autoclose)
		auto_door:SetClosetime(closetime)
		auto_door:SetDoorHardware(hardware)

		auto_door:BindingNumpads(ply:EntIndex(), open, close)
		
		auto_door:Spawn()	
		auto_door:Activate()
		auto_door:CreateNewDoor()

		local minn = auto_door.door:OBBMins()
		local newpos = Vector(trace.HitPos.X,trace.HitPos.Y,trace.HitPos.Z - (trace.HitNormal.z * minn.z) )
		auto_door.door:SetPos(newpos)
		auto_door:SetDoorPos(newpos)

		ply:AddCount( "doors", auto_door )
		ply:AddCleanup( "doors", auto_door )

		undo.Create("Door")
		undo.AddEntity( auto_door )
		undo.SetPlayer( ply )
		undo.Finish()
	end
end

if CLIENT then
	language.Add( "Tool.door.name", "Door" )
	language.Add( "Tool.door.desc", "Spawn a door" )
	language.Add( "Tool.door.0", "Click somewhere to spawn a door." )

	language.Add( "Undone_door", "Undone Door" )
	language.Add( "Cleanup_door", "Door" )
	language.Add( "SBoxLimit_doors", "Max doors reached!" )
	language.Add( "Cleaned_door", "Cleaned up all doors." )
end

function TOOL:LeftClick( tr )
	if CLIENT then return true end	
	local model	= self:GetClientInfo( "model" )
	local open = self:GetClientNumber( "open" ) 
	local close = self:GetClientNumber( "close" )  
	local class = self:GetClientInfo( "class" )  
	local ply = self:GetOwner()
	local ang = ply:GetAimVector():Angle() 
	local autoclose = self:GetClientNumber( "autoclose" )  
	local closetime = self:GetClientNumber( "closetime" )  
	local hardware = self:GetClientNumber( "hardware" )  
	if ( !self:GetSWEP():CheckLimit( "doors" ) ) then return false end
	
	makedoor(ply,tr,ang,model,open,close,autoclose,closetime,class,hardware)
	
	return true
end

function TOOL.BuildCPanel( CPanel )
	CPanel:AddControl( "Numpad", { Label = "#Door Open",Label2 = "#Door Close", Command = "door_open",Command2 = "door_close", ButtonSize = 22 } )
	
	local params = { Label = "Models", Height = 210, Options = {} }
	params.Options[ "TallCombineDoor" ] = { door_class = "prop_dynamic",door_model = "models/props_combine/combine_door01.mdl" }
	params.Options[ "ElevatorDoor" ] = { door_class = "prop_dynamic",door_model = "models/props_lab/elevatordoor.mdl" }
	params.Options[ "CombineDoor" ] = { door_class = "prop_dynamic",door_model = "models/combine_gate_Vehicle.mdl" }
	params.Options[ "SmallCombineDoor" ] = { door_class = "prop_dynamic",door_model = "models/combine_gate_citizen.mdl" }
	params.Options[ "Window" ] = { door_class = "prop_dynamic",door_model = "models/props_lab/blastwindow.mdl" }
	params.Options[ "Door1" ] = { door_hardware = "1",door_class = "prop_door_rotating",door_model = "models/props_c17/door01_left.mdl" }
	params.Options[ "Door2" ] = { door_hardware = "2",door_class = "prop_door_rotating",door_model = "models/props_c17/door01_left.mdl" }
	params.Options[ "Lab BlastDoor" ] = { door_class = "prop_dynamic",door_model = "models/props_doors/doorKLab01.mdl" }
	params.Options[ "ElevatorDoor2" ] = { door_class = "prop_dynamic",door_model = "models/props_silo/silo_elevator_door.mdl" }
	params.Options[ "GarageDoor" ] = { door_class = "prop_dynamic",door_model = "models/props_mining/techgate01_outland03.mdl" }
	CPanel:AddControl( "ListBox", params )
	
	CPanel:AddControl( "Checkbox", { Label = "#AutoClose", Command = "door_autoclose" } )
	CPanel:AddControl( "Slider",  { Label	= "#AutoClose Delay",
									Type	= "Float",
									Min		= 0,
									Max		= 100,
									Command = "door_closetime" }	 )
	
end

function TOOL:UpdateGhostThruster( ent, plr )

	if ( !ent ) then return end
	if ( !ent:IsValid() ) then return end

	local tr 	= util.GetPlayerTrace( plr )
	local trace 	= util.TraceLine( tr )
	if (!trace.Hit) then return end
		local ang = plr:GetAimVector():Angle() 
		local minn = ent:OBBMins()
		local newpos = Vector(trace.HitPos.X,trace.HitPos.Y,trace.HitPos.Z - (trace.HitNormal.z * minn.z))
		ent:SetPos( newpos )
		ent:SetAngles(Angle(0,ang.Yaw,0))
	
end


function TOOL:Think()

	if (!self.GhostEntity || !self.GhostEntity:IsValid() || self.GhostEntity:GetModel() != self:GetClientInfo( "model" )) then
		self:MakeGhostEntity( self:GetClientInfo( "model" ), Vector(0,0,0), Angle(0,0,0) )
	end
	
	self:UpdateGhostThruster( self.GhostEntity, self:GetOwner() )
	
end
