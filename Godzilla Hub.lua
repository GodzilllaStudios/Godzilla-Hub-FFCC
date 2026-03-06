-- Godzilla Hub Key System
-- By: sereireconhecido

local KEY = "Godzillahub2026"
local DISCORD_LINK = "https://discord.gg/bVcSeBJR"
local SCRIPT_TO_EXECUTE = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/bielbiasoli41-gif/Godzilla-Hub.lua/refs/heads/main/GodzillaHub.lua", true))()'

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- ===== SISTEMA 24 HORAS =====
local FILE_NAME = "GodzillaHubKey.json"

local function saveKeyTime()
    if writefile then
        local data = {
            time = os.time()
        }
        writefile(FILE_NAME, HttpService:JSONEncode(data))
    end
end

local function isKeyValidToday()
    if readfile and isfile and isfile(FILE_NAME) then
        local data = HttpService:JSONDecode(readfile(FILE_NAME))
        if data and data.time then
            if os.time() - data.time < 86400 then
                return true
            end
        end
    end
    return false
end

-- Se já validou hoje executa direto
if isKeyValidToday() then
    loadstring(SCRIPT_TO_EXECUTE)()
    return
end

-- ===== GUI =====

local ScreenGui = Instance.new("ScreenGui", player.PlayerGui)
ScreenGui.Name = "GodzillaKeySystem"

local Background = Instance.new("ImageLabel", ScreenGui)
Background.Size = UDim2.new(1,0,1,0)
Background.Image = "rbxassetid://SEU_ID_DA_IMAGEM"
Background.BackgroundTransparency = 1

local Blur = Instance.new("BlurEffect", game.Lighting)
Blur.Size = 15

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0,420,0,220)
MainFrame.Position = UDim2.new(0.5,-210,0.5,-110)
MainFrame.BackgroundColor3 = Color3.fromRGB(255,255,255)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0,20)

local TextBox = Instance.new("TextBox", MainFrame)
TextBox.Size = UDim2.new(0.8,0,0,45)
TextBox.Position = UDim2.new(0.1,0,0.2,0)
TextBox.PlaceholderText = "Digite sua key..."
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(240,240,240)
TextBox.BorderSizePixel = 0
Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0,12)

local GetKey = Instance.new("TextButton", MainFrame)
GetKey.Size = UDim2.new(0.35,0,0,50)
GetKey.Position = UDim2.new(0.1,0,0.55,0)
GetKey.Text = "Get Key"
GetKey.BackgroundColor3 = Color3.fromRGB(0,170,255)
GetKey.TextColor3 = Color3.new(1,1,1)
GetKey.BorderSizePixel = 0
Instance.new("UICorner", GetKey).CornerRadius = UDim.new(0,14)

local EnterKey = Instance.new("TextButton", MainFrame)
EnterKey.Size = UDim2.new(0.35,0,0,50)
EnterKey.Position = UDim2.new(0.55,0,0.55,0)
EnterKey.Text = "Enter Key"
EnterKey.BackgroundColor3 = Color3.fromRGB(0,170,255)
EnterKey.TextColor3 = Color3.new(1,1,1)
EnterKey.BorderSizePixel = 0
Instance.new("UICorner", EnterKey).CornerRadius = UDim.new(0,14)

local Status = Instance.new("TextLabel", MainFrame)
Status.Size = UDim2.new(1,0,0,30)
Status.Position = UDim2.new(0,0,0.85,0)
Status.BackgroundTransparency = 1
Status.Text = ""
Status.TextScaled = true

-- ===== BOTÕES =====

GetKey.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(DISCORD_LINK)
        Status.Text = "Link do Discord copiado!"
        Status.TextColor3 = Color3.fromRGB(0,255,0)
    end
end)

EnterKey.MouseButton1Click:Connect(function()
    if TextBox.Text == KEY then
        Status.Text = "Key correta! Carregando..."
        Status.TextColor3 = Color3.fromRGB(0,255,0)

        saveKeyTime()

        task.wait(1)

        Blur:Destroy()
        ScreenGui:Destroy()

        loadstring(SCRIPT_TO_EXECUTE)()
    else
        Status.Text = "Key inválida!"
        Status.TextColor3 = Color3.fromRGB(255,0,0)
    end
end)
