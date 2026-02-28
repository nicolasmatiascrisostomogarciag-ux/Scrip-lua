-- NicolasLagDevour V2 - FPS KILLER EXTREMO para Steal a Brainrot (2026 Custom)
-- Más lag que TigyFPSDevour - PCs y móviles muertos, tú en teléfono OK
-- Solo private servers - ban riesgo alto

local btn = script.Parent  -- Tu botón
local plrs = game:GetService("Players")
local lp = plrs.LocalPlayer

local activo = false
local cd = false

-- Números ultra altos para LAG MÁXIMO (baja si tu teléfono sufre)
local PARTS_MAX = 1800       -- Parts + decals para PC overload
local PARTICULAS_MAX = 2500  -- Overdraw GPU brutal en móviles
local BILLBOARDS_MAX = 1100  -- UI spam destructor
local TRAILS_MAX = 180       -- Rainbow trails en char
local BEAMS_MAX = 400        -- Draw calls extra
local SOUNDS_MAX = 200       -- Audio troll looped
local OFFSET_LEJOS = 180     -- Lejos = tu móvil culla más

btn.MouseButton1Click:Connect(function()
    if cd then return end
    cd = true
    
    activo = not activo
    
    if activo then
        btn.Text = "NICOLAS LAG DEVOUR ON 🔥🔥🔥"
        print("NicolasLagDevour ACTIVADO - ¡Servidor de Roba un Brainrot destruido!")
        task.spawn(function() activarLagNicolas() end)
    else
        btn.Text = "LAG OFF"
        print("NicolasLagDevour OFF - Limpieza completa")
        limpiarTodoNicolas()
    end
    
    task.delay(12, function() cd = false end)  -- Cooldown largo anti-accidente en móvil
end)

local objsNicolas = {}

function activarLagNicolas()
    limpiarTodoNicolas()
    
    local char = lp.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    if not hrp then return end
    
    -- 1. PARTICULAS ULTRA (más que antes - móvil killer)
    for i = 1, PARTICULAS_MAX do
        local partc = Instance.new("ParticleEmitter")
        partc.Texture = "rbxassetid://243098098"
        partc.Rate = 200 + math.random(120, 220)
        partc.Lifetime = NumberRange.new(20, 40)
        partc.Speed = NumberRange.new(30, 70)
        partc.SpreadAngle = Vector2.new(360, 360)
        partc.Enabled = true
        partc.Parent = workspace.Terrain or workspace
        partc.StudsOffset = Vector3.new(math.random(-OFFSET_LEJOS, OFFSET_LEJOS), math.random(80, 200), math.random(-OFFSET_LEJOS, OFFSET_LEJOS))
        
        if i % 4 == 0 then
            partc.Parent = hrp
            partc.StudsOffset = Vector3.new(math.random(-8,8), math.random(8,20), math.random(-8,8))
        end
        table.insert(objsNicolas, partc)
    end
    
    -- 2. BILLBOARDS MASIVOS (UI lag extremo)
    for i = 1, BILLBOARDS_MAX do
        local bgui = Instance.new("BillboardGui")
        bgui.Size = UDim2.new(20 + math.random(0,18), 0, 20 + math.random(0,18), 0)
        bgui.AlwaysOnTop = true
        bgui.MaxDistance = 1200
        bgui.LightInfluence = 0
        
        local lbl = Instance.new("TextLabel", bgui)
        lbl.Size = UDim2.new(1,0,1,0)
        lbl.BackgroundTransparency = math.random(1,6)/10
        lbl.BackgroundColor3 = Color3.fromRGB(math.random(0,255), math.random(0,255), math.random(0,255))
        lbl.Text = "NICOLAS LAG x" .. i .. " 🔥"
        lbl.TextScaled = true
        lbl.TextColor3 = Color3.new(1,0,0)
        lbl.Font = Enum.Font.Arcade
        
        bgui.Adornee = hrp
        bgui.StudsOffset = Vector3.new(math.random(-OFFSET_LEJOS, OFFSET_LEJOS), math.random(90, 220), math.random(-OFFSET_LEJOS, OFFSET_LEJOS))
        bgui.Parent = lp.PlayerGui
        
        table.insert(objsNicolas, bgui)
    end
    
    -- 3. PARTS + DECALS (PC texture/render killer)
    for i = 1, PARTS_MAX do
        local p = Instance.new("Part")
        p.Size = Vector3.new(9,9,9)
        p.Position = hrp.Position + Vector3.new(math.random(-140,140), math.random(60,160), math.random(-140,140))
        p.Anchored = true
        p.CanCollide = false
        p.Transparency = 0.1 + math.random()/6
        p.BrickColor = BrickColor.Random()
        p.Parent = workspace
        
        local dc = Instance.new("Decal", p)
        dc.Texture = "rbxassetid://" .. math.random(100000000, 999999999)
        dc.Face = Enum.NormalId.Front
        
        table.insert(objsNicolas, p); table.insert(objsNicolas, dc)
    end
    
    -- 4. TRAILS (menos para ti, pero visibles para todos)
    for i = 1, TRAILS_MAX do
        local att1 = Instance.new("Attachment", hrp)
        att1.Position = Vector3.new(math.random(-8,8), math.random(-8,8), math.random(-8,8))
        
        local att2 = Instance.new("Attachment", hrp)
        att2.Position = Vector3.new(math.random(-8,8), math.random(-8,8), math.random(-8,8))
        
        local trail = Instance.new("Trail")
        trail.Attachment0 = att1
        trail.Attachment1 = att2
        trail.Lifetime = 18 + math.random(0,12)
        trail.WidthScale = NumberSequence.new(5, 0)
        trail.Color = ColorSequence.new(Color3.fromRGB(math.random(40,255), math.random(40,255), math.random(40,255)))
        trail.Enabled = true
        trail.Parent = hrp
        
        table.insert(objsNicolas, trail); table.insert(objsNicolas, att1); table.insert(objsNicolas, att2)
    end
    
    -- 5. BEAMS + SOUNDS (draw + audio spam)
    local attsBeams = {}
    for i = 1, BEAMS_MAX * 2 do
        local att = Instance.new("Attachment")
        att.Parent = workspace.Terrain or workspace
        att.Position = hrp.Position + Vector3.new(math.random(-160,160), math.random(50,170), math.random(-160,160))
        table.insert(objsNicolas, att)
        table.insert(attsBeams, att)
    end
    
    for i = 1, BEAMS_MAX do
        local bm = Instance.new("Beam")
        bm.Attachment0 = attsBeams[i]
        bm.Attachment1 = attsBeams[i + BEAMS_MAX] or attsBeams[1]
        bm.Width0 = 5 + math.random(0,6)
        bm.Width1 = 5 + math.random(0,6)
        bm.Color = ColorSequence.new(Color3.fromRGB(math.random(0,255), math.random(0,255), math.random(0,255)))
        bm.Transparency = NumberSequence.new(math.random(0,0.8))
        bm.Parent = workspace
        table.insert(objsNicolas, bm)
    end
    
    for i = 1, SOUNDS_MAX do
        local snd = Instance.new("Sound")
        snd.SoundId = "rbxassetid://131961136"
        snd.Volume = 0.7 + math.random()/3
        snd.PlaybackSpeed = 0.4 + math.random()*2.2
        snd.Looped = true
        snd.Parent = workspace
        snd:Play()
        table.insert(objsNicolas, snd)
    end
    
    print("NicolasLagDevour CREADO: \~" .. #objsNicolas .. " objetos - ¡Lag máximo en Roba un Brainrot!")
end

function limpiarTodoNicolas()
    for _, obj in ipairs(objsNicolas) do
        pcall(function()
            if obj:IsA("Sound") then obj:Stop() end
            obj:Destroy()
        end)
    end
    objsNicolas = {}
end

lp.CharacterRemoving:Connect(limpiarTodoNicolas)
game:BindToClose(limpiarTodoNicolas)
