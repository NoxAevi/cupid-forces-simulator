if physics then return end
physics = {}

function physics.calculateAcceleration (forcesX, forcesY, mass)
    local sumX = 0
    for _,force in ipairs(forcesX) do
      sumX = sumX + force
    end

    local sumY = 0
    for _,force in ipairs(forcesY) do
      sumY = sumY + force
    end

    return {sumX/mass, sumY/mass}
end

return physics
