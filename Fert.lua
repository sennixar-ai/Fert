```
-- MM2 Hitbox Expander + ESP Outline (optimized, toggleable GUI)
local player = game.Players.LocalPlayer
local rs = game:GetService("RunService")
local players = game:GetService("Players")

local gui = Instance.new("ScreenGui")
gui.Name = "HitboxESP"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

-- Main frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 210)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -105)
mainFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
mainFrame.BackgroundTransparency = 0.1
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = gui

-- Title bar (click to minimize)
local titleBar = Instance.new("TextButton")
titleBar.Size = UDim2.new(1, 0, 0, 25)
titleBar.Position = UDim2.new(0,0,0,0)
titleBar.BackgroundColor3 = Color3.fromRGB(40,40,40)
titleBar.Text = "MM2 Hitbox [Click to hide/show]"
titleBar.TextColor3 = Color3.fromRGB(255,255,255)
titleBar.TextScaled = true
titleBar.Font = Enum.Font.SourceSansBold
titleBar.Parent = mainFrame

-- Content container (hideable)
local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -25)
content.Position = UDim2.new(0, 0, 0, 25)
content.BackgroundTransparency = 1
content.Parent = mainFrame

-- Size slider
local sizeLabel = Instance.new("TextLabel")
sizeLabel.Size = UDim2.new(0.3, 0, 0, 20)
sizeLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "Size: 1.5"
sizeLabel.TextColor3 = Color3.fromRGB(200,200,200)
sizeLabel.TextScaled = true
sizeLabel.Font = Enum.Font.SourceSans
sizeLabel.Parent = content

local sizeSlider = Instance.new("TextBox")
sizeSlider.Size = UDim2.new(0.5, 0, 0, 20)
sizeSlider.Position = UDim2.new(0.4, 0, 0.05, 0)
sizeSlider.BackgroundColor3 = Color3.fromRGB(60,60,60)
sizeSlider.Text = "1.5"
sizeSlider.TextColor3 = Color3.fromRGB(255,255,255)
sizeSlider.TextScaled = true
sizeSlider.Font = Enum.Font.SourceSans
sizeSlider.ClearTextOnFocus = false
sizeSlider.Parent = content

-- RGB sliders
local rSlider = Instance.new("TextBox")
rSlider.Size = UDim2.new(0.25, 0, 0, 18)
rSlider.Position = UDim2.new(0.05, 0, 0.3, 0)
rSlider.BackgroundColor3 = Color3.fromRGB(200,50,50)
rSlider.Text = "255"
rSlider.TextColor3 = Color3.fromRGB(255,255,255)
rSlider.TextScaled = true
rSlider.Font = Enum.Font.SourceSans
rSlider.ClearTextOnFocus = false
rSlider.Parent = content

local gSlider = Instance.new("TextBox")
gSlider.Size = UDim2.new(0.25, 0, 0, 18)
gSlider.Position = UDim2.new(0.37, 0, 0.3, 0)
gSlider.BackgroundColor3 = Color3.fromRGB(50,200,50)
gSlider.Text = "0"
gSlider.TextColor3 = Color3.fromRGB(255,255,255)
gSlider.TextScaled = true
gSlider.Font = Enum.Font.SourceSans
gSlider.ClearTextOnFocus = false
gSlider.Parent = content

local bSlider = Instance.new("TextBox")
bSlider.Size = UDim2.new(0.25, 0, 0, 18)
bSlider.Position = UDim2.new(0.69, 0, 0.3, 0)
bSlider.BackgroundColor3 = Color3.fromRGB(50,50,200)
bSlider.Text = "0"
bSlider.TextColor3 = Color3.fromRGB(255,255,255)
bSlider.TextScaled = true
bSlider.Font = Enum.Font.SourceSans
bSlider.ClearTextOnFocus = false
bSlider.Parent = content

-- Toggle outline visibility (hitbox transparency)
local outlineBtn = Instance.new("TextButton")
outlineBtn.Size = UDim2.new(0.3, 0, 0, 22)
outlineBtn.Position = UDim2.new(0.05, 0, 0.55, 0)
outlineBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
outlineBtn.Text = "Hitbox Vis ON"
outlineBtn.TextColor3 = Color3.fromRGB(255,255,255)
outlineBtn.TextScaled = true
outlineBtn.Font = Enum.Font.SourceSansBold
outlineBtn.Parent = content

-- Toggle ESP box
local espBtn = Instance.new("TextButton")
espBtn.Size = UDim2.new(0.3, 0, 0, 22)
espBtn.Position = UDim2.new(0.38, 0, 0.55, 0)
espBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
espBtn.Text = "ESP ON"
espBtn.TextColor3 = Color3.fromRGB(255,255,255)
espBtn.TextScaled = true
espBtn.Font = Enum.Font.SourceSansBold
espBtn.Parent = content

-- Reset
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(0.2, 0, 0, 22)
resetBtn.Position = UDim2.new(0.75, 0, 0.55, 0)
resetBtn.BackgroundColor3 = Color3.fromRGB(120,30,30)
resetBtn.Text = "Reset"
resetBtn.TextColor3 = Color3.fromRGB(255,255,255)
resetBtn.TextScaled = true
resetBtn.Font = Enum.Font.SourceSansBold
resetBtn.Parent = content

-- State
local size = 1.5
local r = 255
local g = 0
local b = 0
local hitboxVis = true
local espEnabled = true
local minimized = false

-- ESP storage (selection boxes)
local espBoxes = {}
local hitboxParts = {} -- track parts we modify

local function clearESP()
    for plr, box in pairs(espBoxes) do
        if box then box:Destroy() end
    end
    espBoxes = {}
end

local function createESP(plr)
    if espBoxes[plr] then return end
    local box = Instance.new("SelectionBox")
    box.Adornee = plr.Character
    box.Color3 = Color3.fromRGB(r,g,b)
    box.LineThickness = 0.08
    box.Transparency = 0.2
    box.Parent = gui
    espBoxes[plr] = box
end

local function removeESP(plr)
    if espBoxes[plr] then
        espBoxes[plr]:Destroy()
        espBoxes[plr] = nil
    end
end

local function isMurderer(plr)
    if plr == player then return false end
    if not plr.Character then return false end
    for _, v in ipairs(plr.Character:GetChildren()) do
        if v:IsA("Tool") and (v.Name:lower():find("knife") or v.Name:lower():find("dagger") or v.Name:lower():find("blade") or v.Name:lower():find("scythe")) then
            return true
        end
    end
    for _, v in ipairs(plr.Backpack:GetChildren()) do
        if v:IsA("Tool") and (v.Name:lower():find("knife") or v.Name:lower():find("dagger") or v.Name:lower():find("blade") or v.Name:lower():find("scythe")) then
            return true
        end
    end
    return false
end

-- Optimized: cache murderer list
local murdererCache = {}
local function updateMurdererCache()
    local newCache = {}
    for _, plr in ipairs(players:GetPlayers()) do
        if isMurderer(plr) then
            newCache[plr] = true
        end
    end
    murdererCache = newCache
end

-- Initial cache
updateMurdererCache()

-- Update cache on player changes
players.PlayerAdded:Connect(updateMurdererCache)
players.PlayerRemoving:Connect(updateMurdererCache)

-- Main loop - optimized with cache and minimal changes
rs.RenderStepped:Connect(function()
    local colorRGB = Color3.fromRGB(r,g,b)
    local currentMurderers = {}
    
    -- Check only cached murderers
    for plr, _ in pairs(murdererCache) do
        if plr and plr.Character and plr.Parent then
            currentMurderers[plr] = true
            
            -- Hitbox only (visual size unchanged, only selection box)
            if espEnabled then
                if not espBoxes[plr] then createESP(plr) end
                if espBoxes[plr] then
                    espBoxes[plr].Color3 = colorRGB
                    espBoxes[plr].Adornee = plr.Character
                    espBoxes[plr].Visible = true
                end
            else
                removeESP(plr)
            end
            
            -- Optional hitbox visual (transparent overlay on body)
            if hitboxVis then
                local head = plr.Character:FindFirstChild("Head")
                local torso = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                if head then
                    head.Transparency = 0.5
                    head.Color = colorRGB
                    head.BrickColor = BrickColor.new(colorRGB)
                end
                if torso then
                    torso.Transparency = 0.5
                    torso.Color = colorRGB
                    torso.BrickColor = BrickColor.new(colorRGB)
                end
            else
                -- Restore original visibility but keep RGB color
                local head = plr.Character:FindFirstChild("Head")
                local torso = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                if head then
                    head.Transparency = 0
                    head.Color = colorRGB
                    head.BrickColor = BrickColor.new(colorRGB)
                end
                if torso then
                    torso.Transparency = 0
                    torso.Color = colorRGB
                    torso.BrickColor = BrickColor.new(colorRGB)
                end
            end
        else
            removeESP(plr)
        end
    end
    
    -- Remove ESP for non-murderers
    for plr, box in pairs(espBoxes) do
        if not currentMurderers[plr] then
            removeESP(plr)
        end
    end
end)

-- Input handlers
sizeSlider.FocusLost:Connect(function()
    local val = tonumber(sizeSlider.Text)
    if val and val >= 0.5 and val <= 5 then
        size = val
        sizeLabel.Text = "Size: " .. string.format("%.1f", val)
        -- Update existing ESP box sizes (recreate with new scale)
        for plr, box in pairs(espBoxes) do
            if box then
                box:Destroy()
                espBoxes[plr] = nil
                if plr and plr.Character then
                    local newBox = Instance.new("SelectionBox")
                    newBox.Adornee = plr.Character
                    newBox.Color3 = Color3.fromRGB(r,g,b)
                    newBox.LineThickness = 0.08 * size
                    newBox.Transparency = 0.2
                    newBox.Parent = gui
                    espBoxes[plr] = newBox
                end
            end
        end
    else
        sizeSlider.Text = string.format("%.1f", size)
    end
end)

rSlider.FocusLost:Connect(function()
    local val = tonumber(rSlider.Text)
    if val and val >= 0 and val <= 255 then r = math.floor(val) else rSlider.Text = tostring(r) end
end)
gSlider.FocusLost:Connect(function()
    local val = tonumber(gSlider.Text)
    if val and val >= 0 and val <= 255 then g = math.floor(val) else gSlider.Text = tostring(g) end
end)
bSlider.FocusLost:Connect(function()
    local val = tonumber(bSlider.Text)
    if val and val >= 0 and val <= 255 then b = math.floor(val) else bSlider.Text = tostring(b) end
end)

outlineBtn.MouseButton1Click:Connect(function()
    hitboxVis = not hitboxVis
    outlineBtn.Text = hitboxVis and "Hitbox Vis ON" or "Hitbox Vis OFF"
end)

espBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espBtn.Text = espEnabled and "ESP ON" or "ESP OFF"
    if not espEnabled then clearESP() end
end)

resetBtn.MouseButton1Click:Connect(function()
    size = 1.5; r = 255; g = 0; b = 0
    hitboxVis = true; espEnabled = true
    sizeSlider.Text = "1.5"; sizeLabel.Text = "Size: 1.5"
    rSlider.Text = "255"; gSlider.Text = "0"; bSlider.Text = "0"
    outlineBtn.Text = "Hitbox Vis ON"; espBtn.Text = "ESP ON"
    clearESP()
end)

-- Minimize toggle
local minimized = false
titleBar.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    mainFrame.Size = minimized and UDim2.new(0, 280, 0, 25) or UDim2.new(0, 280, 0, 210)
    titleBar.Text = minimized and "[+] MM2 Hitbox" or "MM2 Hitbox [Click to hide/show]"
end)

-- Cleanup on player death
player.CharacterRemoving:Connect(clearESP)
```
