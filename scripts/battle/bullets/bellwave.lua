local BellWave, super = Class(Bullet)

function BellWave:init(x, y, rot, speed)
    super.init(self, x, y, "battle/bullets/bellwave")

    self.rotation = rot
    self.physics.speed = speed
	self.physics.match_rotation = true
	self.inv_timer = (1/30)
	self.destroy_on_hit = false
	self.sprite:play(1/15, true)
    self.sprite:setColor(1, 105/255, 105/255)
    self.one = 0
    self.two = 0
    self.three = 0
    self.four = 0
end

function BellWave:getTarget()
    return "ALL"
end

function BellWave:getDamage()
	return 5
end

function BellWave:shouldSwoon(damage, target, soul)
    return true
end

function BellWave:onDamage(soul)
    local damage = self:getDamage()
    if damage > 0 then
        --MASSIVE hack here
        if #Game.party >= 1 then
       self.one = math.max(Game.party[1]:getHealth(),0)
        end
        if #Game.party >= 2 then
       self.two = math.max(Game.party[2]:getHealth(),0)
        end
        if #Game.party >= 3 then
       self.three = math.max(Game.party[3]:getHealth(),0)
        end
        if #Game.party >= 4 then
       self.four = math.max(Game.party[4]:getHealth(),0)
        end
        local target = self:getTarget()
        local battlers = Game.battle:hurt(math.min(damage, (self.one+self.two+self.three+self.four)-1), true, target, self:shouldSwoon(damage, target, soul))
        soul.inv_timer = self:getInvulnTime()
        soul:onDamage(self, damage)
        return battlers
    end
    return {}
end

function BellWave:update()

	super.update(self)
end

return BellWave