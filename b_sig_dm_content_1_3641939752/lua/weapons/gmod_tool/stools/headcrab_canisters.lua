--Source Code by TR@VIESO/Krinifes--
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Headcrab Canisters"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar["method"] = "0"
TOOL.ClientConVar["type"] = "0"
TOOL.ClientConVar["number"] = "0"
TOOL.ClientConVar["fire"] = "0"
TOOL.ClientConVar["activateradius"] = "0"
TOOL.ClientConVar["time"] = "0"
TOOL.ClientConVar["damage"] = "0"
TOOL.ClientConVar["radius"] = "0"
TOOL.ClientConVar["lifetime"] = "0"
TOOL.ClientConVar["simultanius"] = "0"

if ( CLIENT ) then
	language.Add( "Tool.headcrab_canisters.name", "Headcrab Canisters Launcher" )
	language.Add( "Tool.headcrab_canisters.desc", "Launch Canisters of headcrabs at a specific point with the assigned key." )--Lanza Canisters de headcrabs en un punto especifico con la tecla asignada.
	language.Add( "Tool.headcrab_canisters.0", "Set speed, type of headcrabs, address, etc, in the tool panel." )--Configura velocidad, tipo de headcrabs, direccion, etc, en el panel de la herramienta.

	language.Add( "Tool.headcrab_canisters.activateradius", "Active radius" )
	language.Add( "Tool.headcrab_canisters.activateradius.help", "Activate per player in radius (0=disabled)")

end

cleanup.Register( "mycanister" )

if SERVER then
   	local Canisters = {}
	
	local function Save( save )
	
		saverestore.WriteTable( Canisters, save )
		
	end
	
	local function Restore( restore )
	
		Canisters = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "Canisters", Save )
	saverestore.AddRestoreHook( "Canisters", Restore )

function makecanister (plyid,shootpos,aimvector,ply,method,headcrabtype,headcrabnumber,ftime,damage,radius,lifetime,fire,mycanister,hitpos,simultanius,activateradius)
    mycanister:SetPlyid( plyid )
	mycanister:SetMethod( method )
	mycanister:SetType( headcrabtype )
	mycanister:SetNumber( headcrabnumber )
	mycanister:SetFtime ( ftime )
	mycanister:SetDamage( damage )
	mycanister:SetRadius( radius )
	mycanister:SetLifetime( lifetime )
	mycanister:SetSimultanius( simultanius )
    mycanister:SetHitposs( hitpos )
	mycanister:SetShootposs( shootpos )
	mycanister:SetAimedvector( aimvector )
	mycanister:SetActivateInRadius(activateradius)
	mycanister:BindingNumpads(ply:EntIndex(), fire)
end


function TOOL:LeftClick(trace)
	if (!trace.HitWorld) then
		return false 
	end

	if (CLIENT) then
		return true 
	end

    self.hitpos = trace.HitPos
    hitpos = self.hitpos              
    
    local plyid  = player.GetByID(tonumber(self:GetOwner()))
	local method = self:GetClientNumber("method")
	local headcrabtype = self:GetClientNumber("type")
	local headcrabnumber = self:GetClientNumber("number")
	local fire = self:GetClientNumber("fire")
	local activateradius = self:GetClientNumber("activateradius")
    local ftime = self:GetClientNumber("time")
	local damage = self:GetClientNumber("damage")
	local radius = self:GetClientNumber("radius")
	local lifetime = self:GetClientNumber("lifetime")
	local simultanius = self:GetClientNumber("simultanius")
    local ply = self:GetOwner()
    local shootpos = ply:GetShootPos()
    local aimvector = ply:GetAimVector()
    local ang = ply:GetAimVector():Angle()

    if (ftime == 0) then
		ply:PrintMessage(3, "The flight time can not be 0!")--El tiempo de vuelo no puede ser 0
		return 
	end

	local mycanister = ents.Create("mycanister")
    self.mycanister = mycanister
    self.mycanister:SetPos(trace.HitPos);
    self.mycanister:SetAngles(Angle(0,ang.Yaw,0));
    self.mycanister:SetPlayer(ply);
    self.mycanister:Spawn();
	self.mycanister:Activate();

    makecanister(plyid,shootpos,aimvector,ply,method,headcrabtype,headcrabnumber,ftime,damage,radius,lifetime,fire,mycanister,hitpos,simultanius,activateradius)

    self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)
	self.Weapon:SetNextSecondaryFire(CurTime() + 0.8)

    ply:AddCount( "Canisters", mycanister )
	ply:AddCleanup( "Canisters", mycanister )
		
	local index = ply:UniqueID()
	Canisters[ index ] 			= Canisters[ index ] or {}
	Canisters[ index ][1] 	= Canisters[ index ][1] or {}
	table.insert( Canisters[ index ][1], mycanister )

    return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<"})
	local combobox1 = {Label = "Headcrab class", MenuButton = "0", Options = {}}--Clase de Headcrab
		combobox1.Options["Headcrab"] = {headcrab_canisters_type = "0"}
		combobox1.Options["Headcrab Fast"] = {headcrab_canisters_type = "1"}
		combobox1.Options["Headcrab Poison"] = {headcrab_canisters_type = "2"}
	self:AddControl("ComboBox", combobox1)
	local combobox2 = {Label = "Direction", MenuButton = "0", Options = {}}--Direccion
		combobox2.Options["Summon Canister from Above and Opposite"] = {headcrab_canisters_method = "0"}
		combobox2.Options["Summon Canister from Above and Back"] = {headcrab_canisters_method = "1"}
		combobox2.Options["Summon Canister Directly from Above"] = {headcrab_canisters_method = "2"}
	self:AddControl("ComboBox", combobox2)
	self:AddControl("Slider", {Label = "Headcrab amount", min = 0, max = 40, Type = "Integer", Command = "headcrab_canisters_number"})
	self:AddControl("Slider", {Label = "Fly Time", min = 0, max = 15, Type = "Float", Command = "headcrab_canisters_time"})
	self:AddControl("Slider", {Label = "Damage", min = 0, max = 1000, Type = "Float", Command = "headcrab_canisters_damage"})
	self:AddControl("Slider", {Label = "Damage radius", min = 0, max = 2000, Type = "Float", Command = "headcrab_canisters_radius"})
	self:AddControl("Slider", {Label = "Smoke Time", min = 0, max = 120, Type = "Float", Command = "headcrab_canisters_lifetime"})
	self:AddControl("CheckBox", {Label = "Simultaneous Canisters on the same key", Command = "headcrab_canisters_simultanius"})
	self:AddControl("Slider", {Label = "#Tool.headcrab_canisters.activateradius", min = 0, max = 1000, Type = "Integer", Command = "headcrab_canisters_activateradius", Help = true})
	self:AddControl("Numpad", {Label = "#Launch Canister", Command = "headcrab_canisters_fire", ButtonSize = 22})
end