local NewName = "SCRIMER"

local oldNewIndex
oldNewIndex = hookmetamethod(game, "__newindex", function(self, property, value)
    if tostring(property) == "Text" and type(value) == "string" then
        if string.find(string.lower(value), "envy") or value == "ENVY HUB" or value == "Envy Hub" then
            value = NewName
        end
    end
    return oldNewIndex(self, property, value)
end)

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if tostring(method) == "FireServer" or tostring(method) == "InvokeServer" then
    end
    return oldNamecall(self, ...)
end)

Script_key = "VAQwHwDmZtCdCaePBjhvYsxGUGLedFFk";
loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/c93638f66a744962e71f59535cda5328.lua"))()
