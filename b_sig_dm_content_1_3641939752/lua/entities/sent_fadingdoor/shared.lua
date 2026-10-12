 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Fading Door"  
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

ENT:AccessorFuncENT( "NoCollideCombines", "NoCollideCombines", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "NoCollideCombineGrenades", "NoCollideCombineGrenades", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "NoCollideGrenades", "NoCollideGrenades", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "NoCollideClass1", "NoCollideClass1", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass2", "NoCollideClass2", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass3", "NoCollideClass3", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass4", "NoCollideClass4", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass5", "NoCollideClass5", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass6", "NoCollideClass6", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass7", "NoCollideClass7", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass8", "NoCollideClass8", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass9", "NoCollideClass9", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "NoCollideClass10", "NoCollideClass10", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "Inverse", "Inverse", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "OnHeatwave", "OnHeatwave", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "AlwaysSolid", "AlwaysSolid", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "EntClass", "EntClass", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "EntModel", "EntModel", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "EntPos", "EntPos", "", ENT.TYPE_VECTOR )