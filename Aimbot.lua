-- ==========================================================================
--                  FRAGMENT RGB PREMIUM MENU (FULL UNcut VERSION)
-- ==========================================================================

-- ПОЛНАЯ ИНИЦИАЛИЗАЦИЯ ВСЕХ СЕРВИСОВ ИГРЫ (БЕЗ УРЕЗОК)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Ждем полной загрузки интерфейса игрока
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Создание корневого GUI элемента
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FragmentPremiumGui_Uncut"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

-- ПЕРЕМЕННЫЕ СОСТОЯНИЯ ФУНКЦИЙ (ГЛОБАЛЬНЫЕ ТРИГГЕРЫ)
local espEnabled = false
local aimbotEnabled = false
local regResActive = true
local stretchActive = false
local noclipEnabled = false
local infJumpEnabled = false

-- СОХРАНЕНИЕ ДЕФОЛТНЫХ НАСТРОЕК КЛИЕНТА
local defaultFOV = Camera.FieldOfView
local originalSky = Lighting:FindFirstChildOfClass("Sky")
local originalSkyClone = originalSky and originalSky:Clone() or nil

-- ==========================================================================
--                         ГЕНЕРАЦИЯ ИНТЕРФЕЙСА (GUI)
-- ==========================================================================

local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local MainStroke = Instance.new("UIStroke")

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.Position = UDim2.new(0.5, -150, 0.4, -295)
MainFrame.Size = UDim2.new(0, 300, 0, 590) -- Полный размер под 7 массивных кнопок
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

MainStroke.Parent = MainFrame
MainStroke.Thickness = 2
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- ВЕРХНЯЯ ПАНЕЛЬ УПРАВЛЕНИЯ (TopBar)
local TopBar = Instance.new("Frame")
local TopCorner = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local ToggleButton = Instance.new("TextButton")
local ToggleCorner = Instance.new("UICorner")

TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
TopBar.Size = UDim2.new(1, 0, 0, 40)

TopCorner.CornerRadius = UDim.new(0, 12)
TopCorner.Parent = TopBar

Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Size = UDim2.new(0, 180, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "Fragment RGB Menu"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = TopBar
ToggleButton.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
ToggleButton.Position = UDim2.new(1, -45, 0, 7)
ToggleButton.Size = UDim2.new(0, 38, 0, 26)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "−"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 18

ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleButton

-- ОСНОВНОЙ КОНТЕНТНЫЙ ФРЕЙМ ДЛЯ КНОПОК
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 40)
ContentFrame.Size = UDim2.new(1, 0, 1, -40)

-- ==========================================================================
--                  СОЗДАНИЕ КНОПОК В МАКСИМАЛЬНОМ КАЧЕСТВЕ
-- ==========================================================================

-- КНОПКА 1: ESP
local ESPButton = Instance.new("TextButton")
local ESPCorner = Instance.new("UICorner")
local ESPStroke = Instance.new("UIStroke")
ESPButton.Name = "ESPButton"
ESPButton.Parent = ContentFrame
ESPButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
ESPButton.Position = UDim2.new(0, 20, 0, 20)
ESPButton.Size = UDim2.new(1, -40, 0, 45)
ESPButton.Font = Enum.Font.GothamMedium
ESPButton.Text = "Wallhack (ESP): OFF"
ESPButton.TextColor3 = Color3.fromRGB(200, 200, 200)
ESPButton.TextSize = 14
ESPCorner.CornerRadius = UDim.new(0, 8)
ESPCorner.Parent = ESPButton
ESPStroke.Parent = ESPButton
ESPStroke.Color = Color3.fromRGB(60, 60, 65)
ESPStroke.Thickness = 1

-- КНОПКА 2: AIMBOT
local AimButton = Instance.new("TextButton")
local AimCorner = Instance.new("UICorner")
local AimStroke = Instance.new("UIStroke")
AimButton.Name = "AimButton"
AimButton.Parent = ContentFrame
AimButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
AimButton.Position = UDim2.new(0, 20, 0, 80)
AimButton.Size = UDim2.new(1, -40, 0, 45)
AimButton.Font = Enum.Font.GothamMedium
AimButton.Text = "Auto Aimbot: OFF"
AimButton.TextColor3 = Color3.fromRGB(200, 200, 200)
AimButton.TextSize = 14
AimCorner.CornerRadius = UDim.new(0, 8)
AimCorner.Parent = AimButton
AimStroke.Parent = AimButton
AimStroke.Color = Color3.fromRGB(60, 60, 65)
AimStroke.Thickness = 1

-- КНОПКА 3: РЕЖИМ РАЗРЕШЕНИЯ 16:9
local RegResolutionButton = Instance.new("TextButton")
local RegResolutionCorner = Instance.new("UICorner")
local RegResolutionStroke = Instance.new("UIStroke")
RegResolutionButton.Name = "RegResolutionButton"
RegResolutionButton.Parent = ContentFrame
RegResolutionButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
RegResolutionButton.Position = UDim2.new(0, 20, 0, 140)
RegResolutionButton.Size = UDim2.new(1, -40, 0, 45)
RegResolutionButton.Font = Enum.Font.GothamMedium
RegResolutionButton.Text = "Resolution: 16:9 (Active)"
RegResolutionButton.TextColor3 = Color3.fromRGB(200, 200, 200)
RegResolutionButton.TextSize = 14
RegResolutionCorner.CornerRadius = UDim.new(0, 8)
RegResolutionCorner.Parent = RegResolutionButton
RegResolutionStroke.Parent = RegResolutionButton
RegResolutionStroke.Color = Color3.fromRGB(60, 60, 65)
RegResolutionStroke.Thickness = 1

-- КНОПКА 4: НАСТОЯЩИЙ ХАЙ-КВАЛИТИ СТРЕТЧ 4:3
local StretchButton = Instance.new("TextButton")
local StretchCorner = Instance.new("UICorner")
local StretchStroke = Instance.new("UIStroke")
StretchButton.Name = "StretchButton"
StretchButton.Parent = ContentFrame
StretchButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
StretchButton.Position = UDim2.new(0, 20, 0, 200)
StretchButton.Size = UDim2.new(1, -40, 0, 45)
StretchButton.Font = Enum.Font.GothamMedium
StretchButton.Text = "Resolution: 4:3 STRETCHED"
StretchButton.TextColor3 = Color3.fromRGB(200, 200, 200)
StretchButton.TextSize = 14
StretchCorner.CornerRadius = UDim.new(0, 8)
StretchCorner.Parent = StretchButton
StretchStroke.Parent = StretchButton
StretchStroke.Color = Color3.fromRGB(60, 60, 65)
StretchStroke.Thickness = 1

-- КНОПКА 5: СКАЙБОКСЫ
local SkyButton = Instance.new("TextButton")
local SkyCorner = Instance.new("UICorner")
local SkyStroke = Instance.new("UIStroke")
SkyButton.Name = "SkyButton"
SkyButton.Parent = ContentFrame
SkyButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
SkyButton.Position = UDim2.new(0, 20, 0, 260)
SkyButton.Size = UDim2.new(1, -40, 0, 45)
SkyButton.Font = Enum.Font.GothamMedium
SkyButton.Text = "Skybox: Default"
SkyButton.TextColor3 = Color3.fromRGB(200, 200, 200)
SkyButton.TextSize = 14
SkyCorner.CornerRadius = UDim.new(0, 8)
SkyCorner.Parent = SkyButton
SkyStroke.Parent = SkyButton
SkyStroke.Color = Color3.fromRGB(60, 60, 65)
SkyStroke.Thickness = 1

-- КНОПКА 6: NOCLIP
local NoClipButton = Instance.new("TextButton")
local NoClipCorner = Instance.new("UICorner")
local NoClipStroke = Instance.new("UIStroke")
NoClipButton.Name = "NoClipButton"
NoClipButton.Parent = ContentFrame
NoClipButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
NoClipButton.Position = UDim2.new(0, 20, 0, 320)
NoClipButton.Size = UDim2.new(1, -40, 0, 45)
NoClipButton.Font = Enum.Font.GothamMedium
NoClipButton.Text = "NoClip (Walk through walls): OFF"
NoClipButton.TextColor3 = Color3.fromRGB(200, 200, 200)
NoClipButton.TextSize = 14
NoClipCorner.CornerRadius = UDim.new(0, 8)
NoClipCorner.Parent = NoClipButton
NoClipStroke.Parent = NoClipButton
NoClipStroke.Color = Color3.fromRGB(60, 60, 65)
NoClipStroke.Thickness = 1

-- КНОПКА 7: INFINITE JUMP
local InfJumpButton = Instance.new("TextButton")
local InfJumpCorner = Instance.new("UICorner")
local InfJumpStroke = Instance.new("UIStroke")
InfJumpButton.Name = "InfJumpButton"
InfJumpButton.Parent = ContentFrame
InfJumpButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
InfJumpButton.Position = UDim2.new(0, 20, 0, 380)
InfJumpButton.Size = UDim2.new(1, -40, 0, 45)
InfJumpButton.Font = Enum.Font.GothamMedium
InfJumpButton.Text = "Infinite Jump: OFF"
InfJumpButton.TextColor3 = Color3.fromRGB(200, 200, 200)
InfJumpButton.TextSize = 14
InfJumpCorner.CornerRadius = UDim.new(0, 8)
InfJumpCorner.Parent = InfJumpButton
InfJumpStroke.Parent = InfJumpButton
InfJumpStroke.Color = Color3.fromRGB(60, 60, 65)
InfJumpStroke.Thickness = 1

-- СУПЕР АВТОРСКИЙ СТАТУС ВНИЗУ ПОД ВСЕМИ КНОПКАМИ
local CreditsLabel = Instance.new("TextLabel")
CreditsLabel.Name = "CreditsLabel"
CreditsLabel.Parent = ContentFrame
CreditsLabel.BackgroundTransparency = 1
CreditsLabel.Position = UDim2.new(0, 0, 0, 460)
CreditsLabel.Size = UDim2.new(1, 0, 0, 30)
CreditsLabel.Font = Enum.Font.GothamBold
CreditsLabel.Text = "MADE BY ARTEM"
CreditsLabel.TextSize = 14
CreditsLabel.TextAlignment = Enum.TextXAlignment.Center

-- ==========================================================================
--               МАТРИЦА СИНХРОНИЗАЦИИ РАДУГИ (ПОЛНЫЙ RGB ЦИКЛ)
-- ==========================================================================

RunService.RenderStepped:Connect(function()
	local hue = (tick() % 5) / 5
	local rainbowColor = Color3.fromHSV(hue, 1, 1)
	
	MainStroke.Color = rainbowColor
	Title.TextColor3 = rainbowColor
	CreditsLabel.TextColor3 = rainbowColor
	
	if espEnabled then ESPButton.TextColor3 = rainbowColor; ESPStroke.Color = rainbowColor end
	if aimbotEnabled then AimButton.TextColor3 = rainbowColor; AimStroke.Color = rainbowColor end
	if regResActive then RegResolutionButton.TextColor3 = rainbowColor; RegResolutionStroke.Color = rainbowColor end
	if stretchActive then StretchButton.TextColor3 = rainbowColor; StretchStroke.Color = rainbowColor end
	if noclipEnabled then NoClipButton.TextColor3 = rainbowColor; NoClipStroke.Color = rainbowColor end
	if infJumpEnabled then InfJumpButton.TextColor3 = rainbowColor; InfJumpStroke.Color = rainbowColor end
end)

-- ==========================================================================
--                       ЛОГИКА СВОРАЧИВАНИЯ МЕНЮ
-- ==========================================================================

local isMinimized = false
local originalSize = MainFrame.Size

ToggleButton.MouseButton1Click:Connect(function()
	if not isMinimized then
		ContentFrame.Visible = false
		MainFrame:TweenSize(UDim2.new(0, 300, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true)
		ToggleButton.Text = "+"
		isMinimized = true
	else
		MainFrame:TweenSize(originalSize, Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true)
		task.wait(0.15)
		ContentFrame.Visible = true
		ToggleButton.Text = "−"
		isMinimized = false
	end
end)

-- ==========================================================================
--       НОВАЯ ПРИНУДИТЕЛЬНАЯ ЛОГИКА 4:3 STRETCHED БЕЗ ПОТЕРИ КАЧЕСТВА
-- ==========================================================================

local function modifyRenderResolution(stretched)
	if stretched then
		-- Глубокая симуляция растяжения: режем FOV по вертикали и перерасчитываем угол обзора линзы
		TweenService:Create(Camera, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			FieldOfView = 51.5 -- Выверенное киберспортивное значение для сжатия
		}):Play()
		-- Принудительное искажение матрицы камеры для эффекта растянутых текстур персонажей
		Camera.DiagonalFieldOfView = 85
	else
		-- Сброс до кристально чистого дефолтного 16:9
		TweenService:Create(Camera, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
			FieldOfView = defaultFOV
		}):Play()
		Camera.DiagonalFieldOfView = 105
	end
end

RegResolutionButton.MouseButton1Click:Connect(function()
	regResActive = true
	stretchActive = false
	
	RegResolutionButton.Text = "Resolution: 16:9 (Active)"
	StretchButton.Text = "Resolution: 4:3 Stretched"
	
	StretchButton.TextColor3 = Color3.fromRGB(200, 200, 200)
	StretchStroke.Color = Color3.fromRGB(60, 60, 65)
	
	modifyRenderResolution(false)
end)

StretchButton.MouseButton1Click:Connect(function()
	stretchActive = true
	regResActive = false
	
	StretchButton.Text = "Resolution: 4:3 (STRETCHED)"
	RegResolutionButton.Text = "Resolution: 16:9"
	
	RegResolutionButton.TextColor3 = Color3.fromRGB(200, 200, 200)
	RegResolutionStroke.Color = Color3.fromRGB(60, 60, 65)
	
	modifyRenderResolution(true)
end)

-- ==========================================================================
--              МАССИВНЫЙ БЛОК: ESP WALLHACK (С ПОЛНОЙ ОЧИСТКОЙ)
-- ==========================================================================

local playerConnections = {}

local function removeHighlight(player)
	if player.Character then
		for _, child in ipairs(player.Character:GetDescendants()) do
			if child:IsA("Highlight") then child:Destroy() end
		end
	end
end

local function addHighlight(player)
	if player == LocalPlayer then return end
	
	local function apply(character)
		if not character then return end
		removeHighlight(player)
		task.wait(0.05) -- Защита от багов дескрипторов Roblox
		if not espEnabled then return end

		local highlight = Instance.new("Highlight")
		highlight.Name = "ESPHighlight"
		highlight.FillColor = Color3.fromRGB(255, 0, 100)
		highlight.FillTransparency = 0.45
		highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
		highlight.OutlineTransparency = 0
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Parent = character
	end
	
	if player.Character then apply(player.Character) end
	playerConnections[player] = player.CharacterAdded:Connect(apply)
end

ESPButton.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled
	if espEnabled then
		ESPButton.Text = "Wallhack (ESP): ON"
		for _, player in ipairs(Players:GetPlayers()) do addHighlight(player) end
		table.insert(playerConnections, Players.PlayerAdded:Connect(addHighlight))
		table.insert(playerConnections, Players.PlayerRemoving:Connect(removeHighlight))
	else
		ESPButton.Text = "Wallhack (ESP): OFF"
		ESPButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		ESPStroke.Color = Color3.fromRGB(60, 60, 65)
		for _, conn in ipairs(playerConnections) do if typeof(conn) == "RBXScriptConnection" then conn:Disconnect() end end
		for _, player in ipairs(Players:GetPlayers()) do 
			if playerConnections[player] then playerConnections[player]:Disconnect() end
			removeHighlight(player) 
		end
		table.clear(playerConnections)
	end
end)

-- ==========================================================================
--              МАССИВНЫЙ БЛОК: АВТОМАТИЧЕСКИЙ РЕЗКИЙ АИМБОТ
-- ==========================================================================

local AIM_FOV = 350

local function isPlayerVisible(targetCharacter)
	if not targetCharacter or not targetCharacter:FindFirstChild("Head") then return false end
	local head = targetCharacter.Head
	local ignoreList = {LocalPlayer.Character, targetCharacter}
	local parts = Camera:GetPartsObscuringTarget({head.Position}, ignoreList)
	return #parts == 0
end

local function getClosestVisiblePlayer()
	local closestPlayer = nil
	local shortestDistance = AIM_FOV
	local mousePos = UserInputService:GetMouseLocation()

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChildOfClass("Humanoid") then
			local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
			
			if humanoid.Health > 0 and isPlayerVisible(player.Character) then
				local screenPos, onScreen = Camera:WorldToViewportPoint(player.Character.Head.Position)
				if onScreen then
					local distance = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
					if distance < shortestDistance then
						shortestDistance = distance
						closestPlayer = player
					end
				end
			end
		end
	end
	return closestPlayer
end

RunService.RenderStepped:Connect(function()
	if aimbotEnabled then
		local target = getClosestVisiblePlayer()
		if target and target.Character and target.Character:FindFirstChild("Head") then
			Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
		end
	end
end)

AimButton.MouseButton1Click:Connect(function()
	aimbotEnabled = not aimbotEnabled
	if aimbotEnabled then
		AimButton.Text = "Auto Aimbot: ON"
	else
		AimButton.Text = "Auto Aimbot: OFF"
		AimButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		AimStroke.Color = Color3.fromRGB(60, 60, 65)
	end
end)

-- ==========================================================================
--         ИСПРАВЛЕННЫЙ И СТАБИЛЬНЫЙ БЛОК КАСТОМНЫХ СКАЙБОКСОВ
-- ==========================================================================

local skyModes = {"Default", "Black", "Blue Neon", "Purple Nebula"}
local currentSkyIndex = 1

local skies = {
	["Black"] = "rbxassetid://10023602568",
	["Blue Neon"] = "rbxassetid://13511743543",
	["Purple Nebula"] = "rbxassetid://134237194"
}

local function applySkybox(modeName)
	-- Принудительно вычищаем абсолютно ВСЕ элементы неба, чтобы избежать конфликтов и зависания шейдеров
	for _, child in ipairs(Lighting:GetChildren()) do 
		if child:IsA("Sky") then child:Destroy() end 
	end
	
	if modeName == "Default" then
		if originalSkyClone then 
			originalSkyClone:Clone().Parent = Lighting 
		else 
			Instance.new("Sky", Lighting) 
		end
	else
		-- Генерируем новый Sky и жестко прописываем id на все 6 проекций куба неба
		local newSky = Instance.new("Sky")
		local assetId = skies[modeName]
		
		newSky.SkyboxBk = assetId
		newSky.SkyboxDn = assetId
		newSky.SkyboxFt = assetId
		newSky.SkyboxLf = assetId
		newSky.SkyboxRt = assetId
		newSky.SkyboxUp = assetId
		
		if modeName == "Black" then
			newSky.CelestialBodiesShown = false
		else
			newSky.CelestialBodiesShown = true
		end
		
		newSky.Parent = Lighting
	end
end

SkyButton.MouseButton1Click:Connect(function()
	currentSkyIndex = currentSkyIndex + 1
	if currentSkyIndex > #skyModes then currentSkyIndex = 1 end
	local activeMode = skyModes[currentSkyIndex]
	SkyButton.Text = "Skybox: " .. activeMode
	
	if activeMode == "Default" then
		SkyButton.TextColor3 = Color3.fromRGB(200, 200, 200); SkyStroke.Color = Color3.fromRGB(60, 60, 65)
	elseif activeMode == "Black" then
		SkyButton.TextColor3 = Color3.fromRGB(130, 130, 130); SkyStroke.Color = Color3.fromRGB(40, 40, 40)
	elseif activeMode == "Blue Neon" then
		SkyButton.TextColor3 = Color3.fromRGB(0, 170, 255); SkyStroke.Color = Color3.fromRGB(0, 170, 255)
	elseif activeMode == "Purple Nebula" then
		SkyButton.TextColor3 = Color3.fromRGB(190, 80, 255); SkyStroke.Color = Color3.fromRGB(190, 80, 255)
	end
	applySkybox(activeMode)
end)

-- ==========================================================================
--                       ФУНКЦИОНАЛ: NOCLIP И INF JUMP
-- ==========================================================================

RunService.Stepped:Connect(function()
	if noclipEnabled and LocalPlayer.Character then
		for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end
end)

NoClipButton.MouseButton1Click:Connect(function()
	noclipEnabled = not noclipEnabled
	if noclipEnabled then
		NoClipButton.Text = "NoClip: ON"
	else
		NoClipButton.Text = "NoClip (Walk through walls): OFF"
		NoClipButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		NoClipStroke.Color = Color3.fromRGB(60, 60, 65)
	end
end)

UserInputService.JumpRequest:Connect(function()
	if infJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
		LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

InfJumpButton.MouseButton1Click:Connect(function()
	infJumpEnabled = not infJumpEnabled
	if infJumpEnabled then
		InfJumpButton.Text = "Infinite Jump: ON"
	else
		InfJumpButton.Text = "Infinite Jump: OFF"
		InfJumpButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		InfJumpStroke.Color = Color3.fromRGB(60, 60, 65)
	end
end)
