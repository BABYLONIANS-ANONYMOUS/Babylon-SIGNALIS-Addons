--Source Code by TR@VIESO/Krinifes
local makemeadminonly = true

TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Advanced Paths"
TOOL.Command		= nil
TOOL.ConfigName		= ""

// NPC Clases. el numero despues del simbolo "|" indica el skin del NPC 
local NPCOptions = {
    ["Combine APCs"] = {Advanced_Paths_Unit = "apc"},
    ["City Scanners"] = {Advanced_Paths_Unit = "npc_cscanner"},
    ["Scanners"] = {Advanced_Paths_Unit = "npc_clawscanner"},
    ["Combine Dropships"] = {Advanced_Paths_Unit = "npc_combinedropship"},
    ["Combine Gunships"] = {Advanced_Paths_Unit = "npc_combinegunship"},
    ["Combine Helicopters"] = {Advanced_Paths_Unit = "npc_helicopter"},
    ["Combine Manhacks"] = {Advanced_Paths_Unit = "npc_manhack"},
    ["Combine Striders"] = {Advanced_Paths_Unit = "npc_strider"},
    ["M1A1 Abrahams Black"] = {Advanced_Paths_Unit = "npc_m1a1"},
    ["M1A1 Abrahams UAFE"] = {Advanced_Paths_Unit = "npc_m1a1_uafe|1"},
    ["M1A1 Abrahams Desert UAFE"] = {Advanced_Paths_Unit = "npc_m1a1_uafe|2"},
    ["AH-64 Apache Black"] = {Advanced_Paths_Unit = "npc_apache"},
    ["AH-64 Apache BlackCamo"] = {Advanced_Paths_Unit = "npc_apache|1"},
    ["AH-64 Apache UAFE"] = {Advanced_Paths_Unit = "npc_apache_uafe|2"},
    ["AH-64 Apache Desert UAFE"] = {Advanced_Paths_Unit = "npc_apache_uafe|3"},
    ["M2 Bradley Black"] = {Advanced_Paths_Unit = "npc_m2bradley"},
    ["M2 Bradley UAFE"] = {Advanced_Paths_Unit = "npc_m2bradley_uafe|1"},
    ["M2 Bradley Desert UAFE"] = {Advanced_Paths_Unit = "npc_m2bradley_uafe|3"},
    ["M2 Bradley Urban UAFE"] = {Advanced_Paths_Unit = "npc_m2bradley_uafe|4"},
    ["V22 Osprey Black"] = {Advanced_Paths_Unit = "npc_v22osprey"},
    ["V22 Osprey BlackCamo"] = {Advanced_Paths_Unit = "npc_v22osprey|1"},
    ["V22 Osprey UAFE"] = {Advanced_Paths_Unit = "npc_v22osprey_uafe|2"},
    ["V22 Osprey Desert UAFE"] = {Advanced_Paths_Unit = "npc_v22osprey_uafe|3"}
}
local tblArmoredValidVehicles = {
	["npc_m1a1"] = true,
	["npc_m1a1_uafe"] = true,
	["npc_m2bradley"] = true,
	["npc_m2bradley_uafe"] = true
}
local tblArmoredValidAircrafts = {
	["npc_apache"] = true,
	["npc_apache_uafe"] = true,
    ["npc_v22osprey"] = true,
    ["npc_v22osprey_uafe"] = true
}
local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Advanced_Paths_Unit", "npc_helicopter")
NewConVar("Advanced_Paths_Identifier", "")
NewConVar("Advanced_Paths_UnitName", "")
TOOL.ClientConVar[ "number" ] = "1"
TOOL.ClientConVar["nofacing"] = "0"
TOOL.ClientConVar["nohaslos"] = "0"
TOOL.ClientConVar[ "finalremove" ] = "1"
TOOL.ClientConVar[ "final" ] = "0"
TOOL.ClientConVar[ "simultanius" ] = "1"
TOOL.ClientConVar[ "StartInPath" ] = "1"
TOOL.ClientConVar[ "maxtime" ] = "10"
TOOL.ClientConVar[ "mintime" ] = "5"
TOOL.ClientConVar[ "fireon" ] = "-1"
TOOL.ClientConVar[ "fireoff" ] = "-1"
TOOL.ClientConVar[ "on" ] = "7"

TOOL.ClientConVar[ "zombies" ] = "0"
TOOL.ClientConVar[ "visible" ] = "0"
TOOL.ClientConVar[ "critters" ] = "0"
TOOL.ClientConVar[ "rebels" ] = "0"
TOOL.ClientConVar[ "players" ] = "0"

TOOL.ClientConVar[ "height" ] = "40"
TOOL.ClientConVar[ "crate" ] = "1"
NewConVar("Advanced_Paths_troopertype", "npc_combine_s")
NewConVar("Advanced_Paths_trooperequip", "weapon_smg1")
TOOL.ClientConVar[ "troopereficiency" ] = "0"
NewConVar("Advanced_Paths_DropAPCPathName", "")
NewConVar("Advanced_Paths_DropStriderPathName", "")

TOOL.ClientConVar[ "apcstartmove" ] = "1"

TOOL.ClientConVar[ "tankfinalmode" ] = "0"

TOOL.ClientConVar[ "particles" ] = "0"
TOOL.ClientConVar[ "sound" ] = "0"
TOOL.ClientConVar[ "shake" ] = "0"

TOOL.ClientConVar[ "output" ] = "0"
NewConVar("Advanced_Paths_outputvalue", "")

if ( CLIENT ) then
	language.Add( "Advanced_Paths", "Advanced_Paths" )
	language.Add( "Tool.Advanced_Paths.name", "Advanced Paths Stool" )
	language.Add( "Tool.Advanced_Paths.desc", "Advanced Paths for complicate npcs." )
	language.Add( "Tool.Advanced_Paths.0", "Left click to create the waypoint, reload deletes last point!" )
	language.Add( "Tool.Advanced_Paths.1", "right click to finish" )
	language.Add( "Undone_Advanced_Paths", "Undone Path" )

	language.Add( "Tool.Advanced_Paths.number", "Units to spawn" )--Unidades a desovar. 0=Ilimitadas (Cuidado)
	language.Add( "Tool.Advanced_Paths.number.help", "0 = Unlimited (Carefull)")

	language.Add( "Tool.Advanced_Paths.simultanius", "Moving simultaneously" )----Moviendose simultaneamente. 0=Ilimitados
	language.Add( "Tool.Advanced_Paths.simultanius.help", "0 = Unlimited")
end

local myentbuffer = {}
local myentspecials = {}
local nodes = 0

cleanup.Register( "director" )

if SERVER then

	local PathDirector = {}
	
	local function Save( save )
	
		saverestore.WriteTable( PathDirector, save )
		
	end
	
	local function Restore( restore )
	
		PathDirector = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "PathDirector", Save )
	saverestore.AddRestoreHook( "PathDirector", Restore )

	function TOOL:LeftClick( trace )
		if (makemeadminonly) and (self:GetOwner():IsAdmin()) then
			local unit = tblClientCMDs["Advanced_Paths_Unit"]:GetString()
            local tblClass_Skin = string.Split(unit, "|")
            unit = tblClass_Skin[1]
			local ArmoredType = 0 // 1 = IsArmoredVehicle - 2 = IsArmoredAircraft
			if tblArmoredValidVehicles[unit] then
				ArmoredType = 1
			elseif tblArmoredValidAircrafts[unit] then
				ArmoredType = 2
			end
			local dropapcpath = tblClientCMDs["Advanced_Paths_DropAPCPathName"]:GetString()
			local dropstriderpath = tblClientCMDs["Advanced_Paths_DropStriderPathName"]:GetString()
			local identifier = tblClientCMDs["Advanced_Paths_Identifier"]:GetString()
			local output = self:GetClientNumber("output")
			if string.len(dropapcpath) > 0 then
				local d = ents.FindByClass("ent_pathdirector")
				local found = false
				for k,v in pairs(d) do
					if dropapcpath == v:GetIdentifier() && v:GetUnit() == "apc" then
						found = true
						break
					end
				end
				if !found then
					self:GetOwner():PrintMessage(HUD_PRINTTALK, "Error: The route assigned as a destination for the APC does not exist or is for another type of unit !, create it first or leave the field empty.")--La ruta asignada como destino para los APC no existe o es para otro tipo de unidad!, creela primero o deje el campo vacio.
					return false
				end
			end
			if string.len(dropstriderpath) > 0 then
				local d = ents.FindByClass("ent_pathdirector")
				local found = false
				for k,v in pairs(d) do
					if dropstriderpath == v:GetIdentifier() && v:GetUnit() == "npc_strider" then
						found = true
						break
					end
				end
				if !found then
					self:GetOwner():PrintMessage(HUD_PRINTTALK, "Error: The route assigned as a destination for the Striders does not exist or is for another type of unit !, create it first or leave the field empty.")--La ruta asignada como destino para los Striders no existe o es para otro tipo de unidad!, creela primero o deje el campo vacio.
					return false
				end
			end
			local SpawnPos

			if unit == "" then
				unit = "npc_helicopter"
			end

			if unit == "apc" then
				SpawnPos = trace.HitPos + trace.HitNormal * 100
			elseif unit == "npc_strider" then
				SpawnPos = trace.HitPos + trace.HitNormal * 400
			elseif output == 25 && unit == "npc_combinedropship" then
				SpawnPos = trace.HitPos + trace.HitNormal * 530
			elseif ArmoredType == 1 then
				SpawnPos = trace.HitPos + trace.HitNormal * 40
			else
				SpawnPos = trace.HitPos + trace.HitNormal * tonumber(self:GetClientInfo("height"))
			end
			local ent = ents.Create("path_patrol")
			if unit == "apc" || unit == "npc_cscanner" || unit == "npc_clawscanner" || unit == "npc_combinedropship" || unit == "npc_combinegunship" || unit == "npc_helicopter" || unit == "npc_manhack" || unit == "npc_strider" then
				ent:IsHL2Route(true)
			else
				ent:IsHL2Route(false)
			end
			ent:SetPos( SpawnPos )
			ent:SetPathOutput(output, tblClientCMDs["Advanced_Paths_outputvalue"]:GetString())
			ent:Spawn()

			local temp
			if ArmoredType != 0 then
				if ArmoredType == 1 then
					temp = "IsArmoredVehicle"
				else
					temp = "IsArmoredAircraft"
				end
			else
				temp = unit
			end
			ent:SetUnit(temp)
			ent:CreateHL2Route()
			if (tonumber(self:GetClientInfo("visible")) > 0) then
				local light = ents.Create("env_sprite")
				light:SetKeyValue( "model", "sprites/light_glow01.spr" )
				light:SetKeyValue( "scale", 0.8 )
				light:SetKeyValue("rendermode", 3 )
				light:SetKeyValue("renderfx", 0)
				light:SetKeyValue("renderamt",200)
				if unit == "apc" then
					light:SetKeyValue("rendercolor", "0 200 200")
				elseif unit == "npc_cscanner" || unit == "npc_clawscanner" then
					light:SetKeyValue("rendercolor", "255 255 255")
				elseif unit == "npc_manhack" then
					light:SetKeyValue("rendercolor", "255 180 0")
				elseif unit == "npc_combinedropship" then
					light:SetKeyValue("rendercolor", "200 0 200")
				elseif unit == "npc_combinegunship" then
					light:SetKeyValue("rendercolor", "255 0 0")
				elseif unit == "npc_helicopter" then
					light:SetKeyValue("rendercolor", "0 0 250")
				elseif unit == "npc_strider" then
					light:SetKeyValue("rendercolor", "0 200 0")
				elseif ArmoredType == 1 then
					light:SetKeyValue("rendercolor", "255 255 0")
				elseif ArmoredType == 2 then
					light:SetKeyValue("rendercolor", "180 255 0")
				end
				light:SetPos(SpawnPos)
				light:Spawn()
				light:SetParent(ent)
				ent:DeleteOnRemove(light)
				ent:Setvisible(true) 
			end
			if output != 0 then
				if output == 1 then
					ent.myPath:Fire("addoutput","OnPass !activator,stopcarpetbombing",1)
				elseif output == 2 then
					ent.myPath:Fire("addoutput","OnPass !activator,disabledeadlyshooting",1)
				elseif output == 3 then
					ent.myPath:Fire("addoutput","OnPass !activator,enabledeadlyshooting",1)
				elseif output == 4 then
					ent.myPath:Fire("addoutput","OnPass !activator,startnormalshooting",1)
				elseif output == 5 then
					ent.myPath:Fire("addoutput","OnPass !activator,startfastshooting",1)
				elseif output == 6 then
					ent.myPath:Fire("addoutput","OnPass !activator,startlongcycleshooting",1)
				elseif output == 7 then
					ent.myPath:Fire("addoutput","OnPass !activator,startcarpetbombing",1)
					table.insert(myentspecials,ent)
				elseif output == 8 then
					ent.myPath:Fire("addoutput","OnPass !activator,startbombexplodeoncontact",1)
				elseif output == 9 then
					ent.myPath:Fire("addoutput","OnPass !activator,stopbombexplodeoncontact",1)
				elseif output == 10 then
					ent.myPath:Fire("addoutput","OnPass !activator,disablefiring",1)
				elseif output == 11 then
					ent.myPath:Fire("addoutput","OnPass !activator,enablefiring",1)
				elseif output == 12 then
					ent.myPath:Fire("addoutput","OnPass !activator,gunoff",1)
				elseif output == 13 then
					ent.myPath:Fire("addoutput","OnPass !activator,gunon",1)
				elseif output == 14 then
					ent.myPath:Fire("addoutput","OnPass !activator,dogroundattack," .. tblClientCMDs["Advanced_Paths_outputvalue"]:GetString(),1)
				elseif output == 15 then
					ent.myPath:Fire("addoutput","OnPass !activator,equipmine",1)
				elseif output == 16 then
					ent.myPath:Fire("addoutput","OnPass !activator,deploymine",1)
				elseif output == 17 then
					ent.myPath:Fire("addoutput","OnPass !activator,enableminigun",1)
				elseif output == 18 then
					ent.myPath:Fire("addoutput","OnPass !activator,disableminigun",1)
				elseif output == 19 then
					ent.myPath:Fire("addoutput","OnPass !activator,setcannontarget," .. tblClientCMDs["Advanced_Paths_outputvalue"]:GetString(),1)
				elseif output == 20 then
					ent.myPath:Fire("addoutput","OnPass !activator,crouch",1)
				elseif output == 21 then
					ent.myPath:Fire("addoutput","OnPass !activator,stand",1)
				elseif output == 22 then
					ent.myPath:Fire("addoutput","OnPass !activator,disablecrouch",1)
				elseif output == 23 then
					ent.myPath:Fire("addoutput","OnPass !activator,dropmines," .. tblClientCMDs["Advanced_Paths_outputvalue"]:GetString(),1)
				elseif output == 24 then
					// ent:Fire("addoutput","OnPass !activator,dropapc",1) // Not Working
					ent.unittype = "dropapc"
					local tracedata = {}
					tracedata.start = ent.myPath:GetPos()
					tracedata.endpos = ent.myPath:GetPos() + ent.myPath:GetUp() *-5000
					tracedata.filter = ent.myPath
					local trace = util.TraceLine(tracedata)
					ent.landingarea = ents.Create("info_target")
					ent.landingarea:SetName("Info Target " .. tostring(ent) .. tostring(ent.landingarea))
					ent.landingarea:SetPos(trace.HitPos)
					ent.landingarea:SetAngles(self:GetOwner():GetAngles())
					ent:DeleteOnRemove(ent.landingarea)
					if (tonumber(self:GetClientInfo("visible")) > 0) then
						local light = ents.Create("env_sprite")
						light:SetPos(trace.HitPos)
						light:SetKeyValue("model", "sprites/glow01.spr")
						light:SetKeyValue("rendermode", "5") 
						light:SetKeyValue("rendercolor", "0 200 200") 
						light:SetKeyValue("scale", "0.4") 
						light:SetKeyValue("spawnflags", "1") 
						light:SetParent(ent.landingarea)
						light:Spawn()
						light:Activate()
					end
					table.insert(myentspecials,ent)
				elseif output == 25 then
					ent.myPath:Fire("addoutput","OnPass !activator,dropstrider",1)
					ent.unittype = "dropstrider"
					table.insert(myentspecials,ent)
				elseif output == 26 then
					// ent:Fire("addoutput","OnPass !activator,landtakecrate," .. tblClientCMDs["Advanced_Paths_outputvalue"]:GetString(),1) // Not Working
					ent.unittype = "dropsoldiers"
					ent.troopernum = tonumber(tblClientCMDs["Advanced_Paths_outputvalue"]:GetString())
					if ent.troopernum == nil then
						ent.troopernum = 1
					end
					ent.troopertype = tblClientCMDs["Advanced_Paths_troopertype"]:GetString()
					ent.trooperequip = tblClientCMDs["Advanced_Paths_trooperequip"]:GetString()
					ent.troopereficiency = self:GetClientNumber("troopereficiency")
					local tracedata = {}
					tracedata.start = ent.myPath:GetPos()
					tracedata.endpos = ent.myPath:GetPos() + ent.myPath:GetUp() *-5000
					tracedata.filter = ent.myPath
					local trace = util.TraceLine(tracedata)
					ent.landingarea = ents.Create("info_target")
					ent.landingarea:SetName("Info Target " .. tostring(ent) .. tostring(ent.landingarea))
					ent.landingarea:SetPos(trace.HitPos)
					ent.landingarea:SetAngles(self:GetOwner():GetAngles())
					ent:DeleteOnRemove(ent.landingarea)
					if (tonumber(self:GetClientInfo("visible")) > 0) then
						local light = ents.Create("env_sprite")
						light:SetPos(trace.HitPos)
						light:SetKeyValue("model", "sprites/glow01.spr")
						light:SetKeyValue("rendermode", "5") 
						light:SetKeyValue("rendercolor", "0 250 150") 
						light:SetKeyValue("scale", "0.4") 
						light:SetKeyValue("spawnflags", "1") 
						light:SetParent(ent.landingarea)
						light:Spawn()
						light:Activate()
					end
					table.insert(myentspecials,ent)
				elseif output == 27 && ArmoredType == 1 then
					ent:SetOutput(4,0)
				elseif output == 28 && ArmoredType == 1 then
					ent:SetOutput(3,0)
				elseif output == 29 && ArmoredType == 1 then
					ent:SetOutput("maxspeeddriver",tonumber(tblClientCMDs["Advanced_Paths_outputvalue"]:GetString()))
				elseif output == 30 && ArmoredType == 2 then
					ent:SetOutput("toggleattacks",true)
				elseif output == 31 && ArmoredType == 2 then
					ent:SetOutput("toggleattacks",false)
				elseif output == 32 && ArmoredType == 2 then
					ent:SetOutput("gunrange",tonumber(tblClientCMDs["Advanced_Paths_outputvalue"]:GetString()))
				elseif output == 33 && ArmoredType == 2 then
					ent:SetOutput(3,0)
				elseif output == 34 && ArmoredType == 2 then
					ent:SetOutput(2,0)
				end
			end
			nodes = nodes + 1
			table.insert(myentbuffer,ent)
			if (nodes > 1) then
				self:SetStage(1)
			end
			return true
		else
			return false
		end
	end

	function TOOL:RightClick( trace )
		if (self:GetStage() > 0) then
			local mintime = self:GetClientNumber("mintime")
			local maxtime = self:GetClientNumber("maxtime")

			if mintime > maxtime then
				self:GetOwner():PrintMessage(HUD_PRINTTALK, "Error: The minimum time can not exceed the maximum time.")--El tiempo minimo no puede exceder el tiempo maximo.
				return false
			end
			local ply = self:GetOwner()

		   	local number = self:GetClientNumber("number")
		   	local nofacing = self:GetClientNumber("nofacing")
			local nohaslos = self:GetClientNumber("nohaslos")
		   	local identifier = tblClientCMDs["Advanced_Paths_Identifier"]:GetString()
		   	local simul = self:GetClientNumber("simultanius")
	        local unitString = tblClientCMDs["Advanced_Paths_Unit"]:GetString()
	        local tblClass_Skin = string.Split(unitString, "|")
            local unit = tblClass_Skin[1]
            local ArmoredType = 0 // 1 = IsArmoredVehicle - 2 = IsArmoredAircraft
			if tblArmoredValidVehicles[unit] then
				ArmoredType = 1
			elseif tblArmoredValidAircrafts[unit] then
				ArmoredType = 2
			end
	        local name = tblClientCMDs["Advanced_Paths_UnitName"]:GetString()
	        local final = self:GetClientNumber("final")
	        local finalremove = self:GetClientNumber("finalremove")
	        local startinpath = self:GetClientNumber("StartInPath")
	        local start = self:GetClientNumber("fireon")
	        local stop = self:GetClientNumber("fireoff")
	        local on = self:GetClientNumber("on")

	        local zombies = self:GetClientNumber("zombies")
	        local critters = self:GetClientNumber("critters")
	        local rebels = self:GetClientNumber("rebels")
	        local plys = self:GetClientNumber("players")

	        local crate = self:GetClientNumber("crate")
	        local dropapcpath = tblClientCMDs["Advanced_Paths_DropAPCPathName"]:GetString()
	        local dropstriderpath = tblClientCMDs["Advanced_Paths_DropStriderPathName"]:GetString()
	        local apcmove = self:GetClientNumber("apcstartmove")
	        local tankfinalmode = self:GetClientNumber("tankfinalmode")

	        local particles = self:GetClientNumber("particles")
	        local sound = self:GetClientNumber("sound")
	        local shake = self:GetClientNumber("shake")
		   	
		   	local director = ents.Create( "ent_pathdirector" )
		   	director:Setvisible(tonumber(self:GetClientInfo("visible")) > 0)
	        director:SetUnit(unit)
            director:SetUnitSkin(tblClass_Skin[2])
	        director:SetUnitName(name)
	        director:SetArmoredType(ArmoredType)
	        director:SetIdentifier(identifier)
	        director:SetSpawnLimit(number)
	        director:SetNoFacingPlayers(nofacing)
			director:SetNoHasLOSPlayers(nohaslos)
	        director:SetMaxSimultanius(simul)
	        director:SetStartInPath(startinpath)
	        director:SetFinalRemove(finalremove, final, tankfinalmode)
	        director:SetMinTime(mintime)
	        director:SetMaxTime(maxtime)
	        director:SetRouteTable(myentbuffer)
	        director:SetSpecialTable(myentspecials)
	        director:SetDropAPCRacePathCorner(dropapcpath)
	        director:SetDropStriderRacePathTrack(dropstriderpath)
	        director:SetZombies(zombies)
	        director:SetCritters(critters)
	        director:SetRebels(rebels)
	        director:SetNoPlayers(plys)
	        if unit == "npc_combinedropship" then
	        	director:SetDropshipCrate(crate)
	        elseif unit == "apc" then
	        	director:SetAPCStartMove(apcmove)
	        	director:BindingNumpads(self:GetOwner():EntIndex(), start, stop)
	        end
	        director:SetSpawnParticles(particles)
	        director:SetSpawnSounds(sound)
	        director:SetSpawnShakes(shake)
	        director:BindingNumpads(self:GetOwner():EntIndex(), "-1", "-1", on)
	        director:SetOwner(self:GetOwner())
	        director:SetPos(trace.HitPos + trace.HitNormal *20)
	        director:SetAngles(Angle(0,ply:GetAngles().y,0))
	        director:SetName(tostring(director))
	        director:Spawn()
	        director:Activate()
		    
		    for var = 1, nodes,1  do
				myentbuffer[var]:SetName(tostring(director:GetName()) .. tostring(var))
				if(IsValid(myentbuffer[var].myPath)) then
					myentbuffer[var].myPath:SetName(tostring(director:GetName()) .. tostring(var) .. "HL2Ent")
				end
			end

		    if unit == "apc" || unit == "npc_cscanner" || unit == "npc_clawscanner" || unit == "npc_manhack" then
				for var = 1, nodes,1  do
					if (var != nodes) then
						myentbuffer[var].myPath:SetKeyValue("target",tostring(director:GetName()) .. tostring((var + 1)) .. "HL2Ent")
					else
				  		if final == 1 then
				    		myentbuffer[var].myPath:SetKeyValue("target",tostring(director:GetName()) .. "1" .. "HL2Ent",1)
				  		elseif final == 0 then
				     		myentbuffer[var].myPath:Fire("addoutput","OnPass !activator,Kill",1)
				  		end
					end
				end
			elseif unit == "npc_combinedropship" || unit == "npc_combinegunship" || unit == "npc_helicopter" then
				for var = 1, nodes,1  do
					if (var != nodes) then
						myentbuffer[var].myPath:Fire("addoutput","OnPass !activator,SetTrack," ..  tostring(director:GetName()) .. tostring((var + 1)) .. "HL2Ent",1)
					else
				  		if final == 1 then
				    		myentbuffer[var].myPath:Fire("addoutput","OnPass !activator,SetTrack," ..  tostring(director:GetName()) .. "1" .. "HL2Ent",1)
				  		elseif final == 0 then
				     		myentbuffer[var].myPath:Fire("addoutput","OnPass !activator,Kill",1)
				  		end
					end
				end
			elseif unit == "npc_strider" then
				for var = 1, nodes,1  do
					if (var != nodes) then
						myentbuffer[var].myPath:Fire("addoutput","OnPass !activator,SetTargetPath," ..  tostring(director:GetName()) .. tostring((var + 1)) .. "HL2Ent",1)
					else
				  		if final == 1 then
				    		myentbuffer[var].myPath:Fire("addoutput","OnPass !activator,SetTargetPath," ..  tostring(director:GetName()) .. "1" .. "HL2Ent",1)
				  		elseif final == 0 then
				     		myentbuffer[var].myPath:Fire("addoutput","OnPass !activator,Kill",1)
				  		end
					end
				end
			else // Apaches and Tanks
				for var = 1, nodes,1  do
					if (var != nodes) then
						myentbuffer[var]:SetNextNode(myentbuffer[var+1])
					else
				  		if final == 1 then
				    		myentbuffer[var]:SetNextNode(myentbuffer[1])
				  		elseif final == 0 then
				     		myentbuffer[var]:SetFinalAction("Kill")
				     	else
				     		if tankfinalmode == 1 then
				     			myentbuffer[var]:SetFinalAction("Static")
				     		elseif tankfinalmode == 2 then
				     			if ArmoredType == 2 then
				     				myentbuffer[var]:SetFinalAction("Static")
				     			else
				     				myentbuffer[var]:SetFinalAction("StaticFacing")
				     			end
				     		else
				     			myentbuffer[var]:SetFinalAction("ChaseToEnemy")
				     		end
				  		end
					end
				end
			end
			nodes = 0
			myentbuffer = {}
			myentspecials = {}

			undo.Create("Advanced Path")
			undo.SetPlayer(self:GetOwner())
			undo.AddEntity(director)
			undo.SetCustomUndoText("Undone Advanced Path")
			undo.Finish()
			ply:AddCount("Advanced Path", director )
			ply:AddCleanup("Advanced Path", director )

			local index = ply:UniqueID()
			PathDirector[ index ] 			= PathDirector[ index ] or {}
			PathDirector[ index ][1] 	= PathDirector[ index ][1] or {}
			table.insert( PathDirector[ index ][1], director )

		  	self:SetStage(0)  
		end
		return true
	end

	function TOOL:Reload()
		if (nodes > 0) then
			myentbuffer[nodes]:Remove()
			table.remove(myentbuffer, nodes)
			nodes = nodes - 1
			if (nodes < 2) then
				self:SetStage(0)
			end
			timer.Simple(0.1,function() 
				for k,v in pairs(myentspecials) do
					if !v:IsValid() then
						myentspecials[k] = nil
					end
				end
			end)
			return true
		else
			return false
		end
	end
end


function TOOL.BuildCPanel( Advanced_Pathspanel )
	Advanced_Pathspanel:AddControl("Label", {Text = ">>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<"})
	Advanced_Pathspanel:AddControl("Label", {Text = "========= GENERAL OPTIONS ========="})--=========OPCIONES GENERALES=======
	Advanced_Pathspanel:AddControl( "Checkbox", {
		Label		= "No Spawns when players are watching",
		Command		= "Advanced_Paths_nofacing",
		Description	= "Show Platform"
	});
	Advanced_Pathspanel:AddControl( "Checkbox", {
		Label		= "No Spawns when players have LOS",
		Command		= "Advanced_Paths_nohaslos",
		Description	= "Show Platform"
	});
	local combobox1 = {Label = "Action end path ", MenuButton = "0", Options = {}}--Al finalizar el recorrido
	combobox1.Options["Remove Units"] = {Advanced_Paths_final = "0"}--Eliminar unidades
	combobox1.Options["Continue to the first waypoint"] = {Advanced_Paths_final = "1"}--Continuar al primer waypoint
	combobox1.Options["Stop"] = {Advanced_Paths_final = "2"}--Detenerse
	Advanced_Pathspanel:AddControl( "ComboBox", combobox1 )
	//Advanced_Pathspanel:AddControl("Label", {Text = "Type of units"})--Tipo de unidades
	Advanced_Pathspanel:AddControl( "ComboBox", {Label = "Unit type", MenuButton = "0",Options = NPCOptions} )
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Visible waypoints',
		Description = "",
		Command = 'Advanced_Paths_visible'
	} )
	Advanced_Pathspanel:AddControl("TextBox", {Label = "Name of the units", MaxLength = 20, WaitForEnter = false, Command = "Advanced_Paths_UnitName"})--Nombre de las unidades
    Advanced_Pathspanel:AddControl("TextBox", {Label = "Path identifier", MaxLength = 20, WaitForEnter = false, Command = "Advanced_Paths_Identifier"})--Identificador de ruta
    Advanced_Pathspanel:AddControl("Label", {Text = "(The identifier only necessary if this path will be destined for other units of other paths)"})--(El identificador solo necesario si esta ruta sera de destino para otras unidades de otras rutas)

    Advanced_Pathspanel:AddControl("Label", {Text = "========== SPECIAL OPTIONS ========"})--OPCIONES ESPECIALES
    Advanced_Pathspanel:AddControl( 'Slider', { 
		Label = 'Waypoint height',--Altura del waypoint
		Type = "Integer",
		Description = "",
		Min = 300,
		Max = 2000,
		Command = 'Advanced_Paths_height'
	} )
	Advanced_Pathspanel:AddControl("Label", {Text = "(Only applies to air units)"})--(Solo aplica para unidades aereas)
	Advanced_Pathspanel:AddControl("Label", {Text = "======== ONLY FOR DROPSHIPS ======="})--SOLO PARA DROPSHIPS
	local combobox1 = {Label = "Type of cargo", MenuButton = "0", Options = {}}
	combobox1.Options["Strider"] = {Advanced_Paths_crate = "0"}
	combobox1.Options["Soldier Crate"] = {Advanced_Paths_crate = "1"}
	combobox1.Options["Jeep"] = {Advanced_Paths_crate = "2"}
	combobox1.Options["None"] = {Advanced_Paths_crate = "3"}
	combobox1.Options["Random (Crate/Strider/APC)"] = {Advanced_Paths_crate = "4"}
	combobox1.Options["APC"] = {Advanced_Paths_crate = "5"}
	Advanced_Pathspanel:AddControl( "ComboBox", combobox1 )

	Advanced_Pathspanel:AddControl("Label", {Text = "In case the dropships deploy troops (Only possible cargo a soldier crate)"})--En caso de que los dropships desplieguen tropas (Solo posible cargando un soldier crate)
	local combobox1 = {Label = "Class of troops", MenuButton = "0", Options = {}}
	combobox1.Options["Combine Soldiers"] = {Advanced_Paths_troopertype = "npc_combine_s"}
	combobox1.Options["Metro Polices"] = {Advanced_Paths_troopertype = "npc_metropolice"}
	//combobox1.Options["Alien Grunts"] = {Advanced_Paths_troopertype = "monster_alien_grunt"}
	//combobox1.Options["Alien Slave"] = {Advanced_Paths_troopertype = "monster_alien_slave"}
	Advanced_Pathspanel:AddControl( "ComboBox", combobox1 )

	local combobox1 = {Label = "Weapon", MenuButton = "0", Options = {}}
	combobox1.Options["SMG1"] = {Advanced_Paths_trooperequip = "weapon_smg1"}
	combobox1.Options["AR2"] = {Advanced_Paths_trooperequip = "weapon_ar2"}
	combobox1.Options["Pistol"] = {Advanced_Paths_trooperequip = "weapon_pistol"}
	combobox1.Options["Shotgun"] = {Advanced_Paths_trooperequip = "weapon_shotgun"}
	Advanced_Pathspanel:AddControl( "ComboBox", combobox1 )

	local combobox1 = {Label = "Proficence", MenuButton = "0", Options = {}}
	combobox1.Options["Bad"] = {Advanced_Paths_troopereficiency = "0"}--Mala
	combobox1.Options["Average"] = {Advanced_Paths_troopereficiency = "1"}--Aprendiz
	combobox1.Options["Good"] = {Advanced_Paths_troopereficiency = "2"}--Buena
	combobox1.Options["Very Good"] = {Advanced_Paths_troopereficiency = "3"}--Muy Buena
	combobox1.Options["Perfect"] = {Advanced_Paths_troopereficiency = "4"}--Perfecta
	Advanced_Pathspanel:AddControl( "ComboBox", combobox1 )

	Advanced_Pathspanel:AddControl("Label", {Text = "If you fill the following 2 fields, the Dropship that deploy Strider or APCs, will try to send them to the route marked with the identifier in these fields. If you do not want the deployed units to move, leave this empty."})--Si llena los siguientes 2 campos, los Dropship que despliguen sus Strider o APCs intentaran enviarlos a la ruta marcada con el identificador en estos campos. Si no quiere que las unidades desplegadas se muevan, dejar esto vacio.
	Advanced_Pathspanel:AddControl("TextBox", {Label = "Path for APCs", MaxLength = 20, WaitForEnter = false, Command = "Advanced_Paths_DropAPCPathName"})--Identificador de ruta de destino para APCs
	Advanced_Pathspanel:AddControl("TextBox", {Label = "Path for Striders", MaxLength = 20, WaitForEnter = false, Command = "Advanced_Paths_DropStriderPathName"})--Identificador de ruta de destino para Striders

	Advanced_Pathspanel:AddControl("Label", {Text = "======== ONLY FOR APCs ========"})--SOLO PARA APCs
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'APCs start moving immediately',--APCs comienzan moviendose de inmediato
		Description = "",
		Command = 'Advanced_Paths_apcstartmove'
	} )
	Advanced_Pathspanel:AddControl("Label", {Text = "(Only for Combine APCs)"})--(Solo para los Combine APC)
	Advanced_Pathspanel:AddControl("Numpad", {Label = "#Resume march of APCs", Label2 = "#Stop march of APCs", Command = "Advanced_Paths_fireon", Command2 = "Advanced_Paths_fireoff", ButtonSize = 22})--Reanudar marcha de APCs , Detener marcha de APCs
	Advanced_Pathspanel:AddControl("Label", {Text = "(Only for Combine APC apply)"})--(Solo para los Combine APC aplican)
	Advanced_Pathspanel:AddControl("Label", {Text = "=== ONLY FOR WAR MACHINES NPCs ===="})
	local combobox1 = {Label = "State at the end", MenuButton = "0", Options = {}}--Estado de tanques/helicopteros al terminar ruta
	combobox1.Options["Chase to enemy(Default)"] = {Advanced_Paths_tankfinalmode = "0"}
	combobox1.Options["Static"] = {Advanced_Paths_tankfinalmode = "1"}
	combobox1.Options["Static but facing enemy (TANKS ONLY)"] = {Advanced_Paths_tankfinalmode = "2"}
	Advanced_Pathspanel:AddControl( "ComboBox", combobox1 )
	Advanced_Pathspanel:AddControl("Label", {Text = "If you selected STOP at the end of the path, here you can choose the behavior of the war machine once they have completed their path."})--Si se selecciono DETENERSE al terminar el recorrido, aqui puedes elegir el comportamiento de los tanques/apaches una vez hallan finalizado su ruta.
	Advanced_Pathspanel:AddControl("Label", {Text = "===== OUTPUTS FOR PATH POINT ====="})--OUTPUTS PARA PUNTO DE RUTA
	Advanced_Pathspanel:AddControl("Label", {Text = "Attention: Only for experienced users, the misuse of this field can cause problems. The chosen output will be placed at the next waypoint in the next left click that you make."})--Atencion: Solo para usuarios experimentados, el mal uso de este campo puede ocacionar problemas. El output elegido se colocara en el siguiente punto de ruta en el siguiente click izquierdo que hagas.
	Advanced_Pathspanel:AddControl("Label", {Text = "Output path point (path_track/path_corner/path_patrol)"})--Output de punto de ruta
	local combobox1 = {Label = "Output", MenuButton = "0", Options = {}}
	combobox1.Options["None"] = {Advanced_Paths_output = "0"}
	combobox1.Options["Helicopter: stopcarpetbombing"] = {Advanced_Paths_output = "1"}
	combobox1.Options["Helicopter: disabledeadlyshooting"] = {Advanced_Paths_output = "2"}
	combobox1.Options["Helicopter: enabledeadlyshooting"] = {Advanced_Paths_output = "3"}
	combobox1.Options["Helicopter: startnormalshooting"] = {Advanced_Paths_output = "4"}
	combobox1.Options["Helicopter: startfastshooting"] = {Advanced_Paths_output = "5"}
	combobox1.Options["Helicopter: startlongcycleshooting"] = {Advanced_Paths_output = "6"}
	combobox1.Options["Helicopter: startcarpetbombing"] = {Advanced_Paths_output = "7"}
	combobox1.Options["Helicopter: startbombexplodeoncontact"] = {Advanced_Paths_output = "8"}
	combobox1.Options["Helicopter: stopbombexplodeoncontact"] = {Advanced_Paths_output = "9"}
	combobox1.Options["APC: disablefiring"] = {Advanced_Paths_output = "10"}
	combobox1.Options["APC: enablefiring"] = {Advanced_Paths_output = "11"}
	combobox1.Options["Gunship: gunoff"] = {Advanced_Paths_output = "12"}
	combobox1.Options["Gunship: gunon"] = {Advanced_Paths_output = "13"}
	combobox1.Options["Gunship: dogroundattack <value>"] = {Advanced_Paths_output = "14"}
	combobox1.Options["Scanner: equipmine"] = {Advanced_Paths_output = "15"}
	combobox1.Options["Scanner: deploymine"] = {Advanced_Paths_output = "16"}
	combobox1.Options["Strider: enableminigun"] = {Advanced_Paths_output = "17"}
	combobox1.Options["Strider: disableminigun"] = {Advanced_Paths_output = "18"}
	combobox1.Options["Strider: setcannontarget <value>"] = {Advanced_Paths_output = "19"}
	combobox1.Options["Strider: crouch"] = {Advanced_Paths_output = "20"}
	combobox1.Options["Strider: stand"] = {Advanced_Paths_output = "21"}
	combobox1.Options["Strider: disablecrouch"] = {Advanced_Paths_output = "22"}
	combobox1.Options["Dropship: dropmines <value>"] = {Advanced_Paths_output = "23"}
	combobox1.Options["Dropship: dropapc"] = {Advanced_Paths_output = "24"}
	combobox1.Options["Dropship: dropstrider"] = {Advanced_Paths_output = "25"}
	combobox1.Options["Dropship: landtakecrate <value>"] = {Advanced_Paths_output = "26"}
	combobox1.Options["Armored Vehicle: enablestopforfiring"] = {Advanced_Paths_output = "27"}
	combobox1.Options["Armored Vehicle: disablestopforfiring"] = {Advanced_Paths_output = "28"}
	combobox1.Options["Armored Vehicle: maxspeeddriver <value> (50-600)"] = {Advanced_Paths_output = "29"}
	combobox1.Options["Armored Aircraft: enableattacks"] = {Advanced_Paths_output = "30"}
	combobox1.Options["Armored Aircraft: disableattacks"] = {Advanced_Paths_output = "31"}
	combobox1.Options["Armored Aircraft: setgunrange <value>"] = {Advanced_Paths_output = "32"}
	combobox1.Options["Armored Aircraft: onchasemode"] = {Advanced_Paths_output = "33"}
	combobox1.Options["Armored Aircraft: offchasemode"] = {Advanced_Paths_output = "34"}
	Advanced_Pathspanel:AddControl( "ComboBox", combobox1 )
	Advanced_Pathspanel:AddControl("TextBox", {Label = "Value (If required)", MaxLength = 20, WaitForEnter = false, Command = "Advanced_Paths_outputvalue"})--Valor Output(Si lo requiere)
	Advanced_Pathspanel:AddControl("Label", {Text = "========== CONFIGURATION ========="})--============CONFIGURACION==========
    Advanced_Pathspanel:AddControl( 'Slider', { 
		Label = '#Tool.Advanced_Paths.number',
		Type = "Integer",
		Description = "Select the number of units that will follow the route",--Selecciona la cantidad de unidades que seguiran la ruta
		Min = 0,
		Max = 15,
		Command = 'Advanced_Paths_number',
		Help = true
	} )
	Advanced_Pathspanel:AddControl( 'Slider', { 
		Label = '#Tool.Advanced_Paths.simultanius',--Moviendose simultaneamente. 0=Ilimitados
		Type = "Integer",
		Description = "",
		Min = 0,
		Max = 15,
		Command = 'Advanced_Paths_simultanius',
		Help = true
	} )
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Delete Path by disappearing all units',--Eliminar ruta al desaparecer todas las unidades
		Description = "",
		Command = 'Advanced_Paths_finalremove'
	} )
	Advanced_Pathspanel:AddControl("Slider", {Label = "Min time to spawn", min = 1, max = 1000, Type = "Float", Command = "Advanced_Paths_mintime"})--Tiempo minimo para desovar
	Advanced_Pathspanel:AddControl("Slider", {Label = "Max time to spawn", min = 2, max = 1000, Type = "Float", Command = "Advanced_Paths_maxtime"})--Tiempo maximo para desovar
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Spawn at the start of the Path',--Desovar al inicio de la ruta
		Description = "",
		Command = 'Advanced_Paths_StartInPath'
	} )
	Advanced_Pathspanel:AddControl("Label", {Text = "========= ACTIVATE ROUTE ========"})--ACTIVAR RUTA
	Advanced_Pathspanel:AddControl("Numpad", {Label = "#Start", Command = "Advanced_Paths_on", ButtonSize = 30})--Comenzar
	Advanced_Pathspanel:AddControl("Label", {Text = "======== NPCs spawn EFFECTS ======="})--======EFECTOS AL DESOVAR NPCs======
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Particles',--Particulas
		Description = "",
		Command = 'Advanced_Paths_particles'
	} )
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Sounds',--Sonidos
		Description = "",
		Command = 'Advanced_Paths_sound'
	} )
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Shakes',--Temblores
		Description = "",
		Command = 'Advanced_Paths_shake'
	} )
	Advanced_Pathspanel:AddControl("Label", {Text = "=========== RELATIONS ==========="})--=============RELACIONES============
	Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Do not Attack Zombies',--No Atacar Zombies
		Description = "",
		Command = 'Advanced_Paths_zombies'
	} )	
		Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Do not Attack Rebels',--No Atacar Rebels
		Description = "",
		Command = 'Advanced_Paths_rebels'
	} )	
		Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Do not Attack Creatures',--No Atacar Criaturas
		Description = "",
		Command = 'Advanced_Paths_critters'
	} )	
		Advanced_Pathspanel:AddControl( 'Checkbox', { 
		Label = 'Do not Attack Players',--No Atacar Jugadores
		Description = "",
		Command = 'Advanced_Paths_players'
	} )

	Advanced_Pathspanel:AddControl("Label", {Text = "======== TOOL REQUIREMENTS ========"})
	Advanced_Pathspanel:AddControl("Label", {Text = ">>>War Machines NPCs by TR@VIESO/Krinifes"})
end