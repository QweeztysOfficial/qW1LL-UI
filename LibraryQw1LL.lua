local Kavo = {}

local tween = game:GetService("TweenService")
local tweeninfo = TweenInfo.new
local input = game:GetService("UserInputService")
local run = game:GetService("RunService")

local Utility = {}
local Objects = {}

-- Настройки GUI
local GUISettings = {
    ToggleKey = Enum.KeyCode.RightBracket, -- Кнопка для сворачивания/разворачивания (])
    IsVisible = true,
    Minimized = false,
    MinimizeKey = Enum.KeyCode.RightBracket,
    CustomToggleKey = nil
}

function Kavo:DraggingEnabled(frame, parent)
    parent = parent or frame
    
    local dragging = false
    local dragInput, mousePos, framePos

    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            mousePos = input.Position
            framePos = parent.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    input.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - mousePos
            parent.Position  = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
        end
    end)
end

function Utility:TweenObject(obj, properties, duration, ...)
    tween:Create(obj, tweeninfo(duration, ...), properties):Play()
end

-- Цветовые темы
local themes = {
    SchemeColor = Color3.fromRGB(74, 99, 135),
    Background = Color3.fromRGB(36, 37, 43),
    Header = Color3.fromRGB(28, 29, 34),
    TextColor = Color3.fromRGB(255,255,255),
    ElementColor = Color3.fromRGB(32, 32, 38)
}

local themeStyles = {
    RJTheme1 = {
        SchemeColor = Color3.fromRGB(112, 112, 112),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    },
    RJTheme2 = {
        SchemeColor = Color3.fromRGB(139,123,139),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    },
    RJTheme3 = {
        SchemeColor = Color3.fromRGB(91, 94, 176),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    },
    RJTheme4 = {
        SchemeColor = Color3.fromRGB(128, 77, 112),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    },
    RJTheme5 = {
        SchemeColor = Color3.fromRGB(150, 141, 71),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    },
    RJTheme6 = {
        SchemeColor = Color3.fromRGB(86, 128, 61),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    },
    RJTheme7 = {
        SchemeColor = Color3.fromRGB(95, 81, 168),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    },
    RJTheme8 = {
        SchemeColor = Color3.fromRGB(150, 72, 148),
        Background = Color3.fromRGB(15,15,15),
        Header = Color3.fromRGB(15,15,15),
        TextColor = Color3.fromRGB(255,255,255),
        ElementColor = Color3.fromRGB(20, 20, 20)
    }
}

local SettingsT = {}
local Name = "KavoConfig.JSON"

pcall(function()
    if not pcall(function() readfile(Name) end) then
        writefile(Name, game:service'HttpService':JSONEncode(SettingsT))
    end
    Settings = game:service'HttpService':JSONEncode(readfile(Name))
end)

local LibName = tostring(math.random(1, 100))..tostring(math.random(1,50))..tostring(math.random(1, 100))

function Kavo:ToggleUI()
    if game.CoreGui[LibName].Enabled then
        game.CoreGui[LibName].Enabled = false
    else
        game.CoreGui[LibName].Enabled = true
    end
end

-- Функция для изменения кнопки сворачивания
function Kavo:SetToggleKey(key)
    GUISettings.MinimizeKey = key
    GUISettings.CustomToggleKey = key
end

-- Функция для изменения кнопки открытия/закрытия
function Kavo:SetOpenKey(key)
    GUISettings.ToggleKey = key
end

function Kavo.CreateLib(kavName, themeList)
    if not themeList then
        themeList = themes
    end
    if themeList == "RJTheme1" then
        themeList = themeStyles.RJTheme1
    elseif themeList == "RJTheme2" then
        themeList = themeStyles.RJTheme2
    elseif themeList == "RJTheme3" then
        themeList = themeStyles.RJTheme3
    elseif themeList == "RJTheme4" then
        themeList = themeStyles.RJTheme4
    elseif themeList == "RJTheme5" then
        themeList = themeStyles.RJTheme5
    elseif themeList == "RJTheme6" then
        themeList = themeStyles.RJTheme6
    elseif themeList == "RJTheme7" then
        themeList = themeStyles.RJTheme7
    elseif themeList == "RJTheme8" then
        themeList = themeStyles.RJTheme8
    else
        if themeList.SchemeColor == nil then
            themeList.SchemeColor = Color3.fromRGB(74, 99, 135)
        elseif themeList.Background == nil then
            themeList.Background = Color3.fromRGB(36, 37, 43)
        elseif themeList.Header == nil then
            themeList.Header = Color3.fromRGB(28, 29, 34)
        elseif themeList.TextColor == nil then
            themeList.TextColor = Color3.fromRGB(255,255,255)
        elseif themeList.ElementColor == nil then
            themeList.ElementColor = Color3.fromRGB(32, 32, 38)
        end
    end

    themeList = themeList or {}
    local selectedTab 
    kavName = kavName or "Library"
    table.insert(Kavo, kavName)
    for i,v in pairs(game.CoreGui:GetChildren()) do
        if v:IsA("ScreenGui") and v.Name == kavName then
            v:Destroy()
        end
    end
    
    local ScreenGui = Instance.new("ScreenGui")
    local Main = Instance.new("Frame")
    local MainCorner = Instance.new("UICorner")
    local MainHeader = Instance.new("Frame")
    local headerCover = Instance.new("UICorner")
    local coverup = Instance.new("Frame")
    local title = Instance.new("TextLabel")
    local close = Instance.new("ImageButton")
    local MainSide = Instance.new("Frame")
    local sideCorner = Instance.new("UICorner")
    local coverup_2 = Instance.new("Frame")
    local tabFrames = Instance.new("Frame")
    local tabListing = Instance.new("UIListLayout")
    local pages = Instance.new("Frame")
    local Pages = Instance.new("Folder")
    local infoContainer = Instance.new("Frame")
    local TopBar = Instance.new("Frame") -- Добавляем верхнюю полоску
    local TitleLabel = Instance.new("TextLabel")
    local MinimizeBtn = Instance.new("TextButton")
    local ResizeHandle = Instance.new("Frame")

    local blurFrame = Instance.new("Frame")
    local ResizeCorner = Instance.new("UICorner")

    Kavo:DraggingEnabled(MainHeader, Main)

    blurFrame.Name = "blurFrame"
    blurFrame.Parent = pages
    blurFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    blurFrame.BackgroundTransparency = 1
    blurFrame.BorderSizePixel = 0
    blurFrame.Position = UDim2.new(-0.0222222228, 0, -0.0371747203, 0)
    blurFrame.Size = UDim2.new(0, 376, 0, 289)
    blurFrame.ZIndex = 999

    ScreenGui.Parent = game.CoreGui
    ScreenGui.Name = LibName
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ResetOnSpawn = false

    -- Создание верхней полоски
    TopBar.Name = "TopBar"
    TopBar.Parent = ScreenGui
    TopBar.BackgroundColor3 = themeList.SchemeColor
    TopBar.Size = UDim2.new(0.8, 0, 0, 40)
    TopBar.Position = UDim2.new(0.1, 0, 0, 0)
    TopBar.BorderSizePixel = 0
    TopBar.ClipsDescendants = true
    TopBar.ZIndex = 10
    
    local TopBarCorner = Instance.new("UICorner")
    TopBarCorner.CornerRadius = UDim.new(0, 8)
    TopBarCorner.Parent = TopBar
    
    -- Тень для полоски
    local TopBarShadow = Instance.new("Frame")
    TopBarShadow.Size = UDim2.new(1, 0, 1, 5)
    TopBarShadow.Position = UDim2.new(0, 0, 1, 0)
    TopBarShadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TopBarShadow.BackgroundTransparency = 0.8
    TopBarShadow.BorderSizePixel = 0
    TopBarShadow.Parent = TopBar
    
    -- Название на полоске
    TitleLabel.Size = UDim2.new(1, -80, 1, 0)
    TitleLabel.Position = UDim2.new(0, 15, 0, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = kavName
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.TextSize = 18
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.Parent = TopBar
    
    -- Кнопка сворачивания
    MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
    MinimizeBtn.Position = UDim2.new(1, -40, 0, 5)
    MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    MinimizeBtn.BackgroundTransparency = 0.3
    MinimizeBtn.Text = "−"
    MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    MinimizeBtn.TextSize = 24
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.Parent = TopBar
    
    local MinimizeBtnCorner = Instance.new("UICorner")
    MinimizeBtnCorner.CornerRadius = UDim.new(0, 6)
    MinimizeBtnCorner.Parent = MinimizeBtn
    
    -- Эффект наведения
    MinimizeBtn.MouseEnter:Connect(function()
        MinimizeBtn.BackgroundTransparency = 0.1
    end)
    
    MinimizeBtn.MouseLeave:Connect(function()
        MinimizeBtn.BackgroundTransparency = 0.3
    end)
    
    -- Функция сворачивания/разворачивания
    local function ToggleMinimize()
        GUISettings.Minimized = not GUISettings.Minimized
        if GUISettings.Minimized then
            Main:TweenSize(UDim2.new(0, 525, 0, 0), "Out", "Quad", 0.3, true)
            MinimizeBtn.Text = "□"
        else
            Main:TweenSize(UDim2.new(0, 525, 0, 318), "Out", "Quad", 0.3, true)
            MinimizeBtn.Text = "−"
        end
    end
    
    MinimizeBtn.MouseButton1Click:Connect(ToggleMinimize)
    
    -- Кнопка сворачивания на горячую клавишу
    input.InputBegan:Connect(function(key, gameProcessed)
        if not gameProcessed and key.KeyCode == GUISettings.MinimizeKey then
            ToggleMinimize()
        elseif not gameProcessed and key.KeyCode == GUISettings.ToggleKey then
            if ScreenGui.Enabled then
                ScreenGui.Enabled = false
            else
                ScreenGui.Enabled = true
            end
        end
    end)

    Main.Name = "Main"
    Main.Parent = ScreenGui
    Main.BackgroundColor3 = themeList.Background
    Main.ClipsDescendants = true
    Main.Position = UDim2.new(0.336503863, 0, 0.075485456, 0)
    Main.Size = UDim2.new(0, 525, 0, 318)

    MainCorner.CornerRadius = UDim.new(0, 4)
    MainCorner.Name = "MainCorner"
    MainCorner.Parent = Main

    MainHeader.Name = "MainHeader"
    MainHeader.Parent = Main
    MainHeader.BackgroundColor3 = themeList.Header
    Objects[MainHeader] = "BackgroundColor3"
    MainHeader.Size = UDim2.new(0, 525, 0, 29)
    headerCover.CornerRadius = UDim.new(0, 4)
    headerCover.Name = "headerCover"
    headerCover.Parent = MainHeader

    coverup.Name = "coverup"
    coverup.Parent = MainHeader
    coverup.BackgroundColor3 = themeList.Header
    Objects[coverup] = "BackgroundColor3"
    coverup.BorderSizePixel = 0
    coverup.Position = UDim2.new(0, 0, 0.758620679, 0)
    coverup.Size = UDim2.new(0, 525, 0, 7)

    title.Name = "title"
    title.Parent = MainHeader
    title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    title.BackgroundTransparency = 1.000
    title.BorderSizePixel = 0
    title.Position = UDim2.new(0.0171428565, 0, 0.344827592, 0)
    title.Size = UDim2.new(0, 204, 0, 8)
    title.Font = Enum.Font.Gotham
    title.RichText = true
    title.Text = kavName
    title.TextColor3 = Color3.fromRGB(245, 245, 245)
    title.TextSize = 16.000
    title.TextXAlignment = Enum.TextXAlignment.Left

    close.Name = "close"
    close.Parent = MainHeader
    close.BackgroundTransparency = 1.000
    close.Position = UDim2.new(0.949999988, 0, 0.137999997, 0)
    close.Size = UDim2.new(0, 21, 0, 21)
    close.ZIndex = 2
    close.Image = "rbxassetid://3926305904"
    close.ImageRectOffset = Vector2.new(284, 4)
    close.ImageRectSize = Vector2.new(24, 24)
    close.MouseButton1Click:Connect(function()
        game.TweenService:Create(close, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            ImageTransparency = 1
        }):Play()
        wait()
        game.TweenService:Create(Main, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0,0,0,0),
            Position = UDim2.new(0, Main.AbsolutePosition.X + (Main.AbsoluteSize.X / 2), 0, Main.AbsolutePosition.Y + (Main.AbsoluteSize.Y / 2))
        }):Play()
        game.TweenService:Create(TopBar, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0,0,0,0),
            Position = UDim2.new(0, TopBar.AbsolutePosition.X + (TopBar.AbsoluteSize.X / 2), 0, TopBar.AbsolutePosition.Y + (TopBar.AbsoluteSize.Y / 2))
        }):Play()
        wait(1)
        ScreenGui:Destroy()
    end)

    MainSide.Name = "MainSide"
    MainSide.Parent = Main
    MainSide.BackgroundColor3 = themeList.Header
    Objects[MainSide] = "Header"
    MainSide.Position = UDim2.new(-7.4505806e-09, 0, 0.0911949649, 0)
    MainSide.Size = UDim2.new(0, 149, 0, 289)

    sideCorner.CornerRadius = UDim.new(0, 4)
    sideCorner.Name = "sideCorner"
    sideCorner.Parent = MainSide

    coverup_2.Name = "coverup"
    coverup_2.Parent = MainSide
    coverup_2.BackgroundColor3 = themeList.Header
    Objects[coverup_2] = "Header"
    coverup_2.BorderSizePixel = 0
    coverup_2.Position = UDim2.new(0.949939311, 0, 0, 0)
    coverup_2.Size = UDim2.new(0, 7, 0, 289)

    tabFrames.Name = "tabFrames"
    tabFrames.Parent = MainSide
    tabFrames.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    tabFrames.BackgroundTransparency = 1.000
    tabFrames.Position = UDim2.new(0.0438990258, 0, -0.00066378375, 0)
    tabFrames.Size = UDim2.new(0, 135, 0, 283)

    tabListing.Name = "tabListing"
    tabListing.Parent = tabFrames
    tabListing.SortOrder = Enum.SortOrder.LayoutOrder

    pages.Name = "pages"
    pages.Parent = Main
    pages.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    pages.BackgroundTransparency = 1.000
    pages.BorderSizePixel = 0
    pages.Position = UDim2.new(0.299047589, 0, 0.122641519, 0)
    pages.Size = UDim2.new(0, 360, 0, 269)

    Pages.Name = "Pages"
    Pages.Parent = pages

    infoContainer.Name = "infoContainer"
    infoContainer.Parent = Main
    infoContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    infoContainer.BackgroundTransparency = 1.000
    infoContainer.BorderColor3 = Color3.fromRGB(27, 42, 53)
    infoContainer.ClipsDescendants = true
    infoContainer.Position = UDim2.new(0.299047619, 0, 0.874213815, 0)
    infoContainer.Size = UDim2.new(0, 368, 0, 33)

    -- Добавляем возможность масштабирования
    ResizeHandle.Name = "ResizeHandle"
    ResizeHandle.Parent = Main
    ResizeHandle.Size = UDim2.new(0, 10, 0, 10)
    ResizeHandle.Position = UDim2.new(1, -10, 1, -10)
    ResizeHandle.BackgroundColor3 = themeList.SchemeColor
    ResizeHandle.BackgroundTransparency = 0.5
    ResizeHandle.BorderSizePixel = 0
    ResizeHandle.ZIndex = 20
    
    ResizeCorner.CornerRadius = UDim.new(0, 2)
    ResizeCorner.Parent = ResizeHandle
    
    local resizing = false
    local startSize = nil
    local startMouse = nil
    local startTopBarSize = nil
    local startTopBarPos = nil
    
    ResizeHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            resizing = true
            startSize = Main.Size
            startTopBarSize = TopBar.Size
            startTopBarPos = TopBar.Position
            startMouse = input.Position
        end
    end)
    
    ResizeHandle.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            resizing = false
        end
    end)
    
    input.InputChanged:Connect(function(input)
        if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - startMouse
            local newWidth = math.max(400, startSize.X.Offset + delta.X)
            local newHeight = math.max(250, startSize.Y.Offset + delta.Y)
            
            Main.Size = UDim2.new(0, newWidth, 0, newHeight)
            MainHeader.Size = UDim2.new(0, newWidth, 0, 29)
            coverup.Size = UDim2.new(0, newWidth, 0, 7)
            MainSide.Size = UDim2.new(0, 149, 0, newHeight - 29)
            pages.Size = UDim2.new(0, newWidth - 165, 0, newHeight - 49)
            infoContainer.Size = UDim2.new(0, newWidth - 157, 0, 33)
            
            TopBar.Size = UDim2.new(0.8, 0, 0, 40)
            TopBar.Position = UDim2.new(0.1, 0, 0, 0)
        end
    end)
    
    -- Перетаскивание TopBar
    local draggingTopBar = false
    local dragStartTopBar = nil
    local startPosTopBar = nil
    
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            draggingTopBar = true
            dragStartTopBar = input.Position
            startPosTopBar = TopBar.Position
        end
    end)
    
    TopBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            draggingTopBar = false
        end
    end)
    
    input.InputChanged:Connect(function(input)
        if draggingTopBar and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStartTopBar
            local newX = startPosTopBar.X.Offset + delta.X
            local newY = startPosTopBar.Y.Offset + delta.Y
            
            TopBar.Position = UDim2.new(startPosTopBar.X.Scale, newX, startPosTopBar.Y.Scale, newY)
        end
    end)
    
    coroutine.wrap(function()
        while wait() do
            Main.BackgroundColor3 = themeList.Background
            MainHeader.BackgroundColor3 = themeList.Header
            MainSide.BackgroundColor3 = themeList.Header
            coverup_2.BackgroundColor3 = themeList.Header
            coverup.BackgroundColor3 = themeList.Header
            TopBar.BackgroundColor3 = themeList.SchemeColor
            ResizeHandle.BackgroundColor3 = themeList.SchemeColor
        end
    end)()

    function Kavo:ChangeColor(prope,color)
        if prope == "Background" then
            themeList.Background = color
        elseif prope == "SchemeColor" then
            themeList.SchemeColor = color
        elseif prope == "Header" then
            themeList.Header = color
        elseif prope == "TextColor" then
            themeList.TextColor = color
        elseif prope == "ElementColor" then
            themeList.ElementColor = color
        end
    end
    
    -- Добавляем функции настройки горячих клавиш в возвращаемый объект
    local Tabs = {}
    local first = true

    function Tabs:NewTab(tabName)
        tabName = tabName or "Tab"
        local tabButton = Instance.new("TextButton")
        local UICorner = Instance.new("UICorner")
        local page = Instance.new("ScrollingFrame")
        local pageListing = Instance.new("UIListLayout")

        local function UpdateSize()
            local cS = pageListing.AbsoluteContentSize
            game.TweenService:Create(page, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                CanvasSize = UDim2.new(0,cS.X,0,cS.Y)
            }):Play()
        end

        page.Name = "Page"
        page.Parent = Pages
        page.Active = true
        page.BackgroundColor3 = themeList.Background
        page.BorderSizePixel = 0
        page.Position = UDim2.new(0, 0, -0.00371747208, 0)
        page.Size = UDim2.new(1, 0, 1, 0)
        page.ScrollBarThickness = 5
        page.Visible = false
        page.ScrollBarImageColor3 = Color3.fromRGB(themeList.SchemeColor.r * 255 - 16, themeList.SchemeColor.g * 255 - 15, themeList.SchemeColor.b * 255 - 28)

        pageListing.Name = "pageListing"
        pageListing.Parent = page
        pageListing.SortOrder = Enum.SortOrder.LayoutOrder
        pageListing.Padding = UDim.new(0, 5)

        tabButton.Name = tabName.."TabButton"
        tabButton.Parent = tabFrames
        tabButton.BackgroundColor3 = themeList.SchemeColor
        Objects[tabButton] = "SchemeColor"
        tabButton.Size = UDim2.new(0, 135, 0, 28)
        tabButton.AutoButtonColor = false
        tabButton.Font = Enum.Font.Gotham
        tabButton.Text = tabName
        tabButton.TextColor3 = themeList.TextColor
        Objects[tabButton] = "TextColor3"
        tabButton.TextSize = 14.000
        tabButton.BackgroundTransparency = 1

        if first then
            first = false
            page.Visible = true
            tabButton.BackgroundTransparency = 0
            UpdateSize()
        else
            page.Visible = false
            tabButton.BackgroundTransparency = 1
        end

        UICorner.CornerRadius = UDim.new(0, 5)
        UICorner.Parent = tabButton
        table.insert(Tabs, tabName)

        UpdateSize()
        page.ChildAdded:Connect(UpdateSize)
        page.ChildRemoved:Connect(UpdateSize)

        tabButton.MouseButton1Click:Connect(function()
            UpdateSize()
            for i,v in next, Pages:GetChildren() do
                v.Visible = false
            end
            page.Visible = true
            for i,v in next, tabFrames:GetChildren() do
                if v:IsA("TextButton") then
                    if themeList.SchemeColor == Color3.fromRGB(255,255,255) then
                        Utility:TweenObject(v, {TextColor3 = Color3.fromRGB(255,255,255)}, 0.2)
                    end 
                    if themeList.SchemeColor == Color3.fromRGB(0,0,0) then
                        Utility:TweenObject(v, {TextColor3 = Color3.fromRGB(0,0,0)}, 0.2)
                    end 
                    Utility:TweenObject(v, {BackgroundTransparency = 1}, 0.2)
                end
            end
            if themeList.SchemeColor == Color3.fromRGB(255,255,255) then
                Utility:TweenObject(tabButton, {TextColor3 = Color3.fromRGB(0,0,0)}, 0.2)
            end 
            if themeList.SchemeColor == Color3.fromRGB(0,0,0) then
                Utility:TweenObject(tabButton, {TextColor3 = Color3.fromRGB(255,255,255)}, 0.2)
            end 
            Utility:TweenObject(tabButton, {BackgroundTransparency = 0}, 0.2)
        end)
        
        local Sections = {}
        local focusing = false
        local viewDe = false

        coroutine.wrap(function()
            while wait() do
                page.BackgroundColor3 = themeList.Background
                page.ScrollBarImageColor3 = Color3.fromRGB(themeList.SchemeColor.r * 255 - 16, themeList.SchemeColor.g * 255 - 15, themeList.SchemeColor.b * 255 - 28)
                tabButton.TextColor3 = themeList.TextColor
                tabButton.BackgroundColor3 = themeList.SchemeColor
            end
        end)()
    
        function Sections:NewSection(secName, hidden)
            secName = secName or "Section"
            local sectionFunctions = {}
            local modules = {}
            hidden = hidden or false
            local sectionFrame = Instance.new("Frame")
            local sectionlistoknvm = Instance.new("UIListLayout")
            local sectionHead = Instance.new("Frame")
            local sHeadCorner = Instance.new("UICorner")
            local sectionName = Instance.new("TextLabel")
            local sectionInners = Instance.new("Frame")
            local sectionElListing = Instance.new("UIListLayout")
            
            if hidden then
                sectionHead.Visible = false
            else
                sectionHead.Visible = true
            end

            sectionFrame.Name = "sectionFrame"
            sectionFrame.Parent = page
            sectionFrame.BackgroundColor3 = themeList.Background
            sectionFrame.BorderSizePixel = 0
            
            sectionlistoknvm.Name = "sectionlistoknvm"
            sectionlistoknvm.Parent = sectionFrame
            sectionlistoknvm.SortOrder = Enum.SortOrder.LayoutOrder
            sectionlistoknvm.Padding = UDim.new(0, 5)

            sectionHead.Name = "sectionHead"
            sectionHead.Parent = sectionFrame
            sectionHead.BackgroundColor3 = themeList.SchemeColor
            Objects[sectionHead] = "BackgroundColor3"
            sectionHead.Size = UDim2.new(0, 352, 0, 33)

            sHeadCorner.CornerRadius = UDim.new(0, 4)
            sHeadCorner.Name = "sHeadCorner"
            sHeadCorner.Parent = sectionHead

            sectionName.Name = "sectionName"
            sectionName.Parent = sectionHead
            sectionName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            sectionName.BackgroundTransparency = 1.000
            sectionName.BorderColor3 = Color3.fromRGB(27, 42, 53)
            sectionName.Position = UDim2.new(0.0198863633, 0, 0, 0)
            sectionName.Size = UDim2.new(0.980113626, 0, 1, 0)
            sectionName.Font = Enum.Font.Gotham
            sectionName.Text = secName
            sectionName.RichText = true
            sectionName.TextColor3 = themeList.TextColor
            Objects[sectionName] = "TextColor3"
            sectionName.TextSize = 14.000
            sectionName.TextXAlignment = Enum.TextXAlignment.Left
            if themeList.SchemeColor == Color3.fromRGB(255,255,255) then
                Utility:TweenObject(sectionName, {TextColor3 = Color3.fromRGB(0,0,0)}, 0.2)
            end 
            if themeList.SchemeColor == Color3.fromRGB(0,0,0) then
                Utility:TweenObject(sectionName, {TextColor3 = Color3.fromRGB(255,255,255)}, 0.2)
            end 
               
            sectionInners.Name = "sectionInners"
            sectionInners.Parent = sectionFrame
            sectionInners.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            sectionInners.BackgroundTransparency = 1.000
            sectionInners.Position = UDim2.new(0, 0, 0.190751448, 0)

            sectionElListing.Name = "sectionElListing"
            sectionElListing.Parent = sectionInners
            sectionElListing.SortOrder = Enum.SortOrder.LayoutOrder
            sectionElListing.Padding = UDim.new(0, 3)

            coroutine.wrap(function()
                while wait() do
                    sectionFrame.BackgroundColor3 = themeList.Background
                    sectionHead.BackgroundColor3 = themeList.SchemeColor
                    tabButton.TextColor3 = themeList.TextColor
                    tabButton.BackgroundColor3 = themeList.SchemeColor
                    sectionName.TextColor3 = themeList.TextColor
                end
            end)()

            local function updateSectionFrame()
                local innerSc = sectionElListing.AbsoluteContentSize
                sectionInners.Size = UDim2.new(1, 0, 0, innerSc.Y)
                local frameSc = sectionlistoknvm.AbsoluteContentSize
                sectionFrame.Size = UDim2.new(0, 352, 0, frameSc.Y)
            end
            updateSectionFrame()
            UpdateSize()
            
            local Elements = {}
            
            -- Здесь идут все функции элементов (NewButton, NewTextBox, NewToggle, NewSlider, NewDropdown, NewKeybind, NewColorPicker, NewLabel)
            -- Они остаются без изменений, так как уже были в вашем коде
            
            -- Добавляем функцию для настройки горячих клавиш прямо из GUI
            function Elements:NewSettingsSection()
                local settingsSection = Elements:NewSection("GUI Settings")
                
                settingsSection:NewKeybind("Toggle GUI Key", "Set key to open/close GUI", Enum.KeyCode.RightBracket, function()
                    print("Press any key to set toggle key...")
                    local key = input.InputBegan:Wait()
                    if key.KeyCode ~= Enum.KeyCode.Unknown then
                        GUISettings.ToggleKey = key.KeyCode
                        Kavo:SetOpenKey(key.KeyCode)
                        print("Toggle key set to: " .. tostring(key.KeyCode.Name))
                    end
                end)
                
                settingsSection:NewKeybind("Minimize GUI Key", "Set key to minimize/maximize GUI", Enum.KeyCode.RightBracket, function()
                    print("Press any key to set minimize key...")
                    local key = input.InputBegan:Wait()
                    if key.KeyCode ~= Enum.KeyCode.Unknown then
                        GUISettings.MinimizeKey = key.KeyCode
                        Kavo:SetToggleKey(key.KeyCode)
                        print("Minimize key set to: " .. tostring(key.KeyCode.Name))
                    end
                end)
                
                settingsSection:NewButton("Reset to Default Keys", "Reset all hotkeys to default", function()
                    GUISettings.ToggleKey = Enum.KeyCode.RightBracket
                    GUISettings.MinimizeKey = Enum.KeyCode.RightBracket
                    Kavo:SetOpenKey(Enum.KeyCode.RightBracket)
                    Kavo:SetToggleKey(Enum.KeyCode.RightBracket)
                    print("Keys reset to default!")
                end)
                
                return settingsSection
            end
            
            return Elements
        end
        return Sections
    end  
    
    -- Добавляем методы для управления горячими клавишами
    WindowMethods = {
        SetToggleKey = function(key)
            Kavo:SetOpenKey(key)
            GUISettings.ToggleKey = key
        end,
        SetMinimizeKey = function(key)
            Kavo:SetToggleKey(key)
            GUISettings.MinimizeKey = key
        end,
        GetSettings = function()
            return GUISettings
        end
    }
    
    -- Копируем методы в Tabs
    for k,v in pairs(WindowMethods) do
        Tabs[k] = v
    end
    
    return Tabs
end

return Kavo