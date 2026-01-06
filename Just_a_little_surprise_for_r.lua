--[[
    JUST A LITTLE SURPRISE FOR R
    Coded by: JavaXZDex
]]

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- Limpando se já existir
if CoreGui:FindFirstChild("SurpriseExecutor") then
    CoreGui.SurpriseExecutor:Destroy()
end

-- CRIAÇÃO DA ESTRUTURA
local sg = Instance.new("ScreenGui", CoreGui)
sg.Name = "SurpriseExecutor"

local frame = Instance.new("Frame", sg)
frame.Size = UDim2.new(0, 350, 0, 220)
frame.Position = UDim2.new(0.5, -175, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

-- TÍTULO
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.Text = "  JAVA XZ DEX | Surpresa do R"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.Code
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left

-- TEXTBOX
local box = Instance.new("TextBox", frame)
box.Size = UDim2.new(0.9, 0, 0, 110)
box.Position = UDim2.new(0.05, 0, 0.22, 0)
box.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
box.TextColor3 = Color3.new(1, 1, 1)
box.Text = ""

-- AQUI ESTÁ O QUE VOCÊ QUERIA: O PLACEHOLDER COM CONTEÚDO REAL
box.PlaceholderText = [[-- [MUNDO INVERTIDO PROTOCOL] --
local v = workspace.Vehicles:FindFirstChild("]] .. lp.Name .. [[Car")
if v then
    v:SetPrimaryPartCFrame(CFrame.new(0, -99999, 0))
    local p = Instance.new("BodyPosition", v.PrimaryPart)
    p.Position = Vector3.new(0, -99999, 0)
end]]

box.PlaceholderColor3 = Color3.fromRGB(100, 100, 100) -- Cinza técnico
box.ClearTextOnFocus = false
box.MultiLine = true
box.TextYAlignment = Enum.TextYAlignment.Top
box.Font = Enum.Font.Code
box.TextSize = 12

-- BOTÃO EXECUTAR
local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(0.9, 0, 0, 40)
btn.Position = UDim2.new(0.05, 0, 0.78, 0)
btn.BackgroundColor3 = Color3.fromRGB(0, 170, 127)
btn.Text = "EXECUTAR PAYLOAD"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.SourceSansBold

-- LÓGICA DE INJEÇÃO
btn.MouseButton1Click:Connect(function()
    local code = box.Text
    if code == "" then code = box.PlaceholderText end -- Se clicar vazio, roda o placeholder!
    
    local func, err = loadstring(code)
    if func then
        btn.Text = "INJETADO!"
        task.spawn(func)
        wait(1)
        btn.Text = "EXECUTAR PAYLOAD"
    else
        warn("Erro: "..err)
    end
end)

print("JavaXZDex: Surprise UI Loaded.")
