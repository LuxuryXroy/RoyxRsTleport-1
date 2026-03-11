-- Reset Teleport v4 - Blox Fruit
-- Viết đơn giản nhất có thể, đảm bảo list đảo luôn hiện

repeat task.wait(0.05) until game:IsLoaded()
local Players = game:GetService("Players")
repeat task.wait(0.05) until Players.LocalPlayer
local LP = Players.LocalPlayer
repeat task.wait(0.05) until LP.Character

local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RS               = game:GetService("ReplicatedStorage")

-- ═══════════════════════════════════════════════
-- ISLANDS
-- ═══════════════════════════════════════════════
local ISLANDS = {
    { name="Starter Island",   sea=1, lvl=0,    pos=Vector3.new( 977,  124,  1430) },
    { name="Marine Starter",   sea=1, lvl=0,    pos=Vector3.new(-1291, 124,  1388) },
    { name="Jungle",           sea=1, lvl=15,   pos=Vector3.new(-1761,  25,   773) },
    { name="Pirate Village",   sea=1, lvl=30,   pos=Vector3.new(-1040,  51, -1010) },
    { name="Desert",           sea=1, lvl=60,   pos=Vector3.new( 925,   35, -1021) },
    { name="Frozen Village",   sea=1, lvl=90,   pos=Vector3.new( 1175,  30,  -965) },
    { name="Marine Fortress",  sea=1, lvl=120,  pos=Vector3.new(-1438,  15,    62) },
    { name="Skylands",         sea=1, lvl=150,  pos=Vector3.new( 920, 1028,  -178) },
    { name="Prison",           sea=1, lvl=190,  pos=Vector3.new( 4838,  37, -3428) },
    { name="Colosseum",        sea=1, lvl=225,  pos=Vector3.new(-2060,  22,  -520) },
    { name="Magma Village",    sea=1, lvl=300,  pos=Vector3.new( 2740,  35, -2460) },
    { name="Upper Skylands",   sea=1, lvl=350,  pos=Vector3.new( 920, 1624,  -178) },
    { name="Ice Castle",       sea=1, lvl=375,  pos=Vector3.new(-4878, 127, -3220) },
    { name="Impel Down",       sea=1, lvl=425,  pos=Vector3.new( 4838, -50, -3428) },
    { name="Kingdom of Rose",  sea=2, lvl=700,  pos=Vector3.new( -232,  73,   978) },
    { name="Green Zone",       sea=2, lvl=875,  pos=Vector3.new(-3116,  68, -3026) },
    { name="Graveyard",        sea=2, lvl=950,  pos=Vector3.new( 3950,  32,  -500) },
    { name="Snow Mountain",    sea=2, lvl=1000, pos=Vector3.new(-2055, 280,   932) },
    { name="Hot And Cold",     sea=2, lvl=1100, pos=Vector3.new( -440,  58, -3095) },
    { name="Cursed Ship",      sea=2, lvl=1250, pos=Vector3.new( 1062,  32,  3060) },
    { name="Ice Berg",         sea=2, lvl=1300, pos=Vector3.new( 3960,  25,  3108) },
    { name="Sand Kingdom",     sea=2, lvl=1350, pos=Vector3.new(-3970,  22,  1550) },
    { name="Flower Hill",      sea=2, lvl=1400, pos=Vector3.new(-1185, 102, -1900) },
    { name="Dark Arena",       sea=2, lvl=0,    pos=Vector3.new(-3120,  73, -3130) },
    { name="Port Town",        sea=3, lvl=1500, pos=Vector3.new(-4965,  54,  4038) },
    { name="Hydra Island",     sea=3, lvl=1575, pos=Vector3.new(-2470,  66,  4705) },
    { name="Great Tree",       sea=3, lvl=1700, pos=Vector3.new( 5030, 113,  3980) },
    { name="Floating Turtle",  sea=3, lvl=1775, pos=Vector3.new( 5823, 190,  -420) },
    { name="Haunted Castle",   sea=3, lvl=1825, pos=Vector3.new(-4515,  47, -1038) },
    { name="Sea of Treats",    sea=3, lvl=1875, pos=Vector3.new(-3888, 196, -5158) },
    { name="Mirage Island",    sea=3, lvl=1950, pos=Vector3.new(   59, 196, -5162) },
    { name="Tiki Outpost",     sea=3, lvl=2050, pos=Vector3.new(-1960,  85, -3740) },
    { name="Cocoa Island",     sea=3, lvl=2100, pos=Vector3.new(-3285,  60,  5115) },
    { name="Candy Land",       sea=3, lvl=2200, pos=Vector3.new( -100, 112, -5850) },
    { name="Dough Island",     sea=3, lvl=2300, pos=Vector3.new( 2500,  80, -4800) },
}

-- ═══════════════════════════════════════════════
-- COLORS
-- ═══════════════════════════════════════════════
local BG      = Color3.fromRGB(24, 24, 24)
local PANEL   = Color3.fromRGB(36, 36, 36)
local CARD    = Color3.fromRGB(50, 50, 50)
local CARDHOV = Color3.fromRGB(62, 62, 62)
local CARDSEL = Color3.fromRGB(25, 52, 90)
local ACCENT  = Color3.fromRGB(0, 120, 215)
local ACCH    = Color3.fromRGB(30, 150, 243)
local ACCP    = Color3.fromRGB(0, 90, 160)
local SUCCESS = Color3.fromRGB(20, 135, 20)
local WARN    = Color3.fromRGB(190, 128, 0)
local DANGER  = Color3.fromRGB(190, 40, 28)
local WHITE   = Color3.fromRGB(255, 255, 255)
local SUB     = Color3.fromRGB(160, 160, 160)
local DIM     = Color3.fromRGB(100, 100, 100)
local SEA1    = Color3.fromRGB(50, 185, 80)
local SEA2    = Color3.fromRGB(50, 135, 215)
local SEA3    = Color3.fromRGB(175, 75, 215)

local function seaC(s)
    if s == 1 then return SEA1
    elseif s == 2 then return SEA2
    else return SEA3 end
end

-- ═══════════════════════════════════════════════
-- TWEEN HELPER
-- ═══════════════════════════════════════════════
local function tw(obj, props, t)
    TweenService:Create(obj,
        TweenInfo.new(t or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        props):Play()
end

-- ═══════════════════════════════════════════════
-- STATE
-- ═══════════════════════════════════════════════
local isBusy    = false
local selIsland = nil
local selCard   = nil
local selDot    = nil
local activeSea = 0
local activeQ   = ""

-- ═══════════════════════════════════════════════
-- TELEPORT LOGIC
-- ═══════════════════════════════════════════════
local function doTP(island, cbP, cbD)
    if isBusy then return end
    isBusy = true
    task.spawn(function()
        cbP("🗑️  Xóa remote đảo cũ...", 0.15)
        pcall(function() RS.Remotes.CommF_:InvokeServer("LeaveArea") end)
        pcall(function() RS.Remotes.CommE:FireServer("LeaveArea") end)
        task.wait(0.35)

        cbP("📍  Đặt điểm hồi sinh...", 0.38)
        pcall(function() RS.Remotes.CommF_:InvokeServer("SetRespawn", island.pos) end)
        task.wait(0.2)

        cbP("⚡  Bypass → " .. island.name, 0.60)
        local ok = false
        pcall(function()
            local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = CFrame.new(island.pos + Vector3.new(0, 6, 0))
                ok = true
            end
        end)
        task.wait(0.45)

        cbP("🔄  Reset nhân vật...", 0.78)
        pcall(function() RS.Remotes.CommF_:InvokeServer("LoadingScreenEnd") end)
        pcall(function() RS.Remotes.CommF_:InvokeServer("ResetStats") end)
        task.wait(0.3)

        cbP("🎯  Xác nhận vị trí...", 0.92)
        pcall(function()
            local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.CFrame = CFrame.new(island.pos + Vector3.new(0, 6, 0)) end
        end)
        LP.CharacterAdded:Once(function(c)
            task.wait(0.8)
            local h = c:FindFirstChild("HumanoidRootPart")
            if h then pcall(function()
                h.CFrame = CFrame.new(island.pos + Vector3.new(0, 6, 0))
            end) end
        end)
        task.wait(0.2)
        cbP("✅  Hoàn thành!", 1.0)
        isBusy = false
        cbD(ok, island)
    end)
end

-- ═══════════════════════════════════════════════
-- SCREEN GUI
-- ═══════════════════════════════════════════════
local SG = Instance.new("ScreenGui")
SG.Name           = "RT_v4"
SG.ResetOnSpawn   = false
SG.IgnoreGuiInset = true
SG.DisplayOrder   = 999
-- ZIndexBehavior Global: children inherit ZIndex from parent automatically
SG.ZIndexBehavior = Enum.ZIndexBehavior.Global
if not pcall(function() SG.Parent = game.CoreGui end) then
    SG.Parent = LP.PlayerGui
end

-- ═══════════════════════════════════════════════
-- WINDOW
-- ═══════════════════════════════════════════════
local WW, WH = 480, 568

local win = Instance.new("Frame", SG)
win.Name              = "Win"
win.Size              = UDim2.new(0, WW, 0, WH)
win.Position          = UDim2.new(0.5, -WW/2, 0.5, -WH/2)
win.BackgroundColor3  = BG
win.BorderSizePixel   = 0
win.ZIndex            = 10
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
local winStroke = Instance.new("UIStroke", win)
winStroke.Color = Color3.fromRGB(65, 65, 65)
winStroke.Thickness = 1

-- ── TITLE BAR ──────────────────────────────────
local tBar = Instance.new("Frame", win)
tBar.Size             = UDim2.new(1, 0, 0, 50)
tBar.BackgroundColor3 = PANEL
tBar.BorderSizePixel  = 0
tBar.ZIndex           = 11
Instance.new("UICorner", tBar).CornerRadius = UDim.new(0, 12)
-- fill bottom corners of title bar
local tFix = Instance.new("Frame", tBar)
tFix.Size = UDim2.new(1, 0, 0.5, 0)
tFix.Position = UDim2.new(0, 0, 0.5, 0)
tFix.BackgroundColor3 = PANEL
tFix.BorderSizePixel = 0
tFix.ZIndex = 11

-- icon
local iBox = Instance.new("Frame", tBar)
iBox.Size = UDim2.new(0, 30, 0, 30)
iBox.Position = UDim2.new(0, 12, 0.5, -15)
iBox.BackgroundColor3 = ACCENT
iBox.BorderSizePixel = 0
iBox.ZIndex = 12
Instance.new("UICorner", iBox).CornerRadius = UDim.new(0, 8)
local iLbl = Instance.new("TextLabel", iBox)
iLbl.Size = UDim2.new(1, 0, 1, 0)
iLbl.BackgroundTransparency = 1
iLbl.Text = "🏝"
iLbl.TextSize = 16
iLbl.Font = Enum.Font.Gotham
iLbl.TextXAlignment = Enum.TextXAlignment.Center
iLbl.TextYAlignment = Enum.TextYAlignment.Center
iLbl.ZIndex = 13

-- title text
local tLbl = Instance.new("TextLabel", tBar)
tLbl.Size = UDim2.new(0, 250, 0, 22)
tLbl.Position = UDim2.new(0, 50, 0, 5)
tLbl.BackgroundTransparency = 1
tLbl.Text = "Reset Teleport"
tLbl.TextSize = 16
tLbl.Font = Enum.Font.GothamBold
tLbl.TextColor3 = Color3.fromRGB(215, 238, 255)
tLbl.TextXAlignment = Enum.TextXAlignment.Left
tLbl.ZIndex = 12

local sLbl = Instance.new("TextLabel", tBar)
sLbl.Size = UDim2.new(0, 300, 0, 15)
sLbl.Position = UDim2.new(0, 50, 0, 28)
sLbl.BackgroundTransparency = 1
sLbl.Text = "Blox Fruit  ·  Bypass Island Teleport"
sLbl.TextSize = 11
sLbl.Font = Enum.Font.Gotham
sLbl.TextColor3 = DIM
sLbl.TextXAlignment = Enum.TextXAlignment.Left
sLbl.ZIndex = 12

-- minimize button
local minB = Instance.new("TextButton", tBar)
minB.Size = UDim2.new(0, 28, 0, 28)
minB.Position = UDim2.new(1, -64, 0.5, -14)
minB.BackgroundColor3 = CARD
minB.BorderSizePixel = 0
minB.Text = "−"
minB.TextSize = 18
minB.Font = Enum.Font.GothamBold
minB.TextColor3 = SUB
minB.AutoButtonColor = false
minB.ZIndex = 12
Instance.new("UICorner", minB).CornerRadius = UDim.new(0, 7)

-- close button
local clsB = Instance.new("TextButton", tBar)
clsB.Size = UDim2.new(0, 28, 0, 28)
clsB.Position = UDim2.new(1, -32, 0.5, -14)
clsB.BackgroundColor3 = CARD
clsB.BorderSizePixel = 0
clsB.Text = "✕"
clsB.TextSize = 13
clsB.Font = Enum.Font.GothamBold
clsB.TextColor3 = SUB
clsB.AutoButtonColor = false
clsB.ZIndex = 12
Instance.new("UICorner", clsB).CornerRadius = UDim.new(0, 7)

-- hover events
minB.MouseEnter:Connect(function() tw(minB, {BackgroundColor3=CARDHOV}, 0.1) end)
minB.MouseLeave:Connect(function() tw(minB, {BackgroundColor3=CARD}, 0.1) end)
clsB.MouseEnter:Connect(function() tw(clsB, {BackgroundColor3=DANGER}, 0.1) end)
clsB.MouseLeave:Connect(function() tw(clsB, {BackgroundColor3=CARD}, 0.1) end)
clsB.MouseButton1Click:Connect(function()
    tw(win, {Size=UDim2.new(0,WW,0,0), Position=UDim2.new(0.5,-WW/2,0.5,0)}, 0.22, Enum.EasingStyle.Back)
    task.wait(0.25)
    SG:Destroy()
end)

local minimized = false
minB.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        tw(win, {Size=UDim2.new(0,WW,0,50)}, 0.22)
        minB.Text = "□"
    else
        tw(win, {Size=UDim2.new(0,WW,0,WH)}, 0.28, Enum.EasingStyle.Back)
        minB.Text = "−"
    end
end)

-- drag
local dg = {on=false, s=Vector2.zero, sp=UDim2.new()}
tBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1
    or i.UserInputType == Enum.UserInputType.Touch then
        dg.on = true; dg.s = i.Position; dg.sp = win.Position
    end
end)
tBar.InputChanged:Connect(function(i)
    if dg.on and (i.UserInputType == Enum.UserInputType.MouseMovement
    or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - dg.s
        win.Position = UDim2.new(dg.sp.X.Scale, dg.sp.X.Offset + d.X,
                                 dg.sp.Y.Scale, dg.sp.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1
    or i.UserInputType == Enum.UserInputType.Touch then
        dg.on = false
    end
end)

-- ── TAB BAR ────────────────────────────────────
local tabF = Instance.new("Frame", win)
tabF.Size = UDim2.new(1, -16, 0, 34)
tabF.Position = UDim2.new(0, 8, 0, 56)
tabF.BackgroundColor3 = PANEL
tabF.BorderSizePixel = 0
tabF.ZIndex = 11
Instance.new("UICorner", tabF).CornerRadius = UDim.new(0, 8)

local TABS = {
    {lbl="All",   sea=0, col=ACCENT},
    {lbl="Sea 1", sea=1, col=SEA1},
    {lbl="Sea 2", sea=2, col=SEA2},
    {lbl="Sea 3", sea=3, col=SEA3},
}
local tabBtns = {}
local TW = math.floor((WW - 16 - 16) / 4)

for i, td in ipairs(TABS) do
    local bx = 4 + (i-1)*(TW + 3)
    local b = Instance.new("TextButton", tabF)
    b.Size = UDim2.new(0, TW, 0, 26)
    b.Position = UDim2.new(0, bx, 0.5, -13)
    b.BackgroundColor3 = CARD
    b.BorderSizePixel = 0
    b.Text = td.lbl
    b.TextSize = 12
    b.Font = Enum.Font.Gotham
    b.TextColor3 = SUB
    b.AutoButtonColor = false
    b.ZIndex = 12
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    table.insert(tabBtns, {b=b, td=td})

    b.MouseEnter:Connect(function()
        if activeSea ~= td.sea then tw(b, {BackgroundColor3=CARDHOV}, 0.1) end
    end)
    b.MouseLeave:Connect(function()
        if activeSea ~= td.sea then tw(b, {BackgroundColor3=CARD}, 0.1) end
    end)
end

local function updateTabs()
    for _, t in ipairs(tabBtns) do
        local on = t.td.sea == activeSea
        tw(t.b, {BackgroundColor3 = on and t.td.col or CARD}, 0.14)
        t.b.Font = on and Enum.Font.GothamBold or Enum.Font.Gotham
        t.b.TextColor3 = on and WHITE or SUB
    end
end
updateTabs()

-- ── SEARCH BAR ─────────────────────────────────
local srchF = Instance.new("Frame", win)
srchF.Size = UDim2.new(1, -16, 0, 34)
srchF.Position = UDim2.new(0, 8, 0, 96)
srchF.BackgroundColor3 = PANEL
srchF.BorderSizePixel = 0
srchF.ZIndex = 11
Instance.new("UICorner", srchF).CornerRadius = UDim.new(0, 8)
local srchStroke = Instance.new("UIStroke", srchF)
srchStroke.Color = Color3.fromRGB(65, 65, 65)
srchStroke.Thickness = 1

local srchIco = Instance.new("TextLabel", srchF)
srchIco.Size = UDim2.new(0, 32, 1, 0)
srchIco.BackgroundTransparency = 1
srchIco.Text = "🔍"
srchIco.TextSize = 14
srchIco.Font = Enum.Font.Gotham
srchIco.TextXAlignment = Enum.TextXAlignment.Center
srchIco.TextYAlignment = Enum.TextYAlignment.Center
srchIco.ZIndex = 12

local srchTB = Instance.new("TextBox", srchF)
srchTB.Size = UDim2.new(1, -38, 0.84, 0)
srchTB.Position = UDim2.new(0, 34, 0.08, 0)
srchTB.BackgroundTransparency = 1
srchTB.BorderSizePixel = 0
srchTB.Text = ""
srchTB.PlaceholderText = "Tìm tên đảo..."
srchTB.PlaceholderColor3 = DIM
srchTB.TextSize = 13
srchTB.Font = Enum.Font.Gotham
srchTB.TextColor3 = WHITE
srchTB.TextXAlignment = Enum.TextXAlignment.Left
srchTB.ClearTextOnFocus = false
srchTB.ZIndex = 12

srchF.MouseEnter:Connect(function() tw(srchF, {BackgroundColor3=CARDHOV}, 0.1) end)
srchF.MouseLeave:Connect(function() tw(srchF, {BackgroundColor3=PANEL}, 0.1) end)

-- ── SCROLLING LIST ─────────────────────────────
-- Position: top=136, height = WH - 136 - 54(exec) - 10(gap) - 16(progress)
local LIST_Y = 136
local LIST_H = WH - LIST_Y - 54 - 10 - 20   -- = 568-136-54-10-20 = 348

local scroll = Instance.new("ScrollingFrame", win)
scroll.Name                = "IslandScroll"
scroll.Size                = UDim2.new(1, -16, 0, LIST_H)
scroll.Position            = UDim2.new(0, 8, 0, LIST_Y)
scroll.BackgroundColor3    = PANEL
scroll.BorderSizePixel     = 0
scroll.ScrollBarThickness  = 5
scroll.ScrollBarImageColor3= ACCENT
scroll.ScrollingDirection  = Enum.ScrollingDirection.Y
scroll.CanvasSize          = UDim2.new(0, 0, 0, 0)  -- set manually in refreshList
scroll.ZIndex              = 11
scroll.ClipsDescendants    = true
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 8)

-- ── EXEC BUTTON ────────────────────────────────
local EXEC_Y = LIST_Y + LIST_H + 8

local execF = Instance.new("Frame", win)
execF.Size = UDim2.new(1, -16, 0, 44)
execF.Position = UDim2.new(0, 8, 0, EXEC_Y)
execF.BackgroundColor3 = CARD
execF.BorderSizePixel = 0
execF.ZIndex = 11
Instance.new("UICorner", execF).CornerRadius = UDim.new(0, 10)
local execStroke = Instance.new("UIStroke", execF)
execStroke.Color = Color3.fromRGB(65, 65, 65)
execStroke.Thickness = 1

local execIco = Instance.new("TextLabel", execF)
execIco.Size = UDim2.new(0, 38, 1, 0)
execIco.BackgroundTransparency = 1
execIco.Text = "⚡"
execIco.TextSize = 20
execIco.Font = Enum.Font.Gotham
execIco.TextColor3 = DIM
execIco.TextXAlignment = Enum.TextXAlignment.Center
execIco.TextYAlignment = Enum.TextYAlignment.Center
execIco.ZIndex = 12

local execTxt = Instance.new("TextLabel", execF)
execTxt.Size = UDim2.new(1, -44, 1, 0)
execTxt.Position = UDim2.new(0, 40, 0, 0)
execTxt.BackgroundTransparency = 1
execTxt.Text = "Chọn một đảo để bắt đầu"
execTxt.TextSize = 14
execTxt.Font = Enum.Font.GothamBold
execTxt.TextColor3 = DIM
execTxt.TextXAlignment = Enum.TextXAlignment.Left
execTxt.TextYAlignment = Enum.TextYAlignment.Center
execTxt.TextTruncate = Enum.TextTruncate.AtEnd
execTxt.ZIndex = 12

local execBtn = Instance.new("TextButton", execF)
execBtn.Size = UDim2.new(1, 0, 1, 0)
execBtn.BackgroundTransparency = 1
execBtn.BorderSizePixel = 0
execBtn.Text = ""
execBtn.AutoButtonColor = false
execBtn.ZIndex = 13

-- ── PROGRESS ───────────────────────────────────
local PROG_Y = EXEC_Y + 44 + 6

local progBg = Instance.new("Frame", win)
progBg.Size = UDim2.new(1, -16, 0, 5)
progBg.Position = UDim2.new(0, 8, 0, PROG_Y)
progBg.BackgroundColor3 = CARD
progBg.BorderSizePixel = 0
progBg.Visible = false
progBg.ZIndex = 11
Instance.new("UICorner", progBg).CornerRadius = UDim.new(0, 3)

local progFill = Instance.new("Frame", progBg)
progFill.Size = UDim2.new(0, 0, 1, 0)
progFill.BackgroundColor3 = ACCENT
progFill.BorderSizePixel = 0
progFill.ZIndex = 12
Instance.new("UICorner", progFill).CornerRadius = UDim.new(0, 3)

local statTxt = Instance.new("TextLabel", win)
statTxt.Size = UDim2.new(1, -16, 0, 16)
statTxt.Position = UDim2.new(0, 8, 0, PROG_Y + 8)
statTxt.BackgroundTransparency = 1
statTxt.Text = ""
statTxt.TextSize = 11
statTxt.Font = Enum.Font.Gotham
statTxt.TextColor3 = SUB
statTxt.TextXAlignment = Enum.TextXAlignment.Left
statTxt.ZIndex = 12
statTxt.Visible = false

-- ═══════════════════════════════════════════════
-- BUILD CARD  (parent = scroll, position manual)
-- ═══════════════════════════════════════════════
local CH  = 56   -- card height
local CG  = 4    -- card gap
local CP  = 6    -- padding top/bottom

local function buildCard(island, idx)
    local yp = CP + (idx - 1) * (CH + CG)

    local card = Instance.new("Frame", scroll)
    card.Size = UDim2.new(1, -12, 0, CH)
    card.Position = UDim2.new(0, 6, 0, yp)
    card.BackgroundColor3 = CARD
    card.BorderSizePixel = 0
    card.ZIndex = 12   -- same ZIndex context as scroll (ZIndex.Global)
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 7)
    local cSt = Instance.new("UIStroke", card)
    cSt.Color = Color3.fromRGB(65, 65, 65)
    cSt.Thickness = 1

    -- left colour stripe
    local stripe = Instance.new("Frame", card)
    stripe.Size = UDim2.new(0, 3, 0, 36)
    stripe.Position = UDim2.new(0, 0, 0.5, -18)
    stripe.BackgroundColor3 = seaC(island.sea)
    stripe.BorderSizePixel = 0
    stripe.ZIndex = 13
    Instance.new("UICorner", stripe).CornerRadius = UDim.new(0, 2)

    -- sea badge
    local badge = Instance.new("Frame", card)
    badge.Size = UDim2.new(0, 26, 0, 17)
    badge.Position = UDim2.new(0, 8, 0.5, -8)
    badge.BackgroundColor3 = seaC(island.sea)
    badge.BackgroundTransparency = 0.65
    badge.BorderSizePixel = 0
    badge.ZIndex = 13
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 5)
    local bLbl = Instance.new("TextLabel", badge)
    bLbl.Size = UDim2.new(1, 0, 1, 0)
    bLbl.BackgroundTransparency = 1
    bLbl.Text = "S"..island.sea
    bLbl.TextSize = 10
    bLbl.Font = Enum.Font.GothamBold
    bLbl.TextColor3 = seaC(island.sea)
    bLbl.TextXAlignment = Enum.TextXAlignment.Center
    bLbl.TextYAlignment = Enum.TextYAlignment.Center
    bLbl.ZIndex = 14

    -- island name
    local nL = Instance.new("TextLabel", card)
    nL.Size = UDim2.new(0, 285, 0, 22)
    nL.Position = UDim2.new(0, 40, 0, 7)
    nL.BackgroundTransparency = 1
    nL.Text = island.name
    nL.TextSize = 14
    nL.Font = Enum.Font.GothamBold
    nL.TextColor3 = WHITE
    nL.TextXAlignment = Enum.TextXAlignment.Left
    nL.TextTruncate = Enum.TextTruncate.AtEnd
    nL.ZIndex = 13

    -- level + coords
    local iL = Instance.new("TextLabel", card)
    iL.Size = UDim2.new(0, 320, 0, 15)
    iL.Position = UDim2.new(0, 40, 0, 30)
    iL.BackgroundTransparency = 1
    iL.Text = ("Lv.%d   %.0f, %.0f, %.0f"):format(
        island.lvl, island.pos.X, island.pos.Y, island.pos.Z)
    iL.TextSize = 11
    iL.Font = Enum.Font.Gotham
    iL.TextColor3 = DIM
    iL.TextXAlignment = Enum.TextXAlignment.Left
    iL.ZIndex = 13

    -- radio
    local radio = Instance.new("Frame", card)
    radio.Size = UDim2.new(0, 17, 0, 17)
    radio.Position = UDim2.new(1, -24, 0.5, -8)
    radio.BackgroundColor3 = PANEL
    radio.BorderSizePixel = 0
    radio.ZIndex = 13
    Instance.new("UICorner", radio).CornerRadius = UDim.new(0, 9)
    local rSt = Instance.new("UIStroke", radio)
    rSt.Color = Color3.fromRGB(80, 80, 80); rSt.Thickness = 1

    local dot = Instance.new("Frame", radio)
    dot.Size = UDim2.new(0, 9, 0, 9)
    dot.Position = UDim2.new(0.5, -4, 0.5, -4)
    dot.BackgroundColor3 = ACCENT
    dot.BackgroundTransparency = 1
    dot.BorderSizePixel = 0
    dot.ZIndex = 14
    Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 5)

    -- click overlay
    local clk = Instance.new("TextButton", card)
    clk.Size = UDim2.new(1, 0, 1, 0)
    clk.BackgroundTransparency = 1
    clk.BorderSizePixel = 0
    clk.Text = ""
    clk.AutoButtonColor = false
    clk.ZIndex = 15

    clk.MouseEnter:Connect(function()
        if selCard ~= card then tw(card, {BackgroundColor3=CARDHOV}, 0.1) end
    end)
    clk.MouseLeave:Connect(function()
        if selCard ~= card then tw(card, {BackgroundColor3=CARD}, 0.1) end
    end)

    clk.MouseButton1Click:Connect(function()
        -- deselect old
        if selCard and selCard ~= card then
            tw(selCard, {BackgroundColor3=CARD}, 0.14)
            local os = selCard:FindFirstChildOfClass("UIStroke")
            if os then os.Color = Color3.fromRGB(65,65,65) end
            if selDot then tw(selDot, {BackgroundTransparency=1}, 0.14) end
        end
        -- select new
        selCard    = card
        selDot     = dot
        selIsland  = island
        tw(card, {BackgroundColor3=CARDSEL}, 0.14)
        cSt.Color = ACCENT
        tw(dot, {BackgroundTransparency=0}, 0.14)
        -- update exec button
        tw(execF, {BackgroundColor3=ACCENT}, 0.18)
        execTxt.Text = "Reset Teleport  →  " .. island.name
        execTxt.TextColor3 = WHITE
        execIco.TextColor3 = WHITE
    end)
end

-- ═══════════════════════════════════════════════
-- REFRESH LIST
-- ═══════════════════════════════════════════════
local function refreshList()
    -- clear old
    for _, ch in ipairs(scroll:GetChildren()) do
        if ch:IsA("Frame") or ch:IsA("TextLabel") then
            ch:Destroy()
        end
    end
    selCard   = nil
    selDot    = nil
    selIsland = nil
    tw(execF, {BackgroundColor3=CARD}, 0.14)
    execTxt.Text = "Chọn một đảo để bắt đầu"
    execTxt.TextColor3 = DIM
    execIco.TextColor3 = DIM

    -- filter
    local q = activeQ:lower()
    local list = {}
    for _, isl in ipairs(ISLANDS) do
        local okSea  = activeSea == 0 or isl.sea == activeSea
        local okName = q == "" or isl.name:lower():find(q, 1, true)
        if okSea and okName then
            table.insert(list, isl)
        end
    end

    if #list == 0 then
        local el = Instance.new("TextLabel", scroll)
        el.Size = UDim2.new(1, 0, 0, 50)
        el.Position = UDim2.new(0, 0, 0, 10)
        el.BackgroundTransparency = 1
        el.Text = "Không tìm thấy đảo nào"
        el.TextSize = 13
        el.Font = Enum.Font.Gotham
        el.TextColor3 = DIM
        el.ZIndex = 12
        el.TextXAlignment = Enum.TextXAlignment.Center
        el.TextYAlignment = Enum.TextYAlignment.Center
        scroll.CanvasSize = UDim2.new(0, 0, 0, 70)
        return
    end

    -- build cards
    for i, isl in ipairs(list) do
        buildCard(isl, i)
    end

    -- set canvas height manually (KEY FIX)
    local totalH = CP + #list * (CH + CG) - CG + CP
    scroll.CanvasSize = UDim2.new(0, 0, 0, totalH)
end

-- ═══════════════════════════════════════════════
-- WIRE TABS + SEARCH
-- ═══════════════════════════════════════════════
for _, t in ipairs(tabBtns) do
    t.b.MouseButton1Click:Connect(function()
        activeSea = t.td.sea
        updateTabs()
        refreshList()
    end)
end

srchTB:GetPropertyChangedSignal("Text"):Connect(function()
    activeQ = srchTB.Text
    refreshList()
end)

-- ═══════════════════════════════════════════════
-- EXEC BUTTON EVENTS
-- ═══════════════════════════════════════════════
execBtn.MouseEnter:Connect(function()
    if selIsland then tw(execF, {BackgroundColor3=ACCH}, 0.1) end
end)
execBtn.MouseLeave:Connect(function()
    if selIsland then tw(execF, {BackgroundColor3=ACCENT}, 0.1) end
end)
execBtn.MouseButton1Down:Connect(function()
    if selIsland then tw(execF, {BackgroundColor3=ACCP}, 0.07) end
end)
execBtn.MouseButton1Up:Connect(function()
    if selIsland then tw(execF, {BackgroundColor3=ACCENT}, 0.07) end
end)
execBtn.MouseButton1Click:Connect(function()
    if not selIsland or isBusy then return end
    local isl = selIsland
    execTxt.Text = "⏳  Đang thực hiện..."
    execTxt.TextColor3 = SUB
    tw(execF, {BackgroundColor3=CARD}, 0.18)
    progBg.Visible  = true
    statTxt.Visible = true

    doTP(isl,
        function(msg, pct)
            statTxt.Text = msg
            tw(progFill, {Size=UDim2.new(pct, 0, 1, 0)}, 0.28)
        end,
        function(ok, is2)
            if ok then
                progFill.BackgroundColor3 = SUCCESS
                tw(progFill, {Size=UDim2.new(1,0,1,0)}, 0.25)
                statTxt.Text = "✅  Đã teleport đến " .. is2.name
                statTxt.TextColor3 = SUCCESS
                execTxt.Text = "✅  " .. is2.name .. " — Thành công!"
                execTxt.TextColor3 = WHITE
                tw(execF, {BackgroundColor3=SUCCESS}, 0.2)
            else
                progFill.BackgroundColor3 = WARN
                statTxt.Text = "⚠️  Server có thể giới hạn teleport"
                statTxt.TextColor3 = WARN
                execTxt.Text = "⚠️  Thử lại?"
                execTxt.TextColor3 = WHITE
                tw(execF, {BackgroundColor3=WARN}, 0.2)
            end
            task.wait(3)
            progFill.BackgroundColor3 = ACCENT
            statTxt.TextColor3 = SUB
            if selIsland then
                tw(execF, {BackgroundColor3=ACCENT}, 0.2)
                execTxt.Text = "Reset Teleport  →  " .. selIsland.name
                execTxt.TextColor3 = WHITE
            end
        end
    )
end)

-- ═══════════════════════════════════════════════
-- OPEN ANIMATION + LOAD
-- ═══════════════════════════════════════════════
win.Size     = UDim2.new(0, WW, 0, 0)
win.Position = UDim2.new(0.5, -WW/2, 0.5, 0)
tw(win, {
    Size     = UDim2.new(0, WW, 0, WH),
    Position = UDim2.new(0.5, -WW/2, 0.5, -WH/2),
}, 0.38, Enum.EasingStyle.Back)

task.wait(0.1)
refreshList()

print("✅ Reset Teleport v4 — " .. #ISLANDS .. " đảo loaded")
