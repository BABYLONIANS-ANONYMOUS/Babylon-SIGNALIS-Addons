--Source Code by TR@VIESO/Krinifes
 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Headcrab Canister"  
 ENT.Author			= "TR@VIESO"
 ENT.Category 		= "" 
 ENT.Contact		= ""  
 ENT.Purpose		= ""  
 ENT.Instructions	= ""  
 
ENT.Spawnable			= false
ENT.AdminSpawnable		= false

ENT.TYPE_STRING 	= 0
ENT.TYPE_INT		= 2

function ENT:AccessorFuncENT( name, varname, varDefault, iType )
	iType = iType or self.TYPE_STRING

	if iType == self.TYPE_STRING then
		self["Set"..name] = function (self,v) self[name] = tostring(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
	if iType == self.TYPE_INT then
		self["Set"..name] = function (self,v) self[name] = tonumber(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
end

ENT:AccessorFuncENT( "MissileModel", "MissileModel", "models/props_st/st_missile.mdl", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "JetModel", "JetModel", "models/props_vehicles/harrier.mdl", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "Direction", "Direction", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Altitude", "Altitude", 6000, ENT.TYPE_INT )
ENT:AccessorFuncENT( "AmountMissilesMin", "AmountMissilesMin", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "AmountMissilesMax", "AmountMissilesMax", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "AirstrikeRadius", "AirstrikeRadius", 400, ENT.TYPE_INT )
ENT:AccessorFuncENT( "ActivateInRadius", "ActivateInRadius", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "AirTime", "AirTime", 3, ENT.TYPE_INT )
ENT:AccessorFuncENT( "JetsOn", "JetsOn", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MinInterval", "MinInterval", 20, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MaxInterval", "MaxInterval", 40, ENT.TYPE_INT )