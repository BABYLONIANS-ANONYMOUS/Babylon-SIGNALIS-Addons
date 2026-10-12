--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/blackout.mdl")
	self.activate = false
	self.myunits = {}
	if self:GetUnit() == "apc" then
		self.myvehicles = {}
	elseif self:GetUnit() == "npc_combinedropship" then
		self.cratetype = self:GetDropshipCrate()
	end
	if self:GetSpawnLimit() != 0 then
		self.NpcNum = 0
	end
	self.nextSpawn = CurTime() + math.random(self:GetMinTime(), self:GetMaxTime())
	
	self.zombies = {"npc_fastzombie","npc_fastzombie_torso","npc_headcrab","npc_headcrab_black","npc_headcrab_fast","npc_poisonzombie","npc_zombie","npc_zombie_torso","monster_babycrab","monster_bigmomma","monster_gonome","monster_headcrab","monster_zombie","monster_zombie_barney","monster_zombie_soldier"}
	self.critters = {"npc_antlion","npc_antlionguard","npc_antlionworker","monster_alien_voltigore","monster_archer","monster_bullchicken","monster_houndeye","monster_ichthyosaur","monster_leech","monster_panthereye","monster_pitdrone","monster_shocktrooper","monster_shockroach","monster_snark","monster_tentacle","npc_chumtoad","npc_devilsquid","npc_friendly","npc_frostsquid","npc_hybridsquid","npc_icky","npc_kingpin","npc_poisonsquid","npc_stukabat","npc_toxicsquid"}
	self.rebels = {"npc_alyx","npc_barney","npc_citizen","npc_dog","npc_eli","npc_gman","npc_kleiner","npc_monk","npc_mossman","monster_barney","monster_human_assassin","monster_human_blackgrunt","monster_human_grunt","monster_hwgrunt","monster_miniturret","monster_miniturretblack","monster_otis","monster_rosenberg","monster_scientist","monster_sentry","monster_sentry_decay","monster_sentryblack","monster_sentryblack_decay","monster_wheelchair"}
end

function ENT:SetFinalRemove(finalremove, final, tankfinalmode)
	self.final = final
	self.finalremove = finalremove
	self.tankfinalmode = tankfinalmode
end

function ENT:SetRouteTable( table )
	self.Path = table
	self.PathNames = {}
	timer.Simple(0.5,function() 
		//print("contruyendo tabla de nombres")
		for k,v in pairs(self.Path) do
			//print("v: ", v)
			//print("v:GetName(): ", v:GetName())
			self.PathNames[k] = v:GetName()
		end
		//PrintTable(self.PathNames)
	end)
end

function ENT:SetSpecialTable( table )
	self.SpecialPoints = table
	self.SpecialPointsNames = {}
	//PrintTable(self.SpecialPoints)
	timer.Simple(0.5,function() 
		//print("contruyendo tabla de nombresespeciales")
		for k,v in pairs(self.SpecialPoints) do
			//print("v: ", v)
			//print("v:GetName(): ", v:GetName())
			//print("self: ", self)
			self.SpecialPointsNames[k] = v:GetName()
		end
		//PrintTable(self.SpecialPointsNames)
	end)
end

function ENT:ReconstructPathRoute()
	self.Path = {}
	self.SpecialPoints = {}
	//print("PrintTable PathNames")
	//PrintTable(self.PathNames)

	//print("PrintTable SpecialPointsNames")
	//PrintTable(self.SpecialPointsNames)

	for k,name in pairs(self.PathNames) do
		//print("reconstruyendo tabla Path ents")
		//print("name:" , name)
		//print("entity entonctrada con ese nombre:" , ents.FindByName(name)[1])
		self.Path[k] = ents.FindByName(name)[1]
		if(IsValid(self.Path[k].myPath)) then
			self.Path[k].myPath:SetName(tostring(self:GetName()) .. tostring(k) .. "HL2Ent")
		end
	end
	//print("PrintTable Path")
	//PrintTable(self.Path)
	for k,name in pairs(self.SpecialPointsNames) do
		self.SpecialPoints[k] = ents.FindByName(name)[1]
	end
	
	if self:GetUnit() == "apc" || self:GetUnit() == "npc_cscanner" || self:GetUnit() == "npc_clawscanner" || self:GetUnit() == "npc_manhack" then
		//print("cantidad de corners:", #self.Path)
		for var = 1, #self.Path, 1 do
			//print("------------------------------------")
			//print("corner numero:", var)
			if (var != #self.Path) then
				self.Path[var].myPath:SetKeyValue("target",tostring(self:GetName()) .. tostring((var + 1)) .. "HL2Ent")
				//print("corner name:", self.Path[var].myPath:GetName())
				//print("corner target:", tostring(self:GetName()) .. tostring((var + 1)) .. "HL2Ent")
			else
		  		if self.final == 1 then
		    		self.Path[var].myPath:SetKeyValue("target",tostring(self:GetName()) .. "1" .. "HL2Ent",1)
		  		elseif self.final == 0 then
		     		self.Path[var].myPath:Fire("addoutput","OnPass !activator,Kill",1)
		  		end
			end
		end
	elseif self:GetUnit() == "npc_combinedropship" || self:GetUnit() == "npc_combinegunship" || self:GetUnit() == "npc_helicopter" then
		for var = 1, #self.Path, 1 do
			if (var != #self.Path) then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,SetTrack," ..  tostring(self:GetName()) .. tostring((var + 1)) .. "HL2Ent",1)
			else
		  		if self.final == 1 then
		    		self.Path[var].myPath:Fire("addoutput","OnPass !activator,SetTrack," ..  tostring(self:GetName()) .. "1" .. "HL2Ent",1)
		  		elseif self.final == 0 then
		     		self.Path[var].myPath:Fire("addoutput","OnPass !activator,Kill",1)
		  		end
			end
		end
	elseif self:GetUnit() == "npc_strider" then
		for var = 1, #self.Path, 1 do
			if (var != #self.Path) then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,SetTargetPath," ..  tostring(self:GetName()) .. tostring((var + 1)) .. "HL2Ent",1)
			else
		  		if self.final == 1 then
		    		self.Path[var].myPath:Fire("addoutput","OnPass !activator,SetTargetPath," ..  tostring(self:GetName()) .. "1" .. "HL2Ent",1)
		  		elseif self.final == 0 then
		     		self.Path[var].myPath:Fire("addoutput","OnPass !activator,Kill",1)
		  		end
			end
		end
	else // Apaches and Tanks
		for var = 1, #self.Path, 1 do
			if (var != #self.Path) then
				self.Path[var]:SetNextNode(self.Path[var+1])
			else
		  		if self.final == 1 then
		    		self.Path[var]:SetNextNode(self.Path[1])
		  		elseif self.final == 0 then
		     		self.Path[var]:SetFinalAction("Kill")
		     	else
		     		if self.tankfinalmode == 1 then
		     			self.Path[var]:SetFinalAction("Static")
		     		elseif self.tankfinalmode == 2 then
		     			if self:GetArmoredType() == 2 then
		     				self.Path[var]:SetFinalAction("Static")
		     			else
		     				self.Path[var]:SetFinalAction("StaticFacing")
		     			end
		     		else
		     			self.Path[var]:SetFinalAction("ChaseToEnemy")
		     		end
		  		end
			end
		end
	end

	//Set Path Outputs
	for var = 1, #self.Path, 1 do
		if self.Path[var].myPathOutput != 0 then
			if self.Path[var].myPathOutput == 1 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,stopcarpetbombing",1)
			elseif self.Path[var].myPathOutput == 2 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,disabledeadlyshooting",1)
			elseif self.Path[var].myPathOutput == 3 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,enabledeadlyshooting",1)
			elseif self.Path[var].myPathOutput == 4 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,startnormalshooting",1)
			elseif self.Path[var].myPathOutput == 5 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,startfastshooting",1)
			elseif self.Path[var].myPathOutput == 6 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,startlongcycleshooting",1)
			elseif self.Path[var].myPathOutput == 7 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,startcarpetbombing",1)
			elseif self.Path[var].myPathOutput == 8 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,startbombexplodeoncontact",1)
			elseif self.Path[var].myPathOutput == 9 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,stopbombexplodeoncontact",1)
			elseif self.Path[var].myPathOutput == 10 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,disablefiring",1)
			elseif self.Path[var].myPathOutput == 11 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,enablefiring",1)
			elseif self.Path[var].myPathOutput == 12 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,gunoff",1)
			elseif self.Path[var].myPathOutput == 13 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,gunon",1)
			elseif self.Path[var].myPathOutput == 14 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,dogroundattack," .. self.Path[var].myPathOutputValue,1)
			elseif self.Path[var].myPathOutput == 15 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,equipmine",1)
			elseif self.Path[var].myPathOutput == 16 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,deploymine",1)
			elseif self.Path[var].myPathOutput == 17 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,enableminigun",1)
			elseif self.Path[var].myPathOutput == 18 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,disableminigun",1)
			elseif self.Path[var].myPathOutput == 19 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,setcannontarget," .. self.Path[var].myPathOutputValue,1)
			elseif self.Path[var].myPathOutput == 20 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,crouch",1)
			elseif self.Path[var].myPathOutput == 21 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,stand",1)
			elseif self.Path[var].myPathOutput == 22 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,disablecrouch",1)
			elseif self.Path[var].myPathOutput == 23 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,dropmines," .. self.Path[var].myPathOutputValue,1)
			elseif self.Path[var].myPathOutput == 24 then
				// ent:Fire("addoutput","OnPass !activator,dropapc",1) // Not Working
				self.Path[var].unittype = "dropapc"
				local tracedata = {}
				tracedata.start = self.Path[var].myPath:GetPos()
				tracedata.endpos = self.Path[var].myPath:GetPos() + self.Path[var].myPath:GetUp() *-5000
				tracedata.filter = self.Path[var].myPath
				local trace = util.TraceLine(tracedata)
				self.Path[var].landingarea = ents.Create("info_target")
				self.Path[var].landingarea:SetName("Info Target " .. tostring(ent) .. tostring(self.Path[var].landingarea))
				self.Path[var].landingarea:SetPos(trace.HitPos)
				self.Path[var].landingarea:SetAngles(self:GetAngles())
				self.Path[var]:DeleteOnRemove(self.Path[var].landingarea)
				if (self.visible) then
					local light = ents.Create("env_sprite")
					light:SetPos(trace.HitPos)
					light:SetKeyValue("model", "sprites/glow01.spr")
					light:SetKeyValue("rendermode", "5") 
					light:SetKeyValue("rendercolor", "0 200 200") 
					light:SetKeyValue("scale", "0.4") 
					light:SetKeyValue("spawnflags", "1") 
					light:SetParent(self.Path[var].landingarea)
					light:Spawn()
					light:Activate()
				end
			elseif self.Path[var].myPathOutput == 25 then
				self.Path[var].myPath:Fire("addoutput","OnPass !activator,dropstrider",1)
				self.Path[var].unittype = "dropstrider"
			elseif self.Path[var].myPathOutput == 26 then
				// ent:Fire("addoutput","OnPass !activator,landtakecrate," .. tblClientCMDs["Advanced_Paths_outputvalue"]:GetString(),1) // Not Working
				self.Path[var].unittype = "dropsoldiers"
				local tracedata = {}
				tracedata.start = self.Path[var].myPath:GetPos()
				tracedata.endpos = self.Path[var].myPath:GetPos() + self.Path[var].myPath:GetUp() *-5000
				tracedata.filter = self.Path[var].myPath
				local trace = util.TraceLine(tracedata)
				self.Path[var].landingarea = ents.Create("info_target")
				self.Path[var].landingarea:SetName("Info Target " .. tostring(ent) .. tostring(self.Path[var].landingarea))
				self.Path[var].landingarea:SetPos(trace.HitPos)
				self.Path[var].landingarea:SetAngles(self:GetAngles())
				self.Path[var]:DeleteOnRemove(self.Path[var].landingarea)
				if (self.visible) then
					local light = ents.Create("env_sprite")
					light:SetPos(trace.HitPos)
					light:SetKeyValue("model", "sprites/glow01.spr")
					light:SetKeyValue("rendermode", "5") 
					light:SetKeyValue("rendercolor", "0 250 150") 
					light:SetKeyValue("scale", "0.4") 
					light:SetKeyValue("spawnflags", "1") 
					light:SetParent(self.Path[var].landingarea)
					light:Spawn()
					light:Activate()
				end
			end
		end
	end
end

function ENT:Setvisible(bool)
	self.visible = bool
end

function ENT:SetOwner( ply )
	self.Owner = ply
end

function ENT:NewAPC(vehicle, driver)
	driver:Fire("gotopathcorner",tostring(self:GetName() .. "1" .. "HL2Ent"))
	timer.Simple(2.0, function()
		if IsValid(driver) then
			driver:Fire("startforward")
		end
	end)
	table.insert(self.myunits,driver)
	table.insert(self.myvehicles,vehicle)
end

function ENT:NewStrider(strider)
	strider:Fire("SetTargetPath",tostring(self:GetName() .. "1" .. "HL2Ent"),0.1)
	table.insert(self.myunits,strider)
end

function ENT:NewNPC(npc)
	local class = npc:GetClass()
	local trackname = tostring(self:GetName() .. "1" .. "HL2Ent")
	if class == "npc_combinedropship" || class == "npc_combinegunship" || class == "npc_helicopter" then
		npc:Fire("SetTrack",trackname,0.1)
	elseif npc.IsArmoredVehicle then
		npc:NextPatrol(self.Path[1])
		npc:SetChasisMode(3)
	elseif npc.IsArmoredAircraft then
		npc:NextPatrol(self.Path[1])
		npc:SetFlyMode(2)
	end
	table.insert(self.myunits,npc)
end

function ENT:CheckPlayers(Facing,HasLOS)
	local players = player:GetAll()
	local ent = self:GetStartInPath() == 1 && self.Path[1] || self
    for k,ply in pairs(players) do
		if Facing == 1 then
            local wantedangle = (ent:GetPos() - ply:GetPos()):Angle()
			local anglediff =  math.AngleDifference(wantedangle.y,ply:GetAimVector():Angle().y)
			if anglediff < 80 && anglediff > -80 && ply:Visible(ent) then
				return true
			end
		end
		if HasLOS == 1 && ply:Visible(ent) then
			return true
		end
	end
	return false
end

function ENT:Think()
	for k,v in pairs(self.myunits) do
		if self:GetUnit() == "apc" then
			if !v:IsValid() then
				self.myunits[k] = nil
			else 
				if !IsValid(v.vehicle) then
					v:Remove()
					self.myunits[k] = nil
				end
			end
		else
			if !v:IsValid() then
				self.myunits[k] = nil
			end
		end
	end
	if self:GetUnit() == "apc" then
		for k,v in pairs(self.myvehicles) do
			if !v:IsValid() then
				self.myvehicles[k] = nil
			else 
				if !IsValid(v.driver) then
					v:Remove()
					self.myvehicles[k] = nil
				end
			end
		end
	end 
	if self.activate then
		if self.nextSpawn != 0 && self.nextSpawn <= CurTime() then
			if self:GetSpawnLimit() == 0 || self.NpcNum < self:GetSpawnLimit() then
				if self:GetMaxSimultanius() == 0 || table.Count(self.myunits) < self:GetMaxSimultanius() then
					if self:GetNoHasLOSPlayers() == 1 || self:GetNoFacingPlayers() == 1 then
						if !self:CheckPlayers(self:GetNoFacingPlayers(),self:GetNoHasLOSPlayers()) then
							self:SpawnNPC(self:GetUnit())
							self.nextSpawn = CurTime() + math.random(self:GetMinTime(), self:GetMaxTime())
						end
					else
						self:SpawnNPC(self:GetUnit())
						self.nextSpawn = CurTime() + math.random(self:GetMinTime(), self:GetMaxTime())
					end
				end
			end
		end
	end
	if self:GetSpawnLimit() != 0 && self.NpcNum >= self:GetSpawnLimit() && self.activate then
		self.activate = false
	end
	if !self.activate then
		if self.finalremove == 1 && table.Count(self.myunits) == 0 && self:GetSpawnLimit() != 0 && self.NpcNum >= self:GetSpawnLimit() then
			self:OnRemove()
		end
	end
	if table.Count(self.SpecialPoints) > 0 then
		if self:GetUnit() == "npc_helicopter" then
			for dir,npc in pairs(self.myunits) do
				if npc:GetNWBool("PathDirector_Helicopter_CarpetSoundReady", true) == true then
					for _,specialpoint in pairs(self.SpecialPoints) do
						if npc:GetPos():Distance(specialpoint:GetPos()) <= 150 then
							npc:SetNWBool("PathDirector_Helicopter_CarpetSoundReady", false)
							npc:EmitSound("npc/attack_helicopter/aheli_megabomb_siren1.wav", 500, 100)
							timer.Simple(4.0, function()
								if IsValid(npc) then
									npc:SetNWBool("PathDirector_Helicopter_CarpetSoundReady", true)
								end
							end)
						end
					end
				end
			end
		elseif self:GetUnit() == "npc_combinedropship" then
			for dir,npc in pairs(self.myunits) do
				if npc:GetNWBool("PathDirector_Dropship_CarrierAPC", false) == true && npc.apc then
					for _,specialpoint in pairs(self.SpecialPoints) do
						if specialpoint.unittype == "dropapc" then
							if npc:GetNWBool("PathDirector_Dropship_HoveringAPC", false) == true then
								local tracedata = {}
								tracedata.start = npc:GetPos()
								tracedata.endpos = npc:GetPos() + npc:GetUp() *-40
								tracedata.filter = {npc, npc.apc}
								local trace = util.TraceLine(tracedata)
								if trace.HitWorld then
									npc:SetNWBool("PathDirector_Dropship_HoveringAPC", false)
									npc:SetNWBool("PathDirector_Dropship_CarrierAPC", false)
									if IsValid(npc.apc) then
										local newapc = ents.Create( "prop_vehicle_apc" )
										newapc:SetKeyValue( "model", "models/combine_apc.mdl" )
										newapc:SetKeyValue( "vehiclescript", "scripts/vehicles/apc_npc.txt" )
										newapc:SetKeyValue( "actionScale", "1" )
										newapc:SetName( "Combine_apc" .. newapc:EntIndex() )
										newapc:SetPos( npc.apc:GetPos() )
										newapc:SetAngles(npc.apc:GetAngles())
										newapc:Spawn()
										newapc:Activate()
										constraint.NoCollide(newapc,npc,0,0)
										constraint.NoCollide(npc,newapc,0,0)

										local activeapc_driver = ents.Create( "npc_apcdriver" )
										activeapc_driver:SetKeyValue( "vehicle", "Combine_apc" .. newapc:EntIndex() )
										activeapc_driver:SetKeyValue( "drivermaxspeed", 1)
										activeapc_driver:SetKeyValue( "driverminspeed", 0)
										activeapc_driver:SetKeyValue("spawnflags", "4")
										activeapc_driver:SetPos( newapc:GetPos() )
										activeapc_driver:SetParent(newapc)
										activeapc_driver:Spawn()
										activeapc_driver:Activate()
										activeapc_driver.vehicle = newapc
										newapc.driver = activeapc_driver
										npc.apc:Remove()
										npc.apc = nil

										if string.len(self:GetDropAPCRacePathCorner()) > 0 then
											local pathsdirectors = ents.FindByClass("ent_pathdirector")
											for k,v in pairs(pathsdirectors) do
												if v:GetUnit() == "apc" && v:GetIdentifier() == self:GetDropAPCRacePathCorner() then
													v:NewAPC(newapc,activeapc_driver)
												end
											end
										end
										npc:Fire("flytopathtrack")
									end
								end
							elseif npc:GetPos():Distance(specialpoint:GetPos()) <= 150 then
								npc.lastpoint = specialpoint
								npc:Fire("hover", npc.lastpoint.landingarea:GetName())
								npc:SetNWBool("PathDirector_Dropship_HoveringAPC", true)
							end
						end
					end
				elseif npc:GetNWBool("PathDirector_Dropship_CarrierStrider",false) == true then
					for _,specialpoint in pairs(self.SpecialPoints) do
						if specialpoint.unittype == "dropstrider" then
							if npc:GetPos():Distance(specialpoint:GetPos()) < 90 then
								local entities = ents.FindInSphere(npc:GetPos(),300)
								for k,ent in pairs(entities) do
									if ent:GetClass() == "npc_strider" then
										local newstrider = ents.Create("npc_strider")
										newstrider:SetPos(ent:GetPos())
										newstrider:SetAngles( Angle(0,ent:GetAngles().y,0) )
										ent:Remove()
										npc:SetNWBool("PathDirector_Dropship_CarrierStrider", false)
										newstrider:Spawn()
										newstrider:Activate()
										constraint.NoCollide(newstrider,npc,0,0)
										if string.len(self:GetDropStriderRacePathTrack()) > 0 then
											local pathsdirectors = ents.FindByClass("ent_pathdirector")
											for _,v in pairs(pathsdirectors) do
												if v:GetUnit() == "npc_strider" && v:GetIdentifier() == self:GetDropStriderRacePathTrack() then
													v:NewStrider(newstrider)
												end
											end
										end
									end
								end
							end
						end
					end
				elseif npc:GetNWBool("PathDirector_Dropship_CarrierCrate",false) == true then
					if !npc.crate then
						npc:SetNWBool("PathDirector_Dropship_CarrierCrate", false)
						if npc:GetNWBool("PathDirector_Dropship_Hovering",false) == true then
							npc:Fire("flytopathtrack")
							npc:SetNWBool("PathDirector_Dropship_Hovering", false)
						elseif npc:GetNWBool("PathDirector_Dropship_DismountSoldiers",false) == true then
							npc:Fire("flytopathtrack")
							npc:SetNWBool("PathDirector_Dropship_DismountSoldiers", false)
							npc.nexttrooper = nil
							npc.troopers = 0
						end
					end
					if npc:GetNWBool("PathDirector_Dropship_Hovering",false) == true then
						local tracedata = {}
						tracedata.start = npc:GetPos()
						tracedata.endpos = npc:GetPos() + npc:GetUp() *-100
						tracedata.filter = {npc, npc.crate}
						local trace = util.TraceLine(tracedata)
						if trace.HitWorld then
							npc:SetNWBool("PathDirector_Dropship_Hovering", false)
							npc:SetNWBool("PathDirector_Dropship_DismountSoldiers", true)
						end
					elseif npc:GetNWBool("PathDirector_Dropship_DismountSoldiers",false) == true then
						if npc.nexttrooper == nil || npc.nexttrooper <= CurTime() then
							if npc.nexttrooper == nil then
								npc.nexttrooper = CurTime() + 2.5
							elseif npc.nexttrooper <= CurTime() then
								local trooper = ents.Create(npc.lastpoint.troopertype)
								trooper:SetAngles(Angle(0,npc:GetAngles().y,0))
								local pos
								if npc.lastpoint.troopertype == "monster_alien_grunt" || npc.lastpoint.troopertype == "monster_alien_slave" then
									if npc.troopers == 0 then
								   		npc.posalien = npc:LocalToWorld(Vector(120,0,-50))
									else
								   		npc.posalien = (npc.posalien+ Vector(-10,0,0))
									end
								else
									pos = npc:LocalToWorld(Vector(120,0,-50))	
								end
								if npc.lastpoint.troopertype == "monster_alien_grunt" || npc.lastpoint.troopertype == "monster_alien_slave" then
									trooper:SetPos(npc.posalien)
									trooper:Spawn()
									trooper:Activate()
								else
									trooper:SetPos(pos)
								   	trooper:SetKeyValue("additionalequipment", npc.lastpoint.trooperequip)
								   	if npc.lastpoint.troopertype == "npc_combine_s" then
								   		trooper:SetKeyValue("numgrenades", 90)
								   	end
								   	trooper:Spawn()
								   	trooper:Activate()
								   	if npc.lastpoint.troopereficiency == 0 then
					  					trooper:SetCurrentWeaponProficiency(WEAPON_PROFICIENCY_POOR)
								   	elseif npc.lastpoint.troopereficiency == 1 then
					  					trooper:SetCurrentWeaponProficiency(WEAPON_PROFICIENCY_AVERAGE)
							        elseif npc.lastpoint.troopereficiency == 2 then
					  					trooper:SetCurrentWeaponProficiency(WEAPON_PROFICIENCY_GOOD)
								   	elseif npc.lastpoint.troopereficiency == 3 then
					  					trooper:SetCurrentWeaponProficiency(WEAPON_PROFICIENCY_VERY_GOOD)
								   	elseif npc.lastpoint.troopereficiency == 4 then
					 					trooper:SetCurrentWeaponProficiency(WEAPON_PROFICIENCY_PERFECT)
								   	end
								end
								npc.nexttrooper = CurTime() + 1
								npc.troopers = npc.troopers + 1
							end
							if npc.troopers >= npc.lastpoint.troopernum then
								npc:SetNWBool("PathDirector_Dropship_DismountSoldiers", false)
								npc:Fire("flytopathtrack")
								npc.nexttrooper = nil
								npc.troopers = 0
							end
						end
					elseif npc.crate then
						for _,specialpoint in pairs(self.SpecialPoints) do
							if specialpoint.unittype == "dropsoldiers" then
								if specialpoint != npc.lastpoint && npc:GetPos():Distance(specialpoint:GetPos()) < 150 then
									if npc:GetNWBool("PathDirector_Dropship_Hovering",false) == false then
										npc:Fire("hover", specialpoint.landingarea:GetName())
										npc.lastpoint = specialpoint
										npc:SetNWBool("PathDirector_Dropship_Hovering", true)	
									end
								end
							end
						end
					end
				end
			end
		end
	end
end

function ENT:SpawnNPC(class)
	local SpawnPos 
	if self:GetStartInPath() == 1 then
		SpawnPos = self.Path[1]:GetPos()
	else
		SpawnPos = self:GetPos()
	end
	local trackname = tostring(self:GetName() .. "1" .. "HL2Ent")
	local npc
	local angle = Angle(0,self:GetAngles().y,0)
	if class == "apc" then
		local apc = ents.Create( "prop_vehicle_apc" )
		apc:SetKeyValue( "model", "models/combine_apc.mdl" )
		apc:SetKeyValue( "vehiclescript", "scripts/vehicles/apc_npc.txt" )
		apc:SetKeyValue( "actionScale", "1" )
		apc:SetName( "Combine_apc" .. apc:EntIndex() )
		apc:SetPos( SpawnPos )
		apc:SetAngles(angle)
		apc:Spawn()
		apc:Activate()
		table.insert(self.myvehicles,apc)

		npc = ents.Create( "npc_apcdriver" )
		npc:SetKeyValue( "vehicle", "Combine_apc" .. apc:EntIndex() )
		npc:SetKeyValue( "drivermaxspeed", 1)
		npc:SetKeyValue( "driverminspeed", 0)
		npc:SetKeyValue("spawnflags", "4")
		npc:SetName( self:GetUnitName() )
		npc:SetPos( apc:GetPos() )
		npc:SetParent(apc)
		npc:Spawn()
		npc:Activate()
		npc.vehicle = apc
		apc.driver = npc 
		table.insert(self.myunits,npc)

		npc:Fire("gotopathcorner",trackname)
		if self:GetAPCStartMove() == 1 then
			timer.Simple(1.0, function()
				if IsValid(npc) then
					npc:Fire("startforward")
				end
			end)
		end
	else
		npc = ents.Create(class)
		npc:SetPos( SpawnPos )
		npc:SetAngles(angle)
        npc:SetSkin(self:GetUnitSkin() || 0)
		if class == "npc_cscanner" || class == "npc_manhack" || class == "npc_clawscanner" then
			if class != "npc_manhack" then
				npc:SetKeyValue("spawnflags",131072)
			end
			npc:Spawn()
			npc:SetKeyValue("target",trackname)
		elseif class == "npc_combinedropship" || class == "npc_combinegunship" || class == "npc_helicopter" then
			if class == "npc_combinedropship" then
				if self.cratetype == 0 then
        			npc:SetKeyValue("CrateType","-1")
        			npc:Spawn()
					npc:Activate()
					npc:SetNWBool("PathDirector_Dropship_CarrierStrider",true)
	        	elseif self.cratetype == 1 then
	          		npc:SetKeyValue("CrateType","1")
	          		npc:SetKeyValue("GunRange","900000,77777")
	          		npc:Spawn()
					npc:Activate()	
					npc:SetNWBool("PathDirector_Dropship_CarrierCrate", true)
					local table = ents.FindInSphere(npc:GetPos(), 300) 
					for k,v in pairs(table) do
						if v:GetClass() == "prop_dropship_container" then
							npc.crate = v
						end
					end
					if npc.crate == nil then
						print("Error: dont not found the container for ", npc)
						npc:Remove()
						return
					end
					npc.nexttrooper = nil
	          		npc.troopers = 0
	          	elseif self.cratetype == 2 then
	            	npc:SetKeyValue("CrateType","-3")
	            	npc:Spawn()
					npc:Activate()	
	            elseif self.cratetype == 4 then
	            	local lottery = math.random(1,3)
	            	if lottery == 1 then
	            		npc:SetKeyValue("CrateType","1")
	          			npc:SetKeyValue("GunRange","900000,77777")
	          			npc:Spawn()
						npc:Activate()
						npc:SetNWBool("PathDirector_Dropship_CarrierCrate", true)
						local table = ents.FindInSphere(npc:GetPos(), 300) 
						for k,v in pairs(table) do
							if v:GetClass() == "prop_dropship_container" then
								npc.crate = v
							end
						end
						if npc.crate == nil then
							print("Error: dont not found the container for ", npc)
							npc:Remove()
							return
						end
						npc.nexttrooper = nil
						npc.troopers = 0
	            	elseif lottery == 2 then
	            		npc:SetKeyValue("CrateType","-1")
	            		npc:Spawn()
						npc:Activate()
						npc:SetNWBool("PathDirector_Dropship_CarrierStrider",true)
	            	else
	            		// npc:SetKeyValue("CrateType","-2") Not Working
	            		npc:Spawn()
						npc:Activate()		
	            		npc.apc = ents.Create( "prop_vehicle_apc" )
						npc.apc:SetKeyValue( "model", "models/combine_apc.mdl" )
						npc.apc:SetKeyValue( "vehiclescript", "scripts/vehicles/apc_npc.txt" )
						npc.apc:SetKeyValue( "actionScale", "1" )
						npc.apc:SetPos(npc:GetPos() + npc:GetForward()*-90)
						npc.apc:SetAngles( Angle(npc:GetAngles().p,npc:GetAngles().y-90,npc:GetAngles().r) )
						npc.apc:SetParent(npc)
						npc.apc:Spawn()
						npc.apc:Activate()
						npc:DeleteOnRemove(npc.apc)
						npc:SetNWBool("PathDirector_Dropship_CarrierAPC", true)
					end
	            else
	            	// npc:SetKeyValue("CrateType","-2") Not Working
	            	npc:Spawn()
					npc:Activate()
	            	npc.apc = ents.Create( "prop_vehicle_apc" )
					npc.apc:SetKeyValue( "model", "models/combine_apc.mdl" )
					npc.apc:SetKeyValue( "vehiclescript", "scripts/vehicles/apc_npc.txt" )
					npc.apc:SetKeyValue( "actionScale", "1" )
					npc.apc:SetPos(npc:GetPos() + npc:GetForward()*-90)
					npc.apc:SetAngles( Angle(npc:GetAngles().p,npc:GetAngles().y-90,npc:GetAngles().r) )
					npc.apc:SetParent(npc)
					npc.apc:Spawn()
					npc.apc:Activate()
					npc:DeleteOnRemove(npc.apc)
					npc:SetNWBool("PathDirector_Dropship_CarrierAPC", true)
	        	end
			else
				if class == "npc_helicopter" then
					local flags = 65536 + 262144
					npc:SetKeyValue("spawnflags",flags)
				end
				npc:Spawn()
				npc:Activate()
			end

			npc:Fire("SetTrack",trackname,0.1)
		elseif class == "npc_strider" then
			npc:Spawn()
			npc:Activate()
			npc:Fire("SetTargetPath",trackname,0.1)
		elseif npc.IsArmoredVehicle then
			npc:Spawn()
			npc:Activate()
			npc:NextPatrol(self.Path[1])
			npc:SetChasisMode(3)
		elseif npc.IsArmoredAircraft then
			npc:Spawn()
			npc:Activate()
			npc:NextPatrol(self.Path[1])
			npc:SetFlyMode(2)
		end
		npc:SetCollisionGroup(COLLISION_GROUP_INTERACTIVE_DEBRIS)
		npc:SetName( self:GetUnitName() )
		table.insert(self.myunits,npc)
	end

	if self:GetSpawnSounds() == 1 then
	  	if class == "npc_manhack" || class == "npc_cscanner" || class == "npc_clawscanner" then
	    	randomsound = math.random(1,6)
	    	if randomsound == 1 then
	      	  	npc:EmitSound("debris/beamstart1.wav", 100, 100)
	    	elseif randomsound == 2 then
		  		npc:EmitSound("debris/beamstart7.wav", 100, 100)
		  	elseif randomsound == 3 then
		  		npc:EmitSound("ambient/machines/teleport1.wav", 100, 100)
		  	elseif randomsound == 4 then
		  		npc:EmitSound("ambient/machines/teleport3.wav", 100, 100)
		  	elseif randomsound == 5 then
		  		npc:EmitSound("ambient/machines/teleport4.wav", 100, 100)
	    	else
		  		npc:EmitSound("debris/beamstart2.wav", 100, 100)
	    	end
	    else
	    	sound.Play("debris/tc_13_teleport.wav", npc:GetPos(), 500, 100, 1)
	  	end
	end
	if self:GetSpawnShakes() == 1 then
	   	if class == "npc_manhack" || class == "npc_cscanner" || class == "npc_clawscanner" then
	    	local shake = ents.Create("env_shake")
	     	shake:SetPos(npc:GetPos())
            shake:SetKeyValue("amplitude","8")
	     	shake:SetKeyValue("radius","1000")
	     	shake:SetKeyValue("duration","0.50")
	     	shake:SetKeyValue("frequency","128")
	     	local flags = 1 + 4 + 8 + 16
	     	shake:SetKeyValue("spawnflags", flags)
	     	shake:Fire( "StartShake", 0, 0 )
	     	shake:Remove()
	    else
	     	local bigshake = ents.Create("env_shake")
	     	bigshake:SetPos(npc:GetPos())
            bigshake:SetKeyValue("amplitude","16")
			bigshake:SetKeyValue("radius","12000")
	     	bigshake:SetKeyValue("duration","5.0")
	     	bigshake:SetKeyValue("frequency","255")
	     	local flags = 1 + 4 + 8 + 16
	     	bigshake:SetKeyValue("spawnflags", flags)
	     	bigshake:Fire( "StartShake", 0, 0 )
	     	bigshake:Remove()
	   end
	end
	if self:GetSpawnParticles() == 1 then
	  	pos = npc:GetPos()
	  	ParticleEffect("tor_shockwave", pos +Vector(0,0,40), Angle(0,0,0), npc)
	  	ParticleEffect("tor_projectile_vanish_blue", pos +Vector(0,0,40), Angle(0,0,0), npc)
	  	self:StopParticles()
	end

	if self:GetZombies() == 1 then
		for k,v in pairs(self.zombies) do
			npc:AddRelationship(v .. " D_LI 10")
		end
	end
	if self:GetCritters() == 1 then
		for k,v in pairs(self.critters) do
			npc:AddRelationship(v .. " D_LI 10")
		end
	end
	if self:GetRebels() == 1 then
		for k,v in pairs(self.rebels) do
			npc:AddRelationship(v .. " D_LI 10")
		end
	end
	if self:GetNoPlayers() == 1 then
		for k,v in pairs(player:GetAll()) do
			npc:AddEntityRelationship(v, 3, 10)
		end
	end

	if self:GetSpawnLimit() != 0 then
		self.NpcNum = self.NpcNum+1
	end
end

function activatedirectorfunction( pl, ent ) 
	if ent.activate then
		ent.activate = false
		ent.nextSpawn = 0
	else
		ent.activate = true
		ent.nextSpawn = CurTime() + math.random(ent:GetMinTime(), ent:GetMaxTime())
		if ent:GetSpawnLimit() != 0 then
			ent.NpcNum = 0
		end
	end
end

function startpathfunction( pl, ent ) 
	for k,unit in pairs(ent.myunits) do
		unit:Fire("startforward")
	end
	ent.nextSpawn = CurTime() + math.random(ent:GetMinTime(), ent:GetMaxTime())
end

function stoppathfunction( pl, ent )
	for k,unit in pairs(ent.myunits) do
		unit:Fire("stop")
	end
	ent.nextSpawn = 0
end

function ENT:OnRemove()
	for k,v in pairs(self.myunits) do
		if v:IsValid() then
			v:Remove()
		end
		self.myunits[k] = nil
	end
	for k,v in pairs(self.Path) do
		if v:IsValid() then
			v:Remove()
		end
		self.Path[k] = nil
	end
	if self:GetUnit() == "apc" then
		for k,v in pairs(self.myvehicles) do
			if v:IsValid() then
				v:Remove()
			end
			self.myvehicles[k] = nil
		end
    end
    numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
	numpad.Remove(self.Keypad3)
    self:Remove()
end

function ENT:MyRestore()
	self:ReconstructPathRoute()
	self:BindingNumpads(self.plyIndex)
end

function ENT:BindingNumpads(plyIndex, key1, key2, key3)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1 && key1 != "-1") then
		self.key1 = key1
	end
	
	if(key2 && key2 != "-1") then
		self.key2 = key2
	end

	if(key3) then
		self.key3 = key3
	end
	
	local EntPly = player.GetByID(plyIndex)
	if(self.key1) then
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "startapc", self)
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "stopapc", self)
	end
	if(self.key3) then
		self.Keypad3 = numpad.OnDown(EntPly, self.key3, "activatedirector", self)
	end
end

numpad.Register("startapc", startpathfunction )
numpad.Register("stopapc", stoppathfunction )
numpad.Register("activatedirector", activatedirectorfunction )