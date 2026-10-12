ENT.Type = "anim"  
ENT.Base = "base_gmodentity"     
ENT.PrintName		= "Door spawn"  
ENT.Author			= "TR@VIESO"
ENT.Category 		= "" 
ENT.Contact		= ""  
ENT.Purpose		= ""  
ENT.Instructions	= ""  
ENT.Spawnable			= false
ENT.AdminSpawnable		= false

ENT.TYPE_STRING 	= 0
ENT.TYPE_INT		= 2
ENT.TYPE_VECTOR		= 4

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
	if iType == self.TYPE_VECTOR then
		self["Set"..name] = function (self,v) self[name] = v end
		self["Get"..name] = function (self,v) return self[name] end
		return
	end
end

ENT:AccessorFuncENT( "DoorClass", "DoorClass", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "DoorModel", "DoorModel", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "DoorPos", "DoorPos", 0, ENT.TYPE_VECTOR )
ENT:AccessorFuncENT( "Autoclose", "Autoclose", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Closetime", "Closetime", 5, ENT.TYPE_INT )
ENT:AccessorFuncENT( "DoorHardware", "DoorHardware", 0, ENT.TYPE_INT )