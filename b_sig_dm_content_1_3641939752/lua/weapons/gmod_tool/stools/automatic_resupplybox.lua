--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Item Crate Tool"
TOOL.Command		= nil
TOOL.ConfigName		= nil

if ( CLIENT ) then

language.Add( "Tool.Automatic_ResupplyBox.name", "Item Crate Tool" )
language.Add( "Tool.Automatic_ResupplyBox.desc", "Create supplies boxes for players." )--Crea cajas de suministros para los jugadores
language.Add( "Tool.Automatic_ResupplyBox.0", "The boxes will give the player what he needs most." )--Las cajas daran al jugador lo que mas necesita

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
	                        
	local myResupplyBox = ents.Create("auto_item_ammo")
	myResupplyBox:BoxType(1)
	myResupplyBox:SetPos(trace.HitPos + Vector(0,0,12))
	myResupplyBox:SetAngles(ply:GetAngles())
	myResupplyBox:Spawn()

	undo.Create("myResupplyBox");
	undo.SetPlayer(self:GetOwner());
	undo.AddEntity(myResupplyBox);
	undo.SetCustomUndoText("Undone Item Crate")
	undo.Finish();

	ply:AddCount( "ResupplyBox", myResupplyBox )
	ply:AddCleanup( "ResupplyBox", myResupplyBox )
	return true
end 

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<"})
end