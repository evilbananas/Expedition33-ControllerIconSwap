-- Controller type to show for every gamepad: "PS5" (PlayStation icons and layout) or "Xbox" (the game's generic
-- Xbox-style ones)
local ICONS = "PS5"

-- CommonUI keeps the detected gamepad type in its input subsystem, and the button icons and the Settings controller
-- picture follow it. Whenever the game detects a controller it sets that type again, so set it back each time.

local TYPES = { PS5 = "PS5", Xbox = "Generic" }
local wanted = TYPES[ICONS]
if not wanted then
    print("[ControllerPromptSwap] Unknown ICONS value \"" .. tostring(ICONS) .. "\", use \"PS5\" or \"Xbox\"\n")
    return
end

local function valid(obj) return obj ~= nil and obj:IsValid() end

local function enforce(subsystem)
    local current = subsystem:GetCurrentGamepadName():ToString()
    if current ~= wanted then
        subsystem:SetGamepadInputType(FName(wanted))
        print("[ControllerPromptSwap] Game detected gamepad type " .. current .. ", set it to " .. wanted .. "\n")
    end
end

-- CommonUI sets the type from native code, which UE4SS hooks can't see, but it then fires the Blueprint event
-- OnInputMethodChanged. Lua can only bind that event to an object's function, so bind it to the subsystem's own
-- SetCurrentInputType: it takes the same parameter and does nothing when the input type is unchanged. Hooking that
-- function then runs enforce on every detection.
RegisterHook("/Script/CommonInput.CommonInputSubsystem:SetCurrentInputType", function() end, function(self)
    local subsystem = self:get()
    if valid(subsystem) then enforce(subsystem) end
end)

local function attach(subsystem)
    if not valid(subsystem) or subsystem:GetFullName():find("Default__", 1, true) then return end
    local ok, err = pcall(function()
        local event = subsystem.OnInputMethodChanged
        event:Remove(subsystem, "SetCurrentInputType")
        event:Add(subsystem, "SetCurrentInputType")
    end)
    if not ok then
        print("[ControllerPromptSwap] Couldn't listen for controller detection: " .. tostring(err) .. "\n")
        return
    end
    print("[ControllerPromptSwap] Forcing gamepad type " .. wanted .. "\n")
    enforce(subsystem)
end

-- The subsystem is created with the local player, usually after the mod starts
NotifyOnNewObject("/Script/CommonInput.CommonInputSubsystem", function(subsystem)
    ExecuteInGameThread(function() attach(subsystem) end)
end)
ExecuteInGameThread(function()
    for _, subsystem in ipairs(FindAllOf("CommonInputSubsystem") or {}) do attach(subsystem) end
end)
