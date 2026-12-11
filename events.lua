--[[ ZeroVector Premium Report
  Services: ReplicatedStorage, Players
  Remotes: remote:FireServer, anubisEvent.AncientArc.Submit:FireServer, anubisEvent.AncientArc.Restart:InvokeServer, anubisEvent.AnubisCoinsSell.Sell:FireServer, anubisEvent.AncientTrials.TrialsSubmit:FireServer, forChild4.Sync:FireServer, anubisEvent.AnubisScale.Submit:InvokeServer, ReplicatedStorage.GameEvents.Crops.Collect:FireServer, anubisEvent.AnubisScale.Finish:InvokeServer, ReplicatedStorage.GameEvents.Events.ThanksgivingEvent.StartTurkeyHunt:InvokeServer ...
  Worth a look:
    Shares globals with other scripts (getgenv)
]]
return {
    init = function(arg, callback, window, arg2, arg3, arg4, arg5, callback2, callback3, arg6, arg7, arg8, arg9, callback4, arg10)
        local createSection6, tab2, createToggle9, tab3, tbl, tbl2, tab4, callback5, tab5, tbl4, tbl5, tab6, callback6, tab7, callback7, tab8, tbl8, tbl9, flag, createToggle, tab9, tbl11, createDropdown, tab10, tbl12, tbl13, createToggle10, tab11, callback8, tab12, callback9, tab13, callback10, tbl16, tab14, callback11, tbl18, list, callback12, tbl20, tbl21, tab15, tbl22, createToggle2, tab16, callback13, tab17, callback14, tbl25, tbl26, createToggle3, tab18, tbl27, str9, v33, v34, createSection, tab19, callback15, tbl28, instance4, tbl29, str11, str12, tbl30, ipairs3, str14, str15, createSection2, tab20, callback16, v38
        local tab = window:CreateTab("Event")
        createSection6 = tab.CreateSection
        local function fn(name)
            local v, v2, v39 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
            for _, tool in v, v2, v39 do
                if tool:IsA("Tool") then
                    if tool.Name == name then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                        return true
                    end
                end
            end
            return false
        end
        local function fn2()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data and data.SpecialCurrency or false
        end
        local instance3 = callback2()
        local function fn3(instance, arg11, arg12, arg13)
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            if not character then
                character = localPlayer.CharacterAdded:Wait()
            end
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
            if not instance then
                return
            end
            local pivot
            if instance:IsA("Model") then
                pivot = instance:GetPivot()
            elseif instance:IsA("BasePart") then
                pivot = instance.CFrame
            else
                return
            end
            local cframe = CFrame.new(pivot.Position + pivot.LookVector * 6 + Vector3.new(arg11, arg12, arg13)) * pivot.Rotation
            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
            humanoidRootPart.CFrame = cframe
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
            return humanoidRootPart
        end
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            return module:GetData()
        end
        local function fn5()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            if not character then
                character = localPlayer.CharacterAdded:Wait()
            end
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
            local num = 0
            local v, v2, v39 = ipairs(workspace:GetDescendants())
            for _, instance in v, v2, v39 do
                local instance9 = instance
                if instance.IsA(instance9, "ProximityPrompt") then
                    if instance.Enabled then
                        local parent = instance.Parent
                        local cframe = parent or instance9
                        if parent then
                            local v41 = parent:IsA("BasePart")
                            cframe = parent or v41
                            if not cframe or not parent then
                                cframe = parent:FindFirstChildWhichIsA("BasePart", true)
                                if not cframe then
                                    cframe = instance:FindFirstAncestorWhichIsA("BasePart")
                                end
                            end
                        end
                        if cframe then
                            if (humanoidRootPart.Position - cframe.Position).Magnitude <= 10 then
                                num = num + 1
                                if 0 < instance.HoldDuration then
                                    local v41 = pcall(function()
                                        instance:InputHoldBegin()
                                        task.wait(instance.HoldDuration)
                                        instance:InputHoldEnd()
                                    end)
                                elseif typeof(fireproximityprompt) == "function" then
                                    pcall(function()
                                        fireproximityprompt(instance)
                                    end)
                                end
                            end
                        end
                    end
                end
            end
            return num
        end
        local function fn6(arg11, name)
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            if not character then
                character = localPlayer.CharacterAdded:Wait()
            end
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
            local num = 0
            local v, v2, v39 = ipairs(workspace:GetDescendants())
            for _, instance in v, v2, v39 do
                local instance10 = instance
                local v40 = instance.IsA(instance10, "ProximityPrompt")
                if v40 then
                    if instance.Enabled then
                        local parent = instance.Parent
                        local cframe = parent or instance10
                        if parent then
                            local v64 = parent:IsA("BasePart")
                            cframe = parent or v64
                            if not cframe or not parent then
                                cframe = parent:FindFirstChildWhichIsA("BasePart", true)
                                if not cframe then
                                    cframe = instance:FindFirstAncestorWhichIsA("BasePart")
                                end
                            end
                        end
                        if cframe then
                            if cframe:FindFirstAncestor(name) or cframe.Name == name or parent.Name == name then
                                if arg11 >= (humanoidRootPart.Position - cframe.Position).Magnitude then
                                    num = num + 1
                                    if 0 < instance.HoldDuration then
                                        pcall(function()
                                            instance:InputHoldBegin()
                                            task.wait(instance.HoldDuration)
                                            instance:InputHoldEnd()
                                        end)
                                    elseif typeof(fireproximityprompt) == "function" then
                                        pcall(function()
                                            fireproximityprompt(instance)
                                        end)
                                    end
                                    task.wait(0.3)
                                end
                            end
                        end
                    end
                end
            end
            return num
        end
        local Players = game:GetService("Players")
        tab2 = tab
        
        createSection6(tab, "Christmas Seed Shop")

        local christmasAutoBuyEnabled = false
        local christmasTask = nil
        local selectedChristmasSeeds = {}
        local jingleBellAutoBuyEnabled = false
        local jingleBellTask = nil
        local selectedJingleBellItems = {}

        local function getEventShopStock()
            local success, data = pcall(function()
                return require(game:GetService("ReplicatedStorage").Modules.DataService):GetData()
            end)
            if not success or type(data) ~= "table" then
                return nil
            end
            return data.EventShopStock
        end

        local buyChristmasStock

        local function getChristmasSeedOptions()
            return {
                "Festive Festive Carrot",
                "Festive Santa's Boot",
                "Festive Merry Mistletoe",
                "Festive Pinepuff",
                "Festive Peppermint Stick",
                "Festive Jinglepine",
                "Festive Frostspice",
                "Festive Nutcracker Grove",
                "Festive North Star",
            }
        end

        local christmasSeedDropdown = tab:CreateDropdown({
            Name = "Select Christmas Seeds to Buy",
            Options = getChristmasSeedOptions(),
            CurrentOption = {},
            MultipleOptions = true,
            Flag = "selectedChristmasSeeds",
            Callback = function(options)
                table.clear(selectedChristmasSeeds)
                for _, itemName in ipairs(options) do
                    selectedChristmasSeeds[itemName] = true
                end
            end,
        })

        tab:CreateToggle({
            Name = "Auto Buy Christmas Seed Shop",
            CurrentValue = false,
            Flag = "autoBuyChristmasSeedShop",
            Callback = function(value)
                christmasAutoBuyEnabled = value
                if christmasAutoBuyEnabled then
                    if christmasTask then
                        return
                    end
                    christmasTask = task.spawn(function()
                        while christmasAutoBuyEnabled do
                            local success, result = pcall(function()
                                buyChristmasStock("seed", selectedChristmasSeeds)
                            end)
                            if not success then
                                warn("Auto Buy Christmas Seed Shop error:", result)
                            end
                            task.wait(2)
                        end
                        christmasTask = nil
                    end)
                else
                    christmasAutoBuyEnabled = false
                end
            end,
        })

        createSection6(tab, "Jingle Bell Shop")


        tab:CreateDropdown({
            Name = "Select Jingle Bells Items to Buy",
            Options = {
                "Christmas Firework",
                "Festive Wrapped Seed Pack",
                "Ornament Sprinkler",
                "Wrapped Crate",
                "Merry Lamp",
                "Glacier Egg",
                "Bunch of Gifts",
                "Wreath Walkway",
                "Christmas Sprinkler",
                "Snow Leopard",
            },
            CurrentOption = {},
            MultipleOptions = true,
            Flag = "selectedJingleBellItems",
            Callback = function(options)
                table.clear(selectedJingleBellItems)
                for _, itemName in ipairs(options) do
                    selectedJingleBellItems[itemName] = true
                end
            end,
        })

        buyChristmasStock = function(matchKind, selectedItems)
            local eventShopStock = getEventShopStock()
            if type(eventShopStock) ~= "table" then
                return
            end

            local matchedShops = {}
            local otherShops = {}
            for shopName, shopData in pairs(eventShopStock) do
                local lowerShopName = string.lower(tostring(shopName))
                local matches = false

                if matchKind == "seed" then
                    matches = (lowerShopName:find("christmas", 1, true) ~= nil
                        or lowerShopName:find("winter", 1, true) ~= nil)
                        and (lowerShopName:find("seed", 1, true) ~= nil
                        or lowerShopName:find("christmas", 1, true) ~= nil)
                elseif matchKind == "jingle" then
                    matches = lowerShopName:find("jingle", 1, true) ~= nil
                        or lowerShopName:find("bell", 1, true) ~= nil
                end

                local shop = {Name = shopName, Data = shopData}
                table.insert(matches and matchedShops or otherShops, shop)
            end

            local purchasedItems = {}
            local function buySelectedStock(shops)
                for _, shop in ipairs(shops) do
                    local shopName = shop.Name
                    local shopData = shop.Data
                    if type(shopData) == "table" and type(shopData.Stocks) == "table" then
                        for itemName, itemData in pairs(shopData.Stocks) do
                            local itemKey = tostring(itemName)
                            if type(itemData) == "table"
                                and (not selectedItems or selectedItems[itemKey])
                                and not purchasedItems[itemKey] then
                                local stock = tonumber(itemData.Stock) or 0
                                if stock > 0 then
                                    purchasedItems[itemKey] = true
                                    for count = 1, stock do
                                        game:GetService("ReplicatedStorage").GameEvents.BuyEventShopStock:FireServer(itemName, shopName)
                                        task.wait(0.15)
                                    end
                                end
                            end
                        end
                    end
                end
            end

            buySelectedStock(matchedShops)
            buySelectedStock(otherShops)
        end

        tab:CreateToggle({
            Name = "Auto Buy Jingle Bells Shop",
            CurrentValue = false,
            Flag = "autoBuyJingleBellsShop",
            Callback = function(value)
                jingleBellAutoBuyEnabled = value
                if jingleBellAutoBuyEnabled then
                    if jingleBellTask then
                        return
                    end
                    jingleBellTask = task.spawn(function()
                        while jingleBellAutoBuyEnabled do
                            local success, result = pcall(function()
                                buyChristmasStock("jingle", selectedJingleBellItems)
                            end)
                            if not success then
                                warn("Auto Buy Jingle Bells Shop error:", result)
                            end
                            task.wait(2)
                        end
                        jingleBellTask = nil
                    end)
                else
                    jingleBellAutoBuyEnabled = false
                end
            end,
        })
    
    createSection6(tab, "Sell Christmas")

        local autoSellChristmasPlantsEnabled = false
        local autoSellChristmasPlantsTask = nil
        local christmasSellRemote = game:GetService("ReplicatedStorage")
            :WaitForChild("GameEvents")
            :WaitForChild("Events")
            :WaitForChild("Christmas2026Event")
            :WaitForChild("ChristmasSellInventoryRE")

        local function containsFestiveFruitText(value)
            if type(value) == "string" then
                local lowerValue = string.lower(value)
                return lowerValue:find("festive", 1, true) ~= nil
                    or lowerValue:find("christmas", 1, true) ~= nil
            end

            if type(value) == "table" then
                for key, child in pairs(value) do
                    if containsFestiveFruitText(key) or containsFestiveFruitText(child) then
                        return true
                    end
                end
            end

            return false
        end

        local function hasFestiveFruitInInventory()
            local player = game:GetService("Players").LocalPlayer

            local backpack = player:FindFirstChild("Backpack")
            if backpack then
                for _, tool in ipairs(backpack:GetChildren()) do
                    if tool:IsA("Tool") and containsFestiveFruitText(tool.Name) then
                        return true
                    end
                end
            end

            local character = player.Character
            if character then
                for _, tool in ipairs(character:GetChildren()) do
                    if tool:IsA("Tool") and containsFestiveFruitText(tool.Name) then
                        return true
                    end
                end
            end

            local success, playerData = pcall(fn4)
            if success and type(playerData) == "table" and type(playerData.InventoryData) == "table" then
                for _, inventoryEntry in pairs(playerData.InventoryData) do
                    if type(inventoryEntry) == "table" then
                        local itemData = inventoryEntry.ItemData
                        local itemType = tostring(inventoryEntry.ItemType or "")
                        local lowerItemType = string.lower(itemType)

                        if containsFestiveFruitText(itemData)
                            or containsFestiveFruitText(inventoryEntry.ItemName)
                            or ((lowerItemType:find("fruit", 1, true)
                                or lowerItemType:find("holdable", 1, true)
                                or lowerItemType:find("plant", 1, true)
                                or lowerItemType:find("crop", 1, true))
                                and containsFestiveFruitText(inventoryEntry)) then
                            return true
                        end
                    end
                end
            end

            return false
        end

        tab:CreateToggle({
            Name = "Auto Sell All Christmas Plants",
            CurrentValue = false,
            Flag = "autoSellAllChristmasPlants",
            Callback = function(value)
                autoSellChristmasPlantsEnabled = value

                if autoSellChristmasPlantsEnabled then
                    if autoSellChristmasPlantsTask then
                        return
                    end

                    autoSellChristmasPlantsTask = task.spawn(function()
                        while autoSellChristmasPlantsEnabled do
                            if hasFestiveFruitInInventory() then
                                local success, result = pcall(function()
                                    christmasSellRemote:FireServer()
                                end)
                                if not success then
                                    warn("Auto Sell All Christmas Plants error:", result)
                                end
                            end
                            task.wait(5)
                        end
                        autoSellChristmasPlantsTask = nil
                    end)
                else
                    autoSellChristmasPlantsEnabled = false
                end
            end,
        })

        createSection6(tab, "Tinsel the Elf")

        local autoSubmitChristmasPlantsEnabled = false
        local autoSubmitChristmasPlantsTask = nil
        local christmasGiftSubmitRemote = game:GetService("ReplicatedStorage")
            :WaitForChild("GameEvents")
            :WaitForChild("Events")
            :WaitForChild("Christmas2026Event")
            :WaitForChild("ChristmasGiftV2_SubmitAll")

        tab:CreateToggle({
            Name = "Auto Submit All Christmas Plants",
            CurrentValue = false,
            Flag = "autoSubmitAllChristmasPlants",
            Callback = function(value)
                autoSubmitChristmasPlantsEnabled = value

                if autoSubmitChristmasPlantsEnabled then
                    if autoSubmitChristmasPlantsTask then
                        return
                    end

                    autoSubmitChristmasPlantsTask = task.spawn(function()
                        while autoSubmitChristmasPlantsEnabled do
                            if hasFestiveFruitInInventory() then
                                local success, result = pcall(function()
                                    christmasGiftSubmitRemote:FireServer()
                                end)
                                if not success then
                                    warn("Auto Submit All Christmas Plants error:", result)
                                end
                            end
                            task.wait(5)
                        end
                        autoSubmitChristmasPlantsTask = nil
                    end)
                else
                    autoSubmitChristmasPlantsEnabled = false
                end
            end,
        })
        
        local createSection5 = tab.CreateSection
        createSection5(tab, "Event Shop")
        local createParagraph3 = tab.CreateParagraph
        local v3 = createParagraph3(tab, {Title = "Special Currencies:", Content = "Loading..."})
        local function fn8()
            local v2 = fn2()
            if not v2 then
                v3:Set({
                    Title = "Special Currencies:",
                    Content = "Unable to retrieve currency data",
                })
                return
            end
            local str16 = ""
            local v39, v40, v41 = pairs(v2)
            for k, v in v39, v40, v41 do
                str16 = str16 .. k .. ": " .. tostring(v) .. "\n"
            end
            v3:Set({Title = "Special Currencies:", Content = str16})
        end
        task.spawn(function()
            while true do
                fn8()
                task.wait(60)
            end
        end)
        local fn9 = function()
            local module = require(game:GetService("ReplicatedStorage").Data.EventShopData)
            local list2 = {}
            local v39, v40, v41 = pairs(module)
            for k, v in v39, v40, v41 do
                local v64, v65, v66 = pairs(v)
                for k2, v2 in v64, v65, v66 do
                    local itemType = v2.ItemType
                    if not itemType then
                        itemType = ""
                    end
                    table.insert(list2, k .. " | " .. k2 .. " | " .. tostring(itemType))
                end
            end
            return list2
        end
        local v4 = fn9()
        callback9 = task
        callback9 = callback9.wait
        callback9()
        callback9 = #v4
        if 0 < callback9 then
        end
        callback9 = {}
        tab13 = tab
        local createDropdown2 = tab.CreateDropdown
        callback10 = {}
        callback10.Name = "Select Items"
        callback10.Options = v4
        tbl16 = {}
        callback10.CurrentOption = tbl16
        callback10.MultipleOptions = true
        callback10.Flag = "autoBuyEventShopItems"
        function tbl16(arg11)
            callback9 = {}
            local v2, v39, v40 = ipairs(arg11)
            for _, v in v2, v39, v40 do
                local v41 = string.split(v, " | ")
                local v64 = v41[1]
                local v65 = v41[2]
                if v64 and v65 then
                    local v66 = callback9
                    local v67 = callback9[v64]
                    if not v67 then
                        v67 = {}
                    end
                    v66[v64] = v67
                    callback9[v64][v65] = true
                end
            end
        end
        callback10.Callback = tbl16
        local v5 = createDropdown2(tab13, callback10)
        tab13 = nil
        tbl16 = tab
        callback10 = tab.CreateInput
        local tbl32 = {
            Name = "Search",
            PlaceholderText = "Search Item...",
            RemoveTextAfterFocusLost = false,
        }
        function tab14(arg11)
            if tab13 then
                task.cancel(tab13)
            end
            local v39 = task.delay(0.5, function()
                local list2 = {}
                local text2 = string.lower(arg11)
                if text2 == "" then
                    list2 = v4
                else
                    local v2, v40, v64 = ipairs(v4)
                    for _, v in v2, v40, v64 do
                        if string.find(string.lower(v), text2, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v5:Refresh(list2)
                local list4 = {}
                local v41, v65, v66 = pairs(callback9)
                for k, v in v41, v65, v66 do
                    local v40, v64, v67 = pairs(v)
                    for k2 in v40, v64, v67 do
                        local v68, v69, v70 = ipairs(v4)
                        for _, v2 in v68, v69, v70 do
                            local v71 = string.split(v2, " | ")
                            if v71[1] == k then
                                if v71[2] == k2 then
                                    table.insert(list4, v2)
                                    break
                                end
                            end
                        end
                    end
                end
                v5:Set(list4)
            end)
            tab13 = v39
        end
        tbl32.Callback = tab14
        callback10(tbl16, tbl32)
        tbl16 = tab
        callback10 = tab.CreateButton
        local tbl33 = {Name = "Clear"}
        function tab14()
            v5:Set({})
        end
        tbl33.Callback = tab14
        callback10(tbl16, tbl33)
        callback10 = false
        tbl16 = nil
        tab14 = tab
        local createToggle4 = tab.CreateToggle
        callback11 = {}
        callback11.Name = "Auto Buy Event Shop"
        callback11.CurrentValue = false
        callback11.Flag = "autoBuyEventShopNew"
        function tbl18(arg11)
            callback10 = arg11
            if callback10 then
                if tbl16 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback("Auto buy event shop failed, please rejoin", "", 5)
                        break
                    end
                    task.wait(0.5)
                end
                task.wait(1)
                local v41 = task.spawn(function()
                    local function fn10()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        return module:GetData()
                    end
                    while true do
                        if not callback10 then
                            break
                        end
                        local success, result = pcall(function()
                            local v64 = v5
                            do
                                local skipped = false
                                if v64 then
                                    v64 = v5.CurrentOption
                                    if v64 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    v64 = {}
                                end
                            end
                            local flag2 = true
                            local v40
                            if #v64 == 0 then
                                local num2 = 0
                                while num2 < 10 do
                                    task.wait(0.5)
                                    num2 = num2 + 0.5
                                    do
                                        local skipped = false
                                        if v5 then
                                            local currentOption = v5.CurrentOption
                                            if currentOption then
                                                skipped = true
                                                if not skipped then
                                                    v64 = currentOption or v64
                                                end
                                            end
                                        end
                                        if not skipped then
                                            v64 = {}
                                        end
                                    end
                                    if 0 < #v64 then
                                        break
                                    end
                                end
                                v40 = #v64
                                if v40 == 0 then
                                    flag2 = false
                                end
                            end
                            if flag2 then
                                local v65 = fn10()
                                local v66 = v65 or v40
                                if v65 then
                                    v66 = v65.EventShopStock
                                end
                                if v66 then
                                    local v67, v68, v69 = pairs(v66)
                                    for k, v in v67, v68, v69 do
                                        if callback9[k] then
                                            local stocks = v.Stocks
                                            if stocks then
                                                local v70, v71, v72 = pairs(stocks)
                                                for k2, v2 in v70, v71, v72 do
                                                    local stock = v2.Stock
                                                    if stock and 0 < stock then
                                                        if callback9[k][k2] == true then
                                                            for i = 1, stock do
                                                                game:GetService("ReplicatedStorage").GameEvents.BuyEventShopStock:FireServer(k2, k)
                                                                task.wait(0.15)
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                        if not success then
                            warn("autoBuyEventShop error:", result)
                        end
                        task.wait(2)
                    end
                    tbl16 = nil
                end)
                tbl16 = v41
            else
                callback10 = false
                tbl16 = nil
            end
        end
        callback11.Callback = tbl18
        local v42 = createToggle4(tab14, callback11)

        local createDivider3 = tab.CreateDivider
        createDivider3(tab)

        local function fn11()
            local seasonPass = fn4().SeasonPass
            local num = 0
            local k3 = nil
            local v39, v40, v41 = pairs(seasonPass)
            for k, v in v39, v40, v41 do
                local v64 = k:match("(%d)$")
                local num2 = tonumber(v64)
                if num2 and num < num2 then
                    num = num2
                    k3 = k
                end
            end
            return k3
        end
        local fn22 = function(arg11)
            local v = arg11:gsub("%s+", "")
            return v
        end
        local v44, v45, v47, v48, v51, v53, v55, v56, v57, v58, v59, v60, v61, v62, v63
        v44, v45, v47, v48, list, callback12, tbl20, tbl21, v51, tab15, tbl22, createToggle2, tab16, callback13, tab17, callback14, v53, tbl25, tbl26, createToggle3, tab18, tbl27, str9, v33, v34, createSection, tab19, callback15, tbl28, instance4, tbl29, str11, str12, tbl30, ipairs3, str14, str15, createSection2, tab20, callback16, v38, v55, v56, v57, v58, v59, v60, v61, v62, v63 = fn11()
        local v43 = fn22(v44, v45, v47, v48, list, callback12, tbl20, tbl21, v51, tab15, tbl22, createToggle2, tab16, callback13, tab17, callback14, v53, tbl25, tbl26, createToggle3, tab18, tbl27, str9, v33, v34, createSection, tab19, callback15, tbl28, instance4, tbl29, str11, str12, tbl30, ipairs3, str14, str15, createSection2, tab20, callback16, v38, v55, v56, v57, v58, v59, v60, v61, v62, v63)
        task.wait()
        local fn23 = function(arg11)
            local module = require(game:GetService("ReplicatedStorage").Data.SeasonPass.SeasonPassData[arg11])
            local list2 = {}
            local shopItems = module.ShopItems
            if not shopItems then
                shopItems = {}
            end
            local v2, v39, v40 = pairs(shopItems)
            for k, v in v2, v39, v40 do
                local type2 = v.Type
                if not type2 then
                    type2 = ""
                end
                table.insert(list2, arg11 .. " | " .. k .. " | " .. tostring(type2))
            end
            return list2
        end
        local list3 = fn23(v43 .. "Data")
        local str21 = "\n"
        local v46 = table.concat(list3, str21)
        local v49 = v46 or str21
        if v46 == "" or not v46 then
            v49 = "No items found"
        end
        local text = "Possible Stocks:\n" .. v49
        list = tab
        local createSection3 = tab.CreateSection
        createSection3(list, "Season Pass")
        list = tab
        local createParagraph = tab.CreateParagraph
        callback12 = {}
        callback12.Title = "Current Season: "
        callback12.Content = "Loading.."
        local v50 = createParagraph(list, callback12)
        callback12 = v50
        list = v50.Set
        tbl20 = {}
        tbl20.Title = "Current Season:"
        tbl20.Content = v43
        list(callback12, tbl20)
        list = {}
        tbl20 = tab
        callback12 = tab.CreateDropdown
        tbl21 = {}
        tbl21.Name = "Select Items"
        tbl21.Options = list3
        tbl21.CurrentOption = {}
        tbl21.MultipleOptions = true
        tbl21.Flag = "autoBuyPassShopItems"
        tbl21.Callback = function(arg11)
            table.clear(list)
            local v2, v39, v41 = ipairs(arg11)
            for _, v in v2, v39, v41 do
                local v66 = string.split(v, " | ")
                local v67 = v66[2]
                if not v67 then
                    v67 = v66[1]
                end
                if v67 then
                    list[v67] = true
                end
            end
            local num = 0
            local v40, v64, v65 = pairs(list)
            for _, v in v40, v64, v65 do
                num = num + 1
            end
            if num ~= 0 then
            end
        end
        callback12 = callback12(tbl20, tbl21)
        tbl20 = false
        tbl21 = nil
        tab15 = tab
        local createToggle5 = tab.CreateToggle
        tbl22 = {}
        tbl22.Name = "Auto Buy Season Pass Shop"
        tbl22.CurrentValue = false
        tbl22.Flag = "autoBuySeasonPassToggle"
        function createToggle2(arg11)
            tbl20 = arg11
            if tbl20 then
                if tbl21 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback("Auto buy season pass failed, please rejoin", "", 5)
                        break
                    end
                    task.wait(0.5)
                end
                task.wait(1)
                local v41 = task.spawn(function()
                    local ReplicatedStorage = game:GetService("ReplicatedStorage")
                    local gameEvents = ReplicatedStorage.GameEvents
                    local seasonPass = gameEvents.SeasonPass
                    local buySeasonPassStock = seasonPass.BuySeasonPassStock
                    local function fn10()
                        local module = require(ReplicatedStorage.Modules.DataService)
                        return module:GetData()
                    end
                    while true do
                        if not tbl20 then
                            break
                        end
                        local success, result = pcall(function()
                            local v64 = callback12
                            do
                                local skipped = false
                                if v64 then
                                    v64 = callback12.CurrentOption
                                    if v64 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    v64 = {}
                                end
                            end
                            local flag2 = true
                            local v39
                            if #v64 == 0 then
                                local num2 = 0
                                while num2 < 10 do
                                    task.wait(0.5)
                                    num2 = num2 + 0.5
                                    local v = callback12
                                    do
                                        local skipped = false
                                        if v then
                                            local currentOption = callback12.CurrentOption
                                            if currentOption then
                                                skipped = true
                                                if not skipped then
                                                    v64 = currentOption or v64
                                                end
                                            end
                                        end
                                        if not skipped then
                                            v64 = {}
                                        end
                                    end
                                    if 0 < #v64 then
                                        break
                                    end
                                end
                                v39 = #v64
                                if v39 == 0 then
                                    flag2 = false
                                end
                            end
                            if flag2 then
                                local v65 = fn10()
                                local v66 = v65 or v39
                                if v65 then
                                    v66 = v65.SeasonPass
                                end
                                local v67 = fn11()
                                local v40
                                local v68 = v67 or (v66 or v40)
                                if v66 and v67 then
                                    v68 = v66[v67]
                                end
                                if v68 then
                                    if v68.Stocks then
                                        local v69, v70, v71 = pairs(v68.Stocks)
                                        for k, v in v69, v70, v71 do
                                            local stock = v.Stock
                                            if stock and 0 < stock then
                                                if list then
                                                    if list[k] == true then
                                                        for i = 1, stock do
                                                            if not tbl20 then
                                                                break
                                                            end
                                                            buySeasonPassStock:FireServer(k)
                                                            task.wait(0.15)
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                        if not success then
                            warn("autoBuySeasonPass error:", result)
                        end
                        task.wait(2)
                    end
                    tbl21 = nil
                end)
                tbl21 = v41
            else
                tbl20 = false
                tbl21 = nil
            end
        end
        tbl22.Callback = createToggle2
        local v52 = createToggle5(tab15, tbl22)
        tab15 = false
        tbl22 = nil
        tab16 = tab
        createToggle2 = tab.CreateToggle
        callback13 = {}
        callback13.Name = "Auto Claim Extra Points"
        callback13.CurrentValue = false
        callback13.Flag = "autoClaimPoints"
        function tab17(arg11)
            tab15 = arg11
            if tab15 then
                if tbl22 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback("UI failed to load, please rejoin", "", 5)
                        return
                    end
                    task.wait(0.5)
                end
                task.wait(1)
                callback("Auto Claim Points running", "", 3)
                local v = task.spawn(function()
                    while true do
                        if not tab15 then
                            break
                        end
                        for i = 1, 5 do
                            if not tab15 then
                                break
                            end
                            local tbl35 = {51, false}
                            local claimSeasonPassInfReward = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("SeasonPass", 9000000000):WaitForChild("ClaimSeasonPassInfReward", 9000000000)
                            claimSeasonPassInfReward:FireServer(unpack(tbl35))
                            task.wait(math.random(2, 10) / 10)
                        end
                        task.wait(4)
                    end
                    tbl22 = nil
                end)
                tbl22 = v
            else
                tab15 = false
                if tbl22 then
                    tbl22 = nil
                end
            end
        end
        callback13.Callback = tab17
        createToggle2(tab16, callback13)
        tab16 = tab
        createToggle2 = tab.CreateDivider
        createToggle2(tab16)
        tab16 = tab
        createToggle2 = tab.CreateSection
        createToggle2(tab16, "Troll")
        tab16 = tab
        createToggle2 = tab.CreateParagraph
        callback13 = {}
        callback13.Title = "Auto attack"
        callback13.Content = "Only activates during Hill event or anytime if you have Rainbow Shovel"
        createToggle2(tab16, callback13)
        createToggle2 = false
        tab16 = nil
        tab17 = tab
        callback13 = tab.CreateToggle
        callback14 = {}
        callback14.Name = "Auto Attack Nearby (any player)"
        callback14.CurrentValue = false
        callback14.Flag = "autoAttackNearby"
        callback14.Callback = function(arg11)
            createToggle2 = arg11
            if createToggle2 then
                if tab16 then
                    return
                end
                local v = task.spawn(function()
                    local localPlayer = game:GetService("Players").LocalPlayer
                    while true do
                        if not createToggle2 then
                            break
                        end
                        local character = localPlayer.Character
                        if character then
                            if character:FindFirstChild("HumanoidRootPart") then
                                local humanoidRootPart = character.HumanoidRootPart
                                local instance = nil
                                local huge = math.huge
                                local v2, v39, v40 = ipairs(game:GetService("Players"):GetPlayers())
                                for _, player in v2, v39, v40 do
                                    if player ~= localPlayer then
                                        if player.Character then
                                            if player.Character:FindFirstChild("HumanoidRootPart") then
                                                local humanoidRootPart2 = player.Character.HumanoidRootPart
                                                local distance = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
                                                if huge > distance then
                                                    huge = distance
                                                    instance = humanoidRootPart2
                                                end
                                            end
                                        end
                                    end
                                end
                                if instance and huge <= 8 then
                                    fn("Shovel [Destroy Plants]")
                                    task.wait()
                                    local activation = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("InputGateway"):WaitForChild("Activation")
                                    local remoteEvent = workspace:WaitForChild(localPlayer.Name):WaitForChild("Shovel [Destroy Plants]"):WaitForChild("RemoteEvent")
                                    local cframe = workspace.CurrentCamera.CFrame
                                    local character2 = game:GetService("Players").LocalPlayer.Character
                                    if character2 then
                                        local tool = character2:FindFirstChildOfClass("Tool")
                                        if tool then
                                            tool:Activate()
                                            local parent = instance.Parent
                                            if parent then
                                                parent = game:GetService("Players"):FindFirstChild(instance.Parent.Name)
                                            end
                                            local tbl35 = {parent}
                                            if tbl35[1] then
                                                remoteEvent:FireServer(unpack(tbl35))
                                            end
                                        end
                                    end
                                    task.wait(0.1)
                                end
                            end
                        end
                        task.wait(0.1)
                    end
                    tab16 = nil
                end)
                tab16 = v
            else
                createToggle2 = false
                if tab16 then
                    tab16 = nil
                end
            end
        end
        callback13(tab17, callback14)
        callback13 = {}
        callback14 = tab
        tab17 = tab.CreateDropdown
        local tbl34 = {Name = "Target Player/s (for teleport)"}
        tbl25 = {}
        tbl34.Options = tbl25
        tbl25 = {}
        tbl34.CurrentOption = tbl25
        tbl34.MultipleOptions = true
        tbl34.Flag = "dropdownTargetTeleports"
        function tbl25(arg11)
            callback13 = {}
            local v2, v39, v40 = ipairs(arg11)
            for _, v in v2, v39, v40 do
                callback13[v] = true
            end
        end
        tbl34.Callback = tbl25
        tab17 = tab17(callback14, tbl34)
        callback14 = tab.CreateButton
        tbl25 = {}
        tbl25.Name = "Refresh player list"
        function tbl26()
            local list2 = {}
            local v, v2, v39 = ipairs(Players:GetPlayers())
            for _, instance in v, v2, v39 do
                if instance ~= Players.LocalPlayer then
                    table.insert(list2, instance.Name)
                end
            end
            tab17:Refresh(list2)
            tab17:Set({})
        end
        tbl25.Callback = tbl26
        callback14(tab, tbl25)
        callback14 = 2
        tbl25 = tab
        local createInput = tab.CreateInput
        tbl26 = {}
        tbl26.Name = "Teleport Delay"
        tbl26.CurrentValue = ""
        tbl26.PlaceholderText = "Default 2"
        tbl26.RemoveTextAfterFocusLost = false
        tbl26.Flag = "autoTpToPlayersDelay"
        function createToggle3(arg11)
            local num = tonumber(arg11)
            if num and 0 < num then
                callback14 = num
            else
                callback14 = 2
            end
        end
        tbl26.Callback = createToggle3
        local v54 = createInput(tbl25, tbl26)
        tbl25 = false
        tbl26 = nil
        tab18 = tab
        createToggle3 = tab.CreateToggle
        tbl27 = {}
        tbl27.Name = "Auto TP Players"
        tbl27.CurrentValue = false
        tbl27.Flag = "autoTPPlayers"
        function str9(arg11)
            tbl25 = arg11
            if tbl25 then
                if tbl26 then
                    return
                end
                local v = task.spawn(function()
                    local localPlayer = Players.LocalPlayer
                    while true do
                        if not tbl25 then
                            break
                        end
                        local character = localPlayer.Character
                        if character then
                            if character:FindFirstChild("HumanoidRootPart") then
                                local humanoidRootPart = character.HumanoidRootPart
                                local v2, v39, v40 = ipairs(Players:GetPlayers())
                                for _, player in v2, v39, v40 do
                                    if not tbl25 then
                                        break
                                    end
                                    if callback13[player.Name] and player ~= localPlayer then
                                        if player.Character then
                                            if player.Character:FindFirstChild("HumanoidRootPart") then
                                                local humanoidRootPart2 = player.Character.HumanoidRootPart
                                                local offset = humanoidRootPart.Position - humanoidRootPart2.Position
                                                if offset.Magnitude == 0 then
                                                    offset = Vector3.new(0, 0, 1)
                                                end
                                                local pos = offset.Unit * 3
                                                local v41 = humanoidRootPart2.Position + Vector3.new(0, 50, 0)
                                                local vector3 = Vector3.new(0, -200, 0)
                                                local v64 = RaycastParams.new()
                                                v64.FilterDescendantsInstances = {character, player.Character}
                                                v64.FilterType = Enum.RaycastFilterType.Blacklist
                                                local raycastResult = workspace:Raycast(v41, vector3, v64)
                                                local v66
                                                if raycastResult then
                                                    v66 = raycastResult.Position.Y + 3
                                                else
                                                    v66 = humanoidRootPart2.Position.Y
                                                end
                                                humanoidRootPart.CFrame = CFrame.new(Vector3.new(humanoidRootPart2.Position.X + pos.X, v66, humanoidRootPart2.Position.Z + pos.Z), humanoidRootPart2.Position)
                                                task.wait(callback14)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(0.1)
                    end
                    tbl26 = nil
                end)
                tbl26 = v
            else
                tbl25 = false
                if tbl26 then
                    tbl26 = nil
                end
            end
        end
        tbl27.Callback = str9
        createToggle3(tab18, tbl27)
        tab18 = tab
        createToggle3 = tab.CreateDivider
        createToggle3(tab18)
        createToggle3 = game
        tab18 = createToggle3
        createToggle3 = createToggle3.GetService
        createToggle3 = createToggle3(tab18, "ReplicatedStorage")
        tab18 = game
        tbl27 = tab18
        tab18 = tab18.GetService
        tab18 = tab18(tbl27, "MarketplaceService")
        tbl27 = {}
        str9 = {}
        function v33(arg11)
            if tbl27[arg11] then
                return tbl27[arg11]
            end
            local str16 = "N/A"
            local success, result = pcall(function()
                return tab18:GetProductInfo(arg11, Enum.InfoType.Product)
            end)
            if success and result then
                if result.PriceInRobux then
                    str16 = result.PriceInRobux
                end
            end
            tbl27[arg11] = str16
            task.wait(0.05)
            return str16
        end
        function v34()
            local tostring2
            local list2 = {}
            local num = 0
            local num2 = 0
            local num4 = 0
            callback("Starting full marketplace scan...", "", 2)
            local module = require(createToggle3.Data.ExoticPackData)
            local v39, v41, v66 = pairs(module)
            for _, v in v39, v41, v66 do
                if typeof(v) == "table" then
                    if typeof(v.Products) == "table" then
                        local v74, v77, v81 = pairs(v.Products)
                        for _, v2 in v74, v77, v81 do
                            num = num + 1
                        end
                    end
                end
            end
            callback("Batch 1 items: " .. num, "", 2)
            local v40, v64, v67 = pairs(module)
            for k, v in v40, v64, v67 do
                if typeof(v) == "table" then
                    if typeof(v.Products) == "table" then
                        local v74, v77, v81 = pairs(v.Products)
                        for k2, v2 in v74, v77, v81 do
                            local v87 = typeof(v2)
                            do
                                local skipped = false
                                if v87 == "number" then
                                    v87 = v33(v2)
                                    if v87 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    v87 = "N/A"
                                end
                            end
                            tostring2 = tostring
                            tostring2 = tostring2(k)
                            tostring2 = tostring2 .. " | QTY: " .. tostring(k2) .. " | Price: " .. tostring(v87) .. " | ID:" .. tostring(v2)
                            table.insert(list2, tostring2)
                            num4 = num4 + 1
                            if num4 % 5 == 0 then
                                tostring2 = num4
                                local text2 = "Batch 1: " .. tostring2 .. "/" .. num
                                tostring2 = ""
                                callback(text2, tostring2, 1)
                            end
                        end
                    end
                end
            end
            callback("Batch 1 done", "", 2)
            local module2 = require(createToggle3.Data.GiftData)
            local v65, v68, v70 = pairs(module2)
            for _, v in v65, v68, v70 do
                if typeof(v) == "table" then
                    num2 = num2 + 1
                end
            end
            callback("Batch 2 items: " .. num2, "", 2)
            local num5 = 0
            local v69, v71, v72 = pairs(module2)
            for k, v in v69, v71, v72 do
                if typeof(v) == "table" then
                    local normalId = v.NormalId
                    local v2 = typeof(normalId)
                    do
                        local skipped = false
                        if v2 == "number" then
                            v2 = v33(normalId)
                            if v2 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v2 = "N/A"
                        end
                    end
                    local str16 = tostring(k)
                    tostring2 = tostring
                    tostring2 = tostring2(v2)
                    table.insert(list2, str16 .. " | Price: " .. tostring2 .. " | ID:" .. tostring(normalId))
                    num5 = num5 + 1
                    if num5 % 5 == 0 then
                        tostring2 = num2
                        callback("Batch 2: " .. num5 .. "/" .. tostring2, "", 1)
                    end
                end
            end
            callback("Batch 2 done", "", 2)
            local packs = createToggle3:WaitForChild("Data"):WaitForChild("Packs")
            local list4 = {}
            local v75, v78, v82, v84, v86, v88, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109
            v75, v78, v82, v84, v86, v88, v90, v91, tostring2, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109 = packs:GetDescendants()
            local v73, v76, v79 = ipairs(v75, v78, v82, v84, v86, v88, v90, v91, tostring2, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109)
            for _, moduleScript in v73, v76, v79 do
                if moduleScript:IsA("ModuleScript") then
                    table.insert(list4, moduleScript)
                end
            end
            local num6 = 0
            local num7 = 0
            callback("Scanning Packs Modules: " .. #list4, "", 2)
            local v80, v83, v85 = ipairs(list4)
            for _, instance in v80, v83, v85 do
                tostring2 = instance
                local success, result = pcall(require, tostring2)
                if success then
                    tostring2 = type
                    tostring2 = tostring2(result)
                    if tostring2 == "table" then
                        tostring2 = result.ProductId
                        if typeof(tostring2) == "number" then
                            local v = v33(tostring2)
                            local name = instance.Name
                            local success2, result2 = pcall(function()
                                return tab18:GetProductInfo(tostring2, Enum.InfoType.Product)
                            end)
                            if success2 and result2 then
                                local name2 = result2.Name
                                name = name2 or name
                                if not name2 then
                                end
                            end
                            table.insert(list2, tostring(name) .. " | Price: " .. tostring(v) .. " | ID:" .. tostring(tostring2))
                            num7 = num7 + 1
                        else
                            warn("[PACK] Missing ProductId:", instance.Name)
                        end
                    end
                else
                    tostring2 = warn
                    tostring2("[PACK] Require failed:", instance:GetFullName())
                end
                num6 = num6 + 1
                tostring2 = num6 % 3
                if tostring2 == 0 then
                    tostring2 = callback
                    tostring2("Packs: " .. num6 .. "/" .. #list4 .. " | Valid: " .. num7, "", 1)
                end
            end
            callback("Packs done. Valid: " .. num7, "", 2)
            callback("TOTAL ITEMS: " .. #list2, "", 3)
            str9 = list2
            return list2
        end
        tab19 = tab
        createSection = tab.CreateSection
        createSection(tab19, "(Tokens - SOME ITEMS MAY NOT WORK. BUY AT YOUR OWN RISK)")
        tab19 = tab
        createSection = tab.CreateSection
        createSection(tab19, "Prompt Purchase v1 (better for premium eggs)")
        tab19 = tab
        createSection = tab.CreateDropdown
        callback15 = {}
        callback15.Name = "Select Item to buy"
        tbl28 = {}
        callback15.Options = tbl28
        tbl28 = {}
        callback15.CurrentOption = tbl28
        callback15.MultipleOptions = false
        callback15.Flag = "combinedPromptSelectedV1"
        function tbl28()
        end
        callback15.Callback = tbl28
        createSection = createSection(tab19, callback15)
        tab19 = nil
        tbl28 = tab
        callback15 = tab.CreateInput
        instance4 = {}
        instance4.Name = "Search Item"
        instance4.PlaceholderText = "Search Items..."
        instance4.RemoveTextAfterFocusLost = false
        function tbl29(arg11)
            if tab19 then
                task.cancel(tab19)
            end
            local v2 = task.delay(0.4, function()
                local v39 = arg11
                if not v39 then
                    v39 = ""
                end
                local text2 = string.lower(v39)
                local list2 = {}
                if text2 == "" then
                    list2 = str9
                else
                    local v40, v41, v64 = ipairs(str9)
                    for _, v in v40, v41, v64 do
                        if string.find(string.lower(v), text2, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                createSection:Refresh(list2)
            end)
            tab19 = v2
        end
        instance4.Callback = tbl29
        callback15(tbl28, instance4)
        callback15 = false
        instance4 = tab
        tbl28 = tab.CreateButton
        tbl29 = {}
        tbl29.Name = "Refresh Product List"
        function str11()
            if callback15 then
                callback("Already scanning...", "", 2)
                return
            end
            callback15 = true
            task.spawn(function()
                local success, result = pcall(function()
                    return v34()
                end)
                if success then
                    if type(result) == "table" then
                        str9 = result
                        createSection:Refresh(str9, true)
                        callback("Loaded " .. #str9 .. " items", "", 3)
                    end
                else
                    callback("Scan failed", "", 3)
                end
                callback15 = false
            end)
        end
        tbl29.Callback = str11
        tbl28(instance4, tbl29)
        instance4 = tab
        tbl28 = tab.CreateButton
        tbl29 = {}
        tbl29.Name = "Try Buy (DO NOT SPAM CLICK)"
        function str11()
            local callback23
            local v2 = createSection.CurrentOption[1]
            if not v2 then
                callback23 = callback
                callback23("Please select an item", "", 3)
                return
            end
            callback23 = tonumber
            callback23 = callback23(string.match(v2, "ID:%s*(%d+)"))
            if not callback23 then
                callback("Failed to parse ProductId", "", 3)
                return
            end
            callback("Purchasing: " .. callback23, "", 2)
            local success, result = pcall(function()
                local tradeTokens = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("TradeEvents", 9000000000):WaitForChild("TradeTokens", 9000000000)
                tradeTokens:WaitForChild("Purchase", 9000000000):InvokeServer(callback23)
            end)
            if not success then
                warn(result)
                callback("Purchase failed", "", 3)
            end
        end
        tbl29.Callback = str11
        tbl28(instance4, tbl29)
        tbl28 = ""
        tbl29 = tab
        instance4 = tab.CreateInput
        str11 = {}
        str11.Name = "[Gift] Username"
        str11.PlaceholderText = "username"
        str11.RemoveTextAfterFocusLost = false
        function str12(arg11)
            tbl28 = arg11:match("^%s*(.-)%s*$"):gsub("^@", "")
        end
        str11.Callback = str12
        instance4(tbl29, str11)
        tbl29 = tab
        instance4 = tab.CreateButton
        str11 = {}
        str11.Name = "Send Gift"
        function str12()
            local callback24, callback25
            local v2 = createSection.CurrentOption[1]
            if not v2 then
                callback24 = callback
                callback25 = 3
                callback24("Please select an item", "", callback25)
                return
            end
            callback24 = tonumber
            callback25 = "ID:%s*(%d+)"
            local v39, v41, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75
            v39, v41, callback25, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75 = string.match(v2, callback25)
            callback24 = callback24(v39, v41, callback25, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75)
            if not callback24 then
                callback25 = ""
                callback("Failed to parse ProductId", callback25, 3)
                return
            end
            if tbl28 == "" then
                callback25 = ""
                callback("Please enter a username", callback25, 3)
                return
            end
            local success, result = pcall(function()
                return game:GetService("Players"):GetUserIdFromNameAsync(tbl28)
            end)
            if not success or not result then
                callback25 = callback
                callback25("Failed to find username", "", 3)
                return
            end
            callback25 = result
            local success2, result2 = pcall(function()
                local sendGiftTo = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Gift", 9000000000):WaitForChild("SendGiftTo", 9000000000)
                sendGiftTo:FireServer({targetUserId = callback25, productId = callback24})
            end)
            if success2 then
                callback("Gift request sent to " .. tbl28, "", 3)
            else
                warn(result2)
                callback("Failed to send gift request", "", 3)
            end
        end
        str11.Callback = str12
        instance4(tbl29, str11)
        tbl29 = tab
        instance4 = tab.CreateDivider
        instance4(tbl29)
        instance4 = game
        tbl29 = instance4
        instance4 = instance4.GetService
        instance4 = instance4(tbl29, "ReplicatedStorage")
        tbl29 = game
        str11 = tbl29
        tbl29 = tbl29.GetService
        tbl29 = tbl29(str11, "MarketplaceService")
        str11 = {}
        str12 = {}
        tbl30 = {}
        str15 = "X10 UFO Pet Shards | Price: 1399 | ID:3546404927"
        tbl30[1] = "X1 UFO Pet Shard | Price: 199 | ID:3546404036"
        tbl30[2] = "Horse Shoe Magnet | Price: 537 | ID:3455271745"
        tbl30[3] = str15
        ipairs3 = ipairs
        str14 = tbl30
        ipairs3, str14, str15 = ipairs3(str14)
        for _, v in ipairs3, str14, str15 do
            callback16 = table
            callback16 = callback16.insert
            v38 = str12
            callback16(v38, v)
        end
        function ipairs3(arg11)
            if str11[arg11] then
                return str11[arg11]
            end
            local success, result = pcall(function()
                return tbl29:GetProductInfo(arg11, Enum.InfoType.Product)
            end)
            if success and result then
                local name = result.Name
                if not name then
                    name = "Unknown"
                end
                local tbl35 = {Name = name}
                local description = result.Description
                if not description then
                    description = "N/A"
                end
                tbl35.Description = description
                local priceInRobux = result.PriceInRobux
                if not priceInRobux then
                    priceInRobux = "N/A"
                end
                tbl35.Price = priceInRobux
                tbl35.ProductId = arg11
                str11[arg11] = tbl35
                task.wait(0.05)
                return tbl35
            end
            str11[arg11] = false
            task.wait(0.05)
            return nil
        end
        function str14()
            local list2 = {}
            local tbl35 = {}
            local v39, v40, v41 = pairs(getgc(true))
            for _, v in v39, v40, v41 do
                if type(v) == "table" then
                    local v64, v65, v66 = pairs(v)
                    for k, v2 in v64, v65, v66 do
                        if type(k) == "string" then
                            local text2 = string.lower(k)
                            if text2 == "productid" or text2 == "product_id" or text2 == "purchaseid" then
                                if type(v2) == "number" then
                                    if math.floor(v2) == v2 then
                                        if not tbl35[v2] then
                                            tbl35[v2] = true
                                            table.insert(list2, {Id = v2, Table = v})
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
            return list2
        end
        function str15()
            local list2 = {}
            local tbl35 = {}
            local v2, v40, v41 = ipairs(tbl30)
            for _, v in v2, v40, v41 do
                table.insert(list2, v)
                local num3 = tonumber(string.match(v, "ID:(%d+)"))
                if num3 then
                    tbl35[num3] = true
                end
            end
            callback("Scanning products...", "", 3)
            local v39 = str14()
            callback("Scanning: " .. #v39, "", 3)
            local num = 0
            local v64, v65, v66 = ipairs(v39)
            for _, v in v64, v65, v66 do
                local id = v.Id
                if not tbl35[id] then
                    tbl35[id] = true
                    local instance = ipairs3(id)
                    if instance then
                        table.insert(list2, tostring(instance.Name) .. " | Price: " .. tostring(instance.Price) .. " | ID:" .. tostring(id))
                    else
                        table.insert(list2, "[Unknown] | Price: N/A | ID:" .. tostring(id))
                    end
                end
                num = num + 1
                if num % 10 == 0 then
                    callback("Scanning: " .. num .. "/" .. #v39, "", 1)
                end
            end
            table.sort(list2, function(arg11, arg12)
                return arg11 < arg12
            end)
            str12 = list2
            callback("Scan Complete | Total: " .. #list2, "", 4)
            return list2
        end
        tab20 = tab
        createSection2 = tab.CreateSection
        createSection2(tab20, "Prompt Purchase v2 (shards, seeds, cosmetics)")
        tab20 = tab
        createSection2 = tab.CreateDropdown
        callback16 = {}
        callback16.Name = "Select Item to buy"
        callback16.Options = str12
        v38 = {}
        callback16.CurrentOption = v38
        callback16.MultipleOptions = false
        callback16.Flag = "combinedPromptSelected"
        function v38()
        end
        callback16.Callback = v38
        createSection2 = createSection2(tab20, callback16)
        tab20 = nil
        v38 = tab
        callback16 = tab.CreateInput
        callback16(v38, {
            Name = "Search Item",
            PlaceholderText = "Search Items...",
            RemoveTextAfterFocusLost = false,
            Callback = function(value)
                if tab20 then
                    task.cancel(tab20)
                end
                local v2 = task.delay(0.5, function()
                    local value2 = value
                    if not value2 then
                        value2 = ""
                    end
                    local text2 = string.lower(value2)
                    local list2 = {}
                    if text2 == "" then
                        list2 = str12
                    else
                        local v40, v41, v64 = ipairs(str12)
                        for _, v in v40, v41, v64 do
                            if string.find(string.lower(v), text2, 1, true) then
                                table.insert(list2, v)
                            end
                        end
                    end
                    createSection2:Refresh(list2)
                end)
                tab20 = v2
            end,
        })
        callback16 = false
        v38 = tab.CreateButton
        v38(tab, {
            Name = "Refresh Product List",
            Callback = function()
                if callback16 then
                    callback("Already scanning GC...", "", 2)
                    return
                end
                callback16 = true
                task.spawn(function()
                    local success, result = pcall(str15)
                    if success then
                        if type(result) == "table" then
                            str12 = result
                            createSection2:Refresh(str12, true)
                            callback("Loaded " .. #str12 .. " items", "", 3)
                        end
                    else
                        callback("GC scan failed", "", 3)
                    end
                    callback16 = false
                end)
            end,
        })
        v38 = tab.CreateButton
        v38(tab, {
            Name = "Try Buy (DO NOT SPAM CLICK)",
            Callback = function()
                local callback26
                local v2 = createSection2.CurrentOption[1]
                if not v2 then
                    callback26 = callback
                    callback26("No item selected", "", 3)
                    return
                end
                callback26 = tonumber
                callback26 = callback26(string.match(v2, "ID:%s*(%d+)"))
                if not callback26 then
                    callback("Invalid ProductId", "", 3)
                    return
                end
                callback("Purchasing: " .. callback26, "", 2)
                local success, result = pcall(function()
                    local tradeTokens = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("TradeEvents", 9000000000):WaitForChild("TradeTokens", 9000000000)
                    tradeTokens:WaitForChild("Purchase", 9000000000):InvokeServer(callback26)
                end)
                if not success then
                    warn(result)
                    callback("Purchase failed", "", 3)
                end
            end,
        })
        v38 = ""
        tab:CreateInput({
            Name = "[Gift] Username",
            PlaceholderText = "username",
            RemoveTextAfterFocusLost = false,
            Callback = function(value)
                v38 = value:match("^%s*(.-)%s*$"):gsub("^@", "")
            end,
        })
        tab:CreateButton({
            Name = "Send Gift",
            Callback = function()
                local callback27, getUserIdFromNameAsync
                local v2 = createSection2.CurrentOption[1]
                if not v2 then
                    callback27 = callback
                    getUserIdFromNameAsync = ""
                    callback27("No item selected", getUserIdFromNameAsync, 3)
                    return
                end
                callback27 = tonumber
                getUserIdFromNameAsync = v2
                local v39, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75
                v39, getUserIdFromNameAsync, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75 = string.match(getUserIdFromNameAsync, "ID:%s*(%d+)")
                callback27 = callback27(v39, getUserIdFromNameAsync, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75)
                if not callback27 then
                    getUserIdFromNameAsync = "Invalid ProductId"
                    callback(getUserIdFromNameAsync, "", 3)
                    return
                end
                if v38 == "" then
                    getUserIdFromNameAsync = "Please enter a username"
                    callback(getUserIdFromNameAsync, "", 3)
                    return
                end
                function getUserIdFromNameAsync()
                    return game:GetService("Players"):GetUserIdFromNameAsync(v38)
                end
                local v41
                v41, getUserIdFromNameAsync = pcall(getUserIdFromNameAsync)
                if not v41 or not getUserIdFromNameAsync then
                    callback("Failed to find username", "", 3)
                    return
                end
                local success, result = pcall(function()
                    local sendGiftTo = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Gift", 9000000000):WaitForChild("SendGiftTo", 9000000000)
                    sendGiftTo:FireServer({
                        targetUserId = getUserIdFromNameAsync,
                        productId = callback27,
                    })
                end)
                if success then
                    callback("Gift request sent to " .. v38, "", 3)
                else
                    warn(result)
                    callback("Failed to send gift request", "", 3)
                end
            end,
        })
        tab:CreateDivider()
    end,
}
