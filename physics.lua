if physics then return end
physics = {}

function physics.calculateAcceleration (forces, mass)

    local sumX = 0
    local sumY = 0
    for _,force in pairs(forces) do
      sumX = sumX + force[1]
      sumY = sumY + force[2]
    end

    return {sumX/mass, sumY/mass}
end

return physics
