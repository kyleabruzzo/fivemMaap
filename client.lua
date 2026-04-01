local updateinterval = 2000

local function sendposition()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    TriggerServerEvent("fivemMaap:updatePosition", coords.x, coords.y, coords.z)
end

CreateThread(function()
    while true do
        sendposition()
        Wait(updateinterval)
    end
end)
