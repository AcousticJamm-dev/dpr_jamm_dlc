local BellWaveBig, super = Class(Bullet)

function BellWaveBig:init(x, y, rot, speed)
    super.init(self, x, y, "battle/bullets/bellwave_big")

    self.rotation = rot
    self.physics.speed = speed
	self.physics.match_rotation = true
	self.inv_timer = (1/15)
	self.destroy_on_hit = false
	self.sprite:play(1/15, true)
    self.sprite:setColor(1, 105/255, 105/255)
end

function BellWaveBig:getTarget()
    return "ALL"
end

function BellWaveBig:getDamage()
	return 9999999
end

function BellWaveBig:shouldSwoon(damage, target, soul)
    return true
end

function BellWaveBig:onDamage(soul)
    local damage = self:getDamage()
    if damage > 0 then
        local target = self:getTarget()
        local battlers = Game.battle:hurt(damage, true, target, self:shouldSwoon(damage, target, soul))
        soul.inv_timer = self:getInvulnTime()
        soul:onDamage(self, damage)
        return battlers
    end
    return {}
end

function BellWaveBig:update()

	super.update(self)
end

return BellWaveBig