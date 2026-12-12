if getgenv and getgenv().SIXVD_LOADER_ACTIVE then
    return
end
if getgenv then
    getgenv().SIXVD_LOADER_ACTIVE = true
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local CurrentPlaceId = game.PlaceId
local CurrentGameId = game.GameId

local function _decodeUrl(byteTable, key)
    local chars = {}
    for i = 1, #byteTable do
        chars[i] = string.char(bit32.bxor(byteTable[i], (key + i * 7) % 256))
    end
    return table.concat(chars)
end

local GameRegistry = {
    {
        Name = "Violence District",
        PlaceIds = {"93978595733734", 93978595733734},
        UniverseIds = {},
        EncryptedUrl = {0x8C, 0x9F, 0x86, 0x89, 0x73, 0x3D, 0x21, 0x3A, 0x6E, 0x42, 0x5A, 0x58, 0x5C, 0x12, 0x24, 0x2C, 0x3A, 0x3F, 0x4F, 0x08, 0x14, 0x44, 0x46, 0xAB, 0xE2, 0xF2, 0xEE, 0xD5, 0xC0, 0xCE, 0xD8, 0xD2, 0xAA, 0xA8, 0xBA, 0xB8, 0x8E, 0x89, 0x8F, 0x85, 0x9D, 0x6D, 0x6D, 0x3F, 0x6F, 0x70, 0x54, 0x46, 0x51, 0x49, 0x31, 0x67, 0x34, 0x32, 0x28, 0x4A, 0x53, 0x14, 0x1B, 0xEC, 0xED, 0xB2, 0xAF, 0xAE, 0x9D, 0x9C, 0x8A, 0x8C, 0xF9, 0xF2, 0xF9, 0xE6, 0xEF, 0xD4, 0xD9, 0xC5, 0xDE, 0x8B, 0x69, 0x66, 0x71, 0x75, 0x1F, 0x7A, 0x79, 0x6F, 0x76, 0x10, 0x0E, 0x7E, 0x11, 0x24, 0x3A, 0x21, 0x33, 0x31, 0xA9, 0xD8, 0xD7, 0xDA, 0xF5, 0xF5, 0xEB, 0x98, 0xEA, 0xF7, 0xE7, 0xE8, 0xE1, 0xED, 0xD7},
        Key = 0xDD,
        LocalFiles = {"dist/ViolenceDistrictUI.lua", "ViolenceDistrictUI.lua"},
    },
    {
        Name = "Break and Steal an Egg",
        PlaceIds = {"114326934417838", 114326934417838},
        UniverseIds = {"10765288803", 10765288803},
        EncryptedUrl = {0x0B, 0x1E, 0x05, 0x08, 0x0C, 0xBC, 0xA2, 0xBB, 0xE9, 0xC3, 0xD9, 0xD9, 0xD3, 0x93, 0xA7, 0xAD, 0xBD, 0xBE, 0xCC, 0x89, 0x8B, 0xC5, 0xC5, 0x2A, 0x65, 0x73, 0x6D, 0x54, 0x4F, 0x4F, 0x5B, 0x53, 0x2D, 0x29, 0x39, 0x39, 0x31, 0x08, 0x0C, 0x04, 0x1A, 0xEC, 0xEE, 0xBE, 0xE0, 0xF1, 0xD7, 0xC7, 0xD6, 0xC8, 0xB2, 0xE6, 0xAB, 0xB3, 0xAB, 0xCB, 0xD4, 0x95, 0x98, 0x6D, 0x62, 0x33, 0x24, 0x2D, 0x17, 0x19, 0x03, 0x0E, 0x06, 0x75, 0x79, 0x60, 0x6A, 0x55, 0x51, 0x43, 0x4F, 0x58, 0xF1, 0xE3, 0xF8, 0xFF, 0xCF, 0x95, 0xFC, 0xFF, 0xE5, 0x8C, 0x9E, 0x90, 0xF4, 0xAB, 0xA2, 0xBC, 0xBB, 0xB9, 0x4F, 0x27, 0x42, 0x5D, 0x5C, 0x73, 0x7F, 0x71, 0x16, 0x14, 0x7D, 0x7D, 0x6E, 0x67, 0x57, 0x5D},
        Key = 0x5C,
        LocalFiles = {"break and steal an egg.lua", "break and steal an egg.obfuscated.lua", "egg.lua"},
    },
    {
        Name = "Saimai Town",
        PlaceIds = {"94073499984480", 94073499984480, "122242969716090", 122242969716090},
        UniverseIds = {"10780708770", 10780708770, "10784912975", 10784912975},
        EncryptedUrl = {0x85, 0x80, 0x8F, 0x72, 0x7A, 0x2A, 0x38, 0x31, 0x57, 0x4D, 0x43, 0x53, 0x25, 0x65, 0x2D, 0x37, 0x33, 0x00, 0x46, 0x13, 0x1D, 0xB3, 0xBF, 0xA0, 0xFB, 0xFD, 0xD7, 0xDE, 0xD9, 0xD9, 0xD1, 0xA9, 0xA3, 0xB7, 0xB3, 0x83, 0x87, 0x9E, 0x96, 0x8E, 0x64, 0x62, 0x74, 0x34, 0x56, 0x47, 0x5D, 0x5D, 0x58, 0x36, 0x38, 0x7C, 0x3D, 0x05, 0x11, 0x41, 0x4A, 0x1B, 0xE2, 0xE7, 0xF4, 0xA5, 0xA6, 0x92, 0x9D, 0x83, 0x88, 0xF6, 0xF0, 0xE9, 0xEE, 0xE6, 0xD1, 0xD8, 0xCB, 0xCA, 0x27, 0x7C, 0x60, 0x7D, 0x78, 0x4A, 0x16, 0x61, 0x70, 0x18, 0x0F, 0x1B, 0x17, 0x71, 0x28, 0x2F, 0x23, 0x36, 0x3A, 0xCA, 0xA0, 0xC7, 0xDE, 0xE1, 0xFC, 0xE2, 0xF2, 0x93, 0x93, 0xF8, 0xFE, 0xE3, 0xD8, 0xDA, 0xDE},
        Key = 0xE6,
        LocalFiles = {"SaimaiTown/SaimaiExecute.lua", "SaimaiExecute.lua"},
    },
}

local function findGameProfile()
    local strPlaceId = tostring(CurrentPlaceId)
    local strGameId = tostring(CurrentGameId)

    for _, profile in ipairs(GameRegistry) do
        if profile.PlaceIds then
            for _, pid in ipairs(profile.PlaceIds) do
                if tostring(pid) == strPlaceId or pid == CurrentPlaceId then
                    return profile
                end
            end
        end
        if profile.UniverseIds and CurrentGameId and CurrentGameId > 0 then
            for _, uid in ipairs(profile.UniverseIds) do
                if tostring(uid) == strGameId or uid == CurrentGameId then
                    return profile
                end
            end
        end
    end
    return nil
end

local function createLoaderUI()
    local parentGui
    if gethui then
        local ok, hui = pcall(gethui)
        if ok and hui then
            parentGui = hui
        end
    end
    if not parentGui then
        if CoreGui:FindFirstChild("RobloxGui") then
            parentGui = CoreGui
        else
            parentGui = LocalPlayer:WaitForChild("PlayerGui")
        end
    end

    for _, oldName in ipairs({"SBB_Loader", "SixVDLoaderNotification"}) do
        local existing = parentGui:FindFirstChild(oldName)
        if existing then
            pcall(function() existing:Destroy() end)
        end
    end

    local Palette = {
        Bg = Color3.fromRGB(8, 9, 13),
        Header = Color3.fromRGB(14, 16, 24),
        Stroke = Color3.fromRGB(36, 40, 58),
        Track = Color3.fromRGB(22, 25, 36),
        Accent = Color3.fromRGB(255, 46, 77),
        AccentDim = Color3.fromRGB(200, 25, 52),
        Text = Color3.fromRGB(255, 255, 255),
        TextMuted = Color3.fromRGB(138, 144, 165),
        Success = Color3.fromRGB(0, 230, 118),
        Error = Color3.fromRGB(255, 51, 68),
    }

    local function applyBrandFont(lbl, fallbackEnum, weight)
        lbl.Font = fallbackEnum
        pcall(function()
            lbl.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", weight)
        end)
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SBB_Loader"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 1000000
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = parentGui

    local topInset = 36
    pcall(function()
        local inset = GuiService:GetGuiInset()
        if inset and inset.Y then
            topInset = inset.Y
        end
    end)
    local targetY = math.max(topInset + 12, 18)

    local CardHost = Instance.new("CanvasGroup")
    CardHost.Name = "CardHost"
    CardHost.AnchorPoint = Vector2.new(0.5, 0)
    CardHost.Size = UDim2.fromOffset(320, 72)
    CardHost.Position = UDim2.new(0.5, 0, 0, targetY - 16)
    CardHost.BackgroundTransparency = 1
    CardHost.GroupTransparency = 1
    CardHost.BorderSizePixel = 0
    CardHost.Parent = ScreenGui

    local HostScale = Instance.new("UIScale")
    HostScale.Parent = CardHost

    local function getBaseScale()
        local cam = workspace.CurrentCamera
        if not cam then return 1 end
        local vp = cam.ViewportSize
        if vp.X <= 0 then return 1 end
        return math.clamp((vp.X - 24) / 320, 0.74, 1)
    end

    local baseScale = getBaseScale()
    HostScale.Scale = baseScale * 0.96

    local Card = Instance.new("Frame")
    Card.Name = "Card"
    Card.Size = UDim2.new(1, -4, 1, -4)
    Card.Position = UDim2.fromOffset(2, 2)
    Card.BackgroundColor3 = Palette.Header
    Card.BorderSizePixel = 0
    Card.ClipsDescendants = true
    Card.Parent = CardHost
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 12)

    local SurfaceGrad = Instance.new("UIGradient")
    SurfaceGrad.Rotation = 135
    SurfaceGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Palette.Header),
        ColorSequenceKeypoint.new(0.65, Palette.Bg),
        ColorSequenceKeypoint.new(1, Palette.Bg),
    })
    SurfaceGrad.Parent = Card

    local CardStroke = Instance.new("UIStroke")
    CardStroke.Color = Color3.fromRGB(255, 255, 255)
    CardStroke.Thickness = 1.1
    CardStroke.Transparency = 0.25
    CardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    CardStroke.Parent = Card

    local StrokeGrad = Instance.new("UIGradient")
    StrokeGrad.Rotation = 20
    StrokeGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Palette.Stroke),
        ColorSequenceKeypoint.new(0.43, Palette.Stroke),
        ColorSequenceKeypoint.new(0.5, Palette.Accent),
        ColorSequenceKeypoint.new(0.57, Palette.Stroke),
        ColorSequenceKeypoint.new(1, Palette.Stroke),
    })
    StrokeGrad.Parent = CardStroke

    local TopSheen = Instance.new("Frame")
    TopSheen.Name = "TopSheen"
    TopSheen.AnchorPoint = Vector2.new(0.5, 0)
    TopSheen.Position = UDim2.new(0.5, 0, 0, 0)
    TopSheen.Size = UDim2.new(1, -24, 0, 1)
    TopSheen.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TopSheen.BackgroundTransparency = 0.88
    TopSheen.BorderSizePixel = 0
    TopSheen.Parent = Card
    local TopSheenGrad = Instance.new("UIGradient", TopSheen)
    TopSheenGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1),
    })

    local TopRow = Instance.new("Frame")
    TopRow.Name = "TopRow"
    TopRow.Position = UDim2.fromOffset(14, 11)
    TopRow.Size = UDim2.new(1, -28, 0, 18)
    TopRow.BackgroundTransparency = 1
    TopRow.Parent = Card

    local PulseRing = Instance.new("Frame")
    PulseRing.Name = "PulseRing"
    PulseRing.AnchorPoint = Vector2.new(0.5, 0.5)
    PulseRing.Position = UDim2.new(0, 5, 0.5, 0)
    PulseRing.Size = UDim2.fromOffset(14, 14)
    PulseRing.BackgroundColor3 = Palette.Accent
    PulseRing.BackgroundTransparency = 0.72
    PulseRing.BorderSizePixel = 0
    PulseRing.Parent = TopRow
    Instance.new("UICorner", PulseRing).CornerRadius = UDim.new(1, 0)

    local StatusDot = Instance.new("Frame")
    StatusDot.Name = "StatusDot"
    StatusDot.AnchorPoint = Vector2.new(0.5, 0.5)
    StatusDot.Position = UDim2.new(0, 5, 0.5, 0)
    StatusDot.Size = UDim2.fromOffset(7, 7)
    StatusDot.BackgroundColor3 = Palette.Accent
    StatusDot.BorderSizePixel = 0
    StatusDot.ZIndex = 2
    StatusDot.Parent = TopRow
    Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

    local BrandText = Instance.new("TextLabel")
    BrandText.Name = "Brand"
    BrandText.RichText = true
    BrandText.Position = UDim2.fromOffset(18, 0)
    BrandText.Size = UDim2.new(1, -80, 1, 0)
    BrandText.BackgroundTransparency = 1
    applyBrandFont(BrandText, Enum.Font.GothamBold, Enum.FontWeight.Heavy)
    BrandText.Text = '<b><font color="#ff2e4d">SBB</font> Hub</b>'
    BrandText.TextColor3 = Palette.Text
    BrandText.TextSize = 12
    BrandText.TextXAlignment = Enum.TextXAlignment.Left
    BrandText.TextTruncate = Enum.TextTruncate.AtEnd
    BrandText.Parent = TopRow

    local StateBadge = Instance.new("TextLabel")
    StateBadge.Name = "StateBadge"
    StateBadge.Position = UDim2.new(1, -60, 0, 0)
    StateBadge.Size = UDim2.fromOffset(60, 18)
    StateBadge.BackgroundTransparency = 1
    applyBrandFont(StateBadge, Enum.Font.GothamSemibold, Enum.FontWeight.SemiBold)
    StateBadge.Text = "Checking"
    StateBadge.TextColor3 = Palette.TextMuted
    StateBadge.TextSize = 10
    StateBadge.TextXAlignment = Enum.TextXAlignment.Right
    StateBadge.Parent = TopRow

    local Status = Instance.new("TextLabel")
    Status.Name = "Status"
    Status.Position = UDim2.fromOffset(32, 31)
    Status.Size = UDim2.new(1, -46, 0, 16)
    Status.BackgroundTransparency = 1
    applyBrandFont(Status, Enum.Font.GothamMedium, Enum.FontWeight.Medium)
    Status.Text = "Detecting experience..."
    Status.TextColor3 = Palette.TextMuted
    Status.TextSize = 11
    Status.TextXAlignment = Enum.TextXAlignment.Left
    Status.TextTruncate = Enum.TextTruncate.AtEnd
    Status.Parent = Card

    local ProgressTrack = Instance.new("Frame")
    ProgressTrack.Name = "ProgressTrack"
    ProgressTrack.Size = UDim2.new(1, -28, 0, 3)
    ProgressTrack.Position = UDim2.new(0, 14, 1, -11)
    ProgressTrack.BackgroundColor3 = Palette.Track
    ProgressTrack.BorderSizePixel = 0
    ProgressTrack.ClipsDescendants = true
    ProgressTrack.Parent = Card
    Instance.new("UICorner", ProgressTrack).CornerRadius = UDim.new(1, 0)

    local ProgressBar = Instance.new("Frame")
    ProgressBar.Name = "ProgressBar"
    ProgressBar.Size = UDim2.new(0.08, 0, 1, 0)
    ProgressBar.BackgroundColor3 = Palette.Accent
    ProgressBar.BorderSizePixel = 0
    ProgressBar.Parent = ProgressTrack
    Instance.new("UICorner", ProgressBar).CornerRadius = UDim.new(1, 0)

    local BarGrad = Instance.new("UIGradient")
    BarGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Palette.AccentDim),
        ColorSequenceKeypoint.new(0.85, Palette.Accent),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 130, 150)),
    })
    BarGrad.Parent = ProgressBar

    TweenService:Create(CardHost, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0, targetY),
        GroupTransparency = 0,
    }):Play()
    TweenService:Create(HostScale, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Scale = baseScale,
    }):Play()

    local isDismissed = false
    local isTerminal = false
    local startClock = os.clock()
    local conns = {}

    table.insert(conns, RunService.RenderStepped:Connect(function()
        if isDismissed then return end
        local elapsed = os.clock() - startClock
        StrokeGrad.Rotation = (20 + elapsed * 80) % 360
        if not isTerminal then
            local wave = (elapsed * 1.15) % 1
            local ringSize = 8 + wave * 11
            PulseRing.Size = UDim2.fromOffset(ringSize, ringSize)
            PulseRing.BackgroundTransparency = 0.62 + wave * 0.38
        else
            PulseRing.BackgroundTransparency = 1
        end
    end))

    if workspace.CurrentCamera then
        table.insert(conns, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            if not isDismissed then
                baseScale = getBaseScale()
                HostScale.Scale = baseScale
            end
        end))
    end

    local uiController = {}

    function uiController:SetGame(gameName)
        if isDismissed or not gameName or gameName == "" then return end
        local safeName = tostring(gameName):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
        BrandText.Text = string.format(
            '<b><font color="#ff2e4d">SBB</font> Hub</b><font color="#4e556e">  ·  </font><font color="#a4abc2">%s</font>',
            safeName
        )
    end

    function uiController:SetState(text, badgeText, progressPercent, stateKind)
        if isDismissed then return end
        if text then
            Status.Text = text
        end
        if badgeText then
            StateBadge.Text = badgeText
        end
        if stateKind == "success" then
            isTerminal = true
            StatusDot.BackgroundColor3 = Palette.Success
            StateBadge.TextColor3 = Palette.Success
            Status.TextColor3 = Color3.fromRGB(185, 238, 208)
            BarGrad.Enabled = false
            ProgressBar.BackgroundColor3 = Palette.Success
        elseif stateKind == "error" then
            isTerminal = true
            StatusDot.BackgroundColor3 = Palette.Error
            StateBadge.TextColor3 = Palette.Error
            Status.TextColor3 = Color3.fromRGB(255, 130, 140)
            BarGrad.Enabled = false
            ProgressBar.BackgroundColor3 = Palette.Error
        else
            StatusDot.BackgroundColor3 = Palette.Accent
            StateBadge.TextColor3 = Palette.TextMuted
            Status.TextColor3 = Palette.TextMuted
            BarGrad.Enabled = true
            ProgressBar.BackgroundColor3 = Palette.Accent
        end
        if progressPercent then
            TweenService:Create(ProgressBar, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(math.clamp(progressPercent, 0, 1), 0, 1, 0)
            }):Play()
        end
    end

    function uiController:Dismiss(delayTime)
        local function performDismiss()
            if isDismissed then return end
            isDismissed = true
            for _, c in ipairs(conns) do
                pcall(function() c:Disconnect() end)
            end
            if getgenv then
                getgenv().SIXVD_DISMISS_LOADER = nil
            end
            local exitTw = TweenService:Create(CardHost, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), {
                Position = UDim2.new(0.5, 0, 0, targetY - 12),
                GroupTransparency = 1,
            })
            TweenService:Create(HostScale, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), {
                Scale = baseScale * 0.96,
            }):Play()
            exitTw:Play()
            exitTw.Completed:Connect(function()
                if ScreenGui and ScreenGui.Parent then
                    ScreenGui:Destroy()
                end
                if getgenv then
                    getgenv().SIXVD_LOADER_ACTIVE = false
                end
            end)
            task.delay(0.3, function()
                if ScreenGui and ScreenGui.Parent then
                    ScreenGui:Destroy()
                end
                if getgenv then
                    getgenv().SIXVD_LOADER_ACTIVE = false
                end
            end)
        end

        if delayTime and delayTime > 0 then
            task.delay(delayTime, performDismiss)
        else
            performDismiss()
        end
    end

    return uiController
end

task.spawn(function()
    local ui = createLoaderUI()
    if getgenv then
        getgenv().SIXVD_DISMISS_LOADER = function()
            ui:Dismiss(0)
        end
    end

    ui:SetState("Detecting experience...", "Checking", 0.2, "loading")
    local targetProfile = findGameProfile()

    if not targetProfile then
        ui:SetState("Unsupported experience · PlaceId copied", "Failed", 1.0, "error")

        if setclipboard then
            pcall(function()
                setclipboard(tostring(CurrentPlaceId))
            end)
        end
        ui:Dismiss(3.5)
        return
    end

    ui:SetGame(targetProfile.Name)
    ui:SetState("Preparing script...", "Loading", 0.45, "loading")

    local scriptCode = nil

    if isfile and readfile and targetProfile.LocalFiles then
        for _, fileName in ipairs(targetProfile.LocalFiles) do
            if isfile(fileName) then
                local ok, content = pcall(readfile, fileName)
                if ok and content and #content > 100 then
                    scriptCode = content
                    break
                end
            end
        end
    end

    if not scriptCode then
        ui:SetState("Fetching latest script...", "Loading", 0.68, "loading")

        local function checkIntegrity()
            if iscclosure and islclosure then
                if not iscclosure(loadstring) or islclosure(loadstring) then return false end
            end
            if debug and debug.getinfo then
                local info = debug.getinfo(loadstring)
                if info.what ~= "C" and info.source ~= "=[C]" then return false end
            end
            return true
        end

        if not checkIntegrity() then
            ui:SetState("Integrity check failed", "Failed", 1.0, "error")
            ui:Dismiss(3.5)
            return
        end

        local targetUrl = _decodeUrl(targetProfile.EncryptedUrl, targetProfile.Key)
        local httpReq = request or http_request or (syn and syn.request) or (http and http.request)

        local ok, fetched = pcall(function()
            if httpReq then
                local res = httpReq({
                    Url = targetUrl,
                    Method = "GET",
                    Headers = {
                        ["User-Agent"] = "SixHub-Kernel-Client/1.0",
                        ["X-SixHub-Token"] = "SIXHUB-KERNEL-SECURE-V4-9921",
                        ["X-SixHub-Game"] = tostring(CurrentPlaceId)
                    }
                })
                if res and res.StatusCode == 200 and res.Body and #res.Body > 100 then
                    return res.Body
                end
            end
            return game:HttpGet(targetUrl, true)
        end)

        if ok and fetched and #fetched > 100 then
            scriptCode = fetched
        else
            ui:SetState("Connection failed — check network", "Failed", 1.0, "error")
            ui:Dismiss(3.5)
            return
        end
    end

    ui:SetState("Starting hub...", "Starting", 0.92, "loading")
    task.wait(0.08)

    local compiled, compileErr = loadstring(scriptCode, "@SBB_Main")
    if not compiled then
        local msg = string.format(
            "[SBB Debug] Compile failed | bytes=%d | head=%s | err=%s",
            #tostring(scriptCode),
            tostring(scriptCode):sub(1, 60):gsub("[\r\n]", " "),
            tostring(compileErr)
        )
        warn(msg)
        if setclipboard then pcall(setclipboard, msg) end
        ui:SetState("Compile error (copied)", "Failed", 1.0, "error")
        ui:Dismiss(5)
        return
    end

    local execOk, err = xpcall(compiled, function(e)
        return tostring(e) .. "\n" .. debug.traceback("", 2)
    end)

    if not execOk then
        local msg = "[SBB Debug] Runtime error:\n" .. tostring(err)
        warn(msg)
        if setclipboard then pcall(setclipboard, msg) end
        ui:SetState("Runtime error (copied)", "Failed", 1.0, "error")
        ui:Dismiss(5)
    else
        ui:SetState("Ready", "Ready", 1.0, "success")
        ui:Dismiss(0.65)
    end
end)
