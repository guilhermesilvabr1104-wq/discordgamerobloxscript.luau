-- Discord Interface Script para Roblox
-- Autor: [Seu Nome]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Link do Discord
local DISCORD_LINK = "https://discord.gg/U36afWhKQ4"

-- Criar ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DiscordInterface"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Frame principal
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 300)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(54, 57, 63)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Adicionar bordas arredondadas
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Título principal
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 60)
titleLabel.Position = UDim2.new(0, 0, 0, 20)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "To get the script, join my discord"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = mainFrame

-- Logo/Ícone do Discord (usando texto)
local discordIcon = Instance.new("TextLabel")
discordIcon.Name = "DiscordIcon"
discordIcon.Size = UDim2.new(0, 80, 0, 80)
discordIcon.Position = UDim2.new(0.5, -40, 0, 100)
discordIcon.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
discordIcon.BorderSizePixel = 0
discordIcon.Text = "💬"
discordIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
discordIcon.TextScaled = true
discordIcon.Font = Enum.Font.GothamBold
discordIcon.Parent = mainFrame

-- Bordas arredondadas para o ícone
local iconCorner = Instance.new("UICorner")
iconCorner.CornerRadius = UDim.new(0, 40)
iconCorner.Parent = discordIcon

-- Botão do Discord
local discordButton = Instance.new("TextButton")
discordButton.Name = "DiscordButton"
discordButton.Size = UDim2.new(0, 250, 0, 50)
discordButton.Position = UDim2.new(0.5, -125, 0, 200)
discordButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
discordButton.BorderSizePixel = 0
discordButton.Text = "Join Discord Server"
discordButton.TextColor3 = Color3.fromRGB(255, 255, 255)
discordButton.TextScaled = true
discordButton.Font = Enum.Font.GothamBold
discordButton.Parent = mainFrame

-- Bordas arredondadas para o botão
local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = discordButton

-- Botão de fechar
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -40, 0, 10)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
closeButton.BorderSizePixel = 0
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = mainFrame

-- Bordas arredondadas para o botão de fechar
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 15)
closeCorner.Parent = closeButton

-- Label com o link
local linkLabel = Instance.new("TextLabel")
linkLabel.Name = "LinkLabel"
linkLabel.Size = UDim2.new(1, -20, 0, 25)
linkLabel.Position = UDim2.new(0, 10, 0, 260)
linkLabel.BackgroundTransparency = 1
linkLabel.Text = DISCORD_LINK
linkLabel.TextColor3 = Color3.fromRGB(114, 137, 218)
linkLabel.TextScaled = true
linkLabel.Font = Enum.Font.Gotham
linkLabel.Parent = mainFrame

-- Animações
local function createTween(object, properties, duration)
    local tweenInfo = TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    return TweenService:Create(object, tweenInfo, properties)
end

-- Animação de entrada
mainFrame.Size = UDim2.new(0, 0, 0, 0)
local enterTween = createTween(mainFrame, {Size = UDim2.new(0, 400, 0, 300)}, 0.5)
enterTween:Play()

-- Efeitos hover no botão Discord
discordButton.MouseEnter:Connect(function()
    local hoverTween = createTween(discordButton, {BackgroundColor3 = Color3.fromRGB(78, 91, 222)}, 0.2)
    hoverTween:Play()
end)

discordButton.MouseLeave:Connect(function()
    local leaveTween = createTween(discordButton, {BackgroundColor3 = Color3.fromRGB(88, 101, 242)}, 0.2)
    leaveTween:Play()
end)

-- Efeitos hover no botão fechar
closeButton.MouseEnter:Connect(function()
    local hoverTween = createTween(closeButton, {BackgroundColor3 = Color3.fromRGB(200, 43, 59)}, 0.2)
    hoverTween:Play()
end)

closeButton.MouseLeave:Connect(function()
    local leaveTween = createTween(closeButton, {BackgroundColor3 = Color3.fromRGB(220, 53, 69)}, 0.2)
    leaveTween:Play()
end)

-- Função para copiar link para clipboard
local function copyToClipboard()
    -- Tentar diferentes métodos de clipboard dependendo do executor
    local success = false
    
    -- Método 1: setclipboard (Synapse X, Krnl, etc.)
    if setclipboard then
        pcall(function()
            setclipboard(DISCORD_LINK)
            success = true
        end)
    end
    
    -- Método 2: toclipboard (alguns outros executors)
    if not success and toclipboard then
        pcall(function()
            toclipboard(DISCORD_LINK)
            success = true
        end)
    end
    
    -- Método 3: Clipboard (outros executors)
    if not success and Clipboard and Clipboard.set then
        pcall(function()
            Clipboard.set(DISCORD_LINK)
            success = true
        end)
    end
    
    -- Método 4: writeclipboard
    if not success and writeclipboard then
        pcall(function()
            writeclipboard(DISCORD_LINK)
            success = true
        end)
    end
    
    if success then
        linkLabel.Text = "✅ Link copied to clipboard!"
        linkLabel.TextColor3 = Color3.fromRGB(67, 181, 129)
        
        -- Mudar texto do botão temporariamente
        discordButton.Text = "Link Copied!"
        discordButton.BackgroundColor3 = Color3.fromRGB(67, 181, 129)
        
        wait(2)
        
        -- Voltar ao normal
        linkLabel.Text = DISCORD_LINK
        linkLabel.TextColor3 = Color3.fromRGB(114, 137, 218)
        discordButton.Text = "Join Discord Server"
        discordButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    else
        -- Fallback - mostrar o link para copiar manualmente
        linkLabel.Text = "📋 Select and copy: " .. DISCORD_LINK
        linkLabel.TextColor3 = Color3.fromRGB(255, 193, 7)
        
        -- Criar um TextBox temporário para facilitar a cópia manual
        local copyBox = Instance.new("TextBox")
        copyBox.Name = "CopyBox"
        copyBox.Size = UDim2.new(1, -20, 0, 30)
        copyBox.Position = UDim2.new(0, 10, 0, 230)
        copyBox.BackgroundColor3 = Color3.fromRGB(64, 68, 75)
        copyBox.BorderSizePixel = 0
        copyBox.Text = DISCORD_LINK
        copyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        copyBox.TextScaled = true
        copyBox.Font = Enum.Font.Gotham
        copyBox.Parent = mainFrame
        
        local copyCorner = Instance.new("UICorner")
        copyCorner.CornerRadius = UDim.new(0, 4)
        copyCorner.Parent = copyBox
        
        -- Selecionar todo o texto automaticamente
        copyBox:CaptureFocus()
        copyBox.SelectionStart = 1
        copyBox.CursorPosition = #copyBox.Text + 1
        
        wait(5)
        
        -- Remover o TextBox e voltar ao normal
        if copyBox then
            copyBox:Destroy()
        end
        linkLabel.Text = DISCORD_LINK
        linkLabel.TextColor3 = Color3.fromRGB(114, 137, 218)
    end
end

-- Eventos dos botões
discordButton.MouseButton1Click:Connect(function()
    -- Animação de clique
    local clickTween = createTween(discordButton, {Size = UDim2.new(0, 240, 0, 45)}, 0.1)
    clickTween:Play()
    
    clickTween.Completed:Connect(function()
        local returnTween = createTween(discordButton, {Size = UDim2.new(0, 250, 0, 50)}, 0.1)
        returnTween:Play()
    end)
    
    -- Copiar link para clipboard
    spawn(copyToClipboard)
    
    print("Tentando copiar link do Discord: " .. DISCORD_LINK)
end)

closeButton.MouseButton1Click:Connect(function()
    -- Animação de saída
    local exitTween = createTween(mainFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.3)
    exitTween:Play()
    
    exitTween.Completed:Connect(function()
        screenGui:Destroy()
    end)
end)

-- Permitir arrastar a interface
local dragging = false
local dragStart = nil
local startPos = nil

mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

mainFrame.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Fechar com ESC
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.Escape then
        if screenGui.Parent then
            local exitTween = createTween(mainFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.3)
            exitTween:Play()
            
            exitTween.Completed:Connect(function()
                screenGui:Destroy()
            end)
        end
    end
end)

print("Discord Interface carregada com sucesso!")
