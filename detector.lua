for _, server in pairs(game:GetService("Servers"):GetChildren()) do
    -- Tentar coletar dados de todos os servidores ativos
    print("ID do servidor:", server.Id)
end 
-- Serviços
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

-- Configure seu webhook do Discord aqui
local DISCORD_WEBHOOK_URL = "https://discord.com/api/webhooks/1404211420735733862/7ETBX3B-lVK7NfLcod8PXzJ_RoCXglbJQuloSoU57cAHVV0nhWHTANCIqNksj_-IjkvQ"

-- Criar interface simples
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BrainrootDetector"
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 150)
frame.Position = UDim2.new(0.5, -150, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = screenGui

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 280, 0, 50)
button.Position = UDim2.new(0, 10, 0, 50)
button.Text = "Simular Brainroot Secreto Detectado"
button.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
button.TextColor3 = Color3.new(1,1,1)
button.Parent = frame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0, 280, 0, 30)
statusLabel.Position = UDim2.new(0, 10, 0, 10)
statusLabel.Text = "Status: Nenhuma detecção"
statusLabel.TextColor3 = Color3.new(1,1,1)
statusLabel.BackgroundTransparency = 1
statusLabel.Parent = frame

-- Função para enviar alerta para Discord via webhook
local function enviarAlertaDiscord(serverId)
    local data = {
        content = string.format("Alerta! Brainroot secreto detectado no servidor ID: %s", serverId)
    }
    local jsonData = HttpService:JSONEncode(data)

    local success, err = pcall(function()
        HttpService:PostAsync(DISCORD_WEBHOOK_URL, jsonData, Enum.HttpContentType.ApplicationJson)
    end)

    if success then
        statusLabel.Text = "Status: Alerta enviado ao Discord!"
    else
        statusLabel.Text = "Status: Falha ao enviar alerta: ".. tostring(err)
    end
end

-- Simula a detecção ao clicar no botão
button.MouseButton1Click:Connect(function()
    statusLabel.Text = "Status: Brainroot secreto detectado!"
    local fakeServerId = "123456789" -- substitua pelo ID real quando integrar
    enviarAlertaDiscord(fakeServerId)
end)
