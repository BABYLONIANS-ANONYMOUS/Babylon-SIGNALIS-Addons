player_manager.AddValidModel( "LSTR", "models/citric/signalis_lstr/elster_pm.mdl" )
list.Set( "PlayerOptionsModel", "LSTR", "models/citric/signalis_lstr/elster_pm.mdl" )
player_manager.AddValidHands( "LSTR", "models/citric/signalis_lstr/elster_arms_pm.mdl", 0, "00000000" )

//hook.Add( "PreDrawPlayerHands", "elster_arms_pm", function( hands, vm, ply, wpn )
//	if IsValid(hands) and hands:GetModel() == "models/citric/signalis_lstr/elster_arms_pm.mdl" then
//		hands:SetBodygroup(ply:GetBodygroup())
//	end
//end) --this will change the first person model when changing PM bodygroups. Cant get it to work for now.