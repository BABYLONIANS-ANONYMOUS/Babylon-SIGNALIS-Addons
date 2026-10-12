timer.Create( "BuzzNo_NPC_ItemDrop", 1, 0, function()
-- Very Simple Code
for k, npc in pairs( ents.GetAll()  ) do
    if SERVER then
		if npc:IsValid() and npc:IsNPC() then
		npc:SetKeyValue( "spawnflags", "8192" ) -- Do Not Drop Weapons		
		end	
	end
end

end)