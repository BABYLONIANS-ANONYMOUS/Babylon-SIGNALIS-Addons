 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Path Director"  
 ENT.Author			= "TR@VIESO"
 ENT.Category 		= "" 
 ENT.Contact		= ""  
 ENT.Purpose		= ""  
 ENT.Instructions	= ""
 
ENT.Spawnable			= false
ENT.AdminSpawnable		= false

ENT.TYPE_STRING 	= 0
ENT.TYPE_INT		= 2
ENT.TYPE_FLOAT		= 3

function ENT:AccessorFuncENT( name, varname, varDefault, iType )
	iType = iType or self.TYPE_STRING

	if iType == self.TYPE_STRING then
		self["Set"..name] = function (self,v) self[name] = tostring(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
	if iType == self.TYPE_INT || iType == self.TYPE_FLOAT then
		self["Set"..name] = function (self,v) self[name] = tonumber(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
end

ENT:AccessorFuncENT( "Unit", "Unit", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "UnitSkin", "UnitSkin", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "ArmoredType", "ArmoredType", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "UnitName", "UnitName", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "Identifier", "Identifier", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "StartInPath", "StartInPath", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "SpawnLimit", "SpawnLimit", 3, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MaxSimultanius", "MaxSimultanius", 5, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MinTime", "MinTime", 5, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "MaxTime", "MaxTime", 10, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "CrateType", "CrateType", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Zombies", "Zombies", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Critters", "Critters", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Rebels", "Rebels", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "NoPlayers", "NoPlayers", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "DropshipCrate", "DropshipCrate", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "DropAPCRacePathCorner", "DropAPCRacePathCorner", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "DropStriderRacePathTrack", "DropStriderRacePathTrack", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "APCStartMove", "APCStartMove", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "SpawnParticles", "SpawnParticles", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "SpawnSounds", "SpawnSounds", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "SpawnShakes", "SpawnShakes", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "NoFacingPlayers", "NoFacingPlayers", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "NoHasLOSPlayers", "NoHasLOSPlayers", 0, ENT.TYPE_INT )