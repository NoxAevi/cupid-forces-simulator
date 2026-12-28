local cupid = require("cupid")
local physics = require("physics")

g = 9.81
state = "paused"

function love.load()
  -- Runs once when the game starts.
  body = {x = 400, y = 100, radius = 10, mass = 5,
    velocityX = 0, velocityY = 0, forces = {}}

  body.forces["mg"] = {-4, body.mass*-g}
  body.forces[1] = {body.mass*g, 22}
  body.forces[2] = {-body.mass*g/1.01,23}
  body.forces[3] = {5,-5}
end

function drawBackground()
  love.graphics.clear(0.529, 0.808, 0.922)
  love.graphics.setColor(1, 0.875, 0.133)
  love.graphics.circle("fill", 62, 62, 20)
  love.graphics.setColor(0,1,0)
  love.graphics.rectangle("fill", 0, 600-30, 800, 30)
end

function drawVectors()
  local rectHeight = 5
  local pixelPerNewton = 3.3

  love.graphics.setColor(0.75,0.5,0.5)
  love.graphics.translate( body.x, body.y)

  for _, force in pairs(body.forces) do
    local mag = math.sqrt(math.pow(force[1],2) + math.pow(force[2], 2))
    local rectWidth = pixelPerNewton * mag-5
    local angle = math.atan(force[2]/force[1])

    if force[1]<0 then
      angle = angle + math.pi
    end
    love.graphics.rotate( -angle )

    love.graphics.rectangle("fill", 0, 0-rectHeight/2, rectWidth, rectHeight)
    love.graphics.polygon("fill", rectWidth,10, rectWidth,-10, rectWidth+10,0)

    love.graphics.rotate( angle )
  end

  love.graphics.reset()
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.se
  if state == "paused" then return end
  local acceleration = physics.calculateAcceleration(body.forces, body.mass)
  body.velocityX = body.velocityX + acceleration[1]
  body.x = body.x+body.velocityX*dt

  body.velocityY = body.velocityY + acceleration[2]
  body.y = body.y-body.velocityY*dt
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  drawBackground()
  if state == "paused" then
    drawVectors()
  end
  love.graphics.setColor(0,0,0)
  love.graphics.circle("fill", body.x, body.y, body.radius)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
  if key == "s" then
    state = "unpaused"
  end
end
