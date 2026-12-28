local cupid = require("cupid")
local physics = require("physics")

g = 9.81
state = "paused"
currentEdit = 0
vectorInc = 1

function love.load()
  -- Runs once when the game starts.
  font = love.graphics.newFont(20)

  body = {x = 400, y = 300, radius = 10, mass = 5,
    velocityX = 0, velocityY = 0, forces = {}}

end

function drawBackground()
  love.graphics.clear(0.529, 0.808, 0.922)
  love.graphics.setColor(1, 0.875, 0.133)
  love.graphics.circle("fill", 62, 62, 20)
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

function roundPos(n, d)
  return math.floor(n*math.pow(10,d)+0.5)/math.pow(10,d)
end

function drawText()
  love.graphics.setColor(0,0,0)
  love.graphics.setFont(font)

  if state=="paused" then
    love.graphics.print("Controls: s to start sim, r to reset,", 10, 600-115-25)
    love.graphics.print("    n to create vector (shift for increment of 10)", 10, 600-115)
  end
  love.graphics.print("Mass (kg): " .. body.mass, 10, 600-65)
  love.graphics.print("Scale: 1 pixel : " .. roundPos(9.81/g, 3) .. " m", 10, 600-90)
  love.graphics.print("Speed (px/s): (" .. roundPos(math.abs(body.velocityX),3) ..","..roundPos(math.abs(body.velocityY),3)..")", 10, 600-40)
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  if state == "paused" then return end
  local acceleration = physics.calculateAcceleration(body.forces, body.mass)
  print(acceleration[1])
  body.velocityX = body.velocityX + acceleration[1]*dt
  body.x = body.x+body.velocityX*dt

  body.velocityY = body.velocityY + acceleration[2]*dt
  body.y = body.y-body.velocityY*dt
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  drawBackground()
  drawText()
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
  if key == "n" then
    currentEdit = currentEdit + 1
    body.forces[currentEdit] = {0,0}
  end


  if love.keyboard.isDown("lshift") then
    vectorInc = 10
  else
    vectorInc = 1
  end

  if key == "left" and currentEdit>0 then
    body.forces[currentEdit][1] = body.forces[currentEdit][1]-vectorInc
  end
  if key == "right" and currentEdit>0 then
    body.forces[currentEdit][1] = body.forces[currentEdit][1]+vectorInc
  end
  if key == "up" and currentEdit>0 then
    body.forces[currentEdit][2] = body.forces[currentEdit][2]+vectorInc
  end
  if key == "down" and currentEdit>0 then
    body.forces[currentEdit][2] = body.forces[currentEdit][2]-vectorInc
  end

  if key == "r" then
    state = "paused"
    currentEdit = 0
    body = {x = 400, y = 300, radius = 10, mass = 5, velocityX = 0, velocityY = 0, forces = {}}
  end

end
