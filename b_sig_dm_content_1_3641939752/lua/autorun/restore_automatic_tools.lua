if (SERVER) then
	local classes = {
		"path_patrol",
		"airstrikecontrol",
		"antguardsummon",
		"auto_dinamic_light",
		"auto_thumper",
		"auto_fadescreen",
		"auto_militaryairstrike",
		"auto_shakecontrol",
		"auto_bullseye",
		"battleloop",
		"cannoncontrol",
		"dropminescontrol",
		"ent_pathdirector",
		"ent_pathlinker",
		"gunshipcontrol",
		"ent_explosivecar",
		"helibombcontrol",
		"helibombtargetcontrol",
		"helicoptercontrol",
		"mycanister",
		"searcher_entity",
		"sent_fadingdoor",
		"stridercontrol",
		"vortigauntcontrol",
		"auto_door"
	}

	timer.Simple(3,function() 
		for k,class in pairs(classes) do
			//print("Buscando Ents para restaurar de clase: ", class)
			local entities = ents.FindByClass(class)
			for key,ent in pairs(entities) do
				print("[Travieso Tools] Restoring entity: ", ent)
				if class == "auto_militaryairstrike" then
					print("[Travieso Tools] Target Class: ", ent.DirectorClass)
					print("[Travieso Tools] Target Name: ", ent.DirectorName)
				elseif class == "airstrikecontrol" then
					print("[Travieso Tools] Gunship Name: ", ent.gunship)
					print("[Travieso Tools] Gunship Target: ", ent.target)
				elseif class == "searcher_entity" then
					print("[Travieso Tools] Entity Class: ", ent:GetEntityType())
					print("[Travieso Tools] Entity Name: ", ent:GetEntityName())
				elseif class == "gunshipcontrol" then
					print("[Travieso Tools] Gunship Name: ", ent:GetGunship())
				elseif class == "dropminescontrol" then
					print("[Travieso Tools] Dropship Name: ", ent:GetDropship())
				elseif class == "vortigauntcontrol" then
					print("[Travieso Tools] Vortigaunt Name: ", ent:GetVortigaunt())
				elseif class == "stridercontrol" then
					print("[Travieso Tools] Strider Name: ", ent:GetStrider())
				elseif class == "cannoncontrol" then
					print("[Travieso Tools] Strider Name: ", ent.strider)
					print("[Travieso Tools] Strider Target: ", ent.target)
				elseif class == "stridercontrol" then
					print("[Travieso Tools] Strider Name: ", ent:GetStrider())
				elseif class == "helibombcontrol" then
					print("[Travieso Tools] Helicopter Name: ", ent.helicopter)
				elseif class == "helibombtargetcontrol" then
					print("[Travieso Tools] Helicopter Name: ", ent.helicopter)
					print("[Travieso Tools] Helicopter Target: ", ent.target)
				elseif class == "helicoptercontrol" then
					print("[Travieso Tools] Helicopter Name: ", ent:GetHelicopter())
				end
				ent:MyRestore()
			end
		end
	end)
end