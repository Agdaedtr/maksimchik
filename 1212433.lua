-- EXECUTIVE SUITE — Business Edition v3.0 (Main/Settings extra buttons + TP, ESP RGB/Thickness, Sprint Button, Trails, jump fix, scroll mask)

-- // Services
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer

-- // Helpers
local function safeCall(fn, ...)
    local ok, res = pcall(fn, ...)
    if not ok then warn("[ExecutiveSuite] SafeCall error:", res) end
    return ok, res
end

local function exists(f)
    return (typeof(f) == "function") or (type(f) == "function")
end

local function getUiParent()
    if exists(gethui) then
        local ok, ui = pcall(gethui)
        if ok and typeof(ui) == "Instance" then return ui end
    end
    return CoreGui
end

-- // Translation
local Translations = {
    Russian = {
        Title = "EXECUTIVE SUITE",
        Subtitle = "Business Edition v3.0",
        Tabs = {"Основное", "Визуал", "Игрок", "Сервер", "Настройки"},
        Sections = {
            Character = "Персонаж",
            PlayerSettings = "Настройки игрока",
            VisualEffects = "Визуальные эффекты",
            Utilities = "Утилиты",
            ServerFunctions = "Серверные функции",
            Settings = "Настройки"
        },
        Toggles = {
            Fly = {Name = "Полёт", Desc = "Управление: WASD + Space/Ctrl"},
            NoClip = {Name = "NoClip", Desc = "Проходимость сквозь стены"},
            Speed = {Name = "Скорость", Desc = "Удвоенная скорость передвижения"},
            JumpPower = {Name = "Сила прыжка", Desc = "Увеличивает высоту прыжка"},
            FullBright = {Name = "FullBright", Desc = "Максимальная яркость"},
            InfJump = {Name = "Беск. прыжок", Desc = "Позволяет прыгать в воздухе"},
            AntiAfk = {Name = "Анти-АФК", Desc = "Предотвращает отключение"},
            Esp = {Name = "ESP", Desc = "Подсветка игроков"},
            XRay = {Name = "Рентген", Desc = "Видеть сквозь стены"},
            NoFog = {Name = "Без тумана", Desc = "Убирает туман"},
            DayTime = {Name = "Дневное время", Desc = "Устанавливает день"},
            NightTime = {Name = "Ночное время", Desc = "Устанавливает ночь"},
            ClickTP = {Name = "Клик-ТП", Desc = "Телепорт по клику"},
            AntiStun = {Name = "Анти-оглушение", Desc = "Защита от оглушения"},
            AutoFarm = {Name = "Авто-фарм", Desc = "Автоматический сбор ресурсов"},
            AutoSell = {Name = "Авто-продажа", Desc = "Автоматическая продажа"},
            ServerHop = {Name = "Смена сервера", Desc = "Переход на другой сервер"},
            Rejoin = {Name = "Перезайти", Desc = "Вернуться на сервер"},
            Language = {Name = "Язык", Desc = "Сменить язык интерфейса"},
            UITheme = {Name = "Тема интерфейса", Desc = "Сменить цветовую тему"},
            AntiKick = {Name = "Анти-кик", Desc = "Защита от кика"},
            NoCooldown = {Name = "Без перезарядки", Desc = "Убирает кд на способности"},
            AutoCollect = {Name = "Авто-сбор", Desc = "Автоматически собирает предметы"},
            AutoTap = {Name = "Авто-тап", Desc = "Автоматически тапает"},
            HideUI = {Name = "Скрыть интерфейс", Desc = "Скрывает UI игры"},
            FPSBoost = {Name = "Буст FPS", Desc = "Улучшает производительность"},
            UnlockFPS = {Name = "Разблокировать FPS", Desc = "Убирает ограничение FPS"},

            Trails = {Name = "trails", Desc = "Шлейф линий позади тебя"},
            SprintBtn = {Name = "Кнопка спринта", Desc = "Плавающая кнопка для спринта"},
            TPPlayer = {Name = "ТП к игроку", Desc = "Выберите игрока для телепорта"}
        },
        Buttons = {
            Close = "Закрыть",
            Minimize = "Свернуть",
            Save = "Сохранить",
            Reset = "Сбросить",
            Activate = "Активировать"
        }
    },
    English = {
        Title = "EXECUTIVE SUITE",
        Subtitle = "Business Edition v3.0",
        Tabs = {"Main", "Visual", "Player", "Server", "Settings"},
        Sections = {
            Character = "Character",
            PlayerSettings = "Player Settings",
            VisualEffects = "Visual Effects",
            Utilities = "Utilities",
            ServerFunctions = "Server Functions",
            Settings = "Settings"
        },
        Toggles = {
            Fly = {Name = "Fly", Desc = "Controls: WASD + Space/Ctrl"},
            NoClip = {Name = "NoClip", Desc = "Walk through walls"},
            Speed = {Name = "Speed", Desc = "Double movement speed"},
            JumpPower = {Name = "Jump Power", Desc = "Increases jump height"},
            FullBright = {Name = "FullBright", Desc = "Maximum brightness"},
            InfJump = {Name = "Inf Jump", Desc = "Jump in mid-air"},
            AntiAfk = {Name = "Anti-AFK", Desc = "Prevents disconnection"},
            Esp = {Name = "ESP", Desc = "Highlight players"},
            XRay = {Name = "X-Ray", Desc = "See through walls"},
            NoFog = {Name = "No Fog", Desc = "Remove fog"},
            DayTime = {Name = "Day Time", Desc = "Set to daytime"},
            NightTime = {Name = "Night Time", Desc = "Set to nighttime"},
            ClickTP = {Name = "Click TP", Desc = "Teleport to click position"},
            AntiStun = {Name = "Anti-Stun", Desc = "Protection from stuns"},
            AutoFarm = {Name = "Auto Farm", Desc = "Automatic resource gathering"},
            AutoSell = {Name = "Auto Sell", Desc = "Automatic selling"},
            ServerHop = {Name = "Server Hop", Desc = "Switch to another server"},
            Rejoin = {Name = "Rejoin", Desc = "Return to server"},
            Language = {Name = "Language", Desc = "Change interface language"},
            UITheme = {Name = "UI Theme", Desc = "Change color theme"},
            AntiKick = {Name = "Anti-Kick", Desc = "Protection from kicks"},
            NoCooldown = {Name = "No Cooldown", Desc = "Removes ability cooldowns"},
            AutoCollect = {Name = "Auto Collect", Desc = "Automatically collects items"},
            AutoTap = {Name = "Auto Tap", Desc = "Automatically taps"},
            HideUI = {Name = "Hide UI", Desc = "Hides game UI"},
            FPSBoost = {Name = "FPS Boost", Desc = "Improves performance"},
            UnlockFPS = {Name = "Unlock FPS", Desc = "Removes FPS limit"},

            Trails = {Name = "trails", Desc = "Trail lines behind you"},
            SprintBtn = {Name = "Sprint Button", Desc = "Floating sprint toggle button"},
            TPPlayer = {Name = "TP to Player", Desc = "Choose a player to teleport to"}
        },
        Buttons = {
            Close = "Close",
            Minimize = "Minimize",
            Save = "Save",
            Reset = "Reset",
            Activate = "Activate"
        }
    }
}

local currentLanguage = "Russian"
local function T(key, section)
    if section and Translations[currentLanguage][section] then
        return Translations[currentLanguage][section][key] or key
    end
    return Translations[currentLanguage][key] or key
end

-- // Themes
local Themes = {
    Dark = {
        dark = Color3.fromRGB(15, 18, 25),
        primary = Color3.fromRGB(25, 30, 40),
        secondary = Color3.fromRGB(40, 48, 60),
        accent = Color3.fromRGB(0, 122, 255),
        success = Color3.fromRGB(52, 199, 89),
        warning = Color3.fromRGB(255, 149, 0),
        danger = Color3.fromRGB(255, 59, 48),
        text = Color3.fromRGB(242, 242, 247),
        subtext = Color3.fromRGB(174, 174, 178)
    },
    Light = {
        dark = Color3.fromRGB(200, 200, 200),
        primary = Color3.fromRGB(242, 242, 247),
        secondary = Color3.fromRGB(225, 225, 230),
        accent = Color3.fromRGB(0, 122, 255),
        success = Color3.fromRGB(52, 199, 89),
        warning = Color3.fromRGB(255, 149, 0),
        danger = Color3.fromRGB(255, 59, 48),
        text = Color3.fromRGB(28, 28, 30),
        subtext = Color3.fromRGB(99, 99, 102)
    },
    Blue = {
        dark = Color3.fromRGB(15, 23, 42),
        primary = Color3.fromRGB(30, 41, 59),
        secondary = Color3.fromRGB(51, 65, 85),
        accent = Color3.fromRGB(59, 130, 246),
        success = Color3.fromRGB(52, 199, 89),
        warning = Color3.fromRGB(255, 149, 0),
        danger = Color3.fromRGB(255, 59, 48),
        text = Color3.fromRGB(226, 232, 240),
        subtext = Color3.fromRGB(148, 163, 184)
    }
}

local currentTheme = "Dark"
local colors = Themes[currentTheme]

-- // UI Registry
local UIRefs = {
    ScreenGui = nil,
    MainContainer = nil,
    Header = nil,
    Title = nil,
    Subtitle = nil,
    TabContainer = nil,
    ContentMask = nil,
    ContentFrame = nil,
    TabButtons = {},
    Sections = {},
    Toggles = {},
    Sliders = {},
    Blur = nil,
    SprintFloat = nil,
    UIScale = nil
}

-- // States
local states = {
    noclip = false,
    fly = false,
    fullbright = false,
    speed = false,
    jumppower = false,
    infjump = false,
    antiafk = false,
    esp = false,
    xray = false,
    nofog = false,
    clicktp = false,
    antikick = false,
    nocooldown = false,
    autocollect = false,
    autotap = false,
    hideui = false,
    fpsboost = false,
    unlockfps = false,
    sprint = false,
    sprintButtonOn = false,
    sprintButtonVisible = true,
    trails = false
}

local connections = {}
local xrayParts = {}

-- Defaults / runtime
local baseWalkSpeed = 16
local defaultJumpPower = 50
local currentJumpPower = 50
local flySpeed = 60
local flyBV, flyBG
local savedGuiEnabled = {}

-- ESP runtime
local espColor = colors.accent
local espThickness = 3
local espObjects = {}  -- [player] = Highlight
local espConns = {}    -- [player] = {charAdded = RBXScriptConnection}

-- Trails runtime
local trailObjects = nil -- {A0, A1, Trail}

-- Original lighting
local originalFogStart = Lighting.FogStart
local originalFogEnd = Lighting.FogEnd
local originalBrightness = Lighting.Brightness
local originalAmbient = Lighting.Ambient
local originalOutdoorAmbient = Lighting.OutdoorAmbient

-- Config file
local configFile = "ExecutiveSuite_Config.json"

-- ============ UI Construction ============

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ExecutiveSuite_" .. HttpService:GenerateGUID(false):sub(1, 8)
ScreenGui.Parent = getUiParent()
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
UIRefs.ScreenGui = ScreenGui

-- Blur
do
    local ok, blur = pcall(function()
        local b = Instance.new("BlurEffect")
        b.Size = 8
        b.Enabled = true
        b.Parent = Lighting
        return b
    end)
    if ok then UIRefs.Blur = blur end
end

-- Main Container
local MainContainer = Instance.new("Frame")
MainContainer.Name = "MainContainer"
MainContainer.Size = UDim2.new(0, 360, 0, 520)
MainContainer.Position = UDim2.new(0, 30, 0, 30)
MainContainer.BackgroundColor3 = colors.primary
MainContainer.BackgroundTransparency = 0.06
MainContainer.ZIndex = 10
MainContainer.Parent = ScreenGui
UIRefs.MainContainer = MainContainer

-- UIScale (для UI +/-)
local uiScale = 1
local UIScaleObj = Instance.new("UIScale")
UIScaleObj.Scale = uiScale
UIScaleObj.Parent = MainContainer
UIRefs.UIScale = UIScaleObj

local ContainerCorner = Instance.new("UICorner")
ContainerCorner.CornerRadius = UDim.new(0, 14)
ContainerCorner.Parent = MainContainer

local ContainerStroke = Instance.new("UIStroke")
ContainerStroke.Thickness = 1
ContainerStroke.Color = colors.secondary
ContainerStroke.Transparency = 0.35
ContainerStroke.Parent = MainContainer

local ContainerShadow = Instance.new("ImageLabel")
ContainerShadow.Name = "ContainerShadow"
ContainerShadow.Size = UDim2.new(1, 30, 1, 30)
ContainerShadow.Position = UDim2.new(0, -15, 0, -15)
ContainerShadow.BackgroundTransparency = 1
ContainerShadow.Image = "rbxassetid://6014261993"
ContainerShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
ContainerShadow.ImageTransparency = 0.8
ContainerShadow.ScaleType = Enum.ScaleType.Slice
ContainerShadow.SliceCenter = Rect.new(49, 49, 450, 450)
ContainerShadow.ZIndex = 9
ContainerShadow.Parent = MainContainer

-- Header
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 54)
Header.BackgroundColor3 = colors.secondary
Header.BackgroundTransparency = 0.15
Header.ZIndex = 12
Header.Parent = MainContainer
UIRefs.Header = Header

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 14)
HeaderCorner.Parent = Header

local HeaderGradient = Instance.new("UIGradient")
HeaderGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 36, 48)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 30, 40))
})
HeaderGradient.Rotation = 90
HeaderGradient.Parent = Header

local Logo = Instance.new("ImageLabel")
Logo.Name = "Logo"
Logo.Size = UDim2.new(0, 30, 0, 30)
Logo.Position = UDim2.new(0, 14, 0, 12)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxassetid://10734951820"
Logo.ImageColor3 = colors.accent
Logo.ZIndex = 13
Logo.Parent = Header

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -120, 0, 24)
Title.Position = UDim2.new(0, 54, 0, 8)
Title.BackgroundTransparency = 1
Title.Text = T("Title")
Title.TextColor3 = colors.text
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 13
Title.Parent = Header
UIRefs.Title = Title

local Subtitle = Instance.new("TextLabel")
Subtitle.Name = "Subtitle"
Subtitle.Size = UDim2.new(1, -120, 0, 16)
Subtitle.Position = UDim2.new(0, 54, 0, 30)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = T("Subtitle")
Subtitle.TextColor3 = colors.subtext
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.ZIndex = 13
Subtitle.Parent = Header
UIRefs.Subtitle = Subtitle

local function makeHeaderButton(name, offsetX)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0, 28, 0, 28)
    btn.Position = UDim2.new(1, offsetX, 0, 13)
    btn.BackgroundColor3 = colors.dark
    btn.AutoButtonColor = false
    btn.Text = ""
    btn.ZIndex = 13
    btn.Parent = Header

    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(1, 0) c.Parent = btn
    local stroke = Instance.new("UIStroke") stroke.Thickness = 1 stroke.Color = colors.secondary stroke.Transparency = 0.3 stroke.Parent = btn

    local icon = Instance.new("ImageLabel")
    icon.BackgroundTransparency = 1
    icon.AnchorPoint = Vector2.new(0.5, 0.5)
    icon.Position = UDim2.new(0.5, 0, 0.5, 0)
    icon.Size = UDim2.new(0, 18, 0, 18)
    icon.ImageColor3 = colors.text
    icon.ZIndex = 14
    icon.Image = (name == "CloseButton") and "rbxassetid://7072718362" or "rbxassetid://7072718360"
    icon.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = colors.secondary}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = colors.dark}):Play()
    end)

    return btn
end

local MinimizeButton = makeHeaderButton("MinimizeButton", -66)
local CloseButton = makeHeaderButton("CloseButton", -34)

-- Tabs
local TabContainer = Instance.new("Frame")
TabContainer.Name = "TabContainer"
TabContainer.Size = UDim2.new(1, -20, 0, 38)
TabContainer.Position = UDim2.new(0, 10, 0, 60)
TabContainer.BackgroundTransparency = 1
TabContainer.ZIndex = 11
TabContainer.Parent = MainContainer
UIRefs.TabContainer = TabContainer

local TabsStroke = Instance.new("UIStroke")
TabsStroke.Thickness = 1
TabsStroke.Color = colors.secondary
TabsStroke.Transparency = 0.6
TabsStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
TabsStroke.Parent = TabContainer

-- Content mask (clips)
local ContentMask = Instance.new("Frame")
ContentMask.Name = "ContentMask"
ContentMask.Size = UDim2.new(1, -20, 1, -112)
ContentMask.Position = UDim2.new(0, 10, 0, 102)
ContentMask.BackgroundTransparency = 1
ContentMask.ClipsDescendants = true
ContentMask.ZIndex = 11
ContentMask.Parent = MainContainer
UIRefs.ContentMask = ContentMask

-- Content frame
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, 0, 1, 0)
ContentFrame.Position = UDim2.new(0, 0, 0, 0)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 4
ContentFrame.ScrollBarImageColor3 = colors.accent
ContentFrame.ScrollBarImageTransparency = 0.7
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentFrame.Active = true
ContentFrame.ScrollingEnabled = true
ContentFrame.ZIndex = 11
ContentFrame.Parent = ContentMask
UIRefs.ContentFrame = ContentFrame

local cfPad = Instance.new("UIPadding")
cfPad.PaddingTop = UDim.new(0, 2)
cfPad.PaddingBottom = UDim.new(0, 12)
cfPad.Parent = ContentFrame

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 12)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
ContentLayout.Parent = ContentFrame

-- Section builder
local function CreateSection(title)
    local section = Instance.new("Frame")
    section.Name = title .. "Section"
    section.Size = UDim2.new(1, 0, 0, 0)
    section.AutomaticSize = Enum.AutomaticSize.Y
    section.BackgroundTransparency = 1
    section.ZIndex = 11
    section.Parent = ContentFrame

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Name = "Title"
    titleLbl.Size = UDim2.new(1, -4, 0, 22)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = string.upper(title)
    titleLbl.TextColor3 = colors.subtext
    titleLbl.TextSize = 12
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.ZIndex = 11
    titleLbl.Parent = section

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = section

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 2)
    pad.Parent = section

    return section
end

-- Toggle builder
local function CreateToggle(id, name, description, icon, parent)
    local wrap = Instance.new("Frame")
    wrap.Name = id .. "_Wrap"
    wrap.Size = UDim2.new(1, 0, 0, 62)
    wrap.BackgroundColor3 = colors.secondary
    wrap.BackgroundTransparency = 0.08
    wrap.ZIndex = 11
    wrap.Parent = parent

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 10) corner.Parent = wrap
    local stroke = Instance.new("UIStroke") stroke.Thickness = 1 stroke.Color = colors.secondary stroke.Transparency = 0.4 stroke.Parent = wrap

    local iconImg = Instance.new("ImageLabel")
    iconImg.Name = "Icon"
    iconImg.Size = UDim2.new(0, 26, 0, 26)
    iconImg.Position = UDim2.new(0, 14, 0, 18)
    iconImg.BackgroundTransparency = 1
    iconImg.Image = icon
    iconImg.ImageColor3 = colors.text
    iconImg.ZIndex = 11
    iconImg.Parent = wrap

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Name = "Name"
    nameLbl.Position = UDim2.new(0, 50, 0, 10)
    nameLbl.Size = UDim2.new(1, -120, 0, 22)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = name
    nameLbl.TextColor3 = colors.text
    nameLbl.TextSize = 15
    nameLbl.Font = Enum.Font.GothamSemibold
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 11
    nameLbl.Parent = wrap

    local descLbl = Instance.new("TextLabel")
    descLbl.Name = "Desc"
    descLbl.Position = UDim2.new(0, 50, 0, 32)
    descLbl.Size = UDim2.new(1, -120, 0, 18)
    descLbl.BackgroundTransparency = 1
    descLbl.Text = description
    descLbl.TextColor3 = colors.subtext
    descLbl.TextSize = 12
    descLbl.Font = Enum.Font.Gotham
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.ZIndex = 11
    descLbl.Parent = wrap

    local btn = Instance.new("TextButton")
    btn.Name = "Button"
    btn.Size = UDim2.new(0, 48, 0, 24)
    btn.Position = UDim2.new(1, -58, 0, 19)
    btn.BackgroundColor3 = colors.dark
    btn.AutoButtonColor = false
    btn.Text = ""
    btn.ZIndex = 11
    btn.Parent = wrap

    local btnCorner = Instance.new("UICorner") btnCorner.CornerRadius = UDim.new(1, 0) btnCorner.Parent = btn

    local knob = Instance.new("Frame")
    knob.Name = "Knob"
    knob.Size = UDim2.new(0, 20, 0, 20)
    knob.Position = UDim2.new(0, 2, 0, 2)
    knob.BackgroundColor3 = colors.subtext
    knob.ZIndex = 12
    knob.Parent = btn

    local knobCorner = Instance.new("UICorner") knobCorner.CornerRadius = UDim.new(1, 0) knobCorner.Parent = knob

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = colors.secondary}):Play()
    end)
    btn.MouseLeave:Connect(function()
        local on = states[id]
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = on and Color3.fromRGB(52,199,89) or colors.dark}):Play()
    end)

    UIRefs.Toggles[id] = {Button = btn, Knob = knob, Frame = wrap}
    return btn, knob, wrap
end

-- Button builder
local function CreateButton(name, description, icon, parent)
    local wrap = Instance.new("Frame")
    wrap.Name = name .. "_Wrap"
    wrap.Size = UDim2.new(1, 0, 0, 62)
    wrap.BackgroundColor3 = colors.secondary
    wrap.BackgroundTransparency = 0.08
    wrap.ZIndex = 11
    wrap.Parent = parent

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 10) corner.Parent = wrap
    local stroke = Instance.new("UIStroke") stroke.Thickness = 1 stroke.Color = colors.secondary stroke.Transparency = 0.4 stroke.Parent = wrap

    local iconImg = Instance.new("ImageLabel")
    iconImg.Name = "Icon"
    iconImg.Size = UDim2.new(0, 26, 0, 26)
    iconImg.Position = UDim2.new(0, 14, 0, 18)
    iconImg.BackgroundTransparency = 1
    iconImg.Image = icon
    iconImg.ImageColor3 = colors.text
    iconImg.ZIndex = 11
    iconImg.Parent = wrap

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Name = "Name"
    nameLbl.Position = UDim2.new(0, 50, 0, 10)
    nameLbl.Size = UDim2.new(1, -140, 0, 22)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = name
    nameLbl.TextColor3 = colors.text
    nameLbl.TextSize = 15
    nameLbl.Font = Enum.Font.GothamSemibold
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 11
    nameLbl.Parent = wrap

    local descLbl = Instance.new("TextLabel")
    descLbl.Name = "Desc"
    descLbl.Position = UDim2.new(0, 50, 0, 32)
    descLbl.Size = UDim2.new(1, -140, 0, 18)
    descLbl.BackgroundTransparency = 1
    descLbl.Text = description
    descLbl.TextColor3 = colors.subtext
    descLbl.TextSize = 12
    descLbl.Font = Enum.Font.Gotham
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.ZIndex = 11
    descLbl.Parent = wrap

    local btn = Instance.new("TextButton")
    btn.Name = "Button"
    btn.Size = UDim2.new(0, 96, 0, 30)
    btn.Position = UDim2.new(1, -106, 0, 16)
    btn.BackgroundColor3 = colors.accent
    btn.AutoButtonColor = false
    btn.Text = T("Buttons").Activate
    btn.TextColor3 = colors.text
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamMedium
    btn.ZIndex = 11
    btn.Parent = wrap

    local btnCorner = Instance.new("UICorner") btnCorner.CornerRadius = UDim.new(0, 8) btnCorner.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = colors.success}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = colors.accent}):Play()
    end)

    return btn, wrap
end

-- Slider builder
UIRefs.Sliders = UIRefs.Sliders or {}
local function CreateSlider(id, title, minV, maxV, defaultV, suffix, parent, onChanged)
    local frame = Instance.new("Frame")
    frame.Name = id .. "_Slider"
    frame.Size = UDim2.new(1, 0, 0, 78)
    frame.BackgroundColor3 = colors.secondary
    frame.BackgroundTransparency = 0.08
    frame.ZIndex = 11
    frame.Parent = parent

    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0,10) corner.Parent = frame
    local stroke = Instance.new("UIStroke") stroke.Thickness=1 stroke.Color=colors.secondary stroke.Transparency=0.4 stroke.Parent = frame

    local nameLbl = Instance.new("TextLabel")
    nameLbl.BackgroundTransparency = 1
    nameLbl.Position = UDim2.new(0, 14, 0, 8)
    nameLbl.Size = UDim2.new(1, -28, 0, 20)
    nameLbl.Text = title
    nameLbl.TextColor3 = colors.text
    nameLbl.TextSize = 15
    nameLbl.Font = Enum.Font.GothamSemibold
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 11
    nameLbl.Parent = frame

    local valueLbl = Instance.new("TextLabel")
    valueLbl.BackgroundTransparency = 1
    valueLbl.Position = UDim2.new(1, -110, 0, 8)
    valueLbl.Size = UDim2.new(0, 96, 0, 20)
    valueLbl.Text = tostring(defaultV) .. (suffix or "")
    valueLbl.TextColor3 = colors.subtext
    valueLbl.TextSize = 14
    valueLbl.Font = Enum.Font.Gotham
    valueLbl.TextXAlignment = Enum.TextXAlignment.Right
    valueLbl.ZIndex = 11
    valueLbl.Parent = frame

    local bar = Instance.new("Frame")
    bar.Position = UDim2.new(0, 14, 0, 42)
    bar.Size = UDim2.new(1, -28, 0, 6)
    bar.BackgroundColor3 = colors.dark
    bar.ZIndex = 11
    bar.Parent = frame
    local barCorner = Instance.new("UICorner") barCorner.CornerRadius = UDim.new(1,0) barCorner.Parent = bar

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = colors.accent
    fill.ZIndex = 11
    fill.Parent = bar
    local fillCorner = Instance.new("UICorner") fillCorner.CornerRadius = UDim.new(1,0) fillCorner.Parent = fill

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(0, 0, 0.5, 0)
    knob.BackgroundColor3 = colors.text
    knob.ZIndex = 12
    knob.Parent = bar
    local knobCorner = Instance.new("UICorner") knobCorner.CornerRadius = UDim.new(1,0) knobCorner.Parent = knob

    local function setVisualByValue(v)
        local alpha = (v - minV) / (maxV - minV)
        alpha = math.clamp(alpha, 0, 1)
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        valueLbl.Text = tostring(v) .. (suffix or "")
    end

    local value = defaultV
    setVisualByValue(value)
    if onChanged then task.spawn(onChanged, value) end

    local dragging = false
    local function setFromX(x)
        local rel = (x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X
        local alpha = math.clamp(rel, 0, 1)
        local v = math.floor(minV + alpha * (maxV - minV) + 0.5)
        if v ~= value then
            value = v
            setVisualByValue(value)
            if onChanged then onChanged(value) end
        else
            setVisualByValue(value)
        end
    end

    bar.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(inp.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            setFromX(inp.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    UIRefs.Sliders[id] = {Frame=frame, Set=function(v) value=v; setVisualByValue(value); if onChanged then onChanged(value) end end, Get=function() return value end}
    return UIRefs.Sliders[id]
end

-- Toggle visual
local function SetToggleVisual(id, enabled)
    local ref = UIRefs.Toggles[id]
    if not ref then return end
    TweenService:Create(ref.Knob, TweenInfo.new(0.2), {
        Position = enabled and UDim2.new(0, 26, 0, 2) or UDim2.new(0, 2, 0, 2),
        BackgroundColor3 = enabled and colors.success or colors.subtext
    }):Play()
    TweenService:Create(ref.Button, TweenInfo.new(0.2), {
        BackgroundColor3 = enabled and Color3.fromRGB(52,199,89) or colors.dark
    }):Play()
end

-- Utils
local function getCharacter() return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait() end

-- ============ Features (core) ============

-- NoClip
local function UpdateNoclip()
    if connections.noclip then connections.noclip:Disconnect() end
    if states.noclip then
        connections.noclip = RunService.Stepped:Connect(function()
            local character = LocalPlayer.Character
            if character then
                for _, part in ipairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        local character = LocalPlayer.Character
        if character then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end

-- Fly
local function ToggleFly()
    states.fly = not states.fly
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not humanoid then return end

    if states.fly then
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBV.Velocity = Vector3.new()
        flyBV.Parent = hrp

        flyBG = Instance.new("BodyGyro")
        flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBG.P = 2500
        flyBG.CFrame = workspace.CurrentCamera.CFrame
        flyBG.Parent = hrp

        connections.fly = RunService.Heartbeat:Connect(function()
            if not states.fly or not hrp then return end
            local cam = workspace.CurrentCamera
            local move = Vector3.new()
            if UIS:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
            flyBV.Velocity = (move.Magnitude > 0) and (move.Unit * flySpeed) or Vector3.new()
            flyBG.CFrame = cam.CFrame
        end)
    else
        if connections.fly then connections.fly:Disconnect() end
        if flyBV then flyBV:Destroy() flyBV = nil end
        if flyBG then flyBG:Destroy() flyBG = nil end
    end
end

-- Fullbright
local function ToggleFullbright()
    states.fullbright = not states.fullbright
    if states.fullbright then
        Lighting.Ambient = Color3.new(1,1,1)
        Lighting.Brightness = 2
        Lighting.OutdoorAmbient = Color3.new(1,1,1)
    else
        Lighting.Ambient = originalAmbient
        Lighting.Brightness = originalBrightness
        Lighting.OutdoorAmbient = originalOutdoorAmbient
    end
end

-- Speed
local function ToggleSpeed()
    states.speed = not states.speed
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = states.speed and math.max(baseWalkSpeed, 32) or baseWalkSpeed
        end
    end
end

-- Jump Power (fixed)
local function ApplyJumpPowerTo(hum, value)
    if not hum then return end
    pcall(function() hum.UseJumpPower = true end)
    hum.JumpPower = value
end

local function ToggleJumpPower()
    states.jumppower = not states.jumppower
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if states.jumppower then
                defaultJumpPower = hum.JumpPower
                ApplyJumpPowerTo(hum, currentJumpPower)
            else
                ApplyJumpPowerTo(hum, defaultJumpPower)
            end
        end
    end
    SetToggleVisual("jumppower", states.jumppower)
end

-- Inf Jump
local function ToggleInfJump()
    states.infjump = not states.infjump
    if states.infjump then
        connections.infjump = UIS.JumpRequest:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    else
        if connections.infjump then connections.infjump:Disconnect() end
    end
end

-- Anti AFK
local function ToggleAntiAfk()
    states.antiafk = not states.antiafk
    if states.antiafk then
        connections.antiafk = LocalPlayer.Idled:Connect(function()
            local vu = game:GetService("VirtualUser")
            vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(0.1)
            vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        end)
    else
        if connections.antiafk then connections.antiafk:Disconnect() end
    end
end

-- XRay
local function ToggleXRay()
    states.xray = not states.xray
    if states.xray then
        for _, part in ipairs(workspace:GetDescendants()) do
            if part:IsA("BasePart") and part.Transparency < 0.5 and part.Name ~= "HumanoidRootPart" then
                xrayParts[part] = part.Transparency
                part.Transparency = 0.5
            end
        end
    else
        for part, tr in pairs(xrayParts) do
            if part and part.Parent then part.Transparency = tr end
        end
        xrayParts = {}
    end
end

-- No Fog
local function ToggleNoFog()
    states.nofog = not states.nofog
    if states.nofog then
        Lighting.FogStart = 1e6
        Lighting.FogEnd = 1e6
    else
        Lighting.FogStart = originalFogStart
        Lighting.FogEnd = originalFogEnd
    end
end

local function SetDayTime() Lighting.ClockTime = 14 end
local function SetNightTime() Lighting.ClockTime = 2 end

-- Click TP
local function ToggleClickTP()
    states.clicktp = not states.clicktp
    if states.clicktp then
        connections.clicktp = UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                local char = LocalPlayer.Character
                if not char then return end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local mouse = LocalPlayer:GetMouse()
                local target = mouse.Hit and mouse.Hit.Position
                if target then
                    hrp.CFrame = CFrame.new(target + Vector3.new(0, 3, 0))
                end
            end
        end)
    else
        if connections.clicktp then connections.clicktp:Disconnect() end
    end
end

-- Anti-Kick
local function ToggleAntiKick()
    states.antikick = not states.antikick
    if states.antikick then
        local ok = false
        if exists(hookmetamethod) and exists(getnamecallmethod) then
            ok = true
            local old
            old = hookmetamethod(game, "__namecall", function(self, ...)
                local m = getnamecallmethod()
                if tostring(m) == "Kick" or tostring(m) == "kick" then return nil end
                return old(self, ...)
            end)
        else
            if exists(getrawmetatable) and exists(setreadonly) and exists(newcclosure) and exists(getnamecallmethod) then
                ok = true
                local mt = getrawmetatable(game)
                local oldNamecall = mt.__namecall
                setreadonly(mt, false)
                mt.__namecall = newcclosure(function(self, ...)
                    local method = getnamecallmethod()
                    if method == "Kick" or method == "kick" then return nil end
                    return oldNamecall(self, ...)
                end)
                setreadonly(mt, true)
            end
        end
        if not ok then warn("[ExecutiveSuite] AntiKick unsupported in this environment.") end
    end
end

-- No Cooldown
local function ToggleNoCooldown()
    states.nocooldown = not states.nocooldown
    if states.nocooldown then
        if exists(getgc) then
            safeCall(function()
                for _, obj in ipairs(getgc(true)) do
                    if type(obj) == "table" and rawget(obj, "Cooldown") then
                        rawset(obj, "Cooldown", 0)
                    end
                end
            end)
        else
            warn("[ExecutiveSuite] getgc not available; NoCooldown skipped.")
        end
    end
end

-- Auto Collect
local function ToggleAutoCollect()
    states.autocollect = not states.autocollect
    if states.autocollect then
        connections.autocollect = task.spawn(function()
            while states.autocollect do
                if exists(fireclickdetector) then
                    for _, item in ipairs(workspace:GetChildren()) do
                        local cd = item:FindFirstChildOfClass("ClickDetector")
                        if cd and (item.Name:find("Coin") or item.Name:find("Gem") or item.Name:find("Money")) then
                            safeCall(fireclickdetector, cd)
                        end
                    end
                end
                task.wait(0.5)
            end
        end)
    else
        if connections.autocollect then task.cancel(connections.autocollect) end
    end
end

-- Auto Tap
local function ToggleAutoTap()
    states.autotap = not states.autotap
    if states.autotap then
        connections.autotap = task.spawn(function()
            while states.autotap do
                safeCall(function()
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                end)
                task.wait(0.1)
            end
        end)
    else
        if connections.autotap then task.cancel(connections.autotap) end
    end
end

-- Hide UI
local function ToggleHideUI()
    states.hideui = not states.hideui
    local CoreG = CoreGui
    if states.hideui then
        savedGuiEnabled = {}
        for _, gui in ipairs(CoreG:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Name ~= ScreenGui.Name then
                savedGuiEnabled[gui] = gui.Enabled
                gui.Enabled = false
            end
        end
        local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if playerGui then
            for _, g in ipairs(playerGui:GetChildren()) do
                if g:IsA("ScreenGui") then
                    savedGuiEnabled[g] = g.Enabled
                    g.Enabled = false
                end
            end
        end
    else
        for gui, was in pairs(savedGuiEnabled) do
            if gui and gui.Parent then gui.Enabled = was end
        end
        savedGuiEnabled = {}
    end
end

-- FPS Boost
local function ToggleFPSBoost()
    states.fpsboost = not states.fpsboost
    if states.fpsboost then
        safeCall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
    else
        safeCall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
        Lighting.GlobalShadows = true
        Lighting.EnvironmentDiffuseScale = 1
        Lighting.EnvironmentSpecularScale = 1
    end
end

-- Unlock FPS
local function ToggleUnlockFPS()
    states.unlockfps = not states.unlockfps
    if states.unlockfps then
        if exists(setfpscap) then safeCall(setfpscap, 999) else warn("[ExecutiveSuite] setfpscap not available.") end
    else
        if exists(setfpscap) then safeCall(setfpscap, 60) end
    end
end

-- Trails
local function RemoveTrails()
    if trailObjects then
        for _, obj in pairs(trailObjects) do
            if typeof(obj) == "Instance" and obj.Destroy then obj:Destroy() end
        end
        trailObjects = nil
    end
end

local function CreateTrailsForChar(char)
    RemoveTrails()
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(-0.5, -0.8, 0); a0.Parent = hrp
    local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0.5, -0.8, 0); a1.Parent = hrp
    local tr = Instance.new("Trail")
    tr.Attachment0 = a0
    tr.Attachment1 = a1
    tr.Color = ColorSequence.new(colors.accent)
    tr.LightEmission = 0.7
    tr.Lifetime = 1.2
    tr.MinLength = 0.05
    tr.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0.0, 0.0),
        NumberSequenceKeypoint.new(1.0, 1.0)
    })
    tr.Enabled = true
    tr.Parent = hrp
    trailObjects = {A0=a0, A1=a1, Trail=tr}
end

local function ToggleTrails()
    states.trails = not states.trails
    if states.trails then
        local char = LocalPlayer.Character
        if char then CreateTrailsForChar(char) end
    else
        RemoveTrails()
    end
    SetToggleVisual("trails", states.trails)
end

-- ESP
local function thicknessToTransparency(th)
    th = math.clamp(th, 1, 5)
    local t = 0.9 - (th-1) * (0.75/4)
    return math.clamp(t, 0.15, 0.9)
end

local function RefreshESPVisuals()
    for _, hl in pairs(espObjects) do
        if hl and hl.Parent then
            hl.OutlineColor = espColor
            hl.OutlineTransparency = thicknessToTransparency(espThickness)
            hl.FillTransparency = 1
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        end
    end
end

local function CreateESPForChar(player, char)
    if not states.esp then return end
    if not char then return end
    local hl = espObjects[player]
    if hl then hl:Destroy() end
    hl = Instance.new("Highlight")
    hl.Adornee = char
    hl.OutlineColor = espColor
    hl.OutlineTransparency = thicknessToTransparency(espThickness)
    hl.FillTransparency = 1
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = UIRefs.ScreenGui
    espObjects[player] = hl
end

local function ApplyESPToPlayer(player)
    if player == LocalPlayer then return end
    if not states.esp then return end
    local function hookChar(char) CreateESPForChar(player, char) end
    if player.Character then hookChar(player.Character) end
    if espConns[player] and espConns[player].charAdded then espConns[player].charAdded:Disconnect() end
    espConns[player] = espConns[player] or {}
    espConns[player].charAdded = player.CharacterAdded:Connect(hookChar)
end

local function RemoveESPForPlayer(player)
    if espConns[player] and espConns[player].charAdded then espConns[player].charAdded:Disconnect() end
    espConns[player] = nil
    if espObjects[player] then espObjects[player]:Destroy(); espObjects[player] = nil end
end

local function ToggleESP()
    states.esp = not states.esp
    if states.esp then
        for _, p in ipairs(Players:GetPlayers()) do ApplyESPToPlayer(p) end
        if not connections.espAdded then
            connections.espAdded = Players.PlayerAdded:Connect(function(p)
                task.wait(0.2)
                ApplyESPToPlayer(p)
            end)
        end
        if not connections.espRemoving then
            connections.espRemoving = Players.PlayerRemoving:Connect(function(p) RemoveESPForPlayer(p) end)
        end
    else
        if connections.espAdded then connections.espAdded:Disconnect(); connections.espAdded=nil end
        if connections.espRemoving then connections.espRemoving:Disconnect(); connections.espRemoving=nil end
        for p,_ in pairs(espObjects) do RemoveESPForPlayer(p) end
    end
    SetToggleVisual("esp", states.esp)
end

-- ============ Extra actions (Main/Settings) ============

local function Heal()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = hum.MaxHealth end
end

local function ResetCharacter()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
end

local function MoveUp(studs)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = hrp.CFrame + Vector3.new(0, studs, 0) end
end

local function MoveForward(studs)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local cam = workspace.CurrentCamera
    if hrp and cam then hrp.CFrame = hrp.CFrame + cam.CFrame.LookVector * studs end
end

local function SitToggle()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.Sit = not hum.Sit end
end

local function Ragdoll(seconds)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.PlatformStand = true
        task.delay(seconds or 3, function() if hum then hum.PlatformStand = false end end)
    end
end

-- Config helpers
local function Copy(text)
    if exists(setclipboard) then
        setclipboard(text)
        print("[ExecutiveSuite] Copied: " .. text)
    else
        warn("[ExecutiveSuite] setclipboard unavailable.")
    end
end

local function UIScaleDelta(delta)
    if UIRefs.UIScale then
        UIRefs.UIScale.Scale = math.clamp(UIRefs.UIScale.Scale + delta, 0.7, 1.6)
    end
end

local function ToggleBlurOnOff()
    if UIRefs.Blur then UIRefs.Blur.Enabled = not UIRefs.Blur.Enabled end
end

-- Forward declares to use in LoadConfig
local SwitchTab
local function BuildTabs() end
local function RebuildAllUI() end

-- Toggle setter for Load/Reset
local ToggleMap = {
    fly = ToggleFly, fullbright = ToggleFullbright, speed = ToggleSpeed, jumppower = ToggleJumpPower,
    infjump = ToggleInfJump, antiafk = ToggleAntiAfk, xray = ToggleXRay, nofog = ToggleNoFog,
    clicktp = ToggleClickTP, antikick = ToggleAntiKick, nocooldown = ToggleNoCooldown,
    autocollect = ToggleAutoCollect, autotap = ToggleAutoTap, hideui = ToggleHideUI,
    fpsboost = ToggleFPSBoost, unlockfps = ToggleUnlockFPS, trails = ToggleTrails, esp = ToggleESP
}

local function SetToggleState(id, desired)
    if id == "noclip" then
        states.noclip = desired
        UpdateNoclip()
        SetToggleVisual("noclip", desired)
        return
    end
    if id == "sprint" then
        states.sprint = desired
        SetToggleVisual("sprint", desired)
        return
    end
    if id == "sprintui" then
        states.sprintButtonVisible = desired
        if UIRefs.SprintFloat then UIRefs.SprintFloat.Visible = desired else
            -- will be created later if needed
        end
        SetToggleVisual("sprintui", desired)
        return
    end
    local fn = ToggleMap[id]
    if fn then
        if states[id] ~= desired then fn() end
        SetToggleVisual(id, desired)
    end
end

local function SaveConfig()
    local sliderValues = {}
    for id, s in pairs(UIRefs.Sliders) do
        sliderValues[id] = s.Get()
    end
    local data = {
        states = states,
        sliders = sliderValues,
        theme = currentTheme,
        language = currentLanguage,
        esp = {r = math.floor(espColor.R*255), g = math.floor(espColor.G*255), b = math.floor(espColor.B*255), thickness = espThickness},
        uiScale = UIRefs.UIScale and UIRefs.UIScale.Scale or 1,
        blur = UIRefs.Blur and UIRefs.Blur.Enabled or false,
        mainPos = {x = UIRefs.MainContainer.Position.X.Offset, y = UIRefs.MainContainer.Position.Y.Offset}
    }
    local json = HttpService:JSONEncode(data)
    if exists(writefile) then
        local ok, err = pcall(function() writefile(configFile, json) end)
        if ok then print("[ExecutiveSuite] Config saved to " .. configFile) else warn("[ExecutiveSuite] writefile error: ", err) end
    else
        if exists(setclipboard) then setclipboard(json); print("[ExecutiveSuite] JSON config copied to clipboard (writefile unavailable).") end
    end
end

local function LoadConfig()
    if not (exists(isfile) and exists(readfile) and isfile(configFile)) then
        warn("[ExecutiveSuite] Config file not found or readfile unavailable.")
        return
    end
    local ok, content = pcall(readfile, configFile)
    if not ok then warn("[ExecutiveSuite] readfile error: ", content) return end
    local ok2, data = pcall(function() return HttpService:JSONDecode(content) end)
    if not ok2 then warn("[ExecutiveSuite] JSON decode error: ", data) return end
    -- theme/language pre-apply (will rebuild)
    if data.theme and Themes[data.theme] then
        currentTheme = data.theme
        colors = Themes[currentTheme]
    end
    if data.language and Translations[data.language] then
        currentLanguage = data.language
    end
    -- UI scale / blur / pos
    if data.uiScale and UIRefs.UIScale then UIRefs.UIScale.Scale = data.uiScale end
    if data.blur ~= nil and UIRefs.Blur then UIRefs.Blur.Enabled = data.blur end
    if data.mainPos then
        UIRefs.MainContainer.Position = UDim2.new(0, data.mainPos.x or 30, 0, data.mainPos.y or 30)
    end
    -- sliders
    if data.sliders then
        for id, v in pairs(data.sliders) do
            if UIRefs.Sliders[id] then UIRefs.Sliders[id].Set(v) end
        end
    end
    -- esp
    if data.esp then
        espColor = Color3.fromRGB(data.esp.r or 0, data.esp.g or 0, data.esp.b or 0)
        espThickness = data.esp.thickness or espThickness
        RefreshESPVisuals()
    end
    -- states
    if data.states then
        for id, v in pairs(data.states) do
            if type(v) == "boolean" then SetToggleState(id, v) end
        end
    end
    -- Rebuild to reflect theme/language text/colors
    RebuildAllUI()
    print("[ExecutiveSuite] Config loaded.")
end

local function ResetSettings()
    local ids = {"fly","noclip","fullbright","speed","jumppower","infjump","antiafk","xray","nofog","clicktp","antikick","nocooldown","autocollect","autotap","hideui","fpsboost","unlockfps","trails","esp","sprint"}
    for _, id in ipairs(ids) do SetToggleState(id, false) end
    SetToggleState("sprintui", true)
    -- sliders defaults
    if UIRefs.Sliders.walkSpeedSlider then UIRefs.Sliders.walkSpeedSlider.Set(16) end
    baseWalkSpeed = 16
    if UIRefs.Sliders.jumpPowerSlider then UIRefs.Sliders.jumpPowerSlider.Set(50) end
    currentJumpPower = 50
    if UIRefs.Sliders.flySpeedSlider then UIRefs.Sliders.flySpeedSlider.Set(60) end
    flySpeed = 60
    if UIRefs.Sliders.fovSlider then
        local cam = workspace.CurrentCamera
        UIRefs.Sliders.fovSlider.Set(cam and cam.FieldOfView or 70)
    end
    if UIRefs.Sliders.stepHeightSlider then UIRefs.Sliders.stepHeightSlider.Set(2) end
    if UIRefs.Sliders.gravitySlider then UIRefs.Sliders.gravitySlider.Set(196) end
    -- esp reset
    espColor = colors.accent
    if UIRefs.Sliders.espR then UIRefs.Sliders.espR.Set(math.floor(espColor.R*255)) end
    if UIRefs.Sliders.espG then UIRefs.Sliders.espG.Set(math.floor(espColor.G*255)) end
    if UIRefs.Sliders.espB then UIRefs.Sliders.espB.Set(math.floor(espColor.B*255)) end
    if UIRefs.Sliders.espTh then UIRefs.Sliders.espTh.Set(3) end
    espThickness = 3
    -- UI
    if UIRefs.UIScale then UIRefs.UIScale.Scale = 1 end
    if UIRefs.Blur then UIRefs.Blur.Enabled = true end
    UIRefs.MainContainer.Position = UDim2.new(0,30,0,30)
    print("[ExecutiveSuite] Settings reset.")
end

-- Sprint Floating Button
local function CreateSprintButton()
    if UIRefs.SprintFloat and UIRefs.SprintFloat.Parent then
        UIRefs.SprintFloat.Visible = states.sprintButtonVisible
        return
    end
    local btn = Instance.new("TextButton")
    btn.Name = "SprintFloat"
    btn.Size = UDim2.new(0, 46, 0, 46)
    btn.Position = UDim2.new(1, -80, 1, -90)
    btn.BackgroundColor3 = Color3.fromRGB(30, 36, 48)
    btn.AutoButtonColor = false
    btn.Text = ""
    btn.ZIndex = 50
    btn.Parent = UIRefs.ScreenGui

    local cr = Instance.new("UICorner"); cr.CornerRadius = UDim.new(1,0); cr.Parent = btn
    local st = Instance.new("UIStroke"); st.Thickness = 1; st.Color = colors.secondary; st.Transparency=0.3; st.Parent = btn

    local icon = Instance.new("ImageLabel")
    icon.BackgroundTransparency = 1
    icon.AnchorPoint = Vector2.new(0.5, 0.5)
    icon.Position = UDim2.new(0.5,0,0.5,0)
    icon.Size = UDim2.new(0, 22, 0, 22)
    icon.Image = "rbxassetid://7072719065"
    icon.ImageColor3 = colors.text
    icon.ZIndex = 51
    icon.Parent = btn

    local function updateVisual()
        TweenService:Create(btn, TweenInfo.new(0.2), {
            BackgroundColor3 = states.sprintButtonOn and colors.success or Color3.fromRGB(30,36,48)
        }):Play()
    end
    updateVisual()

    local dragging = false
    local dragStart, startPos
    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = btn.Position
        end
    end)
    btn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    btn.MouseButton1Click:Connect(function()
        states.sprintButtonOn = not states.sprintButtonOn
        updateVisual()
    end)

    btn.Visible = states.sprintButtonVisible
    UIRefs.SprintFloat = btn
end

-- ============ Tabs & UI Elements ============

local TabButtons = {}
UIRefs.TabButtons = TabButtons

local function CreateUIElements()
    UIRefs.Toggles = {}
    UIRefs.Sliders = {}
    for _, c in ipairs(ContentFrame:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end

    -- Sections
    local MainSections = { CreateSection(T("Sections").Character) }
    local VisualSections = { CreateSection(T("Sections").VisualEffects) }
    local PlayerSections = { CreateSection(T("Sections").Utilities) }
    local ServerSections = { CreateSection(T("Sections").ServerFunctions) }
    local SettingsSections = { CreateSection(T("Sections").Settings) }

    UIRefs.Sections = {
        [T("Tabs")[1]] = MainSections,
        [T("Tabs")[2]] = VisualSections,
        [T("Tabs")[3]] = PlayerSections,
        [T("Tabs")[4]] = ServerSections,
        [T("Tabs")[5]] = SettingsSections
    }

    for _, list in pairs(UIRefs.Sections) do
        for _, s in ipairs(list) do s.Visible = false end
    end

    -- Main toggles
    local flyBtn = select(1, CreateToggle("fly", T("Toggles").Fly.Name, T("Toggles").Fly.Desc, "rbxassetid://10734947620", MainSections[1]))
    local noclipBtn = select(1, CreateToggle("noclip", T("Toggles").NoClip.Name, T("Toggles").NoClip.Desc, "rbxassetid://10734948980", MainSections[1]))
    local speedBtn = select(1, CreateToggle("speed", T("Toggles").Speed.Name, T("Toggles").Speed.Desc, "rbxassetid://10734949280", MainSections[1]))
    local jpBtn = select(1, CreateToggle("jumppower", T("Toggles").JumpPower.Name, T("Toggles").JumpPower.Desc, "rbxassetid://10734948080", MainSections[1]))

    -- Extra Main buttons
    local healBtn = select(1, CreateButton("Хил", "Восстановить здоровье", "rbxassetid://10734949280", MainSections[1]))
    local resetBtn = select(1, CreateButton("Ресет персонажа", "Перезапустить персонажа", "rbxassetid://10734948680", MainSections[1]))
    local up10Btn = select(1, CreateButton("ТП вверх +10", "Поднять на 10 студов", "rbxassetid://10734949280", MainSections[1]))
    local fwd10Btn = select(1, CreateButton("ТП вперёд +10", "Передвинуться вперёд", "rbxassetid://10734949280", MainSections[1]))
    local sitBtn = select(1, CreateButton("Сесть/Встать", "Переключить сидение", "rbxassetid://10734948680", MainSections[1]))
    local ragBtn = select(1, CreateButton("Рэгдолл 3с", "Упасть на 3 секунды", "rbxassetid://10734951820", MainSections[1]))

    -- Visual
    local fbBtn = select(1, CreateToggle("fullbright", T("Toggles").FullBright.Name, T("Toggles").FullBright.Desc, "rbxassetid://10734951040", VisualSections[1]))
    local xrBtn = select(1, CreateToggle("xray", T("Toggles").XRay.Name, T("Toggles").XRay.Desc, "rbxassetid://10734951820", VisualSections[1]))
    local nfBtn = select(1, CreateToggle("nofog", T("Toggles").NoFog.Name, T("Toggles").NoFog.Desc, "rbxassetid://10734948680", VisualSections[1]))
    local espBtn = select(1, CreateToggle("esp", T("Toggles").Esp.Name, T("Toggles").Esp.Desc, "rbxassetid://10734951820", VisualSections[1]))

    local dayButton = select(1, CreateButton(T("Toggles").DayTime.Name, T("Toggles").DayTime.Desc, "rbxassetid://10734949280", VisualSections[1]))
    local nightButton = select(1, CreateButton(T("Toggles").NightTime.Name, T("Toggles").NightTime.Desc, "rbxassetid://10734948680", VisualSections[1]))

    -- ESP sliders: RGB + thickness
    CreateSlider("espR", "ESP R", 0, 255, math.floor(espColor.R*255), "", VisualSections[1], function(v)
        espColor = Color3.fromRGB(v, math.floor(espColor.G*255), math.floor(espColor.B*255))
        RefreshESPVisuals()
    end)
    CreateSlider("espG", "ESP G", 0, 255, math.floor(espColor.G*255), "", VisualSections[1], function(v)
        espColor = Color3.fromRGB(math.floor(espColor.R*255), v, math.floor(espColor.B*255))
        RefreshESPVisuals()
    end)
    CreateSlider("espB", "ESP B", 0, 255, math.floor(espColor.B*255), "", VisualSections[1], function(v)
        espColor = Color3.fromRGB(math.floor(espColor.R*255), math.floor(espColor.G*255), v)
        RefreshESPVisuals()
    end)
    CreateSlider("espTh", (currentLanguage=="Russian" and "ESP Толщина" or "ESP Thickness"), 1, 5, espThickness, "x", VisualSections[1], function(v)
        espThickness = v
        RefreshESPVisuals()
    end)

    -- Player toggles
    local ijBtn = select(1, CreateToggle("infjump", T("Toggles").InfJump.Name, T("Toggles").InfJump.Desc, "rbxassetid://10734948080", PlayerSections[1]))
    local aafkBtn = select(1, CreateToggle("antiafk", T("Toggles").AntiAfk.Name, T("Toggles").AntiAfk.Desc, "rbxassetid://10734948680", PlayerSections[1]))
    local ctpBtn = select(1, CreateToggle("clicktp", T("Toggles").ClickTP.Name, T("Toggles").ClickTP.Desc, "rbxassetid://10734949280", PlayerSections[1]))
    local akBtn = select(1, CreateToggle("antikick", T("Toggles").AntiKick.Name, T("Toggles").AntiKick.Desc, "rbxassetid://10734951820", PlayerSections[1]))
    local nocdBtn = select(1, CreateToggle("nocooldown", T("Toggles").NoCooldown.Name, T("Toggles").NoCooldown.Desc, "rbxassetid://10734948680", PlayerSections[1]))
    local acBtn = select(1, CreateToggle("autocollect", T("Toggles").AutoCollect.Name, T("Toggles").AutoCollect.Desc, "rbxassetid://10734949280", PlayerSections[1]))
    local atBtn = select(1, CreateToggle("autotap", T("Toggles").AutoTap.Name, T("Toggles").AutoTap.Desc, "rbxassetid://10734951820", PlayerSections[1]))
    local huiBtn = select(1, CreateToggle("hideui", T("Toggles").HideUI.Name, T("Toggles").HideUI.Desc, "rbxassetid://10734948680", PlayerSections[1]))
    local fpsbBtn = select(1, CreateToggle("fpsboost", T("Toggles").FPSBoost.Name, T("Toggles").FPSBoost.Desc, "rbxassetid://10734949280", PlayerSections[1]))
    local ucfpsBtn = select(1, CreateToggle("unlockfps", T("Toggles").UnlockFPS.Name, T("Toggles").UnlockFPS.Desc, "rbxassetid://10734951820", PlayerSections[1]))

    -- New: Trails + Sprint button toggle
    local trailsBtn = select(1, CreateToggle("trails", T("Toggles").Trails.Name, T("Toggles").Trails.Desc, "rbxassetid://10734949280", PlayerSections[1]))
    local sprintUIToggle = select(1, CreateToggle("sprintui", T("Toggles").SprintBtn.Name, T("Toggles").SprintBtn.Desc, "rbxassetid://10734949280", PlayerSections[1]))

    -- New: Sprint (Shift) + sliders
    local sprintToggle = select(1, CreateToggle("sprint", (currentLanguage=="Russian" and "Спринт (Shift)" or "Sprint (Shift)"), (currentLanguage=="Russian" and "Зажмите Shift или кнопку" or "Hold Shift or press button"), "rbxassetid://10734949280", PlayerSections[1]))
    local sprintSpeed = 36
    CreateSlider("sprintSpeedSlider", (currentLanguage=="Russian" and "Скорость спринта" or "Sprint Speed"), 16, 100, sprintSpeed, "", PlayerSections[1], function(v)
        sprintSpeed = v
    end)

    -- Base Walk Speed slider
    CreateSlider("walkSpeedSlider", (currentLanguage=="Russian" and "Базовая скорость" or "Base Walk Speed"), 8, 100, baseWalkSpeed, "", PlayerSections[1], function(v)
        baseWalkSpeed = v
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = states.speed and math.max(baseWalkSpeed, 32) or baseWalkSpeed end
        end
    end)

    -- Jump Power slider
    CreateSlider("jumpPowerSlider", (currentLanguage=="Russian" and "Сила прыжка" or "Jump Power"), 20, 200, currentJumpPower, "", PlayerSections[1], function(v)
        currentJumpPower = v
        if states.jumppower then
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                ApplyJumpPowerTo(hum, currentJumpPower)
            end
        end
    end)

    -- Fly speed slider
    CreateSlider("flySpeedSlider", (currentLanguage=="Russian" and "Скорость полёта" or "Fly Speed"), 20, 200, flySpeed, "", PlayerSections[1], function(v)
        flySpeed = v
    end)

    -- FOV
    do
        local cam = workspace.CurrentCamera
        local defaultFOV = cam and cam.FieldOfView or 70
        CreateSlider("fovSlider", "FOV", 55, 120, defaultFOV, "°", PlayerSections[1], function(v)
            local c = workspace.CurrentCamera
            if c then c.FieldOfView = v end
        end)
    end

    -- StepHeight
    local stepHeightValue = 2
    CreateSlider("stepHeightSlider", (currentLanguage=="Russian" and "Высота шага" or "Step Height"), 0, 6, stepHeightValue, "", PlayerSections[1], function(v)
        stepHeightValue = v
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.StepHeight = stepHeightValue end
        end
    end)

    -- Gravity
    local gravityValue = workspace.Gravity
    CreateSlider("gravitySlider", (currentLanguage=="Russian" and "Гравитация (локально)" or "Gravity (local)"), 50, 196, math.floor(gravityValue), "", PlayerSections[1], function(v)
        workspace.Gravity = v
    end)

    -- Server
    local shButton = select(1, CreateButton(T("Toggles").ServerHop.Name, T("Toggles").ServerHop.Desc, "rbxassetid://10734951820", ServerSections[1]))
    local rjButton = select(1, CreateButton(T("Toggles").Rejoin.Name, T("Toggles").Rejoin.Desc, "rbxassetid://10734948680", ServerSections[1]))

    -- TP to player menu
    local tpPlayerBtn = select(1, CreateButton(T("Toggles").TPPlayer.Name, T("Toggles").TPPlayer.Desc, "rbxassetid://10734949280", PlayerSections[1]))

    -- Settings
    local langButton = select(1, CreateButton(T("Toggles").Language.Name, T("Toggles").Language.Desc, "rbxassetid://10734949280", SettingsSections[1]))
    local themeButton = select(1, CreateButton(T("Toggles").UITheme.Name, T("Toggles").UITheme.Desc, "rbxassetid://10734951820", SettingsSections[1]))

    -- Extra Settings buttons
    local saveCfgBtn = select(1, CreateButton("Сохранить конфиг", "Сохранить настройки в файл", "rbxassetid://10734949280", SettingsSections[1]))
    local loadCfgBtn = select(1, CreateButton("Загрузить конфиг", "Загрузить настройки из файла", "rbxassetid://10734949280", SettingsSections[1]))
    local resetAllBtn = select(1, CreateButton("Сброс настроек", "Скинуть все настройки к дефолту", "rbxassetid://10734948680", SettingsSections[1]))
    local resetUIPosBtn = select(1, CreateButton("Сброс позиции UI", "Вернуть окно в угол", "rbxassetid://10734948680", SettingsSections[1]))
    local uiPlusBtn = select(1, CreateButton("UI +", "Увеличить масштаб интерфейса", "rbxassetid://10734951820", SettingsSections[1]))
    local uiMinusBtn = select(1, CreateButton("UI -", "Уменьшить масштаб интерфейса", "rbxassetid://10734951820", SettingsSections[1]))
    local blurBtn = select(1, CreateButton("Blur On/Off", "Переключить размытие фона", "rbxassetid://10734951820", SettingsSections[1]))
    local copyJobBtn = select(1, CreateButton("Скопировать JobId", "Скопировать идентификатор сервера", "rbxassetid://10734949280", SettingsSections[1]))
    local copyPlaceBtn = select(1, CreateButton("Скопировать PlaceId", "Скопировать PlaceId игры", "rbxassetid://10734949280", SettingsSections[1]))

    -- Handlers: Main toggles
    flyBtn.MouseButton1Click:Connect(function() ToggleFly(); SetToggleVisual("fly", states.fly) end)
    noclipBtn.MouseButton1Click:Connect(function() states.noclip = not states.noclip; UpdateNoclip(); SetToggleVisual("noclip", states.noclip) end)
    speedBtn.MouseButton1Click:Connect(function() ToggleSpeed(); SetToggleVisual("speed", states.speed) end)
    jpBtn.MouseButton1Click:Connect(function() ToggleJumpPower() end)

    -- Main extra buttons handlers
    healBtn.MouseButton1Click:Connect(Heal)
    resetBtn.MouseButton1Click:Connect(ResetCharacter)
    up10Btn.MouseButton1Click:Connect(function() MoveUp(10) end)
    fwd10Btn.MouseButton1Click:Connect(function() MoveForward(10) end)
    sitBtn.MouseButton1Click:Connect(SitToggle)
    ragBtn.MouseButton1Click:Connect(function() Ragdoll(3) end)

    -- Visual handlers
    fbBtn.MouseButton1Click:Connect(function() ToggleFullbright(); SetToggleVisual("fullbright", states.fullbright) end)
    xrBtn.MouseButton1Click:Connect(function() ToggleXRay(); SetToggleVisual("xray", states.xray) end)
    nfBtn.MouseButton1Click:Connect(function() ToggleNoFog(); SetToggleVisual("nofog", states.nofog) end)
    espBtn.MouseButton1Click:Connect(ToggleESP)
    dayButton.MouseButton1Click:Connect(SetDayTime)
    nightButton.MouseButton1Click:Connect(SetNightTime)

    -- Player handlers
    ijBtn.MouseButton1Click:Connect(function() ToggleInfJump(); SetToggleVisual("infjump", states.infjump) end)
    aafkBtn.MouseButton1Click:Connect(function() ToggleAntiAfk(); SetToggleVisual("antiafk", states.antiafk) end)
    ctpBtn.MouseButton1Click:Connect(function() ToggleClickTP(); SetToggleVisual("clicktp", states.clicktp) end)
    akBtn.MouseButton1Click:Connect(function() ToggleAntiKick(); SetToggleVisual("antikick", states.antikick) end)
    nocdBtn.MouseButton1Click:Connect(function() ToggleNoCooldown(); SetToggleVisual("nocooldown", states.nocooldown) end)
    acBtn.MouseButton1Click:Connect(function() ToggleAutoCollect(); SetToggleVisual("autocollect", states.autocollect) end)
    atBtn.MouseButton1Click:Connect(function() ToggleAutoTap(); SetToggleVisual("autotap", states.autotap) end)
    huiBtn.MouseButton1Click:Connect(function() ToggleHideUI(); SetToggleVisual("hideui", states.hideui) end)
    fpsbBtn.MouseButton1Click:Connect(function() ToggleFPSBoost(); SetToggleVisual("fpsboost", states.fpsboost) end)
    ucfpsBtn.MouseButton1Click:Connect(function() ToggleUnlockFPS(); SetToggleVisual("unlockfps", states.unlockfps) end)

    trailsBtn.MouseButton1Click:Connect(ToggleTrails)

    sprintUIToggle.MouseButton1Click:Connect(function()
        states.sprintButtonVisible = not states.sprintButtonVisible
        if UIRefs.SprintFloat then UIRefs.SprintFloat.Visible = states.sprintButtonVisible else CreateSprintButton() end
        SetToggleVisual("sprintui", states.sprintButtonVisible)
    end)

    sprintToggle.MouseButton1Click:Connect(function()
        states.sprint = not states.sprint
        SetToggleVisual("sprint", states.sprint)
    end)

    -- Server handlers
    shButton.MouseButton1Click:Connect(function()
        local success, result = pcall(function()
            return HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100"))
        end)
        if success and result and result.data then
            local servers = {}
            for _, server in ipairs(result.data) do
                if server.playing < server.maxPlayers and server.id ~= game.JobId then
                    table.insert(servers, server.id)
                end
            end
            if #servers > 0 then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, servers[math.random(1, #servers)])
            end
        end
    end)
    rjButton.MouseButton1Click:Connect(function() TeleportService:Teleport(game.PlaceId) end)

    -- TP menu
    local function OpenTPMenu()
        local menu = Instance.new("Frame")
        menu.Size = UDim2.new(0, 260, 0, 320)
        menu.Position = UDim2.new(0.5, -130, 0.5, -160)
        menu.BackgroundColor3 = colors.primary
        menu.ZIndex = 100
        menu.Parent = UIRefs.ScreenGui
        local cr = Instance.new("UICorner") cr.CornerRadius = UDim.new(0,10) cr.Parent = menu
        local st = Instance.new("UIStroke") st.Thickness = 1 st.Color = colors.secondary st.Transparency = 0.4 st.Parent = menu

        local title = Instance.new("TextLabel")
        title.Size = UDim2.new(1, -10, 0, 28)
        title.Position = UDim2.new(0, 10, 0, 6)
        title.BackgroundTransparency = 1
        title.Text = (currentLanguage=="Russian" and "Выберите игрока" or "Choose a player")
        title.TextColor3 = colors.text
        title.TextSize = 14
        title.Font = Enum.Font.GothamMedium
        title.ZIndex = 101
        title.Parent = menu

        local listMask = Instance.new("Frame")
        listMask.Size = UDim2.new(1, -20, 1, -50)
        listMask.Position = UDim2.new(0, 10, 0, 40)
        listMask.BackgroundTransparency = 1
        listMask.ClipsDescendants = true
        listMask.ZIndex = 101
        listMask.Parent = menu

        local list = Instance.new("ScrollingFrame")
        list.Size = UDim2.new(1, 0, 1, 0)
        list.BackgroundTransparency = 1
        list.CanvasSize = UDim2.new(0,0,0,0)
        list.AutomaticCanvasSize = Enum.AutomaticSize.Y
        list.ScrollBarThickness = 3
        list.ScrollBarImageColor3 = colors.accent
        list.ZIndex = 101
        list.Parent = listMask

        local layout = Instance.new("UIListLayout")
        layout.Padding = UDim.new(0, 6)
        layout.Parent = list

        local function addPlayerBtn(p)
            if p == LocalPlayer then return end
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, -4, 0, 30)
            b.BackgroundColor3 = colors.secondary
            b.Text = p.Name
            b.TextColor3 = colors.text
            b.TextSize = 14
            b.Font = Enum.Font.Gotham
            b.AutoButtonColor = false
            b.ZIndex = 101
            b.Parent = list
            local cb = Instance.new("UICorner") cb.CornerRadius = UDim.new(0,8) cb.Parent = b
            b.MouseEnter:Connect(function() TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = colors.dark}):Play() end)
            b.MouseLeave:Connect(function() TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = colors.secondary}):Play() end)
            b.MouseButton1Click:Connect(function()
                local myChar = LocalPlayer.Character
                local targetChar = p.Character
                if myChar and targetChar then
                    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
                    local tHRP = targetChar:FindFirstChild("HumanoidRootPart")
                    if myHRP and tHRP then myHRP.CFrame = tHRP.CFrame + Vector3.new(0, 3, 0) end
                end
                menu:Destroy()
            end)
        end

        for _, p in ipairs(Players:GetPlayers()) do addPlayerBtn(p) end
        local addConn = Players.PlayerAdded:Connect(addPlayerBtn)
        local remConn = Players.PlayerRemoving:Connect(function(p)
            for _, child in ipairs(list:GetChildren()) do
                if child:IsA("TextButton") and child.Text == p.Name then child:Destroy() end
            end
        end)

        local closeBtn = Instance.new("TextButton")
        closeBtn.Size = UDim2.new(0, 96, 0, 30)
        closeBtn.Position = UDim2.new(1, -106, 1, -36)
        closeBtn.BackgroundColor3 = colors.accent
        closeBtn.Text = (currentLanguage=="Russian" and "Закрыть" or "Close")
        closeBtn.TextColor3 = colors.text
        closeBtn.TextSize = 12
        closeBtn.Font = Enum.Font.GothamMedium
        closeBtn.ZIndex = 101
        closeBtn.Parent = menu
        local cc = Instance.new("UICorner") cc.CornerRadius = UDim.new(0,8) cc.Parent = closeBtn
        closeBtn.MouseButton1Click:Connect(function()
            addConn:Disconnect(); remConn:Disconnect(); menu:Destroy()
        end)
    end
    tpPlayerBtn.MouseButton1Click:Connect(OpenTPMenu)

    -- Language menu
    langButton.MouseButton1Click:Connect(function()
        local menu = Instance.new("Frame")
        menu.Size = UDim2.new(0, 220, 0, 110)
        menu.Position = UDim2.new(0.5, -110, 0.5, -55)
        menu.BackgroundColor3 = colors.primary
        menu.ZIndex = 100
        menu.Parent = UIRefs.ScreenGui

        local cr = Instance.new("UICorner") cr.CornerRadius = UDim.new(0,10) cr.Parent = menu
        local st = Instance.new("UIStroke") st.Thickness=1 st.Color=colors.secondary st.Transparency=0.4 st.Parent = menu

        local title = Instance.new("TextLabel")
        title.Size = UDim2.new(1,0,0,28)
        title.BackgroundTransparency = 1
        title.Text = "Choose language"
        title.TextColor3 = colors.text
        title.TextSize = 14
        title.Font = Enum.Font.GothamMedium
        title.ZIndex = 101
        title.Parent = menu

        local ru = Instance.new("TextButton")
        ru.Size = UDim2.new(1,-20,0,30)
        ru.Position = UDim2.new(0,10,0,36)
        ru.BackgroundColor3 = colors.accent
        ru.Text = "Русский"
        ru.TextColor3 = colors.text
        ru.Font = Enum.Font.GothamMedium
        ru.TextSize = 14
        ru.ZIndex = 101
        ru.Parent = menu
        local ruC = Instance.new("UICorner") ruC.CornerRadius = UDim.new(0,8) ruC.Parent = ru

        local en = ru:Clone()
        en.Text = "English"
        en.Position = UDim2.new(0,10,0,74)
        en.Parent = menu

        local function rebuild(lang)
            currentLanguage = lang
            Title.Text = T("Title")
            Subtitle.Text = T("Subtitle")
            RebuildAllUI()
        end

        ru.MouseButton1Click:Connect(function() rebuild("Russian"); menu:Destroy() end)
        en.MouseButton1Click:Connect(function() rebuild("English"); menu:Destroy() end)
    end)

    -- Theme cycle
    local function ApplyTheme()
        MainContainer.BackgroundColor3 = colors.primary
        Header.BackgroundColor3 = colors.secondary
        Title.TextColor3 = colors.text
        Subtitle.TextColor3 = colors.subtext
        ContentFrame.ScrollBarImageColor3 = colors.accent
        for id, ref in pairs(UIRefs.Toggles) do
            if ref.Frame then ref.Frame.BackgroundColor3 = colors.secondary end
            SetToggleVisual(id, states[id])
        end
        for _, slider in pairs(UIRefs.Sliders) do
            if slider.Frame then slider.Frame.BackgroundColor3 = colors.secondary end
        end
        if UIRefs.SprintFloat then UIRefs.SprintFloat.Visible = states.sprintButtonVisible else CreateSprintButton() end
    end

    themeButton.MouseButton1Click:Connect(function()
        if currentTheme == "Dark" then
            currentTheme = "Light"
        elseif currentTheme == "Light" then
            currentTheme = "Blue"
        else
            currentTheme = "Dark"
        end
        colors = Themes[currentTheme]
        ApplyTheme()
    end)

    -- Settings extra handlers
    saveCfgBtn.MouseButton1Click:Connect(SaveConfig)
    loadCfgBtn.MouseButton1Click:Connect(LoadConfig)
    resetAllBtn.MouseButton1Click:Connect(ResetSettings)
    resetUIPosBtn.MouseButton1Click:Connect(function() UIRefs.MainContainer.Position = UDim2.new(0,30,0,30) end)
    uiPlusBtn.MouseButton1Click:Connect(function() UIScaleDelta(0.1) end)
    uiMinusBtn.MouseButton1Click:Connect(function() UIScaleDelta(-0.1) end)
    blurBtn.MouseButton1Click:Connect(ToggleBlurOnOff)
    copyJobBtn.MouseButton1Click:Connect(function() Copy(tostring(game.JobId)) end)
    copyPlaceBtn.MouseButton1Click:Connect(function() Copy(tostring(game.PlaceId)) end)

    -- Sprint logic
    if connections.sprintHB then connections.sprintHB:Disconnect() end
    connections.sprintHB = RunService.Heartbeat:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local base = states.speed and math.max(baseWalkSpeed, 32) or baseWalkSpeed
        local sprintPressed = UIS:IsKeyDown(Enum.KeyCode.LeftShift) or states.sprintButtonOn
        if states.sprint and sprintPressed then
            base = math.max(base, UIRefs.Sliders.sprintSpeedSlider and UIRefs.Sliders.sprintSpeedSlider.Get() or 36)
        end
        if hum.WalkSpeed ~= base then hum.WalkSpeed = base end
    end)

    -- floating sprint btn
    CreateSprintButton()
end

-- Switch tabs
function SwitchTab(tabName)
    for _, list in pairs(UIRefs.Sections) do
        for _, s in ipairs(list) do s.Visible = false end
    end
    local list = UIRefs.Sections[tabName]
    if list then for _, s in ipairs(list) do s.Visible = true end end
    for name, button in pairs(UIRefs.TabButtons) do
        if name == tabName then
            TweenService:Create(button, TweenInfo.new(0.2), {BackgroundTransparency = 0.6, TextColor3 = colors.text}):Play()
        else
            TweenService:Create(button, TweenInfo.new(0.2), {BackgroundTransparency = 0.8, TextColor3 = colors.subtext}):Play()
        end
    end
end

-- Build tabs helper
function BuildTabs()
    for _, child in ipairs(UIRefs.TabContainer:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    UIRefs.TabButtons = {}
    for i, tabName in ipairs(T("Tabs")) do
        local TabButton = Instance.new("TextButton")
        TabButton.Name = tabName .. "Tab"
        TabButton.Size = UDim2.new(0.2, -5, 1, 0)
        TabButton.Position = UDim2.new((i-1) * 0.2, 0, 0, 0)
        TabButton.BackgroundColor3 = colors.secondary
        TabButton.BackgroundTransparency = 0.8
        TabButton.Text = tabName
        TabButton.TextColor3 = colors.subtext
        TabButton.TextSize = 12
        TabButton.Font = Enum.Font.GothamMedium
        TabButton.ZIndex = 11
        TabButton.Parent = UIRefs.TabContainer

        local TabCorner = Instance.new("UICorner") TabCorner.CornerRadius = UDim.new(0, 8) TabCorner.Parent = TabButton

        UIRefs.TabButtons[tabName] = TabButton
        TabButton.MouseButton1Click:Connect(function() SwitchTab(tabName) end)
    end
end

-- Rebuild all UI (language/theme changes or config load)
function RebuildAllUI()
    CreateUIElements()
    BuildTabs()
    SwitchTab(T("Tabs")[1])
end

-- Initial build
CreateUIElements()
BuildTabs()
SwitchTab(T("Tabs")[1])

-- Dragging
do
    local dragging, dragInput, dragStart, startPos = false
    UIRefs.Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true; dragStart = input.Position; startPos = UIRefs.MainContainer.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UIRefs.Header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            UIRefs.MainContainer.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- Appear animation
UIRefs.MainContainer.Position = UDim2.new(0, 30, 0, -600)
TweenService:Create(UIRefs.MainContainer, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    Position = UDim2.new(0, 30, 0, 30)
}):Play()

-- Close / Minimize
CloseButton.MouseButton1Click:Connect(function()
    TweenService:Create(UIRefs.MainContainer, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 30, 0, -600)
    }):Play()
    task.wait(0.42)
    if UIRefs.Blur then UIRefs.Blur:Destroy() end
    ScreenGui:Destroy()
end)

local isMinimized = false
MinimizeButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    local target = isMinimized and UDim2.new(0, 360, 0, 54) or UDim2.new(0, 360, 0, 520)
    TweenService:Create(UIRefs.MainContainer, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = target}):Play()
end)

-- Character handling
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.2)
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = states.speed and math.max(baseWalkSpeed, 32) or baseWalkSpeed
        if states.jumppower then ApplyJumpPowerTo(hum, currentJumpPower) end
        local s = UIRefs.Sliders and UIRefs.Sliders.stepHeightSlider
        if s then hum.StepHeight = s.Get() end
    end
    if states.fly then
        states.fly = false
        if connections.fly then connections.fly:Disconnect() end
        if flyBV then flyBV:Destroy() flyBV=nil end
        if flyBG then flyBG:Destroy() flyBG=nil end
        SetToggleVisual("fly", false)
    end
    if states.trails then CreateTrailsForChar(char) end
end)

-- Hotkey: RightShift show/hide
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        local hidden = UIRefs.MainContainer.Position.Y.Offset < 0
        if hidden then
            UIRefs.MainContainer.Position = UDim2.new(0, 30, 0, -600)
            TweenService:Create(UIRefs.MainContainer, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {
                Position = UDim2.new(0, 30, 0, 30)
            }):Play()
            if UIRefs.Blur then UIRefs.Blur.Enabled = true end
        else
            TweenService:Create(UIRefs.MainContainer, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {
                Position = UDim2.new(0, 30, 0, -600)
            }):Play()
            if UIRefs.Blur then UIRefs.Blur.Enabled = false end
        end
    end
end)
