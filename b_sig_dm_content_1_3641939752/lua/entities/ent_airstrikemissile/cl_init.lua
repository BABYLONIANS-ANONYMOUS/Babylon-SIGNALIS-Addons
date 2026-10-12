include('shared.lua')

language.Add("ent_airstrikemissile", "Airstrike Missile")
function ENT:Draw()
	self:DrawModel()
end
 
function ENT:OnRemove()
end
 
function ENT:Think()
end