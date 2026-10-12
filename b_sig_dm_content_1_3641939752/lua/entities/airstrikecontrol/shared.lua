 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Automatic AirStrike Gunship"  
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

ENT:AccessorFuncENT( "Gunship", "Gunship", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "TargetName", "TargetName", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "TargetPlayer", "TargetPlayer", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Percent", "Percent", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Time", "Time", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Counts", "Counts", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MinTime", "MinTime", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MaxTime", "MaxTime", 1, ENT.TYPE_INT )