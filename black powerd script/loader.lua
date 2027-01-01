-- ============================================================
-- 自建 Junkie Loader 完整版
-- GitHub: tbhhhhh/Script / black powerd script
-- ============================================================

local BASE = "https://raw.githubusercontent.com/tbhhhhh/Script/main/black%20powerd%20script/"

local CoreGui = game:GetService("CoreGui")

if CoreGui:FindFirstChild("JnkieLoaderGui") then
    CoreGui.JnkieLoaderGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "JnkieLoaderGui"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = CoreGui

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.new(0, 380, 0, 240)
panel.Position = UDim2.new(0.5, -190, 0.5, -120)
panel.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
panel.BorderSizePixel = 0
panel.Active = true
panel.Draggable = true
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 10)
panelCorner.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 40)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Junkie Loader"
title.TextColor3 = Color3.fromRGB(240, 240, 240)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = panel

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 28, 0, 28)
close.Position = UDim2.new(1, -34, 0, 6)
close.BackgroundTransparency = 1
close.Text = "✕"
close.TextColor3 = Color3.fromRGB(180, 180, 190)
close.TextSize = 18
close.Font = Enum.Font.GothamBold
close.Parent = panel
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, -30, 0, 20)
hint.Position = UDim2.new(0, 15, 0, 40)
hint.BackgroundTransparency = 1
hint.Text = "请输入 key 后点击启动"
hint.TextColor3 = Color3.fromRGB(160, 160, 170)
hint.TextSize = 13
hint.Font = Enum.Font.Gotham
hint.TextXAlignment = Enum.TextXAlignment.Left
hint.Parent = panel

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -30, 0, 40)
box.Position = UDim2.new(0, 15, 0, 68)
box.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
box.BorderSizePixel = 0
box.Text = ""
box.PlaceholderText = "输入你的 key..."
box.TextColor3 = Color3.fromRGB(240, 240, 240)
box.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
box.TextSize = 14
box.Font = Enum.Font.Gotham
box.ClearTextOnFocus = false
box.Parent = panel

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = box

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 20)
status.Position = UDim2.new(0, 15, 0, 116)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(180, 180, 190)
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = panel

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -30, 0, 42)
btn.Position = UDim2.new(0, 15, 0, 150)
btn.BackgroundColor3 = Color3.fromRGB(180, 45, 60)
btn.BorderSizePixel = 0
btn.Text = "启动"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.TextSize = 15
btn.Font = Enum.Font.GothamBold
btn.Parent = panel

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = btn

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -30, 0, 18)
footer.Position = UDim2.new(0, 15, 0, 204)
footer.BackgroundTransparency = 1
footer.Text = "key 仅保存在本次会话，不写入仓库"
footer.TextColor3 = Color3.fromRGB(120, 120, 130)
footer.TextSize = 12
footer.Font = Enum.Font.Gotham
footer.TextXAlignment = Enum.TextXAlignment.Left
footer.Parent = panel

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

local running = false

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
    btn.BackgroundColor3 = Color3.fromRGB(120, 120, 130)
    status.Text = "⏳ 正在加载..."
    status.TextColor3 = Color3.fromRGB(180, 180, 190)

    getgenv().SCRIPT_KEY = key
    SCRIPT_KEY = key

    local cacheBust = "?t=" .. tostring(os.time())

    local decSrc = httpGet(BASE .. "jnkie_decoded_main.lua" .. cacheBust)
    if not decSrc then
        status.Text = "❌ 下载 decoded 失败"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        running = false
        btn.Text = "启动"
        btn.BackgroundColor3 = Color3.fromRGB(180, 45, 60)
        return
    end

    local decFn, decErr = loadstring(decSrc, "decoded")
    if not decFn then
        status.Text = "❌ decoded 编译失败"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        warn("[Loader] " .. tostring(decErr))
        running = false
        btn.Text = "启动"
        btn.BackgroundColor3 = Color3.fromRGB(180, 45, 60)
        return
    end

    local ok1, err1 = pcall(decFn)
    if not ok1 then
        status.Text = "❌ decoded 执行失败"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        warn("[Loader] " .. tostring(err1))
        running = false
        btn.Text = "启动"
        btn.BackgroundColor3 = Color3.fromRGB(180, 45, 60)
        return
    end

    local mainSrc = httpGet(BASE .. "jnkie_downloaded_main.lua" .. cacheBust)
    if not mainSrc then
        status.Text = "❌ 下载 main 失败"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        running = false
        btn.Text = "启动"
        btn.BackgroundColor3 = Color3.fromRGB(180, 45, 60)
        return
    end

    local mainFn, mainErr = loadstring(mainSrc, "main")
    if not mainFn then
        status.Text = "❌ main 编译失败"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        warn("[Loader] " .. tostring(mainErr))
        running = false
        btn.Text = "启动"
        btn.BackgroundColor3 = Color3.fromRGB(180, 45, 60)
        return
    end

    local ok2, err2 = pcall(mainFn)
    if not ok2 then
        status.Text = "❌ 执行失败，请检查 key"
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        warn("[Loader] " .. tostring(err2))
        running = false
        btn.Text = "启动"
        btn.BackgroundColor3 = Color3.fromRGB(180, 45, 60)
        return
    end

    status.Text = "✅ 启动成功"
    status.TextColor3 = Color3.fromRGB(100, 220, 120)
    btn.Text = "已启动"
    btn.BackgroundColor3 = Color3.fromRGB(60, 160, 90)
end)
