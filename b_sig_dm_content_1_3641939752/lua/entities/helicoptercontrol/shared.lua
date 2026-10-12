 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Strider Control"  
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

ENT:AccessorFuncENT( "Helicopter", "Helicopter", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "FastShots", "FastShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "ExtendedShots", "ExtendedShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "PercentFastShots", "PercentFastShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "TimeOnFastShots", "TimeOnFastShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "TimeOffFastShots", "TimeOffFastShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "CountsFastShots", "CountsFastShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "DeadlyShots", "DeadlyShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "PercentDeadlyShots", "PercentDeadlyShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "TimeOnDeadlyShots", "TimeOnDeadlyShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "TimeOffDeadlyShots", "TimeOffDeadlyShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "CountsDeadlyShots", "CountsDeadlyShots", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Bombing", "Bombing", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "PercentBombing", "PercentBombing", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "TimeOnBombing", "TimeOnBombing", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "TimeOffBombing", "TimeOffBombing", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "CountsBombing", "CountsBombing", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "BombsConfig", "BombsConfig", 0, ENT.TYPE_INT )