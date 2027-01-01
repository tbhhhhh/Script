-- =========================================================
-- JNKIE External Loader
-- 放在 GitHub: .../Main GUTs script/loader.lua
-- 用法: loadstring(game:HttpGet("https://raw.githubusercontent.com/tbhhhhh/Script/main/Main%20GUTs%20script/loader.lua"))()
-- =========================================================

local BASE_URL = "https://raw.githubusercontent.com/tbhhhhh/Script/main/Main%20GUTs%20script/"
local PREFIX = "jnkie_dump_1798810427_"

-- 1) 预设密钥（如果脚本内部还检查）
getgenv().SCRIPT_KEY = "d085aaf4-616a-4871-acdd-c52234b567b6"
SCRIPT_KEY = "d085aaf4-616a-4871-acdd-c52234b567b6"

-- 2) 补齐原加载器提供的基础全局，防止内部调用缺函数
if not getgenv().__jnkie_request then
    getgenv().__jnkie_request = request or http_request or (http and http.request)
end

-- 3) 安全读取 GitHub 文件
local function fetch(name)
    local url = BASE_URL .. name
    local ok, src = pcall(function()
        if game.HttpGet then
            return game:HttpGet(url)
        elseif game:GetService("HttpService") then
            return game:GetService("HttpService"):GetAsync(url)
        end
        return nil
    end)
    if not ok or type(src) ~= "string" then
        warn("[ExternalLoader] 下载失败:", name, src)
        return nil
    end
    return src
end

-- 4) 安全加载并执行
local function exec_file(name)
    local src = fetch(name)
    if not src or #src < 10 then
        warn("[ExternalLoader] 空文件:", name)
        return false
    end

    local fn, syntaxErr = loadstring(src, name)
    if not fn then
        warn("[ExternalLoader] loadstring 失败:", name, syntaxErr)
        return false
    end

    local ok, runErr = pcall(fn)
    if not ok then
        warn("[ExternalLoader] 执行失败:", name, runErr)
        return false
    end

    print("[ExternalLoader] 成功:", name)
    return true
end

-- 5) 按原 dump 顺序：先基础/UI/模块，再 VM 辅助，最后核心载荷
local order = {
    PREFIX .. "01.lua",
    PREFIX .. "02.lua",
    PREFIX .. "03.lua",
    PREFIX .. "04.lua",
    PREFIX .. "05.lua",
    PREFIX .. "06.lua",
    PREFIX .. "07.lua",
    PREFIX .. "08.lua",
    PREFIX .. "09.lua",
    PREFIX .. "11.lua",
    PREFIX .. "12.lua",
    PREFIX .. "10.lua", -- 核心 VM 放最后
}

print("[ExternalLoader] 开始加载 JNKIE Dump 套件...")

for _, f in ipairs(order) do
    exec_file(f)
end

print("[ExternalLoader] 加载结束。")
