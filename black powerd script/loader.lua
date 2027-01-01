-- ============================================================
-- 自构建多源 Loader Hub（PC + 手机适配）
-- 纯 Instance.new，无第三方 UI 库
-- ============================================================

local FILES = {
    decoded = "jnkie_decoded_main.lua",
    main    = "jnkie_downloaded_main.lua",
}

local BASES = {
    "https://cdn.jsdelivr.net/gh/tbhhhhh/Script@main/black%20powerd%20script/",
    "https://cdn.statically.io/gh/tbhhhhh/Script/main/black%20powerd%20script/",
    "https://raw.githubusercontent.com/tbhhhhh/Script/main/black%20powerd%20script/",
    "https://ghproxy.net/https://raw.githubusercontent.com/tbhhhhh/Script/main/black%20powerd%20script/",
}

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")

local parentGui
local okCore = pcall(function() parentGui = CoreGui end)
if not okCore or not parentGui then
    parentGui = Players.LocalPlayer:WaitForChild("PlayerGui")
end
if parentGui:FindFirstChild("JnkieLoaderGui") then
    parentGui.JnkieLoaderGui:Destroy()
end

-- 主题
local T = {
    bg      = Color3.fromRGB(20, 20, 26),
    panel   = Color3.fromRGB(28, 28, 36),
    header  = Color3.fromRGB(36, 36, 46),
    card    = Color3.fromRGB(40, 40, 50),
    input   = Color3.fromRGB(46, 46, 58),
    accent  = Color3.fromRGB(185, 52, 70),
    accent2 = Color3.fromRGB(60, 160, 90),
    text    = Color3.fromRGB(240, 240, 245),
    sub     = Color3.fromRGB(150, 150, 165),
    dim     = Color3.fromRGB(110, 110, 125),
    err     = Color3.fromRGB(255, 100, 100),
    barBg   = Color3.fromRGB(52, 52, 64),
}

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "JnkieLoaderGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parentGui

-- 主窗口
local win = Instance.new("Frame")
win.Name = "Window"
win.AnchorPoint = Vector2.new(0.5, 0.5)
win.Position = UDim2.new(0.5, 0, 0.5, 0)
win.Size = UDim2.new(0, 420, 0, 320)
win.BackgroundColor3 = T.panel
win.BorderSizePixel = 0
win.Active = true
win.Parent = gui

local winCorner = Instance.new("UICorner")
winCorner.CornerRadius = UDim.new(0, 14)
winCorner.Parent = win

-- 缩放
local scale = Instance.new("UIScale")
scale.Parent = win
local function updateScale()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(900, 600)
    scale.Scale = math.max(math.min(vp.X / 500, vp.Y / 420, 1), 0.62)
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

-- 拖拽
local dragging, dragStart, startPos
win.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = win.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - dragStart
        win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- 标题栏
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = T.header
header.BorderSizePixel = 0
header.Parent = win

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 14)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.new(0, 18, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Loader Hub"
title.TextColor3 = T.text
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 34, 0, 34)
minBtn.Position = UDim2.new(1, -80, 0, 7)
minBtn.BackgroundTransparency = 1
minBtn.Text = "—"
minBtn.TextColor3 = T.sub
minBtn.TextSize = 20
minBtn.Font = Enum.Font.GothamBold
minBtn.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 34, 0, 34)
closeBtn.Position = UDim2.new(1, -42, 0, 7)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = T.sub
closeBtn.TextSize = 20
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = header
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

-- 标签栏
local tabsFrame = Instance.new("Frame")
tabsFrame.Size = UDim2.new(1, -32, 0, 36)
tabsFrame.Position = UDim2.new(0, 16, 0, 58)
tabsFrame.BackgroundTransparency = 1
tabsFrame.Parent = win

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 8)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabsFrame

local function makeTab(text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 100, 1, 0)
    b.BackgroundColor3 = T.card
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = T.sub
    b.TextSize = 14
    b.Font = Enum.Font.Gotham
    b.Parent = tabsFrame
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    return b
end

local tabKey = makeTab("Key")
local tabInfo = makeTab("关于")

-- 内容容器
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -32, 1, -110)
content.Position = UDim2.new(0, 16, 0, 102)
content.BackgroundTransparency = 1
content.Parent = win

-- Key 页
local pageKey = Instance.new("Frame")
pageKey.Size = UDim2.new(1, 0, 1, 0)
pageKey.BackgroundTransparency = 1
pageKey.Parent = content

local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, 0, 0, 20)
hint.Position = UDim2.new(0, 0, 0, 0)
hint.BackgroundTransparency = 1
hint.Text = "输入 key 后点击启动，自动选择可用线路"
hint.TextColor3 = T.sub
hint.TextSize = 13
hint.Font = Enum.Font.Gotham
hint.TextXAlignment = Enum.TextXAlignment.Left
hint.Parent = pageKey

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, 0, 0, 46)
box.Position = UDim2.new(0, 0, 0, 28)
box.BackgroundColor3 = T.input
box.BorderSizePixel = 0
box.Text = ""
box.PlaceholderText = "输入你的 key..."
box.TextColor3 = T.text
box.PlaceholderColor3 = T.dim
box.TextSize = 15
box.Font = Enum.Font.Gotham
box.ClearTextOnFocus = false
box.Parent = pageKey
local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 8)
boxCorner.Parent = box

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0, 82)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = T.sub
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = pageKey

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, 0, 0, 10)
barBg.Position = UDim2.new(0, 0, 0, 110)
barBg.BackgroundColor3 = T.barBg
barBg.BorderSizePixel = 0
barBg.Parent = pageKey
local barBgCorner = Instance.new("UICorner")
barBgCorner.CornerRadius = UDim.new(0, 5)
barBgCorner.Parent = barBg

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 0, 1, 0)
bar.BackgroundColor3 = T.accent
bar.BorderSizePixel = 0
bar.Parent = barBg
local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 5)
barCorner.Parent = bar

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, 0, 0, 50)
btn.Position = UDim2.new(0, 0, 0, 132)
btn.BackgroundColor3 = T.accent
btn.BorderSizePixel = 0
btn.Text = "启动"
btn.TextColor3 = T.text
btn.TextSize = 16
btn.Font = Enum.Font.GothamBold
btn.Parent = pageKey
local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = btn

-- 关于页
local pageInfo = Instance.new("Frame")
pageInfo.Size = UDim2.new(1, 0, 1, 0)
pageInfo.BackgroundTransparency = 1
pageInfo.Visible = false
pageInfo.Parent = content

local infoText = Instance.new("TextLabel")
infoText.Size = UDim2.new(1, 0, 1, 0)
infoText.BackgroundTransparency = 1
infoText.Text = "多源自动回退：jsDelivr / Statically / GitHub Raw / 反代\nkey 仅在本次会话生效，不写入仓库\n支持 PC 与移动端触控"
infoText.TextColor3 = T.sub
infoText.TextSize = 14
infoText.Font = Enum.Font.Gotham
infoText.TextWrapped = true
infoText.TextYAlignment = Enum.TextYAlignment.Top
infoText.TextXAlignment = Enum.TextXAlignment.Left
infoText.Parent = pageInfo

-- 标签切换
local function selectTab(which)
    if which == "key" then
        pageKey.Visible = true
        pageInfo.Visible = false
        tabKey.BackgroundColor3 = T.accent
        tabKey.TextColor3 = T.text
        tabInfo.BackgroundColor3 = T.card
        tabInfo.TextColor3 = T.sub
    else
        pageKey.Visible = false
        pageInfo.Visible = true
        tabInfo.BackgroundColor3 = T.accent
        tabInfo.TextColor3 = T.text
        tabKey.BackgroundColor3 = T.card
        tabKey.TextColor3 = T.sub
    end
end
selectTab("key")
tabKey.MouseButton1Click:Connect(function() selectTab("key") end)
tabInfo.MouseButton1Click:Connect(function() selectTab("info") end)

-- 下载封装
local function httpGet(url)
    local req = (getgenv and getgenv().request) or request or (http and http.request)
    if type(req) == "function" then
        local ok, res = pcall(req, { Url = url, Method = "GET" })
        if ok and type(res) == "table" then
            local body = res.Body or res.body
            if type(body) == "string" and #body > 0 then return body end
        end
    end
    local ok2, body2 = pcall(function() return game:HttpGet(url) end)
    if ok2 and type(body2) == "string" and #body2 > 0 then return body2 end
    return nil
end

local function fetchFile(filename)
    local cb = "?t=" .. tostring(os.time())
    for _, base in ipairs(BASES) do
        local url = base .. filename .. cb
        local body = httpGet(url)
        if type(body) == "string" and #body > 0 then
            print("[Loader] 成功:", url)
            return body
        end
        warn("[Loader] 失败:", url)
    end
    return nil
end

local running = false
local function resetBtn()
    running = false
    btn.Text = "启动"
    btn.BackgroundColor3 = T.accent
end
local function fail(msg)
    status.Text = "❌ " .. msg
    status.TextColor3 = T.err
    resetBtn()
end

btn.MouseButton1Click:Connect(function()
    if running then return end
    local key = box.Text:gsub("^%s+", ""):gsub("%s+$", "")
    if key == "" then
        status.Text = "❌ 请输入 key"
        status.TextColor3 = T.err
        return
    end

    running = true
    btn.Text = "加载中..."
    btn.BackgroundColor3 = T.dim
    status.Text = "⏳ 准备中..."
    status.TextColor3 = T.sub
    bar.Size = UDim2.new(0, 0, 1, 0)

    getgenv().SCRIPT_KEY = key
    SCRIPT_KEY = key

    status.Text = "⏳ 下载 decoded..."
    bar.Size = UDim2.new(0.15, 0, 1, 0)
    local decSrc = fetchFile(FILES.decoded)
    if not decSrc then fail("下载 decoded 失败") return end
    bar.Size = UDim2.new(0.45, 0, 1, 0)

    local decFn, decErr = loadstring(decSrc, "decoded")
    if not decFn then warn("[Loader] "..tostring(decErr)) fail("decoded 编译失败") return end
    local ok1, err1 = pcall(decFn)
    if not ok1 then warn("[Loader] "..tostring(err1)) fail("decoded 执行失败") return end
    bar.Size = UDim2.new(0.6, 0, 1, 0)

    status.Text = "⏳ 下载 main..."
    local mainSrc = fetchFile(FILES.main)
    if not mainSrc then fail("下载 main 失败") return end
    bar.Size = UDim2.new(0.9, 0, 1, 0)

    local mainFn, mainErr = loadstring(mainSrc, "main")
    if not mainFn then warn("[Loader] "..tostring(mainErr)) fail("main 编译失败") return end
    local ok2, err2 = pcall(mainFn)
    if not ok2 then warn("[Loader] "..tostring(err2)) fail("执行失败，请检查 key") return end

    bar.Size = UDim2.new(1, 0, 1, 0)
    status.Text = "✅ 启动成功"
    status.TextColor3 = T.accent2
    btn.Text = "已启动"
    btn.BackgroundColor3 = T.accent2

    task.wait(0.8)
    gui:Destroy()
end)
