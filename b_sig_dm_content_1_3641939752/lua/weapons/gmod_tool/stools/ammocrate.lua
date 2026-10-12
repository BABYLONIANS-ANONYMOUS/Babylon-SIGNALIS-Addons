--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Ammo Crate Tool"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar[ "ammotype" ] = "0"

cleanup.Register( "AmmoCrate" )

if (CLIENT) then

	language.Add("Tool.AmmoCrate.name", "Ammo Crate Tool")
	language.Add("Tool.AmmoCrate.desc", "Spawn a Ammo Crate")
	language.Add("Tool.AmmoCrate.0", "Left click to spawn an Ammo Crate")

	language.Add( "Undone_Ammo Crate", "Undone a valuable Ammo Crate" )
	language.Add( "Cleanup_AmmoCrate", "Ammo Crate" )
	language.Add( "Cleaned_AmmoCrate", "Cleaned up all Ammo Crates" )

	language.Add("item_ammo_crate", "Ammo Crate")
end

function TOOL:LeftClick(trace)

	if (!trace.HitWorld) then
		return false 
	end

	if (CLIENT) then 
		return true 
	end
	local ammotype = self:GetClientNumber("ammotype")
	local ply = self:GetOwner()
    local ang = ply:GetAimVector():Angle() 
	if(ammotype == nil || !ammotype || ammotype < 0 || ammotype > 9) then
		ply:PrintMessage(3, "Please choose an Ammo Type")
		return false
	end

	ammocrate = ents.Create("auto_item_ammo")
	ammocrate:BoxType(0)
	ammocrate:SetBoxAmmoType(ammotype)
	ammocrate:SetPos(trace.HitPos - trace.HitNormal + Vector(0, 0, 17))
	ammocrate:SetOwner(self.Owner)
	ammocrate:SetAngles(Angle(0,ang.Yaw+180,0))
	ammocrate:Spawn()

	undo.Create("Ammo Crate")
	undo.AddEntity( ammocrate )
	undo.SetPlayer( ply )
	undo.Finish()

	ply:AddCleanup( "AmmoCrate", ammocrate )
	return true
end

function TOOL.BuildCPanel( CPanel )
	CPanel:AddControl("Label", {Text = ">>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<"})
	local combobox1 = {Label = "Ammo Type:", MenuButton = "0", Options = {}}
	combobox1.Options["Pistol"] = {AmmoCrate_ammotype = "0"}
	combobox1.Options["SMG"] = {AmmoCrate_ammotype = "1"}
	combobox1.Options["AR2"] = {AmmoCrate_ammotype = "2"}
	combobox1.Options["RPG Rounds"] = {AmmoCrate_ammotype = "3"}
	combobox1.Options["Buckshot"] = {AmmoCrate_ammotype = "4"}
	combobox1.Options["Grenades"] = {AmmoCrate_ammotype = "5"}
	combobox1.Options["357"] = {AmmoCrate_ammotype = "6"}
	combobox1.Options["XBowBolt"] = {AmmoCrate_ammotype = "7"}
	combobox1.Options["AR2 Alt-Fire Round"] = {AmmoCrate_ammotype = "8"}
	combobox1.Options["SMG Alt-Fire Grenade"] = {AmmoCrate_ammotype = "9"}

	CPanel:AddControl( "ComboBox", combobox1 )
end