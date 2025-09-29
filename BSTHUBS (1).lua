-- BSTHUBS.lua
-- Script Delta UI

-- Services
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

-- Création du ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "BSTHUBS_GUI"
gui.Parent = game.CoreGui

-- Frame principale
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 400, 0, 200)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = gui

-- Titre en haut à gauche
local title = Instance.new("TextLabel")
title.Text = "BSTHUBS"
title.Size = UDim2.new(0, 150, 0, 30)
title.Position = UDim2.new(0, 10, 0, 10)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.SourceSansBold
title.TextSize = 22
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = mainFrame

-- Zone de saisie pour la clé
local keyBox = Instance.new("TextBox")
keyBox.PlaceholderText = "Entrez votre key ici..."
keyBox.Size = UDim2.new(0, 300, 0, 40)
keyBox.Position = UDim2.new(0.5, -150, 0.5, -20)
keyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Font = Enum.Font.SourceSans
keyBox.TextSize = 18
keyBox.Parent = mainFrame

-- Bouton Copier le lien
local copyButton = Instance.new("TextButton")
copyButton.Text = "Copier le lien"
copyButton.Size = UDim2.new(0, 150, 0, 40)
copyButton.Position = UDim2.new(0.5, -75, 1, -50)
copyButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
copyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
copyButton.Font = Enum.Font.SourceSansBold
copyButton.TextSize = 18
copyButton.Parent = mainFrame

-- Fonction copie du lien
copyButton.MouseButton1Click:Connect(function()
    setclipboard("https://gist.github.com/a517d17a1afd7e5c639bc04a32f2ac3a.git")
    StarterGui:SetCore("SendNotification", {
        Title = "BSTHUBS";
        Text = "Lien copié dans le presse-papier !";
        Duration = 3;
    })
end)
