include('shared.lua')

language.Add("ent_airstrikejet", "Airstrike Military Jet")
function ENT:Draw()
	self:DrawModel()
end
 
function ENT:OnRemove()
end
 
function ENT:Think()
end