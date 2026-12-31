local UEHelpers = require("UEHelpers")
local noclip = false
local vert = 0   -- 1 = ascend, -1 = descend, 0 = level

local function getPawn()
    local pc = UEHelpers.GetPlayerController()
    if not pc or not pc:IsValid() then return nil end
    local pawn = pc.Pawn
    if pawn and pawn:IsValid() then return pawn end
    return nil
end

RegisterKeyBind(Key.F1, function()
    noclip = not noclip
    if not noclip then vert = 0 end
    print("[Cheat] Noclip: " .. tostring(noclip))
    ExecuteInGameThread(function()
        local pawn = getPawn()
        if not pawn then return end
        local move = pawn.CharacterMovement
        if move and move:IsValid() then move:SetMovementMode(noclip and 5 or 1, 0) end
        local root = pawn.RootComponent
        if root and root:IsValid() then root:SetCollisionEnabled(noclip and 0 or 3) end
    end)
end)

RegisterKeyBind(Key.F2, function()
    vert = (vert == 1) and 0 or 1
    print("[Cheat] Ascend: " .. tostring(vert == 1))
end)

RegisterKeyBind(Key.F3, function()
    vert = (vert == -1) and 0 or -1
    print("[Cheat] Descend: " .. tostring(vert == -1))
end)

LoopAsync(50, function()
    if noclip then
        ExecuteInGameThread(function()
            local pawn = getPawn()
            if not pawn then return end
            local move = pawn.CharacterMovement
            if move and move:IsValid() then move:SetMovementMode(5, 0) end
            local root = pawn.RootComponent
            if root and root:IsValid() then root:SetCollisionEnabled(0) end
            if vert ~= 0 then pawn:AddMovementInput({X=0.0, Y=0.0, Z=vert}, 1.0, false) end
        end)
    end
    return false
end)

print("[CheatMenu] F1 noclip/fly | F2 ascend | F3 descend")
