if (SERVER) then
	AddCSLuaFile();
end;

ENT.Type 			= "anim";
ENT.Base 			= "ladder_base_wp";
ENT.PrintName		= "Ladder fold"
ENT.Category		= "Ladders"
ENT.Spawnable		= true
ENT.AdminOnly		= false
ENT.Model			= Model("models/weapons/ladder/ladder_short.mdl");
ENT.RenderGroup 	= RENDERGROUP_BOTH;

ENT.DTop = 120
ENT.DBotton = 5