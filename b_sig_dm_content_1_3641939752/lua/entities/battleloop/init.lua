--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_junk/PopCan01a.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);

	self.sounds = nil
	self.nextsound = 0
	self.nextsound1 = 0
	self.nextsound2 = 0
	self.play = false
	self.count1 = 0
	self.count2 = 0
end

function ENT:ChooseTime()
	if self:GetMaxTime() > 0 then
		return math.random(self:GetMinTime(),self:GetMaxTime())
	else
		return false
	end
end

function ENT:ChooseOriginSound(soundchoose, volumen, pitch, isNotWorldSound)
	if self:GetPlayPlayers() == 1 then
		for _, p in pairs(player:GetAll()) do
			p:EmitSound(soundchoose, volumen, pitch)
		end
	elseif isNotWorldSound then
		if soundchoose == "mw2_radiochatter.mp3" then volumen = 66 end
		self:EmitSound(soundchoose, volumen, pitch)
	else
		sound.Play(soundchoose, self:GetPos(), volumen, pitch, 1)
	end
end

function ENT:Think()
	if self:GetAlways() == 1 || self.play == true then
		if self:GetMode() == 0 then // Batalla Agresiva
		    if self.sounds == nil then
		    	self.sounds = {"abrams_firefar1.wav",
						    "abrams_firefar2.wav",
						    "ambient/levels/streetwar/city_battle3.wav",
						    "ambient/levels/streetwar/city_scream3.wav",
						    "ambient/levels/streetwar/city_battle4.wav",
						    "ambient/levels/streetwar/city_battle5.wav",
						    "ambient/levels/streetwar/city_battle6.wav",
						    "ambient/levels/streetwar/city_battle7.wav",
						    "ambient/levels/streetwar/city_battle8.wav",
						    "ambient/levels/streetwar/city_battle9.wav",
						    "ambient/levels/streetwar/city_battle10.wav",
						    "ambient/levels/streetwar/city_battle14.wav",
						    "ambient/levels/streetwar/city_battle16.wav",
						    "ambient/levels/streetwar/city_battle17.wav",
						    "ambient/levels/streetwar/city_battle18.wav",
						    "ambient/levels/streetwar/city_battle19.wav",
						    "ambient/explosions/explode_8.wav",
						    "ambient/explosions/explode_5.wav",
						    "ambient/explosions/explode_9.wav",
						    "ambient/explosions/exp1.wav",
						    "ambient/explosions/exp2.wav",
						    "ambient/explosions/exp3.wav",
						    "ambient/explosions/exp4.wav",
						    "battle_ambience/Bushmaster_Fire_Very_Far_OpenField_Wave.wav",
						    "battle_ambience/Explosion_Ambience_Close_Wave 0 0 0.wav",
							"battle_ambience/Explosion_Ambience_Distant_Wave 0 0 0.wav",
							"battle_ambience/Explosion_Ambience_Far_Wave 0 0 0.wav",
							"battle_ambience/Explosion_Ambience_Far_Wave 1 0 0.wav",
							"battle_ambience/Explosion_Ambience_Far_Wave 2 0 0.wav",
							"battle_ambience/Mortar_Fire_Distant_Wave 0 0 0.wav",
							"battle_ambience/Mortar_Fire_Distant_Wave 0 1 0.wav",
							"battle_ambience/Mortar_Fire_Distant_Wave 1 0 0.wav",
							"battle_ambience/OpenField_Reflections_Far_Wave 0 0 0.wav",
							"battle_ambience/OpenField_Reflections_Far_Wave 1 0 0.wav",
							"battle_ambience/OpenField_Reflections_Far_Wave 2 0 0.wav",
							"battle_ambience/Reflection_Big_AT_Wave 0 0 0.wav",
							"battle_ambience/Reflection_Far_Urban_Wave 0 0 0.wav",
							"battle_ambience/Reflection_Far_Urban_Wave 1 0 0.wav",
							"battle_ambience/Reflection_Sniper_Wave 0 0 0.wav",
							"battle_ambience/Reflection_Sniper_Wave 1 0 0.wav",
							"battle_ambience/Reflection_Sniper_Wave 2 0 0.wav",
							"battle_ambience/Reflection_Sniper_Wave 3 0 0.wav",
							"battle_ambience/Reflection_Sniper_Wave 4 0 0.wav",
							"battle_ambience/Reflection_Sniper_Wave 5 0 0.wav",
							"battle_ambience/Reflection_Sniper_Wave 6 0 0.wav",
							"battle_ambience/Shotgun_Fire_Far_Urban_Wave 0 0 0.wav",
							"battle_ambience/Shotgun_Fire_Far_Urban_Wave 0 1 0.wav",
							"battle_ambience/Shotgun_Fire_Far_Wave 0 0 0.wav",
							"battle_ambience/Shotgun_Fire_Very_Far_Urban_Wave 1 0 0.wav",
							"battle_ambience/Shotgun_Fire_Very_Far_Urban_Wave 2 0 0.wav",
							"battle_ambience/Shotgun_Fire_Very_Far_Urban_Wave 3 0 0.wav",
							"battle_ambience/Shotgun_Fire_Very_Far_Wave 0 0 0.wav",
							"battle_ambience/Shotgun_Fire_Very_Far_Wave 1 0 0.wav",
							"battle_ambience/Shotgun_Fire_Very_Far_Wave 2 0 0.wav",
							"battle_ambience/Sniper_Fire_Far_Urban_Wave 0 0 0.wav",
							"battle_ambience/Sniper_Fire_Far_Urban_Wave 1 0 0.wav",
							"battle_ambience/Sniper_Fire_Far_Urban_Wave 2 0 0.wav",
							"battle_ambience/Sniper_Fire_Far_Urban_Wave 3 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Urban_Wave 0 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Urban_Wave 1 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Urban_Wave 2 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Urban_Wave 3 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Urban_Wave 4 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Wave 0 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Wave 1 0 0.wav",
							"battle_ambience/Sniper_Fire_Very_Far_Wave 2 0 0.wav"}
		    end
		    if CurTime() >= self.nextsound then
			    local sound = self.sounds[math.random(1,66)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(3,6))
		    end
		    if CurTime() >= self.nextsound1 then
		    	local sound = self.sounds[math.random(1,66)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound1 = CurTime() + (self:ChooseTime() || math.random(2,5))
		    end
		    if CurTime() >= self.nextsound2 then
				self:ChooseOriginSound("battle_loop.wav",500,100,false)
				self.nextsound2 = CurTime() + (self:ChooseTime() || math.random(17,19))
		    end
		elseif self:GetMode() == 1 then // Batalla
			if self.sounds == nil then
				self.sounds = {"abrams_firefar1.wav",
							"abrams_firefar2.wav",
							"ambient/levels/streetwar/city_scream3.wav"}
		    end
		    if CurTime() >= self.nextsound then
				local sound = self.sounds[math.random(1,3)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(12,44))
		    end
		    if CurTime() >= self.nextsound2 then
				self:ChooseOriginSound("battle_loop.wav",500,100,false)
				self.nextsound2 = CurTime() + (self:ChooseTime() || math.random(17,19))
		    end
		elseif self:GetMode() == 2 then // Revueltas
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("ambient/levels/streetwar/city_riot2.wav",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(15,34))
		    end
		elseif self:GetMode() == 3 then // Escombros
		    if self.sounds == nil then
		    	  self.sounds = {"ambient/levels/streetwar/building_rubble1.wav",
								"ambient/levels/streetwar/building_rubble2.wav",
								"ambient/levels/streetwar/building_rubble3.wav",
								"ambient/levels/streetwar/building_rubble4.wav",
								"ambient/levels/streetwar/building_rubble5.wav"}
		    end
		    if CurTime() >= self.nextsound then
		    	local sound = self.sounds[math.random(1,5)]
				self:ChooseOriginSound(sound,500,100,false)
				if sound == "ambient/levels/streetwar/building_rubble4.wav" || sound == "ambient/levels/streetwar/building_rubble5.wav" then
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(3,20))
				else
					self.nextsound = CurTime() + (self:ChooseTime() ||  math.random(1,11))
				end
		    end
		elseif self:GetMode() == 4 then // APCs y Helicopteros
			if self.sounds == nil then
				  self.sounds = {"ambient/levels/streetwar/heli_distant1.wav",
								"ambient/levels/streetwar/apc_distant3.wav",
								"ambient/levels/streetwar/heli_distant1.wav",
								"ambient/levels/streetwar/apc_distant1.wav"}
			end
			if CurTime() >= self.nextsound then	
		    	local sound = self.sounds[math.random(1,4)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(9,20))
		    end
		elseif self:GetMode() == 5 then // Marchas
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("ambient/levels/streetwar/marching_distant1.wav",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(50,90))
		    end
		elseif self:GetMode() == 6 then // Marchas Rapidas
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("ambient/levels/streetwar/marching_distant2.wav",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(24,48))
		    end
		elseif self:GetMode() == 7 then // Valle Antlion
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					  self.sounds = {"ambient/levels/coast/antlion_hill_ambient1.wav",
								"ambient/levels/coast/antlion_hill_ambient2.wav",
								"ambient/levels/coast/antlion_hill_ambient4.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,3)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(5,17))
		    end
		elseif self:GetMode() == 8 then // Aves
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					  self.sounds = {"ambient/levels/coast/coastbird1.wav",
								"ambient/levels/coast/coastbird2.wav",
								"ambient/levels/coast/coastbird3.wav",
								"ambient/levels/coast/coastbird4.wav",
								"ambient/levels/coast/coastbird5.wav",
								"ambient/levels/coast/coastbird6.wav",
								"ambient/levels/coast/coastbird7.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,7)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(2,16))
		    end
		elseif self:GetMode() == 9 then // Gaviotas
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/coast/seagulls_ambient1.wav",
								"ambient/levels/coast/seagulls_ambient2.wav",
								"ambient/levels/coast/seagulls_ambient3.wav",
								"ambient/levels/coast/seagulls_ambient4.wav",
								"ambient/levels/coast/seagulls_ambient5.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,5)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(5,22))
		    end
		elseif self:GetMode() == 10 then // Antlions Luchando (Adentro)
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/prison/inside_battle_antlion1.wav",
								"ambient/levels/prison/inside_battle_antlion2.wav",
								"ambient/levels/prison/inside_battle_antlion3.wav",
								"ambient/levels/prison/inside_battle_antlion4.wav",
								"ambient/levels/prison/inside_battle_antlion6.wav",
								"ambient/levels/prison/inside_battle_antlion7.wav",
								"ambient/levels/prison/inside_battle_antlion8.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,7)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(3,15))
		    end
		elseif self:GetMode() == 11 then // Zombies Luchando/llamados (Adentro/Lejos)
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/prison/inside_battle_zombie1.wav",
								"ambient/levels/prison/inside_battle_zombie2.wav",
								"ambient/levels/prison/inside_battle_zombie3.wav",
								"ambient/creatures/town_zombie_call1.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,4)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(13,34))
		    end
		elseif self:GetMode() == 12 then // Combine Soldiers (Adentro)
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/prison/inside_battle_soldier1.wav",
								"ambient/levels/prison/inside_battle_soldier2.wav",
								"ambient/levels/prison/inside_battle_soldier3.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,3)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(2,12))
		    end
		elseif self:GetMode() == 13 then // Batalla Agresiva (Adentro) 
		    if self.sounds == nil then
		    	self.sounds = {"ambient/levels/prison/inside_battle1.wav",
						    "ambient/levels/streetwar/city_battle12.wav",
						    "ambient/levels/prison/inside_battle2.wav",
						    "ambient/levels/prison/inside_battle3.wav",
						    "ambient/levels/prison/inside_battle4.wav",
						    "ambient/levels/prison/inside_battle5.wav",
						    "ambient/levels/prison/inside_battle6.wav",
						    "ambient/levels/prison/inside_battle7.wav",
						    "ambient/levels/prison/inside_battle8.wav",
						    "ambient/levels/prison/inside_battle9.wav"}
		    end
		    if CurTime() >= self.nextsound then
		    	local sound = self.sounds[math.random(1,10)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(1,4))
		    end
		    if CurTime() >= self.nextsound1 then
		    	local sound = self.sounds[math.random(1,10)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound1 = CurTime() + (self:ChooseTime() || math.random(2,5))
		    end
		elseif self:GetMode() == 14 then // Batalla (Adentro)
		    if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/prison/inside_battle1.wav",
								"ambient/levels/streetwar/city_battle12.wav",
								"ambient/levels/prison/inside_battle2.wav",
								"ambient/levels/prison/inside_battle3.wav",
								"ambient/levels/prison/inside_battle4.wav",
								"ambient/levels/prison/inside_battle5.wav",
								"ambient/levels/prison/inside_battle6.wav",
								"ambient/levels/prison/inside_battle7.wav",
								"ambient/levels/prison/inside_battle8.wav",
								"ambient/levels/prison/inside_battle9.wav",
								"ambient/levels/streetwar/city_battle12.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,11)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(2,6))
		    end
		elseif self:GetMode() == 15 then // Truenos
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/atmosphere/thunder1.wav",
				 				"ambient/atmosphere/thunder2.wav",
				 				"ambient/atmosphere/thunder3.wav",
				   				"ambient/atmosphere/thunder4.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,4)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(12,27))
		    end
		elseif self:GetMode() == 16 then // Tormenta de Portales
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/citadel/portal_beam_shoot1.wav",
				 				"ambient/levels/citadel/portal_beam_shoot2.wav",
				  				"ambient/levels/citadel/portal_beam_shoot3.wav",
				   				"ambient/levels/citadel/portal_beam_shoot4.wav",
				    			"ambient/levels/citadel/portal_beam_shoot5.wav",
				     			"ambient/levels/citadel/portal_beam_shoot6.wav",
				      			"HL1/ambience/port_suckin1.wav",
				       			"ambient/levels/citadel/portal_open1_adpcm.wav",
				       			"ambient/machines/teleport1.wav",
				       			"ambient/machines/teleport3.wav",
				       			"ambient/machines/teleport4.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,11)]
				self:ChooseOriginSound(sound,500,100,false)
				if sound == "ambient/levels/citadel/portal_open1_adpcm.wav" then
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(7,9))
				else
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(2,6))
				end
		    end
		elseif self:GetMode() == 17 then // Portales
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/citadel/portal_beam_shoot1.wav", 
								"ambient/levels/citadel/portal_beam_shoot2.wav", 
								"ambient/levels/citadel/portal_beam_shoot3.wav", 
								"ambient/levels/citadel/portal_beam_shoot4.wav", 
								"ambient/levels/citadel/portal_beam_shoot5.wav", 
								"ambient/levels/citadel/portal_beam_shoot6.wav", 
								"HL1/ambience/port_suckin1.wav", 
								"ambient/levels/citadel/portal_open1_adpcm.wav", 
								"ambient/machines/teleport1.wav",
				       			"ambient/machines/teleport3.wav",
				       			"ambient/machines/teleport4.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,11)]
				self:ChooseOriginSound(sound,500,100,false)
				if sound == "ambient/levels/citadel/portal_open1_adpcm.wav" then
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(15,28))
				else
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(12,25))
				end
		    end
		elseif self:GetMode() == 18 then // Zancudos
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/levels/streetwar/strider_distant1.wav",
				 				"ambient/levels/streetwar/strider_distant2.wav",
				  				"ambient/levels/streetwar/strider_distant3.wav",
				   				"ambient/levels/streetwar/strider_distant_walk1.wav",
				    			"npc/strider/strider_hunt1.wav",
				     			"npc/strider/strider_hunt2.wav",
				      			"npc/strider/strider_hunt3.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,7)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(9,21))
		    end
		elseif self:GetMode() == 19 then // Desertico
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("r_ambience_desertday_noloop.wav",500,100,false)
				self.nextsound = CurTime() + 68
		    end
		elseif self:GetMode() == 20 then // Desertico Nocturno
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("r_ambience_desertnight_noloop.wav",500,100,false)
				self.nextsound = CurTime() + 38
		    end
		elseif self:GetMode() == 21 then // Basura Toxica
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("r_ambience_toxicwaste_noloop.wav",500,100,false)
				self.nextsound = CurTime() + 20
		    end
		elseif self:GetMode() == 22 then // Miedo
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/creatures/town_moan1.wav",
								"ambient/creatures/town_muffled_cry1.wav",
								"ambient/creatures/town_scared_breathing1.wav",
								"ambient/creatures/town_scared_breathing2.wav",
								"ambient/creatures/town_scared_sob1.wav",
								"ambient/creatures/town_scared_sob2.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,6)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(13,34))
		    end
		elseif self:GetMode() == 23 then // Moscas
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/creatures/flies1.wav",
								"ambient/creatures/flies2.wav",
								"ambient/creatures/flies3.wav",
								"ambient/creatures/flies4.wav",
								"ambient/creatures/flies5.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,5)]
				self:ChooseOriginSound(sound,62,100,true)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(4,12))
		    end
		elseif self:GetMode() == 24 then // Ratas
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"ambient/creatures/rats1.wav",
								"ambient/creatures/rats2.wav",
								"ambient/creatures/rats3.wav",
								"ambient/creatures/rats4.wav"}
				end
				local sound = self.sounds[math.random(1,4)]
				self:ChooseOriginSound(sound,62,100,true)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(6,16))
		    end
		elseif self:GetMode() == 25 then // Sirenas Policiacas
			if self.sounds == nil then
				self.lastmegasound = 0
				self.sounds = {"sirens_ambience/ambulances_pass.mp3",
							"sirens_ambience/police_pass.mp3",
							"sirens_ambience/police_pass2.mp3",
							"sirens_ambience/police_pass3.wav",
							"sirens_ambience/ambulance_pass.wav",
							"sirens_ambience/firetruck_pass.wav"}
			end
			if CurTime() >= self.nextsound && self.lastmegasound + 140 < CurTime() then
			    local sound = self.sounds[math.random(1,6)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(30,65))
		    end
		    if CurTime() >= self.nextsound1 then
				self:ChooseOriginSound("emergencyvehicles_pass.wav",500,100,false)
				self.nextsound1 = CurTime() + (self:ChooseTime() || math.random(290,500))
				self.lastmegasound = CurTime()
		    end
		elseif self:GetMode() == 26 then // Bombardeos de jets
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"mortar/jet_attackbomb_incoming_distant1.wav",
								"mortar/jet_attackbomb_incoming_distant2.wav",
								"mortar/jet_attackbomb_incoming_distant3.wav",
								"mortar/jet_attackbomb_incoming_distant4.wav",
								"mortar/jet_attackbomb_incoming_distant5.wav"}
				end
				local sound = self.sounds[math.random(1,5)]
				self:ChooseOriginSound(sound,500,115,false)
				if math.random(1,4) <= 3 then
					self.nextsound = CurTime() + math.random(2.5,3.9)
				else
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(30,100))
				end
		    end
		elseif self:GetMode() == 27 then // Morteros
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"mortar/mortar_incoming_distant1.wav",
								"mortar/mortar_incoming_distant2.wav",
								"mortar/mortar_incoming_distant3.wav"}
				end
				local sound = self.sounds[math.random(1,3)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(6,16))
		    end
		elseif self:GetMode() == 28 then // Vehiculos pasando
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"passby_vehicles/AN22_Flyby_01_wav 0 0 0.wav",
								"passby_vehicles/ATV_QuadBike_PassBy 0 0 0.wav",
								"passby_vehicles/ATV_QuadBike_PassBy 1 0 0.wav",
								"passby_vehicles/BM23_Passby 0 0 0.wav",
								"passby_vehicles/DPV_FAAV_PassBy_Wave 0 0 0.wav",
								"passby_vehicles/HiMars_Passby 0 0 0.wav",
								"passby_vehicles/Humvee_PassBy_Wave 0 0 0.wav",
								"passby_vehicles/Vodnik_PassBy_Wave 0 0 0.wav"}
				end
				local sound = self.sounds[math.random(1,8)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(50,120))
		    end
		elseif self:GetMode() == 29 then // Jets volando
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"flyby_air/Jet_FlyBy 0 0 0.wav",
								"flyby_air/Jet_FlyBy 1 0 0.wav",
								"flyby_air/Jet_FlyBy 2 0 0.wav",
								"flyby_air/Jet_FlyBy 3 0 0.wav",
								"flyby_air/Jet_FlyBy 4 0 0.wav",
								"flyby_air/Jet_FlyBy 5 0 0.wav",
								"flyby_air/Jet_FlyBy 6 0 0.wav"}
				end
				local sound = self.sounds[math.random(1,7)]
				self:ChooseOriginSound(sound,500,100,false)
				if math.random(1,4) <= 3 then
					self.nextsound = CurTime() + math.random(4.1,5.7)
				else
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(40,250))
				end
		    end
		elseif self:GetMode() == 30 then // Aviones A10 volando
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"flyby_air/A10_Flyby_Wave 0 0 0.wav",
								"flyby_air/A10_Flyby_Wave 1 0 0.wav",
								"flyby_air/A10_Flyby_Wave 2 0 0.wav",
								"flyby_air/A10_Flyby_Wave 3 0 0.wav"}
				end
				local sound = self.sounds[math.random(1,4)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(80,200))
		    end
		elseif self:GetMode() == 31 then // Helicopteros militares volando
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"flyby_air/Helicopter_Big_Flyby_Wave 0 0 0.wav",
								"flyby_air/Helicopter_Big_Flyby_Wave 1 0 0.wav",
								"flyby_air/Helicopter_Big_Flyby_Wave 2 0 0.wav",
								"flyby_air/Helicopter_Big_Flyby_Wave 3 0 0.wav",
								"flyby_air/Helicopter_Big_Flyby_Wave 4 0 0.wav",
								"flyby_air/Wz11_Flyby 0 0 0.wav",
								"flyby_air/Wz11_Flyby 1 0 0.wav",
								"flyby_air/Wz11_Flyby 2 0 0.wav",
								"flyby_air/Wz11_Flyby 3 0 0.wav",
								"flyby_air/Wz11_Flyby 4 0 0.wav"}
				end
				local sound = self.sounds[math.random(1,10)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(50,150))
		    end
		elseif self:GetMode() == 32 then // Helicopteros pequeños volando
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"flyby_air/AH6_LittleBird_Flyby 0 0 0.wav",
								"flyby_air/AH6_LittleBird_Flyby 1 0 0.wav",
								"flyby_air/AH6_LittleBird_Flyby 2 0 0.wav",
								"flyby_air/AH6_LittleBird_Flyby 3 0 0.wav"}
				end
				local sound = self.sounds[math.random(1,4)]
				self:ChooseOriginSound(sound,500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(70,200))
		    end
		elseif self:GetMode() == 33 then // Alarma de ciudad
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("city_emegency/alarm_city.wav",500,100,false)
				self.nextsound = CurTime() + 11.8
		    end
		elseif self:GetMode() == 39 then // Alarma de ciudad bajo ataque/peligro nuclear
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("city_emegency/siren_nuclear.mp3",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(220,330))
		    end
		elseif self:GetMode() == 40 then // Alarma de ataque aereo
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("city_emegency/air_raid_siren_modern.mp3",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(200,300))
		    end
		elseif self:GetMode() == 34 then // Mensaje de evacuacion
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("city_emegency/evacuation_message_alarm.wav",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(70,150))
		    end
		elseif self:GetMode() == 41 then // Alarma ataque aereo/evacuacion/nuclear aleatoria
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.cityalarmcount = 0
					self.sounds = {"city_emegency/evacuation_message_alarm.wav",
									"city_emegency/siren_nuclear.mp3",
									"city_emegency/alarm_city.wav",
				 				    "city_emegency/air_raid_siren_modern.mp3"}
		    	end
		    	local sound 
		    	if self.cityalarmcount == 0 then
		    		sound = self.sounds[math.random(1,4)]
		    	else
		    		sound = self.sounds[3]
		    	end
				self:ChooseOriginSound(sound,500,100,false)
				if sound == "city_emegency/evacuation_message_alarm.wav" then
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(70,150))
				elseif sound == "city_emegency/siren_nuclear.mp3" then
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(220,330))
				elseif sound == "city_emegency/alarm_city.wav" then
					if self.cityalarmcount == 0 then
						self.cityalarmcount = 10
					else
						self.cityalarmcount = self.cityalarmcount-1
					end
					self.nextsound = CurTime() + 11.8
				else
					self.nextsound = CurTime() + (self:ChooseTime() || math.random(200,300))
				end
		    end
		elseif self:GetMode() == 35 then // Disturbios fuertes / Multitudes en panico
			if CurTime() >= self.nextsound then
				if self.sounds == nil then
					self.sounds = {"city_emegency/riots_hard.wav",
				 				   "city_emegency/crowd_panic_ambience.wav"}
		    	end
		    	local sound = self.sounds[math.random(1,2)]
				self:ChooseOriginSound(sound,500,100,false)
				if sound == "city_emegency/crowd_panic_ambience.wav" then
					self.nextsound = CurTime() + math.random(110,115)
				else
					self.nextsound = CurTime() + math.random(54,57)
				end
		    end
		elseif self:GetMode() == 36 then // Soldados 1
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("city_emegency/soldier_shotingstreet1.wav",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(60,100))
		    end
		elseif self:GetMode() == 37 then // Soldados 2
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("city_emegency/soldier_shotingbuilding1.wav",500,100,false)
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(65,80))
		    end
		elseif self:GetMode() == 38 then // Mega guerra
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("city_emegency/megawar_close.mp3",500,100,false)
				self.nextsound = CurTime() + math.random(34,37)
		    end
		elseif self:GetMode() == 42 then // Military Radio Chatter in war
			if CurTime() >= self.nextsound then
				self:ChooseOriginSound("mw2_radiochatter.mp3",30,100,true)
				self.nextsound = CurTime() + 816
		    end
		elseif self:GetMode() == 43 then // Disparos y explosiones (distantes)
			if CurTime() >= self.nextsound then
				local lottery = math.random(1,4)
				if lottery == 1 then
					self:ChooseOriginSound("random_amb_l4d/dist_machinegun_0".. math.random(1,6) ..".wav",500,100,false)
				elseif lottery == 2 then
					self:ChooseOriginSound("random_amb_l4d/dist_explosion_0".. math.random(1,3) ..".wav",500,100,false)
				elseif lottery == 3 then
					self:ChooseOriginSound("random_amb_l4d/dist_pistol_0".. math.random(1,2) ..".wav",500,100,false)
				elseif lottery == 4 then
					self:ChooseOriginSound("random_amb_l4d/dist_gun_0".. math.random(1,5) ..".wav",500,100,false)
				end
				self.nextsound = CurTime() + (self:ChooseTime() || math.random(15,60))
		    end
		end
	end
end

function playfunction( pl, ent )
	ent.play = true
end

function stopfunction( pl, ent )
	ent.play = false
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

function ENT:MyRestore()
	self:BindingNumpads(self.plyIndex);
end

function ENT:BindingNumpads(plyIndex, key1, key2)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1) then
		self.key1 = key1
	end

	if(key2) then
		self.key2 = key2
	end

	local EntPly = player.GetByID(plyIndex)
	self.Keypad1 = numpad.OnDown(EntPly, self.key1, "activatebattle", self)
	self.Keypad2 = numpad.OnDown(EntPly, self.key2, "stopbattle", self)
end

numpad.Register("activatebattle", playfunction )
numpad.Register("stopbattle", stopfunction )