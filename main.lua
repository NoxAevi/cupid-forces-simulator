local cupid = require("cupid")
local physics = require("physics")

g = 9.81

function love.load()
  -- Runs once when the game starts.
  body = {x = 200, y = 200, radius = 10, mass = 5,
    velocityX = 0, velocityY = 0, forcesX = {}, forcesY={-9.81*5}}
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  local acceleration = physics.calculateAcceleration(body.forcesX, body.forcesY, body.mass)
  body.velocityX = body.velocityX + acceleration[1]
  body.x = body.x-body.velocityX*dt

  body.velocityY = body.velocityY + acceleration[2]
  body.y = body.y-body.velocityY*dt
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.circle("fill", body.x, body.y, body.radius)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
