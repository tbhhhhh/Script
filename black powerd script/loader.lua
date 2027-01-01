-- ============================================================
-- 纯自建 Junkie Loader（PC + 手机适配）
-- GitHub: tbhhhhh/Script / black powerd script
-- ============================================================

local BASE = "https://raw.githubusercontent.com/tbhhhhh/Script/main/black%20powerd%20script/"

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

-- 选择父级：优先 CoreGui，失败回退 PlayerGui
local parentGui
local okCore = pcall(function()
    parentGui = CoreGui
end)
if not okCore or not parentGui then
    parentGui = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- 清理旧 GUI
if parentGui:FindFirstChild("JnkieLoaderGui") then
    parentGui.JnkieLoaderGui:Destroy()
end

-- ================= 主 GUI =================
local gui = Instance.new("ScreenGui")
gui.Name = "JnkieLoaderGui"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.Parent = parentGui

-- ================= 自适应面板 =================
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.new(0.5, 0, 0.5, 0)
panel.Size = UDim2.new(0, 380, 0, 270)
panel.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
panel.BorderSizePixel = 0
panel.Active = true
panel.Parent = gui

-- UIScale：小屏自动缩小
local uiScale = Instance.new("UIScale")
uiScale.Parent = panel

local function updateScale()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
    local scale = math.min(vp.X / 440, vp.Y / 340, 1)
    uiScale.Scale = math.max(scale, 0.65)
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 12)
panelCorner.Parent = panel

-- 触摸拖动（PC 仍可用）
local dragging, dragStart, startPos
panel.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = panel.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- 标题栏
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
header.BorderSizePixel = 0
header.Parent = panel

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 16, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Junkie Loader"
title.TextColor3 = Color3.fromRGB(240, 240, 245)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 36, 0, 36)
close.Position = UDim2.new(1, -42, 0, 4)
close.BackgroundTransparency = 1
close.Text = "✕"
close.TextColor3 = Color3.fromRGB(170, 170, 180)
close.TextSize = 20
close.Font = Enum.Font.GothamBold
close.Parent = header
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- 说明
local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, -32, 0, 20)
hint.Position = UDim2.new(0, 16, 0, 52)
hint.BackgroundTransparency = 1
hint.Text = "请输入 key 后点击启动"
hint.TextColor3 = Color3.fromRGB(150, 150, 165)
hint.TextSize = 13
hint.Font = Enum.Font.Gotham
hint.TextXAlignment = Enum.TextXAlignment.Left
hint.Parent = panel

-- 输入框（加高，方便手机点击）
local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -32, 0, 48)
box.Position = UDim2.new(0, 16, 0, 78)
box.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
box.BorderSizePixel = 0
box.Text = ""
box.PlaceholderText = "输入你的 key..."
box.TextColor3 = Color3.fromRGB(240, 240, 245)
box.PlaceholderColor3 = Color3.fromRGB(110, 110, 120)
box.TextSize = 15
box.Font = Enum.Font.Gotham
box.ClearTextOnFocus = false
box.Parent = panel

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = box

-- 状态
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -32, 0, 20)
status.Position = UDim2.new(0, 16, 0, 132)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(180, 180, 190)
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = panel

-- 进度条
local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, -32, 0, 10)
barBg.Position = UDim2.new(0, 16, 0, 160)
barBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
barBg.BorderSizePixel = 0
barBg.Parent = panel

local barBgCorner = Instance.new("UICorner")
barBgCorner.CornerRadius = UDim.new(0, 5)
barBgCorner.Parent = barBg

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 0, 1, 0)
bar.BackgroundColor3 = Color3.fromRGB(190, 60, 75)
bar.BorderSizePixel = 0
bar.Parent = barBg

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 5)
barCorner.Parent = bar

-- 启动按钮（加高）
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -32, 0, 50)
btn.Position = UDim2.new(0, 16, 0, 186)
btn.BackgroundColor3 = Color3.fromRGB(190, 50, 65)
btn.BorderSizePixel = 0
btn.Text = "启动"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.TextSize = 16
btn.Font = Enum.Font.GothamBold
btn.Parent = panel

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = btn

-- 底部
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -32, 0, 18)
footer.Position = UDim2.new(0, 16, 0, 242)
footer.BackgroundTransparency = 1
footer.Text = "key 仅保存在本次会话，不写入仓库"
footer.TextColor3 = Color3.fromRGB(110, 110, 120)
footer.TextSize = 12
footer.Font = Enum.Font.Gotham
footer.TextXAlignment = Enum.TextXAlignment.Left
footer.Parent = panel

-- ================= 下载封装 =================
local function httpGet(url)
    local req = (getgenv and getgenv().request) or request or (http and http.request)
    if type(req) == "function" then
        local ok, res = pcall(req, { Url = url, Method = "GET" })
        if ok and type(res) == "table" then
            local body = res.Body or res.body
            if type(body) == "string" and #body > 0 then
                return body
            end
        end
    end
    local ok2, body2 = pcall(function()
        return game:HttpGet(url)
    end)
    if ok2 and type(body2) == "string" and #body2 > 0 then
        return body2
    end
    return nil
end

-- ================= 启动逻辑 =================
local running = false

local function resetBtn()
    running = false
    btn.Text = "启动"
    btn.BackgroundColor3 = Color3.fromRGB(190, 50, 65)
end

local function fail(msg)
    status.Text = "❌ " .. msg
    status.TextColor3 = Color3.fromRGB(255, 100, 100)
    resetBtn()
end

btn.MouseButton1Click:Connect(function()
    if running then return end

    local key = box.Text:gsub("^%s+", ""):gsub("%s+$", "")
    if key == "" then
        status.Text = "❌ 请输入 key"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        return
    end

    running = true
    btn.Text = "加载中..."
    btn.BackgroundColor3 = Color3.fromRGB(110, 110, 125)
    status.Text = "⏳ 正在准备..."
    status.TextColor3 = Color3.fromRGB(180, 180, 190)
    bar.Size = UDim2.new(0, 0, 1, 0)

    getgenv().SCRIPT_KEY = key
    SCRIPT_KEY = key

    local cacheBust = "?t=" .. tostring(os.time())

    status.Text = "⏳ 下载 decoded..."
    bar.Size = UDim2.new(0.15, 0, 1, 0)
    local decSrc = httpGet(BASE .. "jnkie_decoded_main.lua" .. cacheBust)
    if not decSrc then fail("下载 decoded 失败") return end
    bar.Size = UDim2.new(0.45, 0, 1, 0)

    local decFn, decErr = loadstring(decSrc, "decoded")
    if not decFn then warn("[Loader] "..tostring(decErr)) fail("decoded 编译失败") return end

    local ok1, err1 = pcall(decFn)
    if not ok1 then warn("[Loader] "..tostring(err1)) fail("decoded 执行失败") return end
    bar.Size = UDim2.new(0.6, 0, 1, 0)

    status.Text = "⏳ 下载 main..."
    local mainSrc = httpGet(BASE .. "jnkie_downloaded_main.lua" .. cacheBust)
    if not mainSrc then fail("下载 main 失败") return end
    bar.Size = UDim2.new(0.9, 0, 1, 0)

    local mainFn, mainErr = loadstring(mainSrc, "main")
    if not mainFn then warn("[Loader] "..tostring(mainErr)) fail("main 编译失败") return end

    local ok2, err2 = pcall(mainFn)
    if not ok2 then warn("[Loader] "..tostring(err2)) fail("执行失败，请检查 key") return end

    bar.Size = UDim2.new(1, 0, 1, 0)
    status.Text = "✅ 启动成功"
    status.TextColor3 = Color3.fromRGB(100, 220, 120)
    btn.Text = "已启动"
    btn.BackgroundColor3 = Color3.fromRGB(60, 160, 90)

    task.wait(0.6)
    gui:Destroy()
end)
