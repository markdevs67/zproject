-- Entry point: https://raw.githubusercontent.com/XxMarDdEvsZXsWu69/gagssssssnew/refs/heads/main/loader.lua
local BASE_URL = "https://raw.githubusercontent.com/XxMarDdEvsZXsWu69/gagssssssnew/refs/heads/main"

local ok, result = pcall(function()
    local source = game:HttpGet(BASE_URL .. "/main.lua")
    local compiled, compileError = loadstring(source)
    if not compiled then
        error("main.lua compile error: " .. tostring(compileError))
    end
    return compiled()
end)

if not ok then
    if type(getgenv) == "function" then
        getgenv().BeastHubLoaded = false
    end
    warn("[BeastHub loader] " .. tostring(result))
end
