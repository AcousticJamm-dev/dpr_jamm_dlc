local Aiming, super = Class(Wave)

function Aiming:init()
    super.init(self)
    self.time = -1 -- makes it endless
    self.arena_x = 320
    self.arena_y = 186
    self.arena_width = 20
	self.arena_height = 20
    self.slashes = 0
    self.wait = 0
end

function Aiming:onStart()
    local faker = Game.battle:getEnemyBattler("fake_jamm")
    self.timer:every(1/6, function()
        self.wait = (self.wait + 1)%5
        if self.slashes >= 8 then
            if self.wait == 1 then
        faker:setAnimation({"battle_shadowed/attack", 2/15, false})
            end
            if self.wait == 2 then
                        Assets.playSound("criticalswing")
        self:spawnBullet("bellwavebig", faker.x, faker.y - 50, math.rad(180), 8)
            end
        else
        faker:setAnimation("attack")
        Assets.playSound("criticalswing")
        self.slashes = self.slashes + 1
        self:spawnBullet("bellwave", faker.x, faker.y - 50, math.rad(180), 12)
        end
    end)
end

function Aiming:update()

    super.update(self)
end

return Aiming