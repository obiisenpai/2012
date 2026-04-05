-- [[ THIẾT LẬP CƠ BẢN ]]
local AvatarID = "rbxassetid://16060333448" -- Thay ID ảnh Avatar của bạn vào đây (Nút bật/tắt UI)
local HubName = "Switch Hub | Premium"
local VersionText = "Vision 2.1 premium"

-- [[ TẠO CORE GUI ]]
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- Xóa UI cũ nếu đã chạy trước đó để tránh trùng lặp
for _, v in pairs(CoreGui:GetChildren()) do
    if v.Name == "SwitchHubUI" then v:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SwitchHubUI"
ScreenGui.Parent = CoreGui

-- [[ NÚT BẬT/TẮT UI (AVATAR) ]]
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "ToggleAvatar"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Position = UDim2.new(0, 20, 1, -80)
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Image = AvatarID
ToggleButton.ClipsDescendants = true

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0) -- Làm tròn thành hình tròn
ToggleCorner.Parent = ToggleButton

-- [[ KHUNG CHÍNH (MAIN FRAME) ]]
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BackgroundTransparency = 0.3 -- Hiệu ứng kính mờ
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -150)
MainFrame.Size = UDim2.new(0, 500, 0, 300)
MainFrame.Active = true
MainFrame.Draggable = true -- Cho phép kéo thả cửa sổ

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(40, 40, 40)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

-- [[ HEADER (TIÊU ĐỀ) ]]
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 10)
Title.Size = UDim2.new(0, 200, 0, 20)
Title.Font = Enum.Font.GothamBold
Title.Text = HubName
Title.TextColor3 = Color3.fromRGB(255, 40, 40) -- Màu đỏ
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local SubTitle = Instance.new("TextLabel")
SubTitle.Parent = MainFrame
SubTitle.BackgroundTransparency = 1
SubTitle.Position = UDim2.new(1, -80, 0, 25)
SubTitle.Size = UDim2.new(0, 70, 0, 15)
SubTitle.Font = Enum.Font.Gotham
SubTitle.Text = "Vision | Pre"
SubTitle.TextColor3 = Color3.fromRGB(255, 40, 40)
SubTitle.TextSize = 10
SubTitle.TextXAlignment = Enum.TextXAlignment.Right

local Footer = Instance.new("TextLabel")
Footer.Parent = MainFrame
Footer.BackgroundTransparency = 1
Footer.Position = UDim2.new(1, -150, 1, -25)
Footer.Size = UDim2.new(0, 140, 0, 20)
Footer.Font = Enum.Font.Gotham
Footer.Text = VersionText
Footer.TextColor3 = Color3.fromRGB(255, 40, 40)
Footer.TextSize = 12
Footer.TextXAlignment = Enum.TextXAlignment.Right

-- Đường kẻ ngang mờ
local Line = Instance.new("Frame")
Line.Parent = MainFrame
Line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Line.BackgroundTransparency = 0.9
Line.Position = UDim2.new(0, 15, 0, 45)
Line.Size = UDim2.new(1, -30, 0, 1)

-- [[ HỆ THỐNG TABS TỪNG BƯỚC ]]
local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Parent = MainFrame
Sidebar.BackgroundTransparency = 1
Sidebar.Position = UDim2.new(0, 15, 0, 60)
Sidebar.Size = UDim2.new(0, 100, 1, -70)
Sidebar.ScrollBarThickness = 0

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.Parent = Sidebar
SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
SidebarLayout.Padding = UDim.new(0, 8)

local Pages = Instance.new("Frame")
Pages.Parent = MainFrame
Pages.BackgroundTransparency = 1
Pages.Position = UDim2.new(0, 125, 0, 60)
Pages.Size = UDim2.new(1, -140, 1, -90)

local function CreateTab(tabName, isActiveDefault)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Parent = Sidebar
    TabBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    TabBtn.BackgroundTransparency = isActiveDefault and 0.5 or 0.8
    TabBtn.Size = UDim2.new(1, 0, 0, 35)
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.Text = tabName
    TabBtn.TextColor3 = Color3.fromRGB(255, 150, 180) -- Màu hồng chữ
    TabBtn.TextSize = 14
    
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 6)
    TabCorner.Parent = TabBtn
    
    local TabStroke = Instance.new("UIStroke")
    TabStroke.Parent = TabBtn
    TabStroke.Color = isActiveDefault and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(40, 40, 40)
    TabStroke.Thickness = 1
    
    -- Page Frame
    local Page = Instance.new("ScrollingFrame")
    Page.Name = tabName
    Page.Parent = Pages
    Page.BackgroundTransparency = 1
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.Visible = isActiveDefault
    Page.ScrollBarThickness = 2
    
    local PageLayout = Instance.new("UIListLayout")
    PageLayout.Parent = Page
    PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    PageLayout.Padding = UDim.new(0, 6)
    
    -- Logic Click chuyển Tab
    TabBtn.MouseButton1Click:Connect(function()
        for _, btn in pairs(Sidebar:GetChildren()) do
            if btn:IsA("TextButton") then
                btn.BackgroundTransparency = 0.8
                btn.UIStroke.Color = Color3.fromRGB(40, 40, 40)
            end
        end
        for _, pg in pairs(Pages:GetChildren()) do
            if pg:IsA("ScrollingFrame") then
                pg.Visible = false
            end
        end
        TabBtn.BackgroundTransparency = 0.5
        TabStroke.Color = Color3.fromRGB(255, 50, 50)
        Page.Visible = true
    end)
    
    return Page
end

local MainPage = CreateTab("Main", true)
local SettingPage = CreateTab("Setting", false)

-- [[ TẠO CÁC CHỨC NĂNG BÊN TRONG (TOGGLE, DROPDOWN) ]]
local function CreateToggle(parent, text, defaultState)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Parent = parent
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    ToggleFrame.BackgroundTransparency = 0.6
    ToggleFrame.Size = UDim2.new(1, 0, 0, 28)
    
    Instance.new("UICorner", ToggleFrame).CornerRadius = UDim.new(0, 6)
    
    local Label = Instance.new("TextLabel")
    Label.Parent = ToggleFrame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.Size = UDim2.new(1, -70, 1, 0)
    Label.Font = Enum.Font.Gotham
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(200, 200, 200)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Right
    
    local SwitchBg = Instance.new("TextButton")
    SwitchBg.Parent = ToggleFrame
    SwitchBg.BackgroundColor3 = defaultState and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(40, 40, 40)
    SwitchBg.Position = UDim2.new(1, -40, 0.5, -7)
    SwitchBg.Size = UDim2.new(0, 30, 0, 14)
    SwitchBg.Text = ""
    Instance.new("UICorner", SwitchBg).CornerRadius = UDim.new(1, 0)
    
    local Circle = Instance.new("Frame")
    Circle.Parent = SwitchBg
    Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Circle.Position = defaultState and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
    Circle.Size = UDim2.new(0, 10, 0, 10)
    Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)
    
    local state = defaultState
    SwitchBg.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(SwitchBg, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(40, 40, 40)}):Play()
        TweenService:Create(Circle, TweenInfo.new(0.2), {Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)}):Play()
    end)
end

local function CreateDropdown(parent, defaultText)
    local DropFrame = Instance.new("Frame")
    DropFrame.Parent = parent
    DropFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    DropFrame.BackgroundTransparency = 0.6
    DropFrame.Size = UDim2.new(1, 0, 0, 28)
    
    Instance.new("UICorner", DropFrame).CornerRadius = UDim.new(0, 6)
    
    local DropBtn = Instance.new("TextButton")
    DropBtn.Parent = DropFrame
    DropBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    DropBtn.BackgroundTransparency = 0.5
    DropBtn.Position = UDim2.new(1, -120, 0.5, -10)
    DropBtn.Size = UDim2.new(0, 110, 0, 20)
    DropBtn.Font = Enum.Font.Gotham
    DropBtn.Text = "  " .. defaultText
    DropBtn.TextColor3 = Color3.fromRGB(255, 150, 180)
    DropBtn.TextSize = 12
    DropBtn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", DropBtn).CornerRadius = UDim.new(0, 4)
    Instance.new("UIStroke", DropBtn).Color = Color3.fromRGB(50, 50, 50)
    
    local Arrow = Instance.new("TextLabel")
    Arrow.Parent = DropBtn
    Arrow.BackgroundTransparency = 1
    Arrow.Position = UDim2.new(1, -20, 0, 0)
    Arrow.Size = UDim2.new(0, 20, 1, 0)
    Arrow.Font = Enum.Font.Gotham
    Arrow.Text = "v"
    Arrow.TextColor3 = Color3.fromRGB(255, 150, 180)
    Arrow.TextSize = 12
end

-- Thêm các phần tử vào Tab "Main" giống như trong ảnh
CreateToggle(MainPage, "Enabled", true)
CreateToggle(MainPage, "ON", true)
CreateToggle(MainPage, "Enabled", true)
CreateDropdown(MainPage, "Weapon")
CreateDropdown(MainPage, "Weapon")
CreateToggle(MainPage, "", true)

-- [[ CHỨC NĂNG BẬT/TẮT BẰNG NÚT AVATAR ]]
local uiVisible = true
ToggleButton.MouseButton1Click:Connect(function()
    uiVisible = not uiVisible
    MainFrame.Visible = uiVisible
end)
