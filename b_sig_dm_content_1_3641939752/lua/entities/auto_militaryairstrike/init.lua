--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')
PrecacheParticleSystem( "moab_blast" )

function ENT:Initialize()
    if self.Director == 1 then
		self:SetModel("models/weapons/W_missile_launch.mdl")
		self.tblNPCs = {}
		self.NPCFound = 0
		self.nextseach = CurTime() + 5
	else
	    self:SetModel("models/blackout.mdl")
		self.activateairstrike = false
		self.attackfirstime = true
		
		self.airtime = 0
		self.missileamount = 1
		self.delaynextmissile = 0

		self.delaynextattack = 0
		self.attacking = false

		self.jetsnum = 0
		self.allowedjetscreate = 0
		self.missilecountperjet = 0
		self.delaynextjet = 0
		self.jetsrelay = 0
		self.waitforremove = false
		self.jetpausedelay = 0

		self.x = nil
		self.z = nil
		
		if self.times == 0 then
			self.infinitely = true
		else
			self.infinitely = false
			self.attacktimes = self.times
		end
	end
end

function ENT:SetTimes(times)
	self.times = times
end

function ENT:SetOnlyJets(bool)
	self.OnlyJets = bool
end

function ENT:SetDeleteFinish(number)
	self.deletefinish = number
end

function ENT:GetDeleteFinish()
	return self.deletefinish
end

function ENT:SetJoinEntity(ent)
	self.joinentity = ent
	if IsValid(self.joinentity) then
		self.isjoined = true
	else
		self.isjoined = false
	end
end

function ENT:SetDirectorSettings(director, class, name, number)
	self.Director = director
	self.DirectorClass = class
	self.DirectorName = name
	self.DirectorNumber = number
end

function ENT:Think()
	if self.Director == 1 then
		if self.DirectorNumber > 0 && self.NPCFound >= self.DirectorNumber then
			self:OnRemove()
		end
		if CurTime() >= self.nextseach then
			//print("tiempo cumplido, buscando npcs")
			npcs = ents.FindByClass(self.DirectorClass)
		    for k, npc in pairs(npcs) do
		    	if npc:GetName() == self.DirectorName && !table.HasValue(self.tblNPCs,npc) then
		    		
		    		local new_militaryairstrike = ents.Create("auto_militaryairstrike")
				    new_militaryairstrike:SetPos(npc:GetPos())
				    new_militaryairstrike:SetAngles(self:GetAngles())
				    new_militaryairstrike:SetMissileModel( self:GetMissileModel() )
					new_militaryairstrike:SetJetModel( self:GetJetModel() )
					new_militaryairstrike:SetDirection( self:GetDirection() )
					new_militaryairstrike:SetAltitude( self:GetAltitude() )
					new_militaryairstrike:SetAmountMissilesMin( self:GetAmountMissilesMin() )
					new_militaryairstrike:SetAmountMissilesMax( self:GetAmountMissilesMax() )
					new_militaryairstrike:SetAirstrikeRadius( airstrikeradius )
					new_militaryairstrike:SetActivateInRadius( self:GetActivateInRadius() )
					new_militaryairstrike:SetAirTime ( self:GetAirTime() )
					new_militaryairstrike:SetJetsOn( self:GetJetsOn() ) 
					new_militaryairstrike:SetOnlyJets( self.OnlyJets )
					new_militaryairstrike:SetTimes( self.times )
					new_militaryairstrike:SetMinInterval( self:GetMinInterval() )
					new_militaryairstrike:SetMaxInterval( self:GetMaxInterval() )
				    new_militaryairstrike:SetDeleteFinish( self:GetDeleteFinish() )
				    new_militaryairstrike:SetJoinEntity( npc )
				    new_militaryairstrike:SetDirectorSettings(0, "", "", 0)
				    new_militaryairstrike:Spawn()
					new_militaryairstrike:Activate()
					new_militaryairstrike.activateairstrike = true
					//print("npc encontrado, creado nuevo airstrike")
		    		table.insert(self.tblNPCs,npc)
		    		if self.DirectorNumber > 0 then
		    			self.NPCFound = self.NPCFound + 1
		    		end
		    	end
		    end
		    self.nextseach = CurTime() + 5
		end  		
	else
		if self.isjoined && !IsValid(self.joinentity) then
			self.waitforremove = true
		end
		
		if self:GetActivateInRadius() > 0 && !self.activateairstrike then
			plys = ents.FindInSphere(self:GetPos(),self:GetActivateInRadius())
			for k,v in pairs(plys) do
				if v:IsPlayer() then
					self.activateairstrike = true
					break
				end
			end
		end

		if self:GetJetsOn() == 1 then
			if self.jetpausedelay < CurTime() && self.allowedjetscreate > 0 && self.jetsrelay != 0 && self.jetsrelay <= CurTime() && self.delaynextjet <= CurTime() then
				local jet = ents.Create("ent_airstrikejet")
				local y = math.random(-500,500)
				local posibley = self:DetectWorld(self:LocalToWorld(Vector(self.x,y,self.z)), self:LocalToWorld(Vector(self.x,0,self.z)), true)
		        if posibley then
		        	y = 0
		        else
		        	y = posibley
		        end
		        jet:SetPos(self:LocalToWorld(Vector(self.x,y,self.z)))
		        jet:SetModel(self:GetJetModel())
		        local ang
		        if self:GetJetModel() == "models/ill_hanger/vehicles/f16.mdl" || self:GetJetModel() == "models/ill_hanger/vehicles/av.mdl" then
					ang = (jet:GetPos() - self.abovepos):Angle()
				else
					ang = (self.abovepos - jet:GetPos()):Angle()
				end
				jet:SetAngles(Angle(0,ang.y,0))
				jet:Spawn()
				self.allowedjetscreate = self.allowedjetscreate-1
				self.delaynextjet = CurTime() + math.random(0.8,2.0)
			end
		end

		if self.waitforremove && self.allowedjetscreate == 0 then
			//print("borrado por marca")
			self:OnRemove()
		end

		if (self.activateairstrike || self.attacking) then
			if self.attackfirstime && self.delaynextattack <= CurTime() then
				self.attacking = true
				self.attackfirstime = false
				self.missileamount = math.random(self:GetAmountMissilesMin(),self:GetAmountMissilesMax())
				if self:GetJetsOn() == 1 then
					self.jetsnum = (math.ceil(self.missileamount/2))
					if self:GetMissileModel() == "models/props_st/st_missile.mdl" then
						self.jetsrelay = CurTime() + math.random(9,12)
					elseif self:GetMissileModel() == "models/props_vehicles/harrier_bomb.mdl" then
						self.jetsrelay = CurTime() + math.random(8,12)
					elseif self:GetMissileModel() == "models/ill_hanger/vehicles/aim54.mdl" then
						self.jetsrelay = CurTime() + math.random(5,8)
					else
						self.jetsrelay = CurTime() + math.random(4,8)
					end
				end
			end
			if self.attacking then
				if self.airtime == 0  then 
					self.airtime = CurTime() + self:GetAirTime()
				end
				if self.airtime < CurTime() then
					if self.delaynextmissile <= CurTime() then
						if !self.isjoined || (self.isjoined && IsValid(self.joinentity)) then
							local outdoor = true
							if IsValid(self.joinentity) then
								if self:GetPos() != self.joinentity:GetPos() then
									self:SetPos(self.joinentity:GetPos())
								end
					        	outdoor = self:DetectSky(self:LocalToWorld(Vector(0, 0, 90000)), self:GetPos())
					        end
					        if outdoor then
						        self.missileamount = self.missileamount-1
						        local postarget = self:LocalToWorld( Vector( math.random(self:GetAirstrikeRadius()*-1,self:GetAirstrikeRadius()) , math.random(self:GetAirstrikeRadius()*-1,self:GetAirstrikeRadius()) ,0))
						        local z = self:GetAltitude()
						        local x
						        if self:GetDirection() == 0 then
									x = 45000
								elseif self:GetDirection() == 1 then
									x = -45000
								elseif self:GetDirection() == 2 then
									x = 0
								end
						        
						        local above = self:DetectWorld(self:LocalToWorld(Vector(0, 0, z)), postarget, true)
						        if above then
						        	z = (above - 400)
						        end

						        if x != 0 then
						        	self.abovepos = self:LocalToWorld(Vector(0, 0, z))
							        local orientation = self:DetectWorld(self:LocalToWorld(Vector(x, 0, z)), self.abovepos, true)
							        if orientation then
							        	if x > 0 then 
							        		x = (orientation - 400)
							        	else
							        		x = ((orientation*-1) + 400)
							        	end
							        end
							    end

								if self.OnlyJets == 0 || (self:GetJetsOn() == 0 && self.OnlyJets == 1) then
								    local missile = ents.Create("ent_airstrikemissile")
							        missile:SetPos(self:LocalToWorld(Vector(x,0,z)))
							        missile:SetModel(self:GetMissileModel())
							        if self:GetMissileModel() == "models/ill_hanger/vehicles/aim7.mdl" || self:GetMissileModel() == "models/ill_hanger/vehicles/aim54.mdl" then
							        	missile:SetAngles( (missile:GetPos() - postarget):Angle() )
							        elseif self:GetMissileModel() == "models/props_st/st_missile.mdl" then
							        	missile:SetAngles( (postarget - missile:GetPos()):Angle() + Angle(90,0,0) )
							        else
										missile:SetAngles( (postarget - missile:GetPos()):Angle() )
									end
									missile:SetPosTarget(postarget)
									missile:Spawn()
									//print("creando nuevo misil")
								end

								if self:GetJetsOn() == 1 then
									self.jetpausedelay = CurTime() + 0.6
									if self.x == nil then
										self.x = x
										self.z = z
									end
									self.missilecountperjet = self.missilecountperjet+1
									if self.missilecountperjet > 2 then
										self.missilecountperjet = 1
									end
									if self.missilecountperjet == 1 then
										//print("creando nuevo jet")
										self.allowedjetscreate = self.allowedjetscreate+1
									end
								end

								if self.missileamount > 0 then
									if self:GetMissileModel() == "models/props_vehicles/harrier_bomb.mdl" then
										self.delaynextmissile = CurTime() + math.random(2.8,4.5)
									elseif self:GetMissileModel() == "models/ill_hanger/vehicles/aim54.mdl" then
										self.delaynextmissile = CurTime() + math.random(1.1,3.6)
									else
										self.delaynextmissile = CurTime() + math.random(0.3,1.8)
									end
								else
									//print("se acabo el ataque")
									self.attacking = false
									self.attackfirstime = true
									self.airtime = 0
									self.delaynextattack = CurTime() + math.random(self:GetMinInterval(),self:GetMaxInterval())
									if !self.infinitely then
										//print("no es infinito: ", self.attacktimes)
										self.attacktimes = self.attacktimes-1
										if self.attacktimes == 0 then
											//print("apagando")
											self.activateairstrike = false
											if self:GetDeleteFinish() == 1 && self.allowedjetscreate == 0 then
												//print("borrando")
												self:OnRemove()
											elseif self:GetDeleteFinish() == 1 then
												//print("marcado ara borrar")
												self.waitforremove = true
											end
										end
									end
								end
							else
								if self:GetMissileModel() == "models/props_vehicles/harrier_bomb.mdl" then
									self.delaynextmissile = CurTime() + math.random(2.8,4.5)
								elseif self:GetMissileModel() == "models/ill_hanger/vehicles/aim54.mdl" then
									self.delaynextmissile = CurTime() + math.random(1.1,3.6)
								else
									self.delaynextmissile = CurTime() + math.random(0.3,1.8)
								end
							end
						end
					end
				end
			end
	 	end
	end
end

function ENT:DetectWorld(endpos,startpos,hitworlddistance)
	local tracedata = {}
	tracedata.start = startpos || self:GetPos()
	tracedata.endpos = endpos
	tracedata.filter = ents.FindByClass("ent_airstrikejet")
	local trace = util.TraceLine(tracedata)
	if trace.HitWorld then
		if hitworlddistance then
			return startpos:Distance(trace.HitPos)
		else
			return true
		end
	else
		return false
	end
end

function ENT:DetectSky(endpos,startpos)
	local tracedata = {}
	tracedata.start = startpos || self:GetPos()
	tracedata.endpos = endpos
	tracedata.filter = self.joinentity
	local trace = util.TraceLine(tracedata)
	if trace.HitWorld then
		return trace.HitSky
	else
		return true
	end
end

function fireairstrikefunction( pl, ent )  
    ent.activateairstrike = true
end

function stopairstrikefunction( pl, ent )
    ent.activateairstrike = false
    if ent.deletefinish == 1 && !ent.attacking && ent.allowedjetscreate == 0 then
		ent:OnRemove()
	elseif ent.deletefinish == 1 then
		ent.waitforremove = true
	end
end

function ENT:OnRemove()
    numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

function ENT:MyRestore()
	if self.Director == 1 then
		self:SetModel("models/weapons/W_missile_launch.mdl")
		self.tblNPCs = {}
		self.NPCFound = 0
		self.nextseach = CurTime() + 5
	end
	self:BindingNumpads(self.plyIndex)
end

function ENT:BindingNumpads(plyIndex, key1, key2)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1) then
		self.key1 = key1
	end
	
	if(key2) then
		self.key2 = key2
	end
	
	local EntPly = player.GetByID(plyIndex)
	if(self.key1) then
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "activateairstrike", self)
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "stopairstrike", self)
	end
end

numpad.Register("activateairstrike", fireairstrikefunction )
numpad.Register("stopairstrike", stopairstrikefunction )
	 