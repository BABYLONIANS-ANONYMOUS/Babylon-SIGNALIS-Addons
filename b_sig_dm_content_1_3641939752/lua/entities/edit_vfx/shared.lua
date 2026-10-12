////////////////////////////////////////////////////////////////
//	VFX Editor, Entity
//	Programmed by Sevan Buechele
//	@	Copyright 2018 © Sevan Buechele
//	@	All Rights Reserved.
/////////////////////////////////////////////////////////////

/*|Entity Configuration|*/
ENT.Type		= "anim"
ENT.Base		= "base_anim"
ENT.Category	= "Editors"
ENT.PrintName	= "VFX Editor"
ENT.Author		= "Sevan Buechele"
ENT.Contact		= "STEAM_0:1:65313765"
ENT.Spawnable	= true
ENT.AdminOnly	= true
ENT.Editable	= true
AddCSLuaFile()

/*|Entity Initialization|*/
function ENT:Initialize()
	if (CLIENT) then
		hook.Add("RenderScreenspaceEffects",self,self.SetupColorModify)
	else
		self:SetModel("models/maxofs2d/cube_tool.mdl")
		self:PhysicsInit(SOLID_VPHYSICS)
		self:DrawShadow(true)
		local phys = self:GetPhysicsObject()
		if IsValid(phys)then
			phys:Wake()
		end
		self:SetMaterial("models/debug/debugwhite")
		self:SetUseType(ONOFF_USE)
	end
	self.nextcolor = CurTime()
end

/*|Spawn Function|*/
function ENT:SpawnFunction(ply,trace)
	if !trace.Hit then return end
	local pos = trace.HitPos + trace.HitNormal
	local ent = ents.Create("edit_vfx")
	if !ent:IsValid() then return end
	ent:SetPos(pos+Vector(0,0,40))
	ent:Spawn()
	ent:Activate()
	return ent
end

/*|Setup Color Modify|*/
function ENT:SetupColorModify()
	local tab = {
		[ "$pp_colour_addr" ] = self:GetAddR()/255,
		[ "$pp_colour_addg" ] = self:GetAddG()/255,
		[ "$pp_colour_addb" ] = self:GetAddB()/255,
		[ "$pp_colour_brightness" ] = self:GetCBright(),
		[ "$pp_colour_contrast" ] = self:GetContrast(),
		[ "$pp_colour_colour" ] = self:GetColour(),
		[ "$pp_colour_mulr" ] = self:GetMulR(),
		[ "$pp_colour_mulg" ] = self:GetMulG(),
		[ "$pp_colour_mulb" ] = self:GetMulB()
	}
	DrawColorModify(tab)
	return true
end

/*|Think|*/
if SERVER then
	function ENT:Think()
		if self.nextcolor < CurTime() then
			self:SetColor(Color(math.random(120,255),math.random(120,255),math.random(120,255),255))
			self:SetRenderMode(RENDERMODE_TRANSALPHA)
			self.nextcolor = CurTime()+1
		end
	end
end

/*|Setup Data Tables|*/
function ENT:SetupDataTables()
	self:NetworkVar("Float",0,"AddR",{KeyName = "addr",Edit = {type = "Float", min = 0, max = 255, order = 1}})
	self:NetworkVar("Float",1,"AddG",{KeyName = "addg",Edit = {type = "Float", min = 0, max = 255, order = 2}})
	self:NetworkVar("Float",2,"AddB",{KeyName = "addb",Edit = {type = "Float", min = 0, max = 255, order = 3}})
	self:NetworkVar("Float",3,"CBright",{KeyName = "brightness",Edit = {type = "Float", min = -2, max = 2, order = 4}})
	self:NetworkVar("Float",4,"Contrast",{KeyName = "contrast",Edit = {type = "Float", min = 0, max = 10, order = 5}})
	self:NetworkVar("Float",5,"Colour",{KeyName = "colour",Edit = {type = "Float", min = 0, max = 5, order = 6}})
	self:NetworkVar("Float",6,"MulR",{KeyName = "mulr",Edit = {type = "Float", min = 0, max = 255, order = 7}})
	self:NetworkVar("Float",7,"MulG",{KeyName = "mulg",Edit = {type = "Float", min = 0, max = 255, order = 8}})
	self:NetworkVar("Float",8,"MulB",{KeyName = "mulb",Edit = {type = "Float", min = 0, max = 255, order = 9}})
	if SERVER then
		self:SetAddR(0)
		self:SetAddG(0)
		self:SetAddB(0)
		self:SetCBright(0)
		self:SetContrast(1)
		self:SetColour(1)
		self:SetMulR(0)
		self:SetMulG(0)
		self:SetMulB(0)
	end
end

/*|Transmit State|*/
function ENT:UpdateTransmitState()
	return TRANSMIT_ALWAYS
end