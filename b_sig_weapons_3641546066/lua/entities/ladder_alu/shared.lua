if (SERVER) then
	AddCSLuaFile();
end;

ENT.Type 			= "anim";
ENT.Base 			= "ladder_base_wp";
ENT.PrintName		= "Ladder"
ENT.Category		= "Ladders"
ENT.Spawnable		= true
ENT.AdminOnly		= false
ENT.Model			= Model("models/weapons/ladder/ladder.mdl");
ENT.RenderGroup 	= RENDERGROUP_BOTH;

