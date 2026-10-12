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

ENT.TYPE_INT		= 2
ENT.TYPE_FLOAT		= 3
ENT.TYPE_VECTOR		= 4

function ENT:AccessorFuncENT( name, varname, varDefault, iType )
	if iType == self.TYPE_INT || iType == self.TYPE_FLOAT then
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

ENT:AccessorFuncENT( "Simultanius", "Simultanius", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Plyid", "Plyid", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Method", "Method", 0, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "Type", "Type", 0, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "Number", "Number", 3, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "Ftime", "Ftime", 2, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "Damage", "Damage", 100, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "Radius", "Radius", 200, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "Lifetime", "Lifetime", 4, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "Shootposs", "Shootposs", 0, ENT.TYPE_VECTOR )
ENT:AccessorFuncENT( "Aimedvector", "Aimedvector", 0, ENT.TYPE_VECTOR )
ENT:AccessorFuncENT( "Hitposs", "Hitposs", 0, ENT.TYPE_VECTOR )
ENT:AccessorFuncENT( "ActivateInRadius", "ActivateInRadius", 0, ENT.TYPE_INT )