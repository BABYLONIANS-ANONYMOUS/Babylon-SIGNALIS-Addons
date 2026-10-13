
local Materials = {
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
	 "sprites/heatwave" ,
}

function EFFECT:Init( data )
	local Pos = data:GetOrigin()
	local Dir = data:GetNormal()
	local Ent = data:GetEntity()
	local Scale = data:GetMagnitude()

	if not IsValid( Ent ) then return end

	local Vel = Ent:GetVelocity()

	local emitter = Ent:GetParticleEmitter( Pos )

	if not IsValid( emitter ) then return end

	local particle = emitter:Add( Materials[ math.random(1, #Materials ) ], Pos )

	if not particle then return end

	local Col = 100 - 60 * Scale

			particle:SetVelocity( Vel + Dir * 15 + VectorRand() * 10 )
			particle:SetDieTime( math.Rand(0.2,0.5) )
			particle:SetStartAlpha( 0 )
			particle:SetEndAlpha( 15 )
			particle:SetStartSize( 25 )
			particle:SetEndSize( 0 )
			particle:SetRoll( math.Rand(-10,10) )
			particle:SetRollDelta( math.Rand(-1,10) )
			particle:SetCollide( false )
			particle:SetBounce( 0.1 )
			particle:SetAirResistance( 0 )
			particle:SetColor( 255, 225, 255 )
			particle:SetGravity( Vector(0,0,0) )

	--[[particle:SetVelocity( Vel + Dir * (50 + 10 * Scale) )
	particle:SetDieTime( 0.25 * Scale )
	particle:SetAirResistance( 400 ) 
	particle:SetStartAlpha( 20 )
	particle:SetStartSize( 10 )
	particle:SetEndSize( 20 + 20 * Scale )
	particle:SetRoll( 2 / 6 )
	particle:SetRollDelta( math.Rand( -1, 1 ) )
	particle:SetColor( Col, Col, Col )
	particle:SetGravity( Vector( 0, 0, 5 ) )
	particle:SetCollide( false )
	]]
end

function EFFECT:Think()
	return false
end

function EFFECT:Render()
end
