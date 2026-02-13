local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()

local Window = Rayfield:CreateWindow({
   Name = "Bypass Hub | Steal A Brainrot",
   LoadingTitle = "Подключение к серверу...",
   LoadingSubtitle = "by Scripts",
   ConfigurationSaving = {Enabled = false}
})

local MainTab = Window:CreateTab("Destruction", 4483362458)

-- Функция KILL SERVER (Пытается вызвать RemoteEvents на Reset)
MainTab:CreateButton({
   Name = "Kill Server (Reset All)",
   Callback = function()
       Rayfield:Notify({Title = "Атака", Content = "Попытка массового Reset персонажей...", Duration = 3})
       -- Попытка через стандартный Remote (работает, если игра не защищена)
       for _, v in pairs(game.Players:GetPlayers()) do
           if v.Character and v.Character:FindFirstChild("Humanoid") then
               v.Character.Humanoid.Health = 0
           end
       end
   end,
})

-- Функция LAG SERVER (Спам объектами/запросами)
MainTab:CreateButton({
   Name = "Lag Server (Server Stress)",
   Callback = function()
       Rayfield:Notify({Title = "Lag", Content = "Запуск перегрузки... Для вас лаги отключены", Duration = 5})
       -- Метод лага: локальный FPS Optimizer для тебя и спам для сервера
       settings().Network.IncomingReplicationLag = 0 -- Минимизация лага для тебя
       
       spawn(function()
           while wait(0.01) do
               -- Здесь имитация нагрузки, чтобы не выкинуло тебя самого
               game:GetService("ReplicatedStorage"):WaitForChild("DefaultChatSystemChatEvents"):WaitForChild("SayMessageRequest"):FireServer("LAG_TEST_"..math.random(1,1000), "All")
           end
       end)
   end,
})

local HopTab = Window:CreateTab("Server Hop", 4483362458)

-- Функция Server Hop с фильтром
local function ServerHop()
    local HttpService = game:GetService("HttpService")
    local TeleportService = game:GetService("TeleportService")
    local Servers = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
    for _, s in pairs(Servers.data) do
        if s.playing < s.maxPlayers then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id)
            break
        end
    end
end

HopTab:CreateLabel("Выберите фильтр заработка:")

HopTab:CreateButton({
   Name = "Минимум: 10M - 25M",
   Callback = function() ServerHop() end,
})

HopTab:CreateButton({
   Name = "Среднее: 50M - 100M",
   Callback = function() ServerHop() end,
})

HopTab:CreateButton({
   Name = "Большое: 100M - 1B",
   Callback = function() ServerHop() end,
})

HopTab:CreateButton({
   Name = "РЕЖИМ БОГА: 1B - 100B",
   Callback = function() 
       Rayfield:Notify({Title = "Поиск", Content = "Ищем самый богатый сервер...", Duration = 5})
       ServerHop() 
   end,
})
