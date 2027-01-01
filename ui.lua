--// Hellion UI Library v2.0
--// Sharp double-bordered Linoria-inspired framework with Hellion branding
--// Full backwards compatibility with v1 API

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local ContentProvider = game:GetService("ContentProvider")
local Stats = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer

local Library = {
    Version = "2.0",
    Flags = {},
    Toggles = {},
    Options = {},
    Registry = {},
    FontRegistry = {},
    _accentGradients = {},
    Themes = {
        ["Heaven Gold"] = {
            Background = Color3.fromRGB(16, 16, 18),
            Surface = Color3.fromRGB(22, 22, 25),
            SurfaceAlt = Color3.fromRGB(27, 26, 30),
            Element = Color3.fromRGB(31, 30, 35),
            ElementHover = Color3.fromRGB(41, 39, 46),
            Border = Color3.fromRGB(58, 52, 40),
            Outline = Color3.fromRGB(0, 0, 0),
            Accent = Color3.fromRGB(245, 197, 66),
            AccentSecondary = Color3.fromRGB(255, 240, 168),
            AccentDark = Color3.fromRGB(184, 134, 24),
            Text = Color3.fromRGB(248, 245, 236),
            MutedText = Color3.fromRGB(158, 151, 136),
            Danger = Color3.fromRGB(238, 72, 86),
            Warning = Color3.fromRGB(246, 180, 56),
            Success = Color3.fromRGB(68, 214, 138),
        },
        ["Solar Amber"] = {
            Background = Color3.fromRGB(15, 14, 13),
            Surface = Color3.fromRGB(22, 20, 18),
            SurfaceAlt = Color3.fromRGB(28, 25, 21),
            Element = Color3.fromRGB(33, 29, 25),
            ElementHover = Color3.fromRGB(44, 38, 32),
            Border = Color3.fromRGB(66, 54, 38),
            Outline = Color3.fromRGB(0, 0, 0),
            Accent = Color3.fromRGB(255, 174, 43),
            AccentSecondary = Color3.fromRGB(255, 228, 138),
            AccentDark = Color3.fromRGB(194, 114, 18),
            Text = Color3.fromRGB(250, 244, 232),
            MutedText = Color3.fromRGB(168, 152, 128),
            Danger = Color3.fromRGB(238, 72, 86),
            Warning = Color3.fromRGB(248, 194, 72),
            Success = Color3.fromRGB(68, 214, 138),
        },
        ["Seraphim Light"] = {
            Background = Color3.fromRGB(244, 240, 230),
            Surface = Color3.fromRGB(236, 231, 219),
            SurfaceAlt = Color3.fromRGB(229, 223, 209),
            Element = Color3.fromRGB(222, 216, 202),
            ElementHover = Color3.fromRGB(210, 203, 188),
            Border = Color3.fromRGB(180, 166, 134),
            Outline = Color3.fromRGB(88, 78, 56),
            Accent = Color3.fromRGB(198, 140, 18),
            AccentSecondary = Color3.fromRGB(240, 194, 74),
            AccentDark = Color3.fromRGB(148, 98, 10),
            Text = Color3.fromRGB(28, 25, 20),
            MutedText = Color3.fromRGB(106, 98, 84),
            Danger = Color3.fromRGB(204, 48, 62),
            Warning = Color3.fromRGB(198, 124, 14),
            Success = Color3.fromRGB(28, 152, 90),
        },
        ["Linoria Classic"] = {
            Background = Color3.fromRGB(20, 20, 20),
            Surface = Color3.fromRGB(24, 24, 24),
            SurfaceAlt = Color3.fromRGB(29, 29, 29),
            Element = Color3.fromRGB(32, 32, 32),
            ElementHover = Color3.fromRGB(42, 42, 42),
            Border = Color3.fromRGB(52, 52, 52),
            Outline = Color3.fromRGB(0, 0, 0),
            Accent = Color3.fromRGB(153, 69, 255),
            AccentSecondary = Color3.fromRGB(200, 148, 255),
            AccentDark = Color3.fromRGB(108, 38, 198),
            Text = Color3.fromRGB(255, 255, 255),
            MutedText = Color3.fromRGB(155, 155, 155),
            Danger = Color3.fromRGB(238, 72, 86),
            Warning = Color3.fromRGB(246, 180, 56),
            Success = Color3.fromRGB(68, 214, 138),
        },
        ["Obsidian Ice"] = {
            Background = Color3.fromRGB(14, 17, 22),
            Surface = Color3.fromRGB(19, 23, 30),
            SurfaceAlt = Color3.fromRGB(24, 29, 38),
            Element = Color3.fromRGB(28, 34, 44),
            ElementHover = Color3.fromRGB(37, 45, 58),
            Border = Color3.fromRGB(46, 58, 74),
            Outline = Color3.fromRGB(0, 0, 0),
            Accent = Color3.fromRGB(92, 198, 255),
            AccentSecondary = Color3.fromRGB(178, 232, 255),
            AccentDark = Color3.fromRGB(38, 128, 196),
            Text = Color3.fromRGB(238, 245, 252),
            MutedText = Color3.fromRGB(138, 156, 178),
            Danger = Color3.fromRGB(240, 78, 92),
            Warning = Color3.fromRGB(246, 184, 62),
            Success = Color3.fromRGB(70, 216, 146),
        },
        ["Crimson Velvet"] = {
            Background = Color3.fromRGB(17, 14, 16),
            Surface = Color3.fromRGB(23, 19, 22),
            SurfaceAlt = Color3.fromRGB(29, 24, 27),
            Element = Color3.fromRGB(34, 28, 32),
            ElementHover = Color3.fromRGB(45, 36, 41),
            Border = Color3.fromRGB(66, 44, 52),
            Outline = Color3.fromRGB(0, 0, 0),
            Accent = Color3.fromRGB(228, 68, 96),
            AccentSecondary = Color3.fromRGB(255, 148, 168),
            AccentDark = Color3.fromRGB(156, 30, 56),
            Text = Color3.fromRGB(248, 240, 242),
            MutedText = Color3.fromRGB(162, 142, 148),
            Danger = Color3.fromRGB(246, 82, 88),
            Warning = Color3.fromRGB(246, 180, 62),
            Success = Color3.fromRGB(70, 216, 146),
        },
    },
    Theme = nil,
    _themeName = "Heaven Gold",
    _fontName = "Code",
    Font = Enum.Font.Code,
    MonoFont = Enum.Font.Code,
    FontPresets = { "Code", "RobotoMono", "GothamMedium", "SourceSansSemibold", "Ubuntu" },
    ToggleKey = Enum.KeyCode.RightShift,
    DefaultLogo = (LocalPlayer and LocalPlayer.UserId and LocalPlayer.UserId > 0)
        and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", LocalPlayer.UserId)
        or "rbxassetid://84857982263402",
    DefaultBanner = "rbxassetid://81430072400247",
    Unloaded = false,
    _conns = {},
    _memoryConfigs = {},
    _memoryAutoload = {},
    _activePopupFrame = nil,
    _activePopupId = nil,
    _activePopupOwner = nil,
    _customMono = false,
    _listeningKey = false,
    _imageTokens = {},
    _windowState = nil,
}

Library.Theme = table.clone(Library.Themes["Heaven Gold"])

--//===========================================================================
--// Core Helpers
--//===========================================================================

local function Connect(signal, fn)
    local c = signal:Connect(function(...)
        if Library.Unloaded then return end
        fn(...)
    end)
    table.insert(Library._conns, c)
    return c
end

local function Create(className, props, children)
    local inst = Instance.new(className)
    if props then
        for k, v in pairs(props) do
            if k ~= "Parent" then
                inst[k] = v
            end
        end
    end
    if children then
        for _, child in ipairs(children) do
            child.Parent = inst
        end
    end
    if props and props.Parent then
        inst.Parent = props.Parent
    end
    return inst
end

local function Tween(obj, duration, props, style, dir)
    if not obj or not obj.Parent then return nil end
    local info = TweenInfo.new(
        duration or 0.12,
        style or Enum.EasingStyle.Quad,
        dir or Enum.EasingDirection.Out
    )
    local t = TweenService:Create(obj, info, props)
    t:Play()
    return t
end

local function Round(val, decimals)
    local mult = 10 ^ (decimals or 0)
    local r = math.floor(val * mult + 0.5) / mult
    if r == 0 then r = 0 end -- avoid -0
    return r
end

local function FormatNumber(val, decimals)
    decimals = math.max(0, math.floor(decimals or 0))
    local r = Round(tonumber(val) or 0, decimals)
    if decimals == 0 then
        return tostring(math.floor(r + (r >= 0 and 0.5 or -0.5)))
    end
    return string.format("%." .. decimals .. "f", r)
end

local WINDOWS_RESERVED_NAMES = {
    CON = true, PRN = true, AUX = true, NUL = true,
    COM1 = true, COM2 = true, COM3 = true, COM4 = true, COM5 = true, COM6 = true, COM7 = true, COM8 = true, COM9 = true,
    LPT1 = true, LPT2 = true, LPT3 = true, LPT4 = true, LPT5 = true, LPT6 = true, LPT7 = true, LPT8 = true, LPT9 = true,
}

local function SanitizeFileName(name)
    if type(name) ~= "string" then return "" end
    local s = string.gsub(name, "^%s*(.-)%s*$", "%1")
    s = string.gsub(s, '[<>:"/\\|%?%*]', "")
    s = string.gsub(s, "%.%.", "")
    s = string.gsub(s, "[%.%s]+$", "")
    s = string.gsub(s, "^%.+", "")
    s = string.sub(s, 1, 48)
    s = string.gsub(s, "[%.%s]+$", "")
    if s == "" then return "" end
    local base = string.upper(string.match(s, "^([^%.]+)") or s)
    if WINDOWS_RESERVED_NAMES[base] then
        s = "_" .. s
    end
    return s
end

local function IsLightTheme()
    local bg = Library.Theme.Background
    local luma = 0.2126 * bg.R + 0.7152 * bg.G + 0.0722 * bg.B
    return luma > 0.55
end

local function GetViewportSize()
    local cam = workspace.CurrentCamera
    if cam and cam.ViewportSize.X > 0 and cam.ViewportSize.Y > 0 then
        return cam.ViewportSize
    end
    return Vector2.new(1920, 1080)
end

local function GetGuiParent()
    local ok, hui = pcall(function()
        return typeof(gethui) == "function" and gethui()
    end)
    if ok and hui then return hui end
    local okCore = pcall(function()
        local _ = CoreGui.Name
    end)
    if okCore then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local function RegisterTheme(inst, prop, key)
    table.insert(Library.Registry, { Inst = inst, Prop = prop, Key = key })
    local col = Library.Theme[key]
    if col then inst[prop] = col end
    return inst
end

local function RegisterFont(inst, isMono)
    table.insert(Library.FontRegistry, { Inst = inst, Mono = isMono == true })
    inst.Font = isMono and Library.MonoFont or Library.Font
    return inst
end

local function MakeAccentGradient(parent, rotation, subtle)
    local grad = Create("UIGradient", {
        Rotation = rotation or 0,
        Parent = parent,
    })
    local function Refresh()
        local a = Library.Theme.Accent
        local s = Library.Theme.AccentSecondary or a
        local d = Library.Theme.AccentDark or a
        if subtle then
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, s),
                ColorSequenceKeypoint.new(1, d),
            })
        else
            grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, a),
                ColorSequenceKeypoint.new(0.5, s),
                ColorSequenceKeypoint.new(1, a),
            })
        end
    end
    Refresh()
    table.insert(Library._accentGradients, { Grad = grad, Refresh = Refresh })
    return grad
end

local function MakeButtonGradient(parent)
    return Create("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 214, 214)),
        }),
        Parent = parent,
    })
end

-- Crisp 0px-radius Linoria double-bordered box (1px Outline UIStroke + 1px Border rim)
local function MakeDoubleBox(outerProps, borderKey, fillKey, innerProps)
    local bKey = borderKey or "Border"
    local fKey = fillKey or "Element"

    local outer = Create("Frame", {
        Name = outerProps.Name or "Frame",
        Size = outerProps.Size or UDim2.fromScale(1, 1),
        Position = outerProps.Position or UDim2.fromOffset(0, 0),
        AnchorPoint = outerProps.AnchorPoint or Vector2.new(0, 0),
        AutomaticSize = outerProps.AutomaticSize or Enum.AutomaticSize.None,
        BorderSizePixel = 0,
        Visible = outerProps.Visible ~= false,
        ZIndex = outerProps.ZIndex or 1,
        LayoutOrder = outerProps.LayoutOrder or 0,
        ClipsDescendants = outerProps.ClipsDescendants == true,
        Parent = outerProps.Parent,
    }, {
        Create("UIPadding", {
            PaddingTop = UDim.new(0, 1),
            PaddingBottom = UDim.new(0, 1),
            PaddingLeft = UDim.new(0, 1),
            PaddingRight = UDim.new(0, 1),
        }),
    })
    RegisterTheme(outer, "BackgroundColor3", bKey)

    local outline = Create("UIStroke", {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Miter,
        Parent = outer,
    })
    RegisterTheme(outline, "Color", "Outline")

    local innerCfg = innerProps or {}
    local isAutoY = outer.AutomaticSize == Enum.AutomaticSize.Y or outer.AutomaticSize == Enum.AutomaticSize.XY
    local isAutoX = outer.AutomaticSize == Enum.AutomaticSize.X or outer.AutomaticSize == Enum.AutomaticSize.XY
    local defaultInnerSize = UDim2.new(isAutoX and 0 or 1, 0, isAutoY and 0 or 1, 0)

    local inner = Create("Frame", {
        Size = innerCfg.Size or defaultInnerSize,
        AutomaticSize = innerCfg.AutomaticSize or outer.AutomaticSize,
        BorderSizePixel = 0,
        ClipsDescendants = innerCfg.ClipsDescendants == true,
        ZIndex = outer.ZIndex,
        Parent = outer,
    })
    RegisterTheme(inner, "BackgroundColor3", fKey)

    return outer, inner, outline
end

-- Subtle multi-layer outer shadow synced outside UIPadding / AutomaticSize bounds
local function AttachShadow(target, baseZ)
    local parent = target.Parent
    if not parent then return end
    local z = math.max(0, (baseZ or target.ZIndex) - 1)
    local layers = {
        { Pad = 2, Alpha = 0.78 },
        { Pad = 5, Alpha = 0.89 },
        { Pad = 9, Alpha = 0.95 },
    }
    local holder = Create("Frame", {
        Name = "_Shadow_" .. target.Name,
        BackgroundTransparency = 1,
        Visible = target.Visible,
        ZIndex = z,
        Parent = parent,
    })
    for _, cfg in ipairs(layers) do
        Create("Frame", {
            Size = UDim2.new(1, cfg.Pad * 2, 1, cfg.Pad * 2),
            Position = UDim2.fromOffset(-cfg.Pad, -cfg.Pad),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = cfg.Alpha,
            BorderSizePixel = 0,
            ZIndex = z,
            Parent = holder,
        })
    end

    local function Sync()
        if not target.Parent or not holder.Parent then return end
        local pPos = parent.AbsolutePosition
        local tPos = target.AbsolutePosition
        local tSz = target.AbsoluteSize
        holder.Position = UDim2.fromOffset(tPos.X - pPos.X, tPos.Y - pPos.Y)
        holder.Size = UDim2.fromOffset(tSz.X, tSz.Y)
        holder.Visible = target.Visible
    end

    Sync()
    task.defer(Sync)
    local shadowConns = {}
    local function RemoveConn(conn)
        for i = #Library._conns, 1, -1 do
            if Library._conns[i] == conn then
                table.remove(Library._conns, i)
                break
            end
        end
    end
    local c1 = target:GetPropertyChangedSignal("AbsolutePosition"):Connect(Sync)
    local c2 = target:GetPropertyChangedSignal("AbsoluteSize"):Connect(Sync)
    local c3 = target:GetPropertyChangedSignal("Visible"):Connect(Sync)
    local c4
    c4 = target.Destroying:Connect(function()
        for _, c in ipairs(shadowConns) do
            if c.Connected then c:Disconnect() end
            RemoveConn(c)
        end
        if holder and holder.Parent then holder:Destroy() end
    end)
    shadowConns = { c1, c2, c3, c4 }
    for _, c in ipairs(shadowConns) do
        table.insert(Library._conns, c)
    end
    return holder
end

--//===========================================================================
--// Pure-Vector Micro Icons (never render tofu boxes in any font)
--//===========================================================================

local function MakeChevron(parent, size, dir, zIndex, colorKey)
    size = size or 8
    zIndex = zIndex or 3
    colorKey = colorKey or "MutedText"

    local holder = Create("Frame", {
        Size = UDim2.fromOffset(size, size),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        ZIndex = zIndex,
        Parent = parent,
    })

    local armLen = math.max(4, math.floor(size * 0.62 + 0.5))
    local thick = 1.5
    local barA = Create("Frame", {
        Size = UDim2.fromOffset(armLen, thick),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BorderSizePixel = 0,
        ZIndex = zIndex,
        Parent = holder,
    })
    local barB = Create("Frame", {
        Size = UDim2.fromOffset(armLen, thick),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BorderSizePixel = 0,
        ZIndex = zIndex,
        Parent = holder,
    })
    RegisterTheme(barA, "BackgroundColor3", colorKey)
    RegisterTheme(barB, "BackgroundColor3", colorKey)

    local offset = armLen * 0.30
    local api = { Frame = holder }
    function api:SetDirection(d)
        if d == "down" then
            barA.Position = UDim2.new(0.5, -offset, 0.5, 0)
            barA.Rotation = 45
            barB.Position = UDim2.new(0.5, offset, 0.5, 0)
            barB.Rotation = -45
        elseif d == "up" then
            barA.Position = UDim2.new(0.5, -offset, 0.5, 0)
            barA.Rotation = -45
            barB.Position = UDim2.new(0.5, offset, 0.5, 0)
            barB.Rotation = 45
        elseif d == "right" then
            barA.Position = UDim2.new(0.5, 0, 0.5, -offset)
            barA.Rotation = 45
            barB.Position = UDim2.new(0.5, 0, 0.5, offset)
            barB.Rotation = -45
        elseif d == "left" then
            barA.Position = UDim2.new(0.5, 0, 0.5, -offset)
            barA.Rotation = -45
            barB.Position = UDim2.new(0.5, 0, 0.5, offset)
            barB.Rotation = 45
        end
    end
    api:SetDirection(dir or "down")
    return api
end

local function MakeCheckmark(parent, zIndex, color, scale)
    scale = scale or 1
    local holder = Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = zIndex or 3,
        Parent = parent,
    })
    local col = color or Color3.fromRGB(16, 16, 18)
    local shortBar = Create("Frame", {
        Size = UDim2.fromOffset(math.max(3, 4 * scale), math.max(1.3, 1.8 * scale)),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.32, 0, 0.58, 0),
        Rotation = 45,
        BackgroundColor3 = col,
        BorderSizePixel = 0,
        ZIndex = zIndex or 3,
        Parent = holder,
    })
    local longBar = Create("Frame", {
        Size = UDim2.fromOffset(math.max(5, 7 * scale), math.max(1.3, 1.8 * scale)),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.60, 0, 0.46, 0),
        Rotation = -48,
        BackgroundColor3 = col,
        BorderSizePixel = 0,
        ZIndex = zIndex or 3,
        Parent = holder,
    })
    return {
        Frame = holder,
        SetColor = function(_, c)
            shortBar.BackgroundColor3 = c
            longBar.BackgroundColor3 = c
        end,
    }
end

local function MakeCloseIcon(parent, size, zIndex, colorKey)
    size = size or 9
    local holder = Create("Frame", {
        Size = UDim2.fromOffset(size, size),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        ZIndex = zIndex or 4,
        Parent = parent,
    })
    for _, rot in ipairs({ 45, -45 }) do
        local b = Create("Frame", {
            Size = UDim2.fromOffset(size, 1.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Rotation = rot,
            BorderSizePixel = 0,
            ZIndex = zIndex or 4,
            Parent = holder,
        })
        RegisterTheme(b, "BackgroundColor3", colorKey or "MutedText")
    end
    return holder
end

local function MakeMinusIcon(parent, size, zIndex, colorKey)
    size = size or 9
    local bar = Create("Frame", {
        Size = UDim2.fromOffset(size, 1.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BorderSizePixel = 0,
        ZIndex = zIndex or 4,
        Parent = parent,
    })
    RegisterTheme(bar, "BackgroundColor3", colorKey or "MutedText")
    return bar
end

local function MakeSearchIcon(parent, zIndex, colorKey)
    local holder = Create("Frame", {
        Size = UDim2.fromOffset(11, 11),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        ZIndex = zIndex or 4,
        Parent = parent,
    })
    local ring = Create("Frame", {
        Size = UDim2.fromOffset(7, 7),
        Position = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        ZIndex = zIndex or 4,
        Parent = holder,
    }, {
        Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
    })
    local stroke = Create("UIStroke", {
        Thickness = 1.4,
        Parent = ring,
    })
    RegisterTheme(stroke, "Color", colorKey or "MutedText")

    local handle = Create("Frame", {
        Size = UDim2.fromOffset(4, 1.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(8, 8),
        Rotation = 45,
        BorderSizePixel = 0,
        ZIndex = zIndex or 4,
        Parent = holder,
    })
    RegisterTheme(handle, "BackgroundColor3", colorKey or "MutedText")
    return holder
end

local function MakeResizeDots(parent, zIndex, colorKey)
    local coords = {
        { 11, 11 }, { 11, 7 }, { 7, 11 },
        { 11, 3 }, { 7, 7 }, { 3, 11 },
    }
    for _, pt in ipairs(coords) do
        local dot = Create("Frame", {
            Size = UDim2.fromOffset(2, 2),
            Position = UDim2.fromOffset(pt[1], pt[2]),
            BorderSizePixel = 0,
            ZIndex = zIndex or 11,
            Parent = parent,
        })
        RegisterTheme(dot, "BackgroundColor3", colorKey or "MutedText")
    end
end

--//===========================================================================
--// Asset Resolution (supports Image IDs, Decal IDs via rbxthumb fallback, URLs)
--//===========================================================================

local function ExtractAssetId(asset)
    if type(asset) == "number" then
        return tostring(math.floor(asset))
    end
    if type(asset) == "string" then
        local trimmed = string.gsub(asset, "^%s*(.-)%s*$", "%1")
        if string.match(trimmed, "^%d+$") then
            return trimmed
        end
        local idFromStore = string.match(trimmed, "roblox%.com/store/asset/(%d+)")
            or string.match(trimmed, "roblox%.com/library/(%d+)")
            or string.match(trimmed, "roblox%.com/catalog/(%d+)")
        if idFromStore then return idFromStore end
        local idFromUri = string.match(trimmed, "^rbxassetid://(%d+)$")
        if idFromUri then return idFromUri end
    end
    return nil
end

local function NormalizeAsset(asset)
    if asset == false or asset == "" then return nil, nil end
    if type(asset) == "string" and (string.sub(asset, 1, 11) == "rbxthumb://" or string.sub(asset, 1, 11) == "rbxasset://") then
        return asset, nil
    end
    local id = ExtractAssetId(asset)
    if id then
        return "rbxassetid://" .. id, id
    end
    if type(asset) == "string" then
        return asset, nil
    end
    return nil, nil
end

local function LoadAssetImage(imgLabel, rawAsset, thumbSize)
    local uri, numericId = NormalizeAsset(rawAsset)
    local token = (Library._imageTokens[imgLabel] or 0) + 1
    Library._imageTokens[imgLabel] = token

    if not uri then
        imgLabel.Image = ""
        return false
    end

    imgLabel.Image = uri

    -- If caller supplied a Decal ID (e.g. from create.roblox.com/store/asset/<id>?assetType=Decal),
    -- rbxassetid://<decalId> may fail to fetch as an Image. Fall back automatically to rbxthumb://.
    if numericId then
        local sz = thumbSize or 420
        local thumbUri = string.format("rbxthumb://type=Asset&id=%s&w=%d&h=%d", numericId, sz, sz)
        task.spawn(function()
            local ok, status = pcall(function()
                local fetched = nil
                ContentProvider:PreloadAsync({ imgLabel }, function(_, st)
                    fetched = st
                end)
                return fetched
            end)
            if Library.Unloaded or not imgLabel.Parent or Library._imageTokens[imgLabel] ~= token then
                return
            end
            if not ok or status == Enum.AssetFetchStatus.Failure then
                imgLabel.Image = thumbUri
            end
        end)
    end
    return true
end

--//===========================================================================
--// Theme & Font Switching
--//===========================================================================

local function GetContrastInk(bg)
    local luma = 0.2126 * bg.R + 0.7152 * bg.G + 0.0722 * bg.B
    return luma > 0.52 and Color3.fromRGB(16, 16, 18) or Color3.fromRGB(248, 248, 250)
end

local function DeriveAccentShades(accent)
    return accent:Lerp(Color3.new(1, 1, 1), 0.46), accent:Lerp(Color3.new(0, 0, 0), 0.28)
end

function Library:SetAccent(col)
    if typeof(col) ~= "Color3" then return end
    local sec, dark = DeriveAccentShades(col)
    self.Theme.Accent = col
    self.Theme.AccentSecondary = sec
    self.Theme.AccentDark = dark
    self:ApplyTheme(self.Theme)
end

function Library:ApplyTheme(themeOrName)
    local src = themeOrName
    if type(themeOrName) == "string" then
        if self.Themes[themeOrName] then
            self._themeName = themeOrName
            src = self.Themes[themeOrName]
        else
            return
        end
    end
    if type(src) ~= "table" then return end
    if src ~= self.Theme then
        for k, v in pairs(src) do
            self.Theme[k] = v
        end
        if typeof(src.Accent) == "Color3" then
            local sec, dark = DeriveAccentShades(src.Accent)
            if src.AccentSecondary == nil then self.Theme.AccentSecondary = sec end
            if src.AccentDark == nil then self.Theme.AccentDark = dark end
        end
    end
    for i = #self.Registry, 1, -1 do
        local entry = self.Registry[i]
        if entry.Inst and entry.Inst.Parent then
            local col = self.Theme[entry.Key]
            if col then
                entry.Inst[entry.Prop] = col
            end
        else
            table.remove(self.Registry, i)
        end
    end
    for i = #self._accentGradients, 1, -1 do
        local item = self._accentGradients[i]
        if item.Grad and item.Grad.Parent then
            item.Refresh()
        else
            table.remove(self._accentGradients, i)
        end
    end
    for _, t in pairs(self.Toggles) do
        if t._refreshColor then t._refreshColor() end
    end
    for _, o in pairs(self.Options) do
        if o._refreshColor then o._refreshColor() end
    end
    if self._onThemeChange then self._onThemeChange() end
end

function Library:ApplyFont(fontNameOrEnum, alsoMono)
    local enumVal = nil
    if typeof(fontNameOrEnum) == "EnumItem" and fontNameOrEnum.EnumType == Enum.Font then
        enumVal = fontNameOrEnum
        self._fontName = fontNameOrEnum.Name
    elseif type(fontNameOrEnum) == "string" then
        local ok, f = pcall(function() return Enum.Font[fontNameOrEnum] end)
        if ok and f then
            enumVal = f
            self._fontName = fontNameOrEnum
        end
    end
    if not enumVal then return end
    self.Font = enumVal
    if alsoMono == true or (alsoMono == nil and not self._customMono) then
        self.MonoFont = enumVal
    end
    for i = #self.FontRegistry, 1, -1 do
        local entry = self.FontRegistry[i]
        if entry.Inst and entry.Inst.Parent then
            entry.Inst.Font = entry.Mono and self.MonoFont or self.Font
        else
            table.remove(self.FontRegistry, i)
        end
    end
end

--//===========================================================================
--// Input, Dragging & Serialization Helpers
--//===========================================================================

local function ClampAbsoluteToViewport(pos, obj, minKeepX, minKeepY)
    local vp = GetViewportSize()
    local w = obj and math.max(obj.AbsoluteSize.X, 40) or 120
    local h = obj and math.max(obj.AbsoluteSize.Y, 20) or 30
    local absX = vp.X * pos.X.Scale + pos.X.Offset
    local absY = vp.Y * pos.Y.Scale + pos.Y.Offset
    local maxX = math.max(0, vp.X - (minKeepX or w))
    local maxY = math.max(0, vp.Y - (minKeepY or h))
    local clampedX = math.clamp(absX, 0, maxX)
    local clampedY = math.clamp(absY, 0, maxY)
    return UDim2.new(
        pos.X.Scale,
        math.floor(pos.X.Offset + (clampedX - absX) + 0.5),
        pos.Y.Scale,
        math.floor(pos.Y.Offset + (clampedY - absY) + 0.5)
    )
end

local function IsPointInGui(guiObj, pos)
    if not guiObj or not guiObj.Visible then return false end
    local p, s = guiObj.AbsolutePosition, guiObj.AbsoluteSize
    return pos.X >= p.X and pos.X <= (p.X + s.X) and pos.Y >= p.Y and pos.Y <= (p.Y + s.Y)
end

local function MakeDraggable(handle, target, onStart, clampFull, canStart)
    local dragging = false
    local dragStart, startPos

    handle.InputBegan:Connect(function(input)
        if Library.Unloaded then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if canStart and not canStart(input) then return end
            dragging = true
            dragStart = input.Position
            startPos = target.Position
            if onStart then onStart() end
            local endConn
            endConn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
                    dragging = false
                    if endConn then endConn:Disconnect() end
                end
            end)
        end
    end)

    Connect(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            local nextPos = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
            if clampFull then
                nextPos = ClampAbsoluteToViewport(nextPos, target)
            else
                nextPos = ClampAbsoluteToViewport(nextPos, target, math.min(target.AbsoluteSize.X, 160), 34)
            end
            target.Position = nextPos
        end
    end)
end

local function SerializeUDim2(u)
    return {
        xs = Round(u.X.Scale, 5),
        xo = math.floor(u.X.Offset + 0.5),
        ys = Round(u.Y.Scale, 5),
        yo = math.floor(u.Y.Offset + 0.5),
    }
end

local function DeserializeUDim2Clamped(tbl, obj)
    if type(tbl) ~= "table" then return nil end
    local xs = tonumber(tbl.xs) or 0
    local xo = tonumber(tbl.xo) or 0
    local ys = tonumber(tbl.ys) or 0
    local yo = tonumber(tbl.yo) or 0
    return ClampAbsoluteToViewport(UDim2.new(xs, xo, ys, yo), obj)
end

local function FormatKeyName(key)
    if key == nil or key == "None" then return "None" end
    if typeof(key) == "EnumItem" then
        local n = key.Name
        local map = {
            MouseButton1 = "MB1",
            MouseButton2 = "MB2",
            MouseButton3 = "MB3",
            LeftShift = "LShift",
            RightShift = "RShift",
            LeftControl = "LCtrl",
            RightControl = "RCtrl",
            LeftAlt = "LAlt",
            RightAlt = "RAlt",
            Backspace = "Back",
            Return = "Enter",
            Insert = "Ins",
            Delete = "Del",
            PageUp = "PgUp",
            PageDown = "PgDn",
        }
        return map[n] or n
    end
    return tostring(key)
end

local function InputMatchesKey(input, boundKey)
    if not boundKey or boundKey == "None" then return false end
    if boundKey == "MB1" or boundKey == Enum.UserInputType.MouseButton1 then
        return input.UserInputType == Enum.UserInputType.MouseButton1
    elseif boundKey == "MB2" or boundKey == Enum.UserInputType.MouseButton2 then
        return input.UserInputType == Enum.UserInputType.MouseButton2
    elseif boundKey == "MB3" or boundKey == Enum.UserInputType.MouseButton3 then
        return input.UserInputType == Enum.UserInputType.MouseButton3
    elseif typeof(boundKey) == "EnumItem" and boundKey.EnumType == Enum.KeyCode then
        return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == boundKey
    elseif type(boundKey) == "string" then
        local ok, code = pcall(function() return Enum.KeyCode[boundKey] end)
        if ok and code then
            return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == code
        end
    end
    return false
end

local b64chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local b64map = {}
for i = 1, #b64chars do
    b64map[string.sub(b64chars, i, i)] = i - 1
end

local function EncodeB64(data)
    local out = {}
    for i = 1, #data, 3 do
        local b1, b2, b3 = string.byte(data, i, i + 2)
        local n = (b1 * 65536) + ((b2 or 0) * 256) + (b3 or 0)
        local c1 = math.floor(n / 262144) % 64 + 1
        local c2 = math.floor(n / 4096) % 64 + 1
        local c3 = math.floor(n / 64) % 64 + 1
        local c4 = n % 64 + 1
        out[#out + 1] = string.sub(b64chars, c1, c1)
            .. string.sub(b64chars, c2, c2)
            .. (b2 and string.sub(b64chars, c3, c3) or "=")
            .. (b3 and string.sub(b64chars, c4, c4) or "=")
    end
    return table.concat(out)
end

local function DecodeB64(str)
    str = string.gsub(str, "[^A-Za-z0-9+/=]", "")
    local out = {}
    for i = 1, #str, 4 do
        local a = b64map[string.sub(str, i, i)]
        local b = b64map[string.sub(str, i + 1, i + 1)]
        local cc = string.sub(str, i + 2, i + 2)
        local dc = string.sub(str, i + 3, i + 3)
        if not a or not b then break end
        local n = (a * 262144) + (b * 4096) + ((b64map[cc] or 0) * 64) + (b64map[dc] or 0)
        out[#out + 1] = string.char(math.floor(n / 65536) % 256)
        if cc ~= "=" and cc ~= "" then out[#out + 1] = string.char(math.floor(n / 256) % 256) end
        if dc ~= "=" and dc ~= "" then out[#out + 1] = string.char(n % 256) end
    end
    return table.concat(out)
end

local function NormalizeMultiTable(val)
    local out = {}
    if type(val) ~= "table" then return out end
    for k, v in pairs(val) do
        if type(k) == "number" and v ~= nil then
            out[v] = true
        elseif v == true then
            out[k] = true
        end
    end
    return out
end

--//===========================================================================
--// Window Constructor
--//===========================================================================

local function GetMinWindowSize(vp)
    return math.min(460, math.max(260, vp.X - 16)), math.min(360, math.max(220, vp.Y - 16))
end

local function ParseColorTable(tbl)
    if type(tbl) ~= "table" then return nil end
    local r, g, b = tonumber(tbl.r), tonumber(tbl.g), tonumber(tbl.b)
    if not r or not g or not b then return nil end
    return Color3.new(math.clamp(r, 0, 1), math.clamp(g, 0, 1), math.clamp(b, 0, 1))
end

local function SanitizeNumeric(raw)
    local filtered = string.gsub(tostring(raw or ""), "[^%d%.%-]", "")
    local out = {}
    local hasDot = false
    for idx = 1, #filtered do
        local ch = string.sub(filtered, idx, idx)
        if ch == "-" then
            if #out == 0 then out[#out + 1] = ch end
        elseif ch == "." then
            if not hasDot then
                hasDot = true
                out[#out + 1] = ch
            end
        else
            out[#out + 1] = ch
        end
    end
    return table.concat(out)
end

function Library:CreateWindow(opts)
    opts = opts or {}
    self.Unloaded = false
    self._listeningKey = false
    self._customMono = opts.MonoFont ~= nil

    local vpInit = GetViewportSize()
    local minW, minH = GetMinWindowSize(vpInit)
    local reqSize = opts.Size or UDim2.fromOffset(620, 530)
    local startW = math.clamp(reqSize.X.Offset > 0 and reqSize.X.Offset or 620, minW, math.max(minW, vpInit.X - 24))
    local startH = math.clamp(reqSize.Y.Offset > 0 and reqSize.Y.Offset or 530, minH, math.max(minH, vpInit.Y - 24))

    if opts.Font then self:ApplyFont(opts.Font) end
    if opts.MonoFont then self.MonoFont = opts.MonoFont end
    if opts.ToggleKey then self.ToggleKey = opts.ToggleKey end
    if opts.Theme then self:ApplyTheme(opts.Theme) end

    local gui = Create("ScreenGui", {
        Name = "HellionUILibrary",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        IgnoreGuiInset = true,
        Enabled = true,
        Parent = GetGuiParent(),
    })

    local overlayLayer = Create("Frame", {
        Name = "OverlayLayer",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = 60,
        Parent = gui,
    })

    -- Full-screen click catcher placed behind active popups (ZIndex 68 < popup ZIndex 70).
    -- Eliminates fragile GetMouseLocation() vs AbsolutePosition / GuiInset hit-testing bugs.
    local popupBackdrop = Create("TextButton", {
        Name = "PopupBackdrop",
        Visible = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Active = true,
        ZIndex = 68,
        Parent = overlayLayer,
    })

    local function GetOverlaySize()
        local sz = overlayLayer.AbsoluteSize
        if sz.X > 0 and sz.Y > 0 then return sz end
        return GetViewportSize()
    end

    -- Converts any GuiObject's AbsolutePosition into overlayLayer's local offset coordinates,
    -- cancelling out any GuiService:GetGuiInset() / ScreenInsets shift (36px / 58px top bar).
    local function GetOverlayPos(obj)
        return obj.AbsolutePosition - overlayLayer.AbsolutePosition
    end

    local function GetPointerInOverlay(input)
        if input and input.UserInputType == Enum.UserInputType.Touch then
            return Vector2.new(input.Position.X, input.Position.Y) - overlayLayer.AbsolutePosition
        end
        return UserInputService:GetMouseLocation()
    end

    local function IsPointInOverlay(guiObj, pt)
        if not guiObj or not guiObj.Visible then return false end
        local p = GetOverlayPos(guiObj)
        local s = guiObj.AbsoluteSize
        return pt.X >= p.X and pt.X <= (p.X + s.X) and pt.Y >= p.Y and pt.Y <= (p.Y + s.Y)
    end

    -- Main Window (crisp Linoria double border + soft layered shadow)
    local main, mainInner = MakeDoubleBox({
        Name = "MainWindow",
        Size = UDim2.fromOffset(startW, startH),
        Position = UDim2.fromOffset(math.floor((vpInit.X - startW) / 2), math.floor((vpInit.Y - startH) / 2)),
        ZIndex = 2,
        Parent = gui,
    }, "Border", "Background", { ClipsDescendants = false })
    AttachShadow(main, 2)

    -- Full-width top accent hairline gradient
    local topAccentStrip = Create("Frame", {
        Name = "TopAccent",
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ZIndex = 8,
        Parent = mainInner,
    })
    MakeAccentGradient(topAccentStrip, 0, false)

    -- Asset state
    local bannerAsset = opts.Banner == nil and self.DefaultBanner or opts.Banner
    local logoAsset = opts.Logo == nil and self.DefaultLogo or opts.Logo
    local hasBanner = NormalizeAsset(bannerAsset) ~= nil
    local hasLogo = NormalizeAsset(logoAsset) ~= nil
    local bannerEnabled = hasBanner
    local minimized = false
    local currentWidth = startW
    local expandedHeight = startH
    local notifiedHideOnce = false
    local searchOpen = false

    local HEADER_BANNER_H = 62
    local HEADER_COMPACT_H = 34
    local SEARCH_H = 28
    local FOOTER_H = 22

    local function GetHeaderHeight()
        return bannerEnabled and HEADER_BANNER_H or HEADER_COMPACT_H
    end

    -- Active Popup Management (forward declared so drag/resize/hide can close popups)
    local openPopupClose = nil
    local ttOuter = nil
    local function CloseOpenPopup()
        popupBackdrop.Visible = false
        if openPopupClose then
            local fn = openPopupClose
            openPopupClose = nil
            fn()
        end
        Library._activePopupFrame = nil
        Library._activePopupId = nil
        Library._activePopupOwner = nil
    end

    local function RegisterOpenPopup(popup, id, owner, cleanupFn)
        popup.Active = true
        Library._activePopupFrame = popup
        Library._activePopupId = id
        Library._activePopupOwner = owner
        popupBackdrop.Visible = true
        openPopupClose = function()
            if cleanupFn then cleanupFn() end
            if popup and popup.Parent then popup:Destroy() end
        end
    end

    popupBackdrop.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.MouseButton2
            or input.UserInputType == Enum.UserInputType.Touch then
            CloseOpenPopup()
        end
    end)

    -- Header Container
    local headerActions
    local header = Create("Frame", {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, GetHeaderHeight()),
        Position = UDim2.fromOffset(0, 2),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 4,
        Parent = mainInner,
    })
    RegisterTheme(header, "BackgroundColor3", "SurfaceAlt")
    MakeDraggable(header, main, function()
        CloseOpenPopup()
        if ttOuter then ttOuter.Visible = false end
    end, false, function(input)
        return not IsPointInOverlay(headerActions, GetPointerInOverlay(input))
    end)

    local bannerImg = Create("ImageLabel", {
        Name = "BannerImage",
        Visible = bannerEnabled,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Crop,
        ImageTransparency = 0.22,
        ZIndex = 4,
        Parent = header,
    })
    if hasBanner then LoadAssetImage(bannerImg, bannerAsset, 420) end

    -- Directional horizontal vignette (readable left text, vibrant artwork on right)
    local bannerHShade = Create("Frame", {
        Visible = bannerEnabled,
        Size = UDim2.fromScale(1, 1),
        BorderSizePixel = 0,
        ZIndex = 5,
        Parent = header,
    }, {
        Create("UIGradient", {
            Rotation = 0,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0.00, 0.08),
                NumberSequenceKeypoint.new(0.45, 0.36),
                NumberSequenceKeypoint.new(0.80, 0.60),
                NumberSequenceKeypoint.new(1.00, 0.32),
            }),
        }),
    })
    RegisterTheme(bannerHShade, "BackgroundColor3", "Background")

    -- Soft vertical fade into window surface
    local bannerVShade = Create("Frame", {
        Visible = bannerEnabled,
        Size = UDim2.fromScale(1, 1),
        BorderSizePixel = 0,
        ZIndex = 5,
        Parent = header,
    }, {
        Create("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0.00, 0.72),
                NumberSequenceKeypoint.new(0.65, 0.42),
                NumberSequenceKeypoint.new(1.00, 0.04),
            }),
        }),
    })
    RegisterTheme(bannerVShade, "BackgroundColor3", "Background")

    local headerBottomLine = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
        BorderSizePixel = 0,
        ZIndex = 7,
        Parent = header,
    })
    RegisterTheme(headerBottomLine, "BackgroundColor3", "Border")

    -- Framed Hellion Logo Emblem
    local logoFrame, logoInner = MakeDoubleBox({
        Name = "LogoEmblem",
        Visible = hasLogo,
        Size = bannerEnabled and UDim2.fromOffset(40, 40) or UDim2.fromOffset(22, 22),
        Position = bannerEnabled and UDim2.fromOffset(12, 11) or UDim2.fromOffset(8, 6),
        ZIndex = 6,
        Parent = header,
    }, "Accent", "Background", { ClipsDescendants = true })

    local headerLogo = Create("ImageLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Crop,
        ZIndex = 7,
        Parent = logoInner,
    })
    if hasLogo then LoadAssetImage(headerLogo, logoAsset, 150) end

    -- Title Stack
    local initTextX = hasLogo and (bannerEnabled and 62 or 37) or 12
    local titleStack = Create("Frame", {
        Size = UDim2.new(1, -(initTextX + 90), 0, 38),
        Position = UDim2.new(0, initTextX, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 6,
        Parent = header,
    })

    local titleRow = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.fromOffset(0, bannerEnabled and 1 or 9),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 6,
        Parent = titleStack,
    }, {
        Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8),
        }),
    })

    local titleLabel = Create("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 20),
        BackgroundTransparency = 1,
        TextSize = bannerEnabled and 16 or 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextStrokeTransparency = bannerEnabled and 0.35 or 1,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        Text = opts.Title or "Hellion",
        LayoutOrder = 1,
        ZIndex = 7,
        Parent = titleRow,
    })
    RegisterTheme(titleLabel, "TextColor3", "Text")
    RegisterFont(titleLabel, false)

    -- Subtitle Accent Pill
    local subText = tostring(opts.Subtitle or "Heaven")
    local subPill, subPillInner = MakeDoubleBox({
        Visible = subText ~= "",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 16),
        LayoutOrder = 2,
        ZIndex = 7,
        Parent = titleRow,
    }, "Accent", "Background")

    local subtitleLabel = Create("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundTransparency = 1,
        TextSize = 11,
        Text = subText,
        ZIndex = 8,
        Parent = subPillInner,
    }, {
        Create("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }),
    })
    RegisterTheme(subtitleLabel, "TextColor3", "Accent")
    RegisterFont(subtitleLabel, true)

    local taglineLabel = Create("TextLabel", {
        Visible = bannerEnabled,
        Size = UDim2.new(1, 0, 0, 15),
        Position = UDim2.fromOffset(0, 22),
        BackgroundTransparency = 1,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextStrokeTransparency = 0.45,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        Text = opts.Tagline or ("v" .. self.Version .. "  |  " .. FormatKeyName(self.ToggleKey) .. " to toggle"),
        ZIndex = 7,
        Parent = titleStack,
    })
    RegisterTheme(taglineLabel, "TextColor3", "MutedText")
    RegisterFont(taglineLabel, true)

    -- Header Action Buttons (Search / Minimize / Hide)
    headerActions = Create("Frame", {
        Size = UDim2.fromOffset(74, 22),
        Position = UDim2.new(1, -8, 0, bannerEnabled and 8 or 6),
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        ZIndex = 8,
        Parent = header,
    }, {
        Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4),
        }),
    })

    local function MakeHeaderIconButton(order, hoverBorderKey, onClick)
        local bOuter, bInner = MakeDoubleBox({
            Size = UDim2.fromOffset(22, 22),
            LayoutOrder = order,
            ZIndex = 8,
            Parent = headerActions,
        }, "Border", "Background")
        bOuter.BackgroundTransparency = 0.15
        bInner.BackgroundTransparency = 0.15

        local btn = Create("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 9,
            Parent = bInner,
        })
        btn.MouseEnter:Connect(function()
            bOuter.BackgroundColor3 = Library.Theme[hoverBorderKey or "Accent"]
            bInner.BackgroundColor3 = Library.Theme.ElementHover
        end)
        btn.MouseLeave:Connect(function()
            bOuter.BackgroundColor3 = Library.Theme.Border
            bInner.BackgroundColor3 = Library.Theme.Background
        end)
        btn.MouseButton1Click:Connect(onClick)
        return btn, bOuter, bInner
    end

    -- Collapsible Search Bar
    local searchOuter, searchInner = MakeDoubleBox({
        Name = "SearchBar",
        Visible = false,
        Size = UDim2.new(1, -12, 0, SEARCH_H - 4),
        Position = UDim2.fromOffset(6, 2 + GetHeaderHeight() + 5),
        ZIndex = 5,
        Parent = mainInner,
    }, "Border", "Surface")

    local searchIconSlot = Create("Frame", {
        Size = UDim2.fromOffset(22, 22),
        BackgroundTransparency = 1,
        ZIndex = 6,
        Parent = searchInner,
    })
    MakeSearchIcon(searchIconSlot, 6, "Accent")

    local searchInput = Create("TextBox", {
        Size = UDim2.new(1, -92, 1, 0),
        Position = UDim2.fromOffset(24, 0),
        BackgroundTransparency = 1,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        PlaceholderText = "Search active tab...  (Esc to clear)",
        Text = "",
        ClearTextOnFocus = false,
        ZIndex = 6,
        Parent = searchInner,
    })
    RegisterTheme(searchInput, "TextColor3", "Text")
    RegisterTheme(searchInput, "PlaceholderColor3", "MutedText")
    RegisterFont(searchInput, true)

    local searchCount = Create("TextLabel", {
        Size = UDim2.fromOffset(44, 22),
        Position = UDim2.new(1, -66, 0, 0),
        BackgroundTransparency = 1,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = "",
        ZIndex = 6,
        Parent = searchInner,
    })
    RegisterTheme(searchCount, "TextColor3", "MutedText")
    RegisterFont(searchCount, true)

    local searchClearBtn = Create("TextButton", {
        Size = UDim2.fromOffset(20, 20),
        Position = UDim2.new(1, -21, 0.5, -10),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 6,
        Parent = searchInner,
    })
    MakeCloseIcon(searchClearBtn, 8, 7, "MutedText")

    -- Inner Shell (Tab bar + Page holder)
    local innerShell, innerShellFill = MakeDoubleBox({
        Name = "InnerShell",
        Size = UDim2.new(1, -12, 1, -(GetHeaderHeight() + FOOTER_H + 14)),
        Position = UDim2.fromOffset(6, 2 + GetHeaderHeight() + 6),
        ZIndex = 3,
        Parent = mainInner,
    }, "Border", "Background")

    local tabBar = Create("ScrollingFrame", {
        Size = UDim2.new(1, -12, 0, 26),
        Position = UDim2.fromOffset(6, 6),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.X,
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        CanvasSize = UDim2.fromOffset(0, 0),
        ZIndex = 4,
        Parent = innerShellFill,
    }, {
        Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4),
        }),
        Create("UIPadding", { PaddingTop = UDim.new(0, 1), PaddingLeft = UDim.new(0, 1), PaddingRight = UDim.new(0, 2) }),
    })

    local contentHolder, contentFill = MakeDoubleBox({
        Size = UDim2.new(1, -12, 1, -40),
        Position = UDim2.fromOffset(6, 34),
        ZIndex = 4,
        Parent = innerShellFill,
    }, "Border", "Surface", { ClipsDescendants = true })

    -- Footer Status Bar + Unoccluded Resize Grip
    local footer = Create("Frame", {
        Name = "Footer",
        Size = UDim2.new(1, 0, 0, FOOTER_H),
        Position = UDim2.new(0, 0, 1, -FOOTER_H),
        BorderSizePixel = 0,
        ZIndex = 6,
        Parent = mainInner,
    })
    RegisterTheme(footer, "BackgroundColor3", "SurfaceAlt")

    local footerTopLine = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        BorderSizePixel = 0,
        ZIndex = 7,
        Parent = footer,
    })
    RegisterTheme(footerTopLine, "BackgroundColor3", "Border")

    local footerDot = Create("Frame", {
        Size = UDim2.fromOffset(5, 5),
        Position = UDim2.new(0, 9, 0.5, -2.5),
        BorderSizePixel = 0,
        ZIndex = 7,
        Parent = footer,
    })
    RegisterTheme(footerDot, "BackgroundColor3", "Accent")

    local customFooterText = opts.FooterText
    local footerLabel = Create("TextLabel", {
        Size = UDim2.new(1, -42, 1, -1),
        Position = UDim2.fromOffset(20, 1),
        BackgroundTransparency = 1,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = "",
        ZIndex = 7,
        Parent = footer,
    })
    RegisterTheme(footerLabel, "TextColor3", "MutedText")
    RegisterFont(footerLabel, true)

    local function RefreshFooter()
        if customFooterText and customFooterText ~= "" then
            footerLabel.Text = tostring(customFooterText)
        else
            footerLabel.Text = string.format(
                "%s  |  Key: %s  |  Ctrl+F Search",
                Library._themeName,
                FormatKeyName(Library.ToggleKey)
            )
        end
        if not opts.Tagline then
            taglineLabel.Text = "v" .. Library.Version .. "  |  " .. FormatKeyName(Library.ToggleKey) .. " to toggle"
        end
    end
    RefreshFooter()

    local resizeGrip = Create("TextButton", {
        Name = "ResizeGrip",
        Size = UDim2.fromOffset(18, 18),
        Position = UDim2.new(1, -19, 1, -19),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 11,
        Parent = footer,
    })
    MakeResizeDots(resizeGrip, 12, "MutedText")

    -- Layout Reflow Helper (called on banner toggle, search toggle, minimize)
    local function ReflowChrome()
        local hh = GetHeaderHeight()
        header.Size = UDim2.new(1, 0, 0, hh)
        header.BackgroundTransparency = bannerEnabled and 1 or 0
        bannerImg.Visible = bannerEnabled
        bannerHShade.Visible = bannerEnabled
        bannerVShade.Visible = bannerEnabled

        logoFrame.Size = bannerEnabled and UDim2.fromOffset(40, 40) or UDim2.fromOffset(22, 22)
        logoFrame.Position = bannerEnabled and UDim2.fromOffset(12, 11) or UDim2.fromOffset(8, 6)
        local textX = hasLogo and (bannerEnabled and 62 or 37) or 12
        titleStack.Size = UDim2.new(1, -(textX + 90), 0, 38)
        titleStack.Position = UDim2.new(0, textX, 0.5, 0)
        titleRow.Position = UDim2.fromOffset(0, bannerEnabled and 1 or 9)
        titleLabel.TextSize = bannerEnabled and 16 or 14
        titleLabel.TextStrokeTransparency = bannerEnabled and 0.35 or 1
        taglineLabel.Visible = bannerEnabled
        headerActions.Position = UDim2.new(1, -8, 0, bannerEnabled and 8 or 6)

        if minimized then
            innerShell.Visible = false
            searchOuter.Visible = false
            footer.Visible = false
            main.Size = UDim2.fromOffset(currentWidth, hh + 4)
        else
            innerShell.Visible = true
            footer.Visible = true
            searchOuter.Visible = searchOpen
            local topOffset = 2 + hh + 6
            if searchOpen then
                searchOuter.Position = UDim2.fromOffset(6, topOffset)
                topOffset += SEARCH_H
            end
            innerShell.Position = UDim2.fromOffset(6, topOffset)
            innerShell.Size = UDim2.new(1, -12, 1, -(topOffset + FOOTER_H + 6))
            main.Size = UDim2.fromOffset(currentWidth, expandedHeight)
        end
    end

    -- Resize Logic
    do
        local resizing, startMouse, startSize = false, nil, nil
        resizeGrip.InputBegan:Connect(function(input)
            if minimized then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                CloseOpenPopup()
                ttOuter.Visible = false
                resizing = true
                startMouse = input.Position
                startSize = main.AbsoluteSize
                local ec
                ec = input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
                        resizing = false
                        if ec then ec:Disconnect() end
                    end
                end)
            end
        end)
        Connect(UserInputService.InputChanged, function(input)
            if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local vp = GetViewportSize()
                local minW, minH = GetMinWindowSize(vp)
                local delta = input.Position - startMouse
                local nw = math.clamp(startSize.X + delta.X, minW, math.max(minW, vp.X - 16))
                local nh = math.clamp(startSize.Y + delta.Y, minH, math.max(minH, vp.Y - 16))
                currentWidth = math.floor(nw + 0.5)
                expandedHeight = math.floor(nh + 0.5)
                main.Size = UDim2.fromOffset(currentWidth, expandedHeight)
            end
        end)
    end

    -- Forward declaration of Window table
    local Window = {
        Tabs = {},
        _tabList = {},
        _activeTab = nil,
        _tabboxes = {},
        _buttons = {},
    }

    -- Search Filter Runner
    local function ApplySearchFilter()
        local query = string.lower(string.gsub(searchInput.Text, "^%s*(.-)%s*$", "%1"))
        local active = Window._activeTab
        if not active then
            searchCount.Text = ""
            return
        end

        local matched, total = 0, 0
        local groupMatchCount = {}

        for _, item in ipairs(active.SearchItems) do
            total += 1
            local isMatch = (query == "") or (string.find(item.Key, query, 1, true) ~= nil)
            item.SearchMatch = isMatch
            if isMatch then
                matched += 1
                groupMatchCount[item.Group] = (groupMatchCount[item.Group] or 0) + 1
            end
            if item.Row and item.Row.Parent then
                item.Row.Visible = isMatch
            end
        end

        -- Restore DependencyBox visibility properly when search clears or matches
        for _, dep in ipairs(active.DepBoxes) do
            dep:Check(query ~= "")
        end

        -- Show/hide groupboxes based on match count while searching
        for _, grp in ipairs(active.Groups) do
            if query == "" then
                grp.Outer.Visible = true
                grp:RestoreCollapse()
            elseif grp.KeepVisibleOnSearch then
                local hasHits = (groupMatchCount[grp] or 0) > 0
                grp.Outer.Visible = hasHits
                if hasHits and grp.FocusSearchMatch then
                    grp.FocusSearchMatch()
                end
            else
                local hasHits = (groupMatchCount[grp] or 0) > 0
                grp.Outer.Visible = hasHits
                if hasHits then
                    grp:ForceExpandForSearch()
                end
            end
        end

        searchCount.Text = query == "" and "" or string.format("%d/%d", matched, total)
    end

    local function SetSearchOpen(state)
        searchOpen = state == true
        if minimized and searchOpen then
            minimized = false
        end
        ReflowChrome()
        if searchOpen then
            task.defer(function()
                if searchOpen and not Library.Unloaded and searchInput.Parent then
                    searchInput:CaptureFocus()
                end
            end)
        else
            if searchInput.Text ~= "" then
                searchInput.Text = ""
            else
                ApplySearchFilter()
            end
        end
    end

    searchInput:GetPropertyChangedSignal("Text"):Connect(ApplySearchFilter)
    searchInput.Focused:Connect(function()
        searchOuter.BackgroundColor3 = Library.Theme.Accent
    end)
    searchInput.FocusLost:Connect(function()
        searchOuter.BackgroundColor3 = Library.Theme.Border
    end)
    searchClearBtn.MouseButton1Click:Connect(function()
        if searchInput.Text ~= "" then
            searchInput.Text = ""
            searchInput:CaptureFocus()
        else
            SetSearchOpen(false)
        end
    end)

    -- Header Buttons
    local searchBtn = MakeHeaderIconButton(1, "Accent", function()
        SetSearchOpen(not searchOpen)
    end)
    MakeSearchIcon(searchBtn, 10, "MutedText")

    local minBtn = MakeHeaderIconButton(2, "Accent", function()
        CloseOpenPopup()
        if ttOuter then ttOuter.Visible = false end
        minimized = not minimized
        ReflowChrome()
    end)
    MakeMinusIcon(minBtn, 9, 10, "MutedText")

    local closeBtn = MakeHeaderIconButton(3, "Danger", function()
        CloseOpenPopup()
        if ttOuter then ttOuter.Visible = false end
        main.Visible = false
        if not notifiedHideOnce then
            notifiedHideOnce = true
            Library:Notify({
                Title = opts.Title or "Hellion",
                Text = "Menu hidden — press " .. FormatKeyName(Library.ToggleKey) .. " to reopen.",
                Duration = 3,
                Type = "info",
            })
        end
    end)
    MakeCloseIcon(closeBtn, 8, 10, "MutedText")

    --//=======================================================================
    --// Floating Watermark (with optional live FPS / Ping)
    --//=======================================================================

    local wmOuter, wmInner = MakeDoubleBox({
        Name = "HellionWatermark",
        Visible = opts.Watermark == true,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 27),
        Position = UDim2.fromOffset(14, 14),
        ZIndex = 10,
        Parent = gui,
    }, "Border", "Background", { ClipsDescendants = true })
    AttachShadow(wmOuter, 10)

    local wmAccent = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ZIndex = 11,
        Parent = wmInner,
    })
    MakeAccentGradient(wmAccent, 0, false)

    local wmRow = Create("Frame", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 1, -2),
        Position = UDim2.fromOffset(0, 2),
        BackgroundTransparency = 1,
        ZIndex = 11,
        Parent = wmInner,
    }, {
        Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 7),
        }),
        Create("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 9) }),
    })

    local wmLogo = Create("ImageLabel", {
        Visible = hasLogo,
        Size = UDim2.fromOffset(16, 16),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Crop,
        LayoutOrder = 1,
        ZIndex = 11,
        Parent = wmRow,
    }, {
        Create("UIStroke", { Thickness = 1, Color = Color3.new(0, 0, 0), ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
    })
    if hasLogo then LoadAssetImage(wmLogo, logoAsset, 150) end

    local wmText = Create("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 18),
        BackgroundTransparency = 1,
        TextSize = 12,
        Text = opts.Title or "Hellion",
        LayoutOrder = 2,
        ZIndex = 11,
        Parent = wmRow,
    })
    RegisterTheme(wmText, "TextColor3", "Text")
    RegisterFont(wmText, true)
    MakeDraggable(wmOuter, wmOuter, nil, true)

    local watermarkStatsEnabled = opts.WatermarkStats ~= false
    local manualWatermarkText = nil

    do
        local frameCount = 0
        local lastStamp = os.clock()
        Connect(RunService.RenderStepped, function()
            if not wmOuter.Visible or not watermarkStatsEnabled or manualWatermarkText ~= nil then
                return
            end
            frameCount += 1
            local now = os.clock()
            local dt = now - lastStamp
            if dt >= 0.5 then
                local fps = math.floor(frameCount / dt + 0.5)
                frameCount = 0
                lastStamp = now
                local pingStr = "--"
                local ok, ping = pcall(function()
                    return math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
                end)
                if ok and type(ping) == "number" then
                    pingStr = tostring(ping)
                end
                local head = opts.Title or "Hellion"
                local sub = (opts.Subtitle and opts.Subtitle ~= "") and ("  |  " .. opts.Subtitle) or ""
                wmText.Text = string.format("%s%s  |  %d fps  |  %s ms", head, sub, fps, pingStr)
            end
        end)
    end

    --//=======================================================================
    --// Floating Active Keybinds Panel
    --//=======================================================================

    local kbOuter, kbInner = MakeDoubleBox({
        Name = "HellionKeybinds",
        Visible = opts.KeybindList == true,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromOffset(177, 0),
        Position = UDim2.new(0, 14, 0.42, 0),
        ZIndex = 10,
        Parent = gui,
    }, "Border", "Background")
    AttachShadow(kbOuter, 10)

    local kbLayout = Create("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = kbInner,
    })

    local kbAccent = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        LayoutOrder = 1,
        ZIndex = 11,
        Parent = kbInner,
    })
    MakeAccentGradient(kbAccent, 0, false)

    local kbHeaderRow = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 22),
        BorderSizePixel = 0,
        LayoutOrder = 2,
        ZIndex = 11,
        Parent = kbInner,
    })
    RegisterTheme(kbHeaderRow, "BackgroundColor3", "SurfaceAlt")

    local kbHeader = Create("TextLabel", {
        Size = UDim2.new(1, -40, 1, 0),
        Position = UDim2.fromOffset(8, 0),
        BackgroundTransparency = 1,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "Keybinds",
        ZIndex = 12,
        Parent = kbHeaderRow,
    })
    RegisterTheme(kbHeader, "TextColor3", "Accent")
    RegisterFont(kbHeader, false)

    local kbCount = Create("TextLabel", {
        Size = UDim2.fromOffset(30, 22),
        Position = UDim2.new(1, -36, 0, 0),
        BackgroundTransparency = 1,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = "(0)",
        ZIndex = 12,
        Parent = kbHeaderRow,
    })
    RegisterTheme(kbCount, "TextColor3", "MutedText")
    RegisterFont(kbCount, true)

    local kbDivider = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        BorderSizePixel = 0,
        LayoutOrder = 3,
        ZIndex = 11,
        Parent = kbInner,
    })
    RegisterTheme(kbDivider, "BackgroundColor3", "Border")

    local keybindFrame = Create("Frame", {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromOffset(175, 0),
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        ZIndex = 11,
        Parent = kbInner,
    }, {
        Create("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 6),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
        }),
        Create("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3),
        }),
    })

    local kbEmptyLbl = Create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundTransparency = 1,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "No active binds",
        LayoutOrder = 999,
        ZIndex = 12,
        Parent = keybindFrame,
    })
    RegisterTheme(kbEmptyLbl, "TextColor3", "MutedText")
    RegisterFont(kbEmptyLbl, true)
    MakeDraggable(kbOuter, kbOuter, nil, true)

    local activeKeybindEntries = {}
    local function RefreshKeybindCounter()
        local count = 0
        for _, entry in ipairs(activeKeybindEntries) do
            if entry.Row.Visible then count += 1 end
        end
        kbCount.Text = "(" .. tostring(count) .. ")"
        kbEmptyLbl.Visible = (count == 0)
    end

    --//=======================================================================
    --// Optional Floating Quick-Toggle Pill (great for touch / mobile)
    --//=======================================================================

    local autoTouch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local mobileToggleDefault = opts.MobileToggle == true or (opts.MobileToggle == nil and autoTouch)
    local pillOuter, pillInner = MakeDoubleBox({
        Name = "HellionTogglePill",
        Visible = mobileToggleDefault,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 28),
        Position = UDim2.new(0, 14, 0, 52),
        ZIndex = 12,
        Parent = gui,
    }, "Accent", "Background")
    AttachShadow(pillOuter, 12)

    local pillBtn = Create("TextButton", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 13,
        Parent = pillInner,
    }, {
        Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
        }),
        Create("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 9) }),
    })

    local pillLogo = Create("ImageLabel", {
        Visible = hasLogo,
        Size = UDim2.fromOffset(16, 16),
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Crop,
        ZIndex = 14,
        Parent = pillBtn,
    })
    if hasLogo then LoadAssetImage(pillLogo, logoAsset, 150) end

    local pillLbl = Create("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 18),
        BackgroundTransparency = 1,
        TextSize = 12,
        Text = opts.Title or "Hellion",
        ZIndex = 14,
        Parent = pillBtn,
    })
    RegisterTheme(pillLbl, "TextColor3", "Text")
    RegisterFont(pillLbl, false)

    do
        local moved = false
        local downPos
        pillBtn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                downPos = input.Position
                moved = false
            end
        end)
        pillBtn.InputChanged:Connect(function(input)
            if downPos and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                if (input.Position - downPos).Magnitude > 5 then
                    moved = true
                end
            end
        end)
        pillBtn.MouseButton1Click:Connect(function()
            if moved then return end
            main.Visible = not main.Visible
            if not main.Visible then CloseOpenPopup() end
        end)
    end
    MakeDraggable(pillOuter, pillOuter, nil, true)

    --//=======================================================================
    --// Notification Stack (typed + slide-in + click-to-dismiss)
    --//=======================================================================

    local notifyContainer = Create("Frame", {
        Name = "Notifications",
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.new(0, 312, 1, -28),
        Position = UDim2.new(1, -14, 1, -14),
        BackgroundTransparency = 1,
        ClipsDescendants = false,
        ZIndex = 80,
        Parent = gui,
    }, {
        Create("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Padding = UDim.new(0, 6),
        }),
    })
    local activeNotifs = {}

    --//=======================================================================
    --// Shared Tooltip
    --//=======================================================================

    local ttInner
    ttOuter, ttInner = MakeDoubleBox({
        Visible = false,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        ZIndex = 95,
        Parent = overlayLayer,
    }, "Border", "Background")

    local ttTopBar = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        BorderSizePixel = 0,
        ZIndex = 96,
        Parent = ttInner,
    })
    RegisterTheme(ttTopBar, "BackgroundColor3", "Accent")

    local ttContent = Create("Frame", {
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.fromOffset(0, 1),
        BackgroundTransparency = 1,
        ZIndex = 96,
        Parent = ttInner,
    }, {
        Create("UIPadding", {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4),
            PaddingLeft = UDim.new(0, 7),
            PaddingRight = UDim.new(0, 7),
        }),
    })

    local ttLabel = Create("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        TextSize = 11,
        TextWrapped = false,
        ZIndex = 97,
        Parent = ttContent,
    })
    RegisterTheme(ttLabel, "TextColor3", "Text")
    RegisterFont(ttLabel, false)

    local tooltipToken = 0
    local function AttachTooltip(target, text)
        if type(text) ~= "string" or text == "" then return end
        target.MouseEnter:Connect(function()
            if Library._activePopupFrame then return end
            tooltipToken += 1
            local token = tooltipToken
            task.delay(0.22, function()
                if tooltipToken ~= token or Library.Unloaded or not main.Visible or Library._activePopupFrame then
                    return
                end
                ttLabel.Text = text
                ttOuter.Visible = true
                local function PlaceTooltip()
                    if tooltipToken ~= token or Library.Unloaded or not ttOuter.Visible then return end
                    local mPos = UserInputService:GetMouseLocation()
                    local vp = GetOverlaySize()
                    local sz = ttOuter.AbsoluteSize
                    ttOuter.Position = UDim2.fromOffset(
                        math.clamp(mPos.X + 14, 6, math.max(6, vp.X - sz.X - 6)),
                        math.clamp(mPos.Y + 14, 6, math.max(6, vp.Y - sz.Y - 6))
                    )
                end
                PlaceTooltip()
                task.defer(PlaceTooltip)
            end)
        end)
        target.MouseLeave:Connect(function()
            tooltipToken += 1
            ttOuter.Visible = false
        end)
    end

    --//=======================================================================
    --// Global Input Handler (Popup dismiss, ToggleKey, Ctrl+F, Escape)
    --//=======================================================================

    Connect(UserInputService.InputBegan, function(input, gpe)
        if Library._listeningKey then return end

        if input.UserInputType == Enum.UserInputType.Keyboard then
            -- Escape clears search or closes active popup
            if input.KeyCode == Enum.KeyCode.Escape then
                if openPopupClose then
                    CloseOpenPopup()
                    return
                end
                if searchOpen and main.Visible and (UserInputService:GetFocusedTextBox() == searchInput or searchInput.Text ~= "") then
                    SetSearchOpen(false)
                    return
                end
            end

            -- Ctrl+F toggles Quick Search when window is visible
            if main.Visible and input.KeyCode == Enum.KeyCode.F then
                local focused = UserInputService:GetFocusedTextBox()
                if focused and focused ~= searchInput then return end
                local ctrl = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
                if ctrl then
                    SetSearchOpen(true)
                    return
                end
            end

            -- Menu Toggle Keybind
            if not gpe and input.KeyCode == Library.ToggleKey then
                if UserInputService:GetFocusedTextBox() then return end
                main.Visible = not main.Visible
                if not main.Visible then
                    CloseOpenPopup()
                    ttOuter.Visible = false
                end
            end
        end
    end)

    -- Keep window on-screen when viewport resizes
    local camConn
    local function HookCamera()
        if camConn and camConn.Connected then camConn:Disconnect() end
        local cam = workspace.CurrentCamera
        if cam then
            camConn = cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
                if Library.Unloaded or not gui.Parent then return end
                main.Position = ClampAbsoluteToViewport(main.Position, main, math.min(main.AbsoluteSize.X, 160), 34)
                wmOuter.Position = ClampAbsoluteToViewport(wmOuter.Position, wmOuter)
                kbOuter.Position = ClampAbsoluteToViewport(kbOuter.Position, kbOuter)
                pillOuter.Position = ClampAbsoluteToViewport(pillOuter.Position, pillOuter)
            end)
            table.insert(Library._conns, camConn)
        end
    end
    HookCamera()
    Connect(workspace:GetPropertyChangedSignal("CurrentCamera"), HookCamera)

    --//=======================================================================
    --// Library Public Methods
    --//=======================================================================

    function Library:Notify(textOrOpts, duration, kind)
        if self.Unloaded then return end

        local title, body, dur, nType
        if type(textOrOpts) == "table" then
            title = textOrOpts.Title
            body = tostring(textOrOpts.Text or textOrOpts.Description or "")
            dur = tonumber(textOrOpts.Duration)
            nType = string.lower(tostring(textOrOpts.Type or "info"))
        else
            title = nil
            body = tostring(textOrOpts or "")
            dur = tonumber(duration)
            nType = string.lower(tostring(kind or "info"))
        end
        if dur == nil or dur ~= dur then dur = 3.5 end
        dur = math.max(0.2, dur)

        local accentKey = "Accent"
        if nType == "success" then
            accentKey = "Success"
        elseif nType == "warning" or nType == "warn" then
            accentKey = "Warning"
        elseif nType == "error" or nType == "danger" then
            accentKey = "Danger"
        end

        -- Cap stack at 6 notifications
        while #activeNotifs >= 6 do
            local oldest = table.remove(activeNotifs, 1)
            if oldest and oldest.Parent then oldest:Destroy() end
        end

        local slot = Create("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromOffset(304, 0),
            BackgroundTransparency = 1,
            ZIndex = 80,
            Parent = notifyContainer,
        })
        table.insert(activeNotifs, slot)

        local card, cardInner, cardOutline = MakeDoubleBox({
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromOffset(304, 0),
            Position = UDim2.fromOffset(34, 0),
            ZIndex = 81,
            Parent = slot,
        }, "Border", "Background", { ClipsDescendants = true })

        local leftStripe = Create("Frame", {
            Size = UDim2.new(0, 3, 1, 0),
            BorderSizePixel = 0,
            ZIndex = 83,
            Parent = cardInner,
        })
        RegisterTheme(leftStripe, "BackgroundColor3", accentKey)

        local progressBar = Create("Frame", {
            Size = UDim2.new(1, -3, 0, 2),
            Position = UDim2.new(0, 3, 1, -2),
            BorderSizePixel = 0,
            ZIndex = 83,
            Parent = cardInner,
        })
        RegisterTheme(progressBar, "BackgroundColor3", accentKey)

        local pad = Create("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, -3, 0, 0),
            Position = UDim2.fromOffset(3, 0),
            BackgroundTransparency = 1,
            ZIndex = 82,
            Parent = cardInner,
        }, {
            Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }),
            Create("UIPadding", {
                PaddingTop = UDim.new(0, 7),
                PaddingBottom = UDim.new(0, 9),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10),
            }),
        })

        local tLbl
        if title and title ~= "" then
            tLbl = Create("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                Text = tostring(title),
                LayoutOrder = 1,
                ZIndex = 83,
                Parent = pad,
            })
            RegisterTheme(tLbl, "TextColor3", accentKey)
            RegisterFont(tLbl, false)
        end

        local lbl = Create("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
            Text = body,
            LayoutOrder = 2,
            ZIndex = 83,
            Parent = pad,
        })
        RegisterTheme(lbl, "TextColor3", "Text")
        RegisterFont(lbl, false)

        -- Click to dismiss early
        local dismissed = false
        local function Dismiss()
            if dismissed then return end
            dismissed = true
            local tw = Tween(card, 0.16, { Position = UDim2.fromOffset(36, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            Tween(card, 0.16, { BackgroundTransparency = 1 })
            Tween(cardInner, 0.16, { BackgroundTransparency = 1 })
            Tween(cardOutline, 0.16, { Transparency = 1 })
            Tween(leftStripe, 0.16, { BackgroundTransparency = 1 })
            Tween(progressBar, 0.16, { BackgroundTransparency = 1 })
            Tween(lbl, 0.16, { TextTransparency = 1 })
            if tLbl then Tween(tLbl, 0.16, { TextTransparency = 1 }) end
            task.delay(0.18, function()
                for i = #activeNotifs, 1, -1 do
                    if activeNotifs[i] == slot then
                        table.remove(activeNotifs, i)
                        break
                    end
                end
                if slot and slot.Parent then slot:Destroy() end
            end)
            return tw
        end

        local dismissBtn = Create("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 84,
            Parent = cardInner,
        })
        dismissBtn.MouseButton1Click:Connect(Dismiss)

        -- Slide in + progress drain
        Tween(card, 0.2, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        Tween(progressBar, dur, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
        task.delay(dur, Dismiss)
    end

    local function SyncSettingsToggle(id, state)
        local t = Library.Toggles[id]
        if t and t.SetValueSilent then
            t:SetValueSilent(state == true)
        end
    end

    function Library:SetWatermark(text)
        manualWatermarkText = tostring(text or "")
        wmText.Text = manualWatermarkText
        SyncSettingsToggle("UI_WatermarkStats", false)
    end

    function Library:SetWatermarkStats(enabled)
        watermarkStatsEnabled = enabled == true
        if watermarkStatsEnabled then
            manualWatermarkText = nil
        end
        SyncSettingsToggle("UI_WatermarkStats", watermarkStatsEnabled)
    end

    function Library:SetWatermarkVisible(v)
        local vis = v == true
        wmOuter.Visible = vis
        SyncSettingsToggle("UI_ShowWatermark", vis)
    end

    function Library:SetKeybindListVisible(v)
        local vis = v == true
        kbOuter.Visible = vis
        SyncSettingsToggle("UI_ShowKeybinds", vis)
    end

    function Library:SetTogglePillVisible(v)
        local vis = v == true
        pillOuter.Visible = vis
        SyncSettingsToggle("UI_ShowTogglePill", vis)
    end

    function Library:SetBannerVisible(v)
        local canShow = (v == true) and hasBanner
        bannerEnabled = canShow
        SyncSettingsToggle("UI_ShowBanner", canShow)
        ReflowChrome()
    end

    function Library:SetBanner(rawAsset)
        bannerAsset = rawAsset
        hasBanner = NormalizeAsset(rawAsset) ~= nil
        if hasBanner then
            LoadAssetImage(bannerImg, rawAsset, 420)
            bannerEnabled = true
        else
            bannerImg.Image = ""
            bannerEnabled = false
        end
        ReflowChrome()
    end

    function Library:SetLogo(rawAsset)
        logoAsset = rawAsset
        hasLogo = NormalizeAsset(rawAsset) ~= nil
        logoFrame.Visible = hasLogo
        wmLogo.Visible = hasLogo
        pillLogo.Visible = hasLogo
        if hasLogo then
            LoadAssetImage(headerLogo, rawAsset, 150)
            LoadAssetImage(wmLogo, rawAsset, 150)
            LoadAssetImage(pillLogo, rawAsset, 150)
        end
        ReflowChrome()
    end

    function Library:SetFooterText(text)
        customFooterText = text
        RefreshFooter()
    end

    function Library:Unload()
        self.Unloaded = true
        self._listeningKey = false
        CloseOpenPopup()
        for _, c in ipairs(self._conns) do
            if c and c.Connected then c:Disconnect() end
        end
        self._conns = {}
        self._imageTokens = {}
        self.Registry = {}
        self.FontRegistry = {}
        self._accentGradients = {}
        self.Toggles = {}
        self.Options = {}
        self.Flags = {}
        self._onThemeChange = nil
        self._activePopupFrame = nil
        self._activePopupId = nil
        self._activePopupOwner = nil
        self._windowState = nil
        if gui and gui.Parent then gui:Destroy() end
    end

    --//=======================================================================
    --// Config Serialization & Persistence
    --//=======================================================================

    function Library:SerializeConfig()
        local toggleKeyName = (typeof(self.ToggleKey) == "EnumItem" and self.ToggleKey.Name) or "RightShift"
        local data = {
            version = self.Version,
            toggles = {},
            options = {},
            ui = {
                theme = self._themeName,
                font = self._fontName,
                accent = {
                    r = Round(self.Theme.Accent.R, 4),
                    g = Round(self.Theme.Accent.G, 4),
                    b = Round(self.Theme.Accent.B, 4),
                },
                toggleKey = toggleKeyName,
                banner = bannerEnabled,
                mobileToggle = pillOuter.Visible,
                watermark = {
                    visible = wmOuter.Visible,
                    stats = watermarkStatsEnabled,
                    pos = SerializeUDim2(wmOuter.Position),
                },
                keybinds = {
                    visible = kbOuter.Visible,
                    pos = SerializeUDim2(kbOuter.Position),
                },
                window = {
                    pos = SerializeUDim2(main.Position),
                    size = {
                        w = math.floor(currentWidth + 0.5),
                        h = math.floor(expandedHeight + 0.5),
                    },
                },
            },
        }

        for id, obj in pairs(self.Toggles) do
            if not obj.IgnoreConfig then
                data.toggles[id] = obj.Value == true
            end
        end
        for id, obj in pairs(self.Options) do
            if not obj.IgnoreConfig then
                if obj.Type == "Slider" or obj.Type == "Input" then
                    data.options[id] = obj.Value
                elseif obj.Type == "Dropdown" then
                    if obj.Multi then
                        local sel = {}
                        for k, v in pairs(obj.Value or {}) do
                            if v then sel[k] = true end
                        end
                        data.options[id] = { type = "multi", selected = sel }
                    else
                        data.options[id] = obj.Value
                    end
                elseif obj.Type == "ColorPicker" and typeof(obj.Value) == "Color3" then
                    data.options[id] = {
                        type = "color",
                        r = Round(obj.Value.R, 4),
                        g = Round(obj.Value.G, 4),
                        b = Round(obj.Value.B, 4),
                        a = Round(obj.Transparency or 0, 3),
                    }
                elseif obj.Type == "KeyPicker" then
                    local kv = typeof(obj.Value) == "EnumItem" and obj.Value.Name or tostring(obj.Value)
                    data.options[id] = { type = "key", key = kv, mode = obj.Mode }
                end
            end
        end
        return HttpService:JSONEncode(data)
    end

    function Library:ApplyConfigTable(tbl)
        if type(tbl) ~= "table" then return 0 end
        local applied = 0

        if type(tbl.ui) == "table" then
            local ui = tbl.ui
            if type(ui.theme) == "string" and self.Themes[ui.theme] then
                if self.Options.UI_ThemePreset and self.Options.UI_ThemePreset.SetValue then
                    self.Options.UI_ThemePreset:SetValue(ui.theme)
                else
                    self:ApplyTheme(ui.theme)
                end
                applied += 1
            end
            if type(ui.font) == "string" then
                if self.Options.UI_Font and self.Options.UI_Font.SetValue then
                    self.Options.UI_Font:SetValue(ui.font)
                else
                    self:ApplyFont(ui.font)
                end
            end
            local ac = ParseColorTable(ui.accent)
            if ac then
                if self.Options.UI_AccentColor and self.Options.UI_AccentColor.SetValue then
                    self.Options.UI_AccentColor:SetValue(ac, 0)
                else
                    self:SetAccent(ac)
                end
            end
            if type(ui.toggleKey) == "string" then
                local ok, kc = pcall(function() return Enum.KeyCode[ui.toggleKey] end)
                if ok and kc then
                    self.ToggleKey = kc
                    if self.Options.UI_MenuKeybind and self.Options.UI_MenuKeybind.SetValue then
                        self.Options.UI_MenuKeybind:SetValue({ kc, "Hold" })
                    else
                        RefreshFooter()
                    end
                end
            end
            if ui.banner ~= nil then
                self:SetBannerVisible(ui.banner == true)
                if self.Toggles.UI_ShowBanner then
                    self.Toggles.UI_ShowBanner:SetValue(ui.banner == true)
                end
            end
            if ui.mobileToggle ~= nil then
                self:SetTogglePillVisible(ui.mobileToggle == true)
                if self.Toggles.UI_ShowTogglePill then
                    self.Toggles.UI_ShowTogglePill:SetValue(ui.mobileToggle == true)
                end
            end
            if type(ui.watermark) == "table" then
                if ui.watermark.stats ~= nil then
                    self:SetWatermarkStats(ui.watermark.stats == true)
                    if self.Toggles.UI_WatermarkStats then
                        self.Toggles.UI_WatermarkStats:SetValue(ui.watermark.stats == true)
                    end
                end
                if ui.watermark.visible ~= nil then
                    self:SetWatermarkVisible(ui.watermark.visible == true)
                    if self.Toggles.UI_ShowWatermark then
                        self.Toggles.UI_ShowWatermark:SetValue(ui.watermark.visible == true)
                    end
                end
                local wp = DeserializeUDim2Clamped(ui.watermark.pos, wmOuter)
                if wp then wmOuter.Position = wp end
                applied += 1
            end
            if type(ui.keybinds) == "table" then
                if ui.keybinds.visible ~= nil then
                    self:SetKeybindListVisible(ui.keybinds.visible == true)
                    if self.Toggles.UI_ShowKeybinds then
                        self.Toggles.UI_ShowKeybinds:SetValue(ui.keybinds.visible == true)
                    end
                end
                local kp = DeserializeUDim2Clamped(ui.keybinds.pos, kbOuter)
                if kp then kbOuter.Position = kp end
                applied += 1
            end
            if type(ui.window) == "table" then
                local vp = GetViewportSize()
                local minW, minH = GetMinWindowSize(vp)
                if type(ui.window.size) == "table" then
                    local wNum = tonumber(ui.window.size.w)
                    local hNum = tonumber(ui.window.size.h)
                    if wNum and hNum then
                        currentWidth = math.floor(math.clamp(wNum, minW, math.max(minW, vp.X - 16)) + 0.5)
                        expandedHeight = math.floor(math.clamp(hNum, minH, math.max(minH, vp.Y - 16)) + 0.5)
                        main.Size = UDim2.fromOffset(currentWidth, minimized and (GetHeaderHeight() + 4) or expandedHeight)
                    end
                end
                local mp = DeserializeUDim2Clamped(ui.window.pos, main)
                if mp then main.Position = mp end
            end
        end

        if type(tbl.toggles) == "table" then
            for id, val in pairs(tbl.toggles) do
                if self.Toggles[id] and self.Toggles[id].SetValue then
                    self.Toggles[id]:SetValue(val == true)
                    applied += 1
                end
            end
        end
        if type(tbl.options) == "table" then
            for id, val in pairs(tbl.options) do
                local opt = self.Options[id]
                if opt and opt.SetValue then
                    if type(val) == "table" and val.type == "color" then
                        local col = ParseColorTable(val)
                        if col then
                            local alpha = math.clamp(tonumber(val.a) or 0, 0, 1)
                            opt:SetValue(col, alpha)
                            applied += 1
                        end
                    elseif type(val) == "table" and val.type == "multi" then
                        opt:SetValue(val.selected or {})
                        applied += 1
                    elseif type(val) == "table" and val.type == "key" then
                        opt:SetValue({ val.key, val.mode })
                        applied += 1
                    else
                        opt:SetValue(val)
                        applied += 1
                    end
                end
            end
        end
        return applied
    end

    function Library:ExportConfig()
        return "HELLION:" .. EncodeB64(self:SerializeConfig())
    end

    function Library:ImportConfig(raw)
        if type(raw) ~= "string" then return false, "Empty input" end
        local trimmed = string.gsub(raw, "^%s*(.-)%s*$", "%1")
        if trimmed == "" then return false, "Empty input" end
        local payload = trimmed
        if string.sub(trimmed, 1, 8) == "HELLION:" then
            payload = DecodeB64(string.sub(trimmed, 9))
        end
        local ok, tbl = pcall(function() return HttpService:JSONDecode(payload) end)
        if not ok or type(tbl) ~= "table" then
            return false, "Invalid config data"
        end
        local okApply, res = pcall(function() return self:ApplyConfigTable(tbl) end)
        if not okApply then
            return false, "Failed to apply config"
        end
        return true, res
    end

    local function EnsureDir(folder)
        if type(makefolder) ~= "function" then return end
        local cur = ""
        for part in string.gmatch(folder, "[^/\\]+") do
            cur = cur == "" and part or (cur .. "/" .. part)
            if type(isfolder) == "function" then
                if not isfolder(cur) then pcall(makefolder, cur) end
            else
                pcall(makefolder, cur)
            end
        end
    end

    local function HasDiskFS()
        return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
    end

    function Library:ListConfigs(folder)
        folder = folder or "Hellion/configs"
        local out, seen = {}, {}
        if type(listfiles) == "function" and type(isfolder) == "function" and isfolder(folder) then
            local ok, files = pcall(listfiles, folder)
            if ok and type(files) == "table" then
                for _, path in ipairs(files) do
                    local name = string.match(path, "([^/\\]+)%.json$")
                    if name and not seen[name] then
                        seen[name] = true
                        table.insert(out, name)
                    end
                end
            end
        end
        if self._memoryConfigs[folder] then
            for name in pairs(self._memoryConfigs[folder]) do
                if not seen[name] then
                    seen[name] = true
                    table.insert(out, name)
                end
            end
        end
        table.sort(out)
        return out
    end

    function Library:SaveConfig(name, folder)
        folder = folder or "Hellion/configs"
        local safe = SanitizeFileName(name)
        if safe == "" then return false, "Invalid name" end
        local encoded = self:SerializeConfig()
        self._memoryConfigs[folder] = self._memoryConfigs[folder] or {}
        self._memoryConfigs[folder][safe] = encoded
        if HasDiskFS() then
            EnsureDir(folder)
            local ok = pcall(writefile, folder .. "/" .. safe .. ".json", encoded)
            if ok then return true, "Saved to disk" end
            return true, "Saved in session (disk write failed)"
        end
        return true, "Saved in session"
    end

    function Library:LoadConfig(name, folder)
        folder = folder or "Hellion/configs"
        local safe = SanitizeFileName(name)
        if safe == "" then return false, "Select a config" end
        local raw = nil
        if HasDiskFS() then
            local path = folder .. "/" .. safe .. ".json"
            if isfile(path) then
                local ok, content = pcall(readfile, path)
                if ok then raw = content end
            end
        end
        if not raw and self._memoryConfigs[folder] then
            raw = self._memoryConfigs[folder][safe]
        end
        if not raw then return false, "Config not found" end
        local ok, tbl = pcall(function() return HttpService:JSONDecode(raw) end)
        if not ok or type(tbl) ~= "table" then return false, "Corrupted config" end
        return true, self:ApplyConfigTable(tbl)
    end

    function Library:DeleteConfig(name, folder)
        folder = folder or "Hellion/configs"
        local safe = SanitizeFileName(name)
        if safe == "" then return false end
        local deleted = false
        if self._memoryConfigs[folder] and self._memoryConfigs[folder][safe] then
            self._memoryConfigs[folder][safe] = nil
            deleted = true
        end
        if type(delfile) == "function" and type(isfile) == "function" then
            local path = folder .. "/" .. safe .. ".json"
            if isfile(path) then
                pcall(delfile, path)
                deleted = true
            end
        end
        return deleted
    end

    function Library:SetAutoload(name, folder)
        folder = folder or "Hellion/configs"
        local safe = SanitizeFileName(name or "")
        self._memoryAutoload[folder] = safe
        if type(writefile) == "function" then
            EnsureDir(folder)
            pcall(writefile, folder .. "/autoload.txt", safe)
        end
        return true
    end

    function Library:GetAutoload(folder)
        folder = folder or "Hellion/configs"
        if HasDiskFS() then
            local p = folder .. "/autoload.txt"
            if isfile(p) then
                local ok, raw = pcall(readfile, p)
                if ok and type(raw) == "string" then
                    local clean = SanitizeFileName(raw)
                    return clean ~= "" and clean or nil
                end
            end
        end
        local mem = self._memoryAutoload[folder]
        if mem and mem ~= "" then return mem end
        return nil
    end

    function Library:LoadAutoload(folder)
        local target = self:GetAutoload(folder)
        if target then
            return self:LoadConfig(target, folder)
        end
        return false
    end

    --//=======================================================================
    --// Element Attachment Helper (Groupboxes, Tabboxes, DependencyBoxes)
    --//=======================================================================

    local function AttachElementMethods(container, tabCtx, groupCtx, registerSearch)
        local Section = {}
        local shouldSearch = registerSearch ~= false

        local function TrackSearch(row, text)
            if shouldSearch and tabCtx and groupCtx and row and text and text ~= "" then
                table.insert(tabCtx.SearchItems, {
                    Row = row,
                    Key = string.lower(tostring(text)),
                    Group = groupCtx,
                    SearchMatch = true,
                })
            end
        end

        function Section:AddDivider(text)
            local hasText = type(text) == "string" and text ~= ""
            local holder = Create("Frame", {
                Size = UDim2.new(1, 0, 0, hasText and 16 or 9),
                BackgroundTransparency = 1,
                ZIndex = 6,
                Parent = container,
            })
            local line = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.fromScale(0, 0.5),
                BorderSizePixel = 0,
                ZIndex = 6,
                Parent = holder,
            })
            RegisterTheme(line, "BackgroundColor3", "Border")
            if hasText then
                local lbl = Create("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.fromOffset(0, 14),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BorderSizePixel = 0,
                    TextSize = 11,
                    Text = "  " .. text .. "  ",
                    ZIndex = 7,
                    Parent = holder,
                })
                RegisterTheme(lbl, "BackgroundColor3", "Background")
                RegisterTheme(lbl, "TextColor3", "MutedText")
                RegisterFont(lbl, true)
            end
            return holder
        end

        local function AttachAddons(targetApi, labelObj, addonHolder, isWrapped)
            local function SyncLabelBounds()
                if not labelObj then return end
                local used = 4
                for _, c in ipairs(addonHolder:GetChildren()) do
                    if c:IsA("GuiObject") and c.Visible then
                        used += c.AbsoluteSize.X + 4
                    end
                end
                local yScale = isWrapped and 0 or 1
                labelObj.Size = UDim2.new(1, -(labelObj.Position.X.Offset + used), yScale, 0)
            end

            addonHolder.ChildAdded:Connect(function(c)
                if c:IsA("GuiObject") then
                    c:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncLabelBounds)
                end
                task.defer(SyncLabelBounds)
            end)

            function targetApi:AddColorPicker(id, cOpts)
                cOpts = cOpts or {}
                local defaultCol = cOpts.Default or Color3.new(1, 1, 1)
                local curCol = defaultCol
                local curAlpha = cOpts.Transparency or 0
                local h, s, v = curCol:ToHSV()
                local callbacks = {}

                local swOuter, swInner = MakeDoubleBox({
                    Size = UDim2.fromOffset(26, 14),
                    ZIndex = 7,
                    Parent = addonHolder,
                }, "Border", "Background")

                local swatch = Create("TextButton", {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = curCol,
                    Text = "",
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    ZIndex = 8,
                    Parent = swInner,
                })

                local obj = {
                    Type = "ColorPicker",
                    Value = curCol,
                    Transparency = curAlpha,
                    IgnoreConfig = cOpts.IgnoreConfig,
                }

                local activePopupSync = nil

                function obj:GetValue()
                    return curCol, curAlpha
                end

                function obj:OnChanged(fn)
                    table.insert(callbacks, fn)
                end

                function obj:SetValueSilent(col, alpha)
                    curCol = col
                    if alpha ~= nil then curAlpha = math.clamp(alpha, 0, 1) end
                    h, s, v = curCol:ToHSV()
                    obj.Value = curCol
                    obj.Transparency = curAlpha
                    swatch.BackgroundColor3 = curCol
                    Library.Flags[id] = curCol
                    if activePopupSync then activePopupSync() end
                end

                function obj:SetValue(col, alpha)
                    obj:SetValueSilent(col, alpha)
                    if cOpts.Callback then cOpts.Callback(curCol, curAlpha) end
                    for _, fn in ipairs(callbacks) do fn(curCol, curAlpha) end
                end

                obj._refreshColor = function()
                    swatch.BackgroundColor3 = curCol
                end

                swatch.MouseEnter:Connect(function()
                    swOuter.BackgroundColor3 = Library.Theme.Accent
                end)
                swatch.MouseLeave:Connect(function()
                    swOuter.BackgroundColor3 = Library.Theme.Border
                end)

                swatch.MouseButton1Click:Connect(function()
                    if Library._activePopupId == ("cp_" .. id) then
                        CloseOpenPopup()
                        return
                    end
                    CloseOpenPopup()
                    ttOuter.Visible = false

                    local popW, popH = 216, 266
                    local popup, popInner = MakeDoubleBox({
                        Size = UDim2.fromOffset(popW, popH),
                        ZIndex = 70,
                        Parent = overlayLayer,
                    }, "Accent", "Background")
                    AttachShadow(popup, 70)

                    local vp = GetOverlaySize()
                    local abs = GetOverlayPos(swOuter)
                    local px = math.clamp(abs.X - popW + swOuter.AbsoluteSize.X, 6, math.max(6, vp.X - popW - 6))
                    local py = abs.Y + swOuter.AbsoluteSize.Y + 4
                    if py + popH > vp.Y - 6 then
                        py = math.max(6, abs.Y - popH - 4)
                    end
                    popup.Position = UDim2.fromOffset(px, py)
                    popInner.Active = true

                    local topLine = Create("Frame", {
                        Size = UDim2.new(1, 0, 0, 2),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 71,
                        Parent = popInner,
                    })
                    MakeAccentGradient(topLine, 0, false)

                    local popTitle = Create("TextLabel", {
                        Size = UDim2.new(1, -16, 0, 18),
                        Position = UDim2.fromOffset(8, 4),
                        BackgroundTransparency = 1,
                        TextSize = 12,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Text = cOpts.Title or "Color Picker",
                        ZIndex = 71,
                        Parent = popInner,
                    })
                    RegisterTheme(popTitle, "TextColor3", "Text")
                    RegisterFont(popTitle, false)

                    -- Saturation / Value canvas
                    local svBase = Create("Frame", {
                        Size = UDim2.fromOffset(172, 146),
                        Position = UDim2.fromOffset(8, 26),
                        BackgroundColor3 = Color3.fromHSV(h, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 71,
                        Parent = popInner,
                    }, {
                        Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }),
                    })

                    local whiteGrad = Create("Frame", {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 72,
                        Parent = svBase,
                    }, {
                        Create("UIGradient", {
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0),
                                NumberSequenceKeypoint.new(1, 1),
                            }),
                        }),
                    })

                    local blackGrad = Create("Frame", {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundColor3 = Color3.new(0, 0, 0),
                        BorderSizePixel = 0,
                        ZIndex = 73,
                        Parent = whiteGrad,
                    }, {
                        Create("UIGradient", {
                            Rotation = 90,
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                NumberSequenceKeypoint.new(1, 0),
                            }),
                        }),
                    })

                    local svCursor = Create("Frame", {
                        Size = UDim2.fromOffset(7, 7),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(s, 1 - v),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 75,
                        Parent = blackGrad,
                    }, {
                        Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5, LineJoinMode = Enum.LineJoinMode.Miter }),
                    })

                    local svHit = Create("TextButton", {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        Text = "",
                        AutoButtonColor = false,
                        ZIndex = 76,
                        Parent = svBase,
                    })

                    -- Hue Bar
                    local hueBar = Create("Frame", {
                        Size = UDim2.fromOffset(18, 146),
                        Position = UDim2.fromOffset(188, 26),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 71,
                        Parent = popInner,
                    }, {
                        Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }),
                        Create("UIGradient", {
                            Rotation = 90,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                                ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                                ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                                ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                                ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
                            }),
                        }),
                    })
                    local hueMarker = Create("Frame", {
                        Size = UDim2.new(1, 4, 0, 3),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, h, 0),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 74,
                        Parent = hueBar,
                    }, {
                        Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }),
                    })
                    local hueHit = Create("TextButton", {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        Text = "",
                        AutoButtonColor = false,
                        ZIndex = 76,
                        Parent = hueBar,
                    })

                    -- Alpha Bar with genuine checkerboard backdrop
                    local alphaBar = Create("Frame", {
                        Size = UDim2.fromOffset(198, 12),
                        Position = UDim2.fromOffset(8, 180),
                        BackgroundColor3 = Color3.fromRGB(205, 205, 205),
                        ClipsDescendants = true,
                        BorderSizePixel = 0,
                        ZIndex = 71,
                        Parent = popInner,
                    }, {
                        Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }),
                    })
                    do
                        local tile = 6
                        local cols = math.ceil(198 / tile)
                        for cx = 0, cols - 1 do
                            for cy = 0, 1 do
                                if (cx + cy) % 2 == 1 then
                                    Create("Frame", {
                                        Size = UDim2.fromOffset(tile, tile),
                                        Position = UDim2.fromOffset(cx * tile, cy * tile),
                                        BackgroundColor3 = Color3.fromRGB(140, 140, 140),
                                        BorderSizePixel = 0,
                                        ZIndex = 71,
                                        Parent = alphaBar,
                                    })
                                end
                            end
                        end
                    end
                    local alphaFill = Create("Frame", {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundColor3 = curCol,
                        BorderSizePixel = 0,
                        ZIndex = 72,
                        Parent = alphaBar,
                    })
                    Create("UIGradient", {
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(1, 0),
                        }),
                        Parent = alphaFill,
                    })
                    local alphaMarker = Create("Frame", {
                        Size = UDim2.new(0, 3, 1, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(1 - curAlpha, 0, 0.5, 0),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 74,
                        Parent = alphaBar,
                    }, {
                        Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }),
                    })
                    local alphaHit = Create("TextButton", {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        Text = "",
                        AutoButtonColor = false,
                        ZIndex = 76,
                        Parent = alphaBar,
                    })

                    -- Hex Input + Live Preview
                    local hexOuter, hexInner = MakeDoubleBox({
                        Size = UDim2.fromOffset(102, 20),
                        Position = UDim2.fromOffset(8, 199),
                        ZIndex = 71,
                        Parent = popInner,
                    }, "Border", "Element")

                    local hexBox = Create("TextBox", {
                        Size = UDim2.new(1, -10, 1, 0),
                        Position = UDim2.fromOffset(5, 0),
                        BackgroundTransparency = 1,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Text = "#" .. curCol:ToHex():upper(),
                        ClearTextOnFocus = false,
                        ZIndex = 72,
                        Parent = hexInner,
                    })
                    RegisterTheme(hexBox, "TextColor3", "Text")
                    RegisterFont(hexBox, true)

                    local rgbLbl = Create("TextLabel", {
                        Size = UDim2.fromOffset(90, 20),
                        Position = UDim2.fromOffset(116, 199),
                        BackgroundTransparency = 1,
                        TextSize = 10,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        Text = "",
                        ZIndex = 72,
                        Parent = popInner,
                    })
                    RegisterTheme(rgbLbl, "TextColor3", "MutedText")
                    RegisterFont(rgbLbl, true)

                    local previewBox = Create("Frame", {
                        Size = UDim2.fromOffset(198, 10),
                        Position = UDim2.fromOffset(8, 223),
                        BackgroundColor3 = curCol,
                        BorderSizePixel = 0,
                        ZIndex = 71,
                        Parent = popInner,
                    }, {
                        Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }),
                    })

                    -- Quick action buttons: Copy Hex / Accent / Reset
                    local quickRow = Create("Frame", {
                        Size = UDim2.fromOffset(198, 20),
                        Position = UDim2.fromOffset(8, 238),
                        BackgroundTransparency = 1,
                        ZIndex = 71,
                        Parent = popInner,
                    }, {
                        Create("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 4),
                        }),
                    })

                    local function MakeQuickBtn(text, order, fn)
                        local qbO, qbI = MakeDoubleBox({
                            Size = UDim2.new(1 / 3, -3, 1, 0),
                            LayoutOrder = order,
                            ZIndex = 71,
                            Parent = quickRow,
                        }, "Border", "Element")
                        local qb = Create("TextButton", {
                            Size = UDim2.fromScale(1, 1),
                            BackgroundTransparency = 1,
                            TextSize = 11,
                            Text = text,
                            AutoButtonColor = false,
                            ZIndex = 72,
                            Parent = qbI,
                        })
                        RegisterTheme(qb, "TextColor3", "Text")
                        RegisterFont(qb, false)
                        qb.MouseEnter:Connect(function()
                            qbO.BackgroundColor3 = Library.Theme.Accent
                            qbI.BackgroundColor3 = Library.Theme.ElementHover
                        end)
                        qb.MouseLeave:Connect(function()
                            qbO.BackgroundColor3 = Library.Theme.Border
                            qbI.BackgroundColor3 = Library.Theme.Element
                        end)
                        qb.MouseButton1Click:Connect(fn)
                    end

                    MakeQuickBtn("Copy", 1, function()
                        local hex = "#" .. curCol:ToHex():upper()
                        if type(setclipboard) == "function" then
                            pcall(setclipboard, hex)
                            Library:Notify({ Text = "Copied " .. hex, Duration = 1.8, Type = "success" })
                        else
                            hexBox.Text = hex
                            Library:Notify({ Text = "Hex: " .. hex, Duration = 2.0, Type = "info" })
                        end
                    end)
                    MakeQuickBtn("Accent", 2, function()
                        obj:SetValue(Library.Theme.Accent, curAlpha)
                    end)
                    MakeQuickBtn("Reset", 3, function()
                        obj:SetValue(defaultCol, cOpts.Transparency or 0)
                    end)

                    local function SyncVisuals()
                        svBase.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        svCursor.Position = UDim2.fromScale(s, 1 - v)
                        hueMarker.Position = UDim2.new(0.5, 0, h, 0)
                        alphaMarker.Position = UDim2.new(1 - curAlpha, 0, 0.5, 0)
                        alphaFill.BackgroundColor3 = curCol
                        previewBox.BackgroundColor3 = curCol
                        previewBox.BackgroundTransparency = curAlpha
                        rgbLbl.Text = string.format(
                            "%d,%d,%d",
                            math.floor(curCol.R * 255 + 0.5),
                            math.floor(curCol.G * 255 + 0.5),
                            math.floor(curCol.B * 255 + 0.5)
                        )
                        if not hexBox:IsFocused() then
                            hexBox.Text = "#" .. curCol:ToHex():upper()
                        end
                    end
                    SyncVisuals()
                    activePopupSync = SyncVisuals

                    local dragTarget = nil
                    local function ApplyDrag(input)
                        local pos = GetPointerInOverlay(input)
                        if dragTarget == "sv" then
                            local p = GetOverlayPos(svBase)
                            local sz = svBase.AbsoluteSize
                            s = math.clamp((pos.X - p.X) / math.max(sz.X, 1), 0, 1)
                            v = 1 - math.clamp((pos.Y - p.Y) / math.max(sz.Y, 1), 0, 1)
                            obj:SetValue(Color3.fromHSV(h, s, v), curAlpha)
                        elseif dragTarget == "hue" then
                            local p = GetOverlayPos(hueBar)
                            local sz = hueBar.AbsoluteSize
                            h = math.clamp((pos.Y - p.Y) / math.max(sz.Y, 1), 0, 0.999)
                            obj:SetValue(Color3.fromHSV(h, s, v), curAlpha)
                        elseif dragTarget == "alpha" then
                            local p = GetOverlayPos(alphaBar)
                            local sz = alphaBar.AbsoluteSize
                            curAlpha = 1 - math.clamp((pos.X - p.X) / math.max(sz.X, 1), 0, 1)
                            obj:SetValue(Color3.fromHSV(h, s, v), curAlpha)
                        end
                    end

                    local function HookHit(btnHit, kind)
                        btnHit.InputBegan:Connect(function(input)
                            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                                dragTarget = kind
                                ApplyDrag(input)
                            end
                        end)
                    end
                    HookHit(svHit, "sv")
                    HookHit(hueHit, "hue")
                    HookHit(alphaHit, "alpha")

                    local moveConn = UserInputService.InputChanged:Connect(function(input)
                        if dragTarget and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                            ApplyDrag(input)
                        end
                    end)
                    local upConn = UserInputService.InputEnded:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                            dragTarget = nil
                        end
                    end)

                    hexBox.Focused:Connect(function()
                        hexOuter.BackgroundColor3 = Library.Theme.Accent
                    end)
                    hexBox.FocusLost:Connect(function()
                        hexOuter.BackgroundColor3 = Library.Theme.Border
                        local clean = string.gsub(string.gsub(hexBox.Text, "#", ""), "%s+", "")
                        if #clean == 3 or #clean == 6 then
                            local ok, parsed = pcall(Color3.fromHex, clean)
                            if ok and parsed then
                                obj:SetValue(parsed, curAlpha)
                                return
                            end
                        end
                        SyncVisuals()
                    end)

                    RegisterOpenPopup(popup, "cp_" .. id, swOuter, function()
                        activePopupSync = nil
                        if moveConn.Connected then moveConn:Disconnect() end
                        if upConn.Connected then upConn:Disconnect() end
                    end)
                end)

                Library.Options[id] = obj
                Library.Flags[id] = curCol
                return targetApi
            end

            function targetApi:AddKeyPicker(id, kOpts)
                kOpts = kOpts or {}
                local curKey = kOpts.Default or "None"
                local curMode = kOpts.Mode or "Hold"
                local toggledState = false
                if kOpts.DefaultState ~= nil then
                    toggledState = kOpts.DefaultState == true
                elseif kOpts.SyncToggleState ~= false and targetApi.Type == "Toggle" and curMode == "Toggle" then
                    toggledState = targetApi.Value == true
                end
                local heldState = false
                local listening = false
                local callbacks = {}

                local badgeOuter, badgeInner = MakeDoubleBox({
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.fromOffset(26, 15),
                    ZIndex = 7,
                    Parent = addonHolder,
                }, "Border", "Element")

                local badge = Create("TextButton", {
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.new(0, 24, 1, 0),
                    BackgroundTransparency = 1,
                    TextSize = 10,
                    Text = FormatKeyName(curKey),
                    AutoButtonColor = false,
                    ZIndex = 8,
                    Parent = badgeInner,
                }, {
                    Create("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }),
                })
                RegisterTheme(badge, "TextColor3", "Text")
                RegisterFont(badge, true)

                local kbEntryRow, kbEntryName, kbEntryKey
                if not kOpts.NoUI then
                    kbEntryRow = Create("Frame", {
                        Visible = false,
                        Size = UDim2.new(1, 0, 0, 15),
                        BackgroundTransparency = 1,
                        ZIndex = 12,
                        Parent = keybindFrame,
                    })
                    kbEntryName = Create("TextLabel", {
                        Size = UDim2.new(1, -58, 1, 0),
                        BackgroundTransparency = 1,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Text = kOpts.Text or id,
                        ZIndex = 12,
                        Parent = kbEntryRow,
                    })
                    RegisterTheme(kbEntryName, "TextColor3", "Text")
                    RegisterFont(kbEntryName, false)

                    kbEntryKey = Create("TextLabel", {
                        Size = UDim2.fromOffset(56, 15),
                        Position = UDim2.new(1, -56, 0, 0),
                        BackgroundTransparency = 1,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        Text = "",
                        ZIndex = 12,
                        Parent = kbEntryRow,
                    })
                    RegisterTheme(kbEntryKey, "TextColor3", "Accent")
                    RegisterFont(kbEntryKey, true)

                    table.insert(activeKeybindEntries, { Row = kbEntryRow })
                end

                local obj = {
                    Type = "KeyPicker",
                    Value = curKey,
                    KeyName = FormatKeyName(curKey),
                    Mode = curMode,
                    IgnoreConfig = kOpts.IgnoreConfig,
                }

                local function UpdateKeybindDisplay()
                    if not kbEntryRow then return end
                    local active = obj:GetState()
                    local hasKey = obj.KeyName ~= "None" or curMode == "Always"
                    kbEntryRow.Visible = active and hasKey
                    if kbEntryRow.Visible then
                        local modeTag = curMode == "Always" and "A" or (curMode == "Toggle" and "T" or "H")
                        kbEntryKey.Text = string.format("[%s] %s", obj.KeyName, modeTag)
                    end
                    RefreshKeybindCounter()
                end

                function obj:GetState()
                    if curMode == "Always" then return true end
                    if curMode == "Toggle" then return toggledState end
                    return heldState
                end

                function obj:GetValue()
                    return curKey, curMode
                end

                function obj:OnChanged(fn)
                    table.insert(callbacks, fn)
                end

                function obj:SetState(state)
                    toggledState = state == true
                    UpdateKeybindDisplay()
                end

                function obj:SetValue(pair)
                    local prevKey, prevMode = curKey, curMode
                    if type(pair) == "table" then
                        curKey = pair[1] or "None"
                        curMode = pair[2] or curMode
                    elseif pair ~= nil then
                        curKey = pair
                    end
                    if curKey ~= prevKey or curMode ~= prevMode then
                        heldState = false
                    end
                    obj.Value = curKey
                    obj.KeyName = FormatKeyName(curKey)
                    obj.Mode = curMode
                    badge.Text = obj.KeyName
                    Library.Flags[id] = curKey
                    UpdateKeybindDisplay()
                    if kOpts.BindChanged then kOpts.BindChanged(curKey) end
                    if curMode ~= prevMode and kOpts.ModeChanged then kOpts.ModeChanged(curMode) end
                    for _, fn in ipairs(callbacks) do fn(curKey, curMode) end
                end

                obj._refreshColor = function()
                    badgeOuter.BackgroundColor3 = listening and Library.Theme.Accent or Library.Theme.Border
                end

                badge.MouseEnter:Connect(function()
                    if not listening then badgeOuter.BackgroundColor3 = Library.Theme.Accent end
                end)
                badge.MouseLeave:Connect(function()
                    if not listening then badgeOuter.BackgroundColor3 = Library.Theme.Border end
                end)

                badge.MouseButton1Click:Connect(function()
                    CloseOpenPopup()
                    listening = true
                    Library._listeningKey = true
                    badge.Text = "..."
                    badgeOuter.BackgroundColor3 = Library.Theme.Accent
                end)

                badge.MouseButton2Click:Connect(function()
                    if Library._activePopupId == ("km_" .. id) then
                        CloseOpenPopup()
                        return
                    end
                    CloseOpenPopup()
                    ttOuter.Visible = false

                    local popW, popH = 78, 64
                    local popup, popInner = MakeDoubleBox({
                        Size = UDim2.fromOffset(popW, popH),
                        ZIndex = 70,
                        Parent = overlayLayer,
                    }, "Accent", "Background")
                    AttachShadow(popup, 70)
                    popInner.Active = true

                    Create("UIListLayout", {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 1),
                        Parent = popInner,
                    })
                    Create("UIPadding", {
                        PaddingTop = UDim.new(0, 2),
                        PaddingBottom = UDim.new(0, 2),
                        PaddingLeft = UDim.new(0, 2),
                        PaddingRight = UDim.new(0, 2),
                        Parent = popInner,
                    })

                    local vp = GetOverlaySize()
                    local abs = GetOverlayPos(badgeOuter)
                    local px = math.clamp(abs.X, 6, math.max(6, vp.X - popW - 6))
                    local py = abs.Y + badgeOuter.AbsoluteSize.Y + 3
                    if py + popH > vp.Y - 6 then
                        py = math.max(6, abs.Y - popH - 4)
                    end
                    popup.Position = UDim2.fromOffset(px, py)

                    for _, mName in ipairs({ "Hold", "Toggle", "Always" }) do
                        local selected = curMode == mName
                        local mb = Create("TextButton", {
                            Size = UDim2.new(1, 0, 0, 18),
                            BackgroundTransparency = selected and 0 or 1,
                            TextSize = 11,
                            Text = mName,
                            BorderSizePixel = 0,
                            ZIndex = 72,
                            AutoButtonColor = false,
                            Parent = popInner,
                        })
                        RegisterTheme(mb, "BackgroundColor3", "Element")
                        RegisterTheme(mb, "TextColor3", selected and "Accent" or "Text")
                        RegisterFont(mb, false)
                        mb.MouseEnter:Connect(function()
                            mb.BackgroundTransparency = 0
                            mb.BackgroundColor3 = Library.Theme.ElementHover
                        end)
                        mb.MouseLeave:Connect(function()
                            mb.BackgroundTransparency = (curMode == mName) and 0 or 1
                            mb.BackgroundColor3 = Library.Theme.Element
                        end)
                        mb.MouseButton1Click:Connect(function()
                            curMode = mName
                            heldState = false
                            obj.Mode = mName
                            UpdateKeybindDisplay()
                            if kOpts.ModeChanged then kOpts.ModeChanged(mName) end
                            for _, fn in ipairs(callbacks) do fn(curKey, curMode) end
                            CloseOpenPopup()
                        end)
                    end

                    RegisterOpenPopup(popup, "km_" .. id, badgeOuter)
                end)

                Connect(UserInputService.InputBegan, function(input, gpe)
                    if listening then
                        local newKey = nil
                        local isEscapeCancel = false
                        if input.UserInputType == Enum.UserInputType.Keyboard then
                            if input.KeyCode == Enum.KeyCode.Escape then
                                if kOpts.KeyboardOnly then
                                    isEscapeCancel = true
                                else
                                    newKey = "None"
                                end
                            elseif input.KeyCode == Enum.KeyCode.Backspace then
                                newKey = "None"
                            else
                                newKey = input.KeyCode
                            end
                        elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                            newKey = "MB1"
                        elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
                            newKey = "MB2"
                        elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
                            newKey = "MB3"
                        end
                        if isEscapeCancel then
                            listening = false
                            task.defer(function() Library._listeningKey = false end)
                            badgeOuter.BackgroundColor3 = Library.Theme.Border
                            badge.Text = obj.KeyName
                            return
                        end
                        if newKey then
                            listening = false
                            task.defer(function() Library._listeningKey = false end)
                            badgeOuter.BackgroundColor3 = Library.Theme.Border
                            if kOpts.KeyboardOnly and (typeof(newKey) ~= "EnumItem" or newKey.EnumType ~= Enum.KeyCode) then
                                Library:Notify({ Text = "Menu keybind requires a keyboard key", Duration = 2.4, Type = "warning" })
                                badge.Text = obj.KeyName
                                return
                            end
                            obj:SetValue({ newKey, curMode })
                        end
                        return
                    end

                    if gpe then return end
                    if InputMatchesKey(input, curKey) then
                        heldState = true
                        if curMode == "Toggle" then
                            toggledState = not toggledState
                            if kOpts.Callback then kOpts.Callback(toggledState) end
                        end
                        if kOpts.ChangedCallback then kOpts.ChangedCallback(input) end
                        UpdateKeybindDisplay()
                    end
                end)

                Connect(UserInputService.InputEnded, function(input)
                    if InputMatchesKey(input, curKey) then
                        heldState = false
                        UpdateKeybindDisplay()
                    end
                end)

                UpdateKeybindDisplay()
                Library.Options[id] = obj
                Library.Flags[id] = curKey
                return targetApi
            end

            return targetApi
        end

        function Section:AddLabel(text, doesWrap)
            local wrap = doesWrap == true
            local row = Create("Frame", {
                Size = UDim2.new(1, 0, 0, wrap and 0 or 17),
                AutomaticSize = wrap and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
                BackgroundTransparency = 1,
                ZIndex = 6,
                Parent = container,
            })

            local lbl = Create("TextLabel", {
                Size = wrap and UDim2.new(1, 0, 0, 0) or UDim2.new(1, -4, 1, 0),
                AutomaticSize = wrap and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = wrap,
                TextTruncate = wrap and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd,
                Text = tostring(text),
                ZIndex = 6,
                Parent = row,
            })
            RegisterTheme(lbl, "TextColor3", "Text")
            RegisterFont(lbl, false)

            local addonHolder = Create("Frame", {
                Size = UDim2.new(0, 0, 1, 0),
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                ZIndex = 7,
                Parent = row,
            }, {
                Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 4),
                }),
            })

            local api = {}
            function api:SetText(newText)
                lbl.Text = tostring(newText)
            end
            function api:SetColor(col)
                lbl.TextColor3 = col
            end
            TrackSearch(row, text)
            return AttachAddons(api, lbl, addonHolder, wrap)
        end

        function Section:AddToggle(id, tOpts)
            tOpts = tOpts or {}
            local curState = tOpts.Default == true
            local disabled = tOpts.Disabled == true
            local risky = tOpts.Risky == true
            local callbacks = {}

            local row = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 18),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 6,
                Parent = container,
            })

            local boxOuter, boxInner = MakeDoubleBox({
                Size = UDim2.fromOffset(14, 14),
                Position = UDim2.fromOffset(0, 2),
                ZIndex = 6,
                Parent = row,
            }, "Border", "Element")
            MakeButtonGradient(boxInner)

            local checkIcon = MakeCheckmark(boxInner, 7, GetContrastInk(Library.Theme.Accent))
            checkIcon.Frame.Visible = curState

            local lbl = Create("TextLabel", {
                Size = UDim2.new(1, -24, 1, 0),
                Position = UDim2.fromOffset(20, 0),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = tOpts.Text or id,
                ZIndex = 6,
                Parent = row,
            })
            RegisterFont(lbl, false)

            local addonHolder = Create("Frame", {
                Size = UDim2.new(0, 0, 1, 0),
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                ZIndex = 7,
                Parent = row,
            }, {
                Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 4),
                }),
            })

            AttachTooltip(row, tOpts.Tooltip)
            TrackSearch(row, tOpts.Text or id)

            local obj = {
                Type = "Toggle",
                Value = curState,
                Disabled = disabled,
                IgnoreConfig = tOpts.IgnoreConfig,
            }

            local hovered = false
            local function RenderToggle()
                local activeFill = risky and Library.Theme.Danger or Library.Theme.Accent
                local activeBorder = risky and Library.Theme.Danger or Library.Theme.Accent
                boxInner.BackgroundColor3 = curState and activeFill or Library.Theme.Element
                boxOuter.BackgroundColor3 = (curState or (hovered and not disabled)) and activeBorder or Library.Theme.Border
                checkIcon.Frame.Visible = curState
                checkIcon:SetColor(GetContrastInk(activeFill))

                if disabled then
                    lbl.TextTransparency = 0.5
                    lbl.TextColor3 = Library.Theme.MutedText
                    boxInner.BackgroundTransparency = 0.4
                else
                    lbl.TextTransparency = 0
                    boxInner.BackgroundTransparency = 0
                    if curState then
                        lbl.TextColor3 = risky and Library.Theme.Danger or Library.Theme.Text
                    else
                        lbl.TextColor3 = hovered and Library.Theme.Text or Library.Theme.MutedText
                    end
                end
            end
            obj._refreshColor = RenderToggle

            function obj:GetValue()
                return curState
            end

            function obj:SetDisabled(state)
                disabled = state == true
                obj.Disabled = disabled
                RenderToggle()
            end

            function obj:SetValueSilent(v)
                curState = v == true
                obj.Value = curState
                Library.Flags[id] = curState
                RenderToggle()
            end

            function obj:SetValue(v)
                local prev = curState
                obj:SetValueSilent(v)
                if prev ~= curState then
                    if tOpts.Callback then tOpts.Callback(curState) end
                    for _, fn in ipairs(callbacks) do fn(curState) end
                end
            end

            function obj:OnChanged(fn)
                table.insert(callbacks, fn)
            end

            row.MouseButton1Click:Connect(function()
                if disabled then return end
                obj:SetValue(not curState)
            end)
            row.MouseEnter:Connect(function()
                hovered = true
                RenderToggle()
            end)
            row.MouseLeave:Connect(function()
                hovered = false
                RenderToggle()
            end)

            RenderToggle()
            AttachAddons(obj, lbl, addonHolder, false)
            Library.Toggles[id] = obj
            Library.Flags[id] = curState
            return obj
        end

        function Section:AddSlider(id, sOpts)
            sOpts = sOpts or {}
            local minVal = sOpts.Min or 0
            local maxVal = sOpts.Max or 100
            local rounding = sOpts.Rounding or 0
            local prefix = sOpts.Prefix or ""
            local suffix = sOpts.Suffix or ""
            local compact = sOpts.Compact == true
            local disabled = sOpts.Disabled == true
            local curVal = Round(math.clamp(sOpts.Default ~= nil and sOpts.Default or minVal, minVal, maxVal), rounding)
            local callbacks = {}

            local holder = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                ZIndex = 6,
                Parent = container,
            })

            local title = Create("TextLabel", {
                Size = UDim2.new(1, -68, 0, 14),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = sOpts.Text or id,
                ZIndex = 6,
                Parent = holder,
            })
            RegisterTheme(title, "TextColor3", "Text")
            RegisterFont(title, false)

            local valueReadout = Create("TextLabel", {
                Size = UDim2.fromOffset(66, 14),
                Position = UDim2.new(1, -66, 0, 0),
                BackgroundTransparency = 1,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Right,
                ZIndex = 6,
                Parent = holder,
            })
            RegisterTheme(valueReadout, "TextColor3", "Accent")
            RegisterFont(valueReadout, true)

            AttachTooltip(holder, sOpts.Tooltip)
            TrackSearch(holder, sOpts.Text or id)

            local barOuter, barInner = MakeDoubleBox({
                Size = UDim2.new(1, 0, 0, 14),
                Position = UDim2.fromOffset(0, 17),
                ZIndex = 6,
                Parent = holder,
            }, "Border", "Element", { ClipsDescendants = true })
            barOuter.Active = true

            local fill = Create("Frame", {
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = 7,
                Parent = barInner,
            })
            MakeAccentGradient(fill, 0, true)

            local tickLabel = Create("TextLabel", {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                TextSize = 10,
                TextColor3 = Color3.new(1, 1, 1),
                TextStrokeTransparency = 0.35,
                TextStrokeColor3 = Color3.new(0, 0, 0),
                ZIndex = 8,
                Parent = barInner,
            })
            RegisterFont(tickLabel, true)

            -- Optional inline direct-edit TextBox (opens on right-click)
            local editBox = Create("TextBox", {
                Visible = false,
                Size = UDim2.fromScale(1, 1),
                TextSize = 11,
                ClearTextOnFocus = false,
                Text = "",
                BorderSizePixel = 0,
                ZIndex = 9,
                Parent = barInner,
            })
            RegisterTheme(editBox, "BackgroundColor3", "Background")
            RegisterTheme(editBox, "TextColor3", "Text")
            RegisterFont(editBox, true)

            local obj = {
                Type = "Slider",
                Value = curVal,
                Disabled = disabled,
                IgnoreConfig = sOpts.IgnoreConfig,
            }

            local hovered, dragging = false, false
            local function RenderSlider()
                local pct = (maxVal == minVal) and 0 or math.clamp((curVal - minVal) / (maxVal - minVal), 0, 1)
                fill.Size = UDim2.fromScale(pct, 1)
                local curStr = prefix .. FormatNumber(curVal, rounding) .. suffix
                local maxStr = prefix .. FormatNumber(maxVal, rounding) .. suffix
                valueReadout.Text = curStr
                tickLabel.Text = compact and curStr or (curStr .. " / " .. maxStr)
                tickLabel.TextColor3 = IsLightTheme() and Library.Theme.Text or Color3.fromRGB(248, 248, 250)
                tickLabel.TextStrokeTransparency = IsLightTheme() and 0.85 or 0.35
                barOuter.BackgroundColor3 = (dragging or (hovered and not disabled)) and Library.Theme.Accent or Library.Theme.Border
                title.TextTransparency = disabled and 0.5 or 0
                fill.BackgroundTransparency = disabled and 0.55 or 0
            end
            obj._refreshColor = RenderSlider

            function obj:GetValue()
                return curVal
            end

            function obj:SetDisabled(state)
                disabled = state == true
                obj.Disabled = disabled
                if disabled then
                    dragging = false
                    editBox.Visible = false
                end
                RenderSlider()
            end

            function obj:SetRange(newMin, newMax)
                minVal = tonumber(newMin) or minVal
                maxVal = tonumber(newMax) or maxVal
                if maxVal < minVal then maxVal = minVal end
                obj:SetValue(curVal)
            end

            function obj:SetValue(v)
                local prev = curVal
                local num = tonumber(v)
                if num == nil or num ~= num then num = minVal end
                curVal = Round(math.clamp(num, minVal, maxVal), rounding)
                obj.Value = curVal
                Library.Flags[id] = curVal
                RenderSlider()
                if prev ~= curVal then
                    if sOpts.Callback then sOpts.Callback(curVal) end
                    for _, fn in ipairs(callbacks) do fn(curVal) end
                end
            end

            function obj:OnChanged(fn)
                table.insert(callbacks, fn)
            end

            RenderSlider()

            local dragStartX, dragStartVal
            barOuter.InputBegan:Connect(function(input)
                if disabled then return end
                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    editBox.Text = FormatNumber(curVal, rounding)
                    editBox.Visible = true
                    editBox:CaptureFocus()
                    return
                end
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    local ptrX = GetPointerInOverlay(input).X
                    dragStartX = ptrX
                    local absX = GetOverlayPos(barInner).X
                    local absW = math.max(barInner.AbsoluteSize.X, 1)
                    local pct = math.clamp((ptrX - absX) / absW, 0, 1)
                    dragStartVal = minVal + (maxVal - minVal) * pct
                    obj:SetValue(dragStartVal)
                    local ec
                    ec = input.Changed:Connect(function()
                        if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
                            dragging = false
                            RenderSlider()
                            if ec then ec:Disconnect() end
                        end
                    end)
                end
            end)

            barOuter.MouseEnter:Connect(function()
                hovered = true
                RenderSlider()
            end)
            barOuter.MouseLeave:Connect(function()
                hovered = false
                RenderSlider()
            end)

            Connect(UserInputService.InputChanged, function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local ptrX = GetPointerInOverlay(input).X
                    local absW = math.max(barInner.AbsoluteSize.X, 1)
                    local shift = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
                    if shift then
                        -- Fine precision drag (0.2x sensitivity)
                        local dx = (ptrX - dragStartX) / absW
                        obj:SetValue(dragStartVal + dx * (maxVal - minVal) * 0.2)
                    else
                        local absX = GetOverlayPos(barInner).X
                        local pct = math.clamp((ptrX - absX) / absW, 0, 1)
                        local nv = minVal + (maxVal - minVal) * pct
                        dragStartX = ptrX
                        dragStartVal = nv
                        obj:SetValue(nv)
                    end
                end
            end)

            editBox.FocusLost:Connect(function(entered)
                editBox.Visible = false
                if entered then
                    local parsed = tonumber(editBox.Text)
                    if parsed then obj:SetValue(parsed) end
                end
            end)

            Library.Options[id] = obj
            Library.Flags[id] = curVal
            return obj
        end

        function Section:AddDropdown(id, dOpts)
            dOpts = dOpts or {}
            local values = dOpts.Values or {}
            local multi = dOpts.Multi == true
            local disabled = dOpts.Disabled == true
            local callbacks = {}
            local curVal

            if multi then
                curVal = NormalizeMultiTable(dOpts.Default)
            else
                if type(dOpts.Default) == "number" then
                    curVal = values[dOpts.Default]
                elseif dOpts.Default ~= nil then
                    curVal = dOpts.Default
                elseif not dOpts.AllowNull then
                    curVal = values[1]
                end
            end

            local holder = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 36),
                BackgroundTransparency = 1,
                ZIndex = 6,
                Parent = container,
            })

            local title = Create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 14),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = dOpts.Text or id,
                ZIndex = 6,
                Parent = holder,
            })
            RegisterTheme(title, "TextColor3", "Text")
            RegisterFont(title, false)
            AttachTooltip(holder, dOpts.Tooltip)
            TrackSearch(holder, dOpts.Text or id)

            local ddOuter, ddInner = MakeDoubleBox({
                Size = UDim2.new(1, 0, 0, 20),
                Position = UDim2.fromOffset(0, 16),
                ZIndex = 6,
                Parent = holder,
            }, "Border", "Element")

            local btn = Create("TextButton", {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 7,
                Parent = ddInner,
            })

            local valText = Create("TextLabel", {
                Size = UDim2.new(1, -24, 1, 0),
                Position = UDim2.fromOffset(7, 0),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 7,
                Parent = btn,
            })
            RegisterTheme(valText, "TextColor3", "Text")
            RegisterFont(valText, false)

            local arrowSlot = Create("Frame", {
                Size = UDim2.fromOffset(18, 20),
                Position = UDim2.new(1, -19, 0, 0),
                BackgroundTransparency = 1,
                ZIndex = 7,
                Parent = btn,
            })
            local chevron = MakeChevron(arrowSlot, 8, "down", 8, "MutedText")

            local obj = {
                Type = "Dropdown",
                Values = values,
                Value = curVal,
                Multi = multi,
                Disabled = disabled,
                IgnoreConfig = dOpts.IgnoreConfig,
            }

            local function FormatValue()
                if multi then
                    local picked = {}
                    for _, v in ipairs(values) do
                        if curVal[v] then table.insert(picked, tostring(v)) end
                    end
                    if #picked == 0 then return "---" end
                    return table.concat(picked, ", ")
                end
                return curVal ~= nil and tostring(curVal) or "---"
            end

            obj._refreshColor = function()
                ddOuter.BackgroundColor3 = (Library._activePopupId == ("dd_" .. id)) and Library.Theme.Accent or Library.Theme.Border
                title.TextTransparency = disabled and 0.5 or 0
                valText.TextTransparency = disabled and 0.5 or 0
            end

            function obj:GetValue()
                return curVal
            end

            function obj:SetDisabled(state)
                disabled = state == true
                obj.Disabled = disabled
                obj._refreshColor()
            end

            function obj:OnChanged(fn)
                table.insert(callbacks, fn)
            end

            function obj:SetValue(v)
                if multi then
                    curVal = NormalizeMultiTable(v)
                else
                    curVal = v
                end
                obj.Value = curVal
                Library.Flags[id] = curVal
                valText.Text = FormatValue()
                if dOpts.Callback then dOpts.Callback(curVal) end
                for _, fn in ipairs(callbacks) do fn(curVal) end
            end

            function obj:SetValues(newValues)
                values = newValues or {}
                obj.Values = values
                if Library._activePopupId == ("dd_" .. id) then
                    CloseOpenPopup()
                end
                if multi then
                    local allowed = {}
                    for _, v in ipairs(values) do
                        allowed[v] = true
                    end
                    local pruned = false
                    local nextSel = {}
                    for k, v in pairs(curVal or {}) do
                        if v and allowed[k] then
                            nextSel[k] = true
                        elseif v then
                            pruned = true
                        end
                    end
                    if pruned then
                        obj:SetValue(nextSel)
                        return
                    end
                elseif curVal ~= nil then
                    local found = false
                    for _, v in ipairs(values) do
                        if v == curVal then found = true break end
                    end
                    if not found then
                        obj:SetValue(not dOpts.AllowNull and values[1] or nil)
                        return
                    end
                end
                valText.Text = FormatValue()
            end

            function obj:Refresh(newValues)
                obj:SetValues(newValues)
            end

            valText.Text = FormatValue()

            btn.MouseEnter:Connect(function()
                if not disabled and Library._activePopupId ~= ("dd_" .. id) then
                    ddOuter.BackgroundColor3 = Library.Theme.Accent
                    ddInner.BackgroundColor3 = Library.Theme.ElementHover
                end
            end)
            btn.MouseLeave:Connect(function()
                if Library._activePopupId ~= ("dd_" .. id) then
                    ddOuter.BackgroundColor3 = Library.Theme.Border
                end
                ddInner.BackgroundColor3 = Library.Theme.Element
            end)

            btn.MouseButton1Click:Connect(function()
                if disabled then return end
                if Library._activePopupId == ("dd_" .. id) then
                    CloseOpenPopup()
                    return
                end
                CloseOpenPopup()
                ttOuter.Visible = false

                local vp = GetOverlaySize()
                local showSearch = dOpts.Searchable == true or (dOpts.Searchable ~= false and #values >= 8)
                local topExtra = (showSearch and 24 or 0) + (multi and 20 or 0)
                local visibleRows = math.clamp(#values, 1, 8)
                local listH = math.min(topExtra + visibleRows * 21 + 8, math.max(60, vp.Y - 16))
                local popW = math.max(ddOuter.AbsoluteSize.X, 80)

                local popup, popInner = MakeDoubleBox({
                    Size = UDim2.fromOffset(popW, listH),
                    ZIndex = 70,
                    Parent = overlayLayer,
                }, "Accent", "Background")
                AttachShadow(popup, 70)
                popInner.Active = true

                local abs = GetOverlayPos(ddOuter)
                local yPos = abs.Y + ddOuter.AbsoluteSize.Y + 2
                if yPos + listH > vp.Y - 8 then
                    yPos = math.max(8, abs.Y - listH - 2)
                end
                popup.Position = UDim2.fromOffset(
                    math.clamp(abs.X, 6, math.max(6, vp.X - popW - 6)),
                    yPos
                )
                ddOuter.BackgroundColor3 = Library.Theme.Accent
                chevron:SetDirection("up")

                local cursorY = 3
                local filterBox
                if showSearch then
                    local sfOuter, sfInner = MakeDoubleBox({
                        Size = UDim2.new(1, -6, 0, 19),
                        Position = UDim2.fromOffset(3, cursorY),
                        ZIndex = 71,
                        Parent = popInner,
                    }, "Border", "Element")
                    filterBox = Create("TextBox", {
                        Size = UDim2.new(1, -10, 1, 0),
                        Position = UDim2.fromOffset(5, 0),
                        BackgroundTransparency = 1,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        PlaceholderText = "Filter options...",
                        Text = "",
                        ClearTextOnFocus = false,
                        ZIndex = 72,
                        Parent = sfInner,
                    })
                    RegisterTheme(filterBox, "TextColor3", "Text")
                    RegisterTheme(filterBox, "PlaceholderColor3", "MutedText")
                    RegisterFont(filterBox, true)
                    filterBox.Focused:Connect(function() sfOuter.BackgroundColor3 = Library.Theme.Accent end)
                    filterBox.FocusLost:Connect(function() sfOuter.BackgroundColor3 = Library.Theme.Border end)
                    cursorY += 23
                end

                local itemWidgets = {}
                local function SyncAllItems()
                    for _, w in ipairs(itemWidgets) do
                        local selNow = multi and (curVal[w.Value] == true) or (curVal == w.Value)
                        w.Row.BackgroundTransparency = selNow and 0 or 1
                        w.Row.BackgroundColor3 = Library.Theme.Element
                        w.Label.TextColor3 = selNow and Library.Theme.Accent or Library.Theme.Text
                        w.Bar.Visible = selNow
                        if w.Check then
                            w.Check.Frame.Visible = selNow
                            w.CheckBox.BackgroundColor3 = selNow and Library.Theme.Accent or Library.Theme.Element
                            w.Check:SetColor(GetContrastInk(Library.Theme.Accent))
                        end
                    end
                end

                if multi then
                    local utilRow = Create("Frame", {
                        Size = UDim2.new(1, -6, 0, 17),
                        Position = UDim2.fromOffset(3, cursorY),
                        BackgroundTransparency = 1,
                        ZIndex = 71,
                        Parent = popInner,
                    })
                    local allBtn = Create("TextButton", {
                        Size = UDim2.new(0.5, -2, 1, 0),
                        BorderSizePixel = 0,
                        TextSize = 11,
                        Text = "Select all",
                        AutoButtonColor = false,
                        ZIndex = 72,
                        Parent = utilRow,
                    })
                    RegisterTheme(allBtn, "BackgroundColor3", "Element")
                    RegisterTheme(allBtn, "TextColor3", "MutedText")
                    RegisterFont(allBtn, false)

                    local clearBtn = Create("TextButton", {
                        Size = UDim2.new(0.5, -2, 1, 0),
                        Position = UDim2.new(0.5, 2, 0, 0),
                        BorderSizePixel = 0,
                        TextSize = 11,
                        Text = "Clear",
                        AutoButtonColor = false,
                        ZIndex = 72,
                        Parent = utilRow,
                    })
                    RegisterTheme(clearBtn, "BackgroundColor3", "Element")
                    RegisterTheme(clearBtn, "TextColor3", "MutedText")
                    RegisterFont(clearBtn, false)

                    allBtn.MouseEnter:Connect(function()
                        allBtn.BackgroundColor3 = Library.Theme.ElementHover
                        allBtn.TextColor3 = Library.Theme.Text
                    end)
                    allBtn.MouseLeave:Connect(function()
                        allBtn.BackgroundColor3 = Library.Theme.Element
                        allBtn.TextColor3 = Library.Theme.MutedText
                    end)
                    clearBtn.MouseEnter:Connect(function()
                        clearBtn.BackgroundColor3 = Library.Theme.ElementHover
                        clearBtn.TextColor3 = Library.Theme.Text
                    end)
                    clearBtn.MouseLeave:Connect(function()
                        clearBtn.BackgroundColor3 = Library.Theme.Element
                        clearBtn.TextColor3 = Library.Theme.MutedText
                    end)

                    allBtn.MouseButton1Click:Connect(function()
                        local nextSel = {}
                        for _, v in ipairs(values) do nextSel[v] = true end
                        obj:SetValue(nextSel)
                        SyncAllItems()
                    end)
                    clearBtn.MouseButton1Click:Connect(function()
                        obj:SetValue({})
                        SyncAllItems()
                    end)
                    cursorY += 20
                end

                local scroll = Create("ScrollingFrame", {
                    Size = UDim2.new(1, 0, 1, -cursorY),
                    Position = UDim2.fromOffset(0, cursorY),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 3,
                    ScrollBarImageTransparency = 0.15,
                    ScrollingEnabled = (#values > visibleRows),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.fromOffset(0, 0),
                    ZIndex = 71,
                    Parent = popInner,
                }, {
                    Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1) }),
                    Create("UIPadding", { PaddingTop = UDim.new(0, 1), PaddingBottom = UDim.new(0, 3), PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3) }),
                })
                RegisterTheme(scroll, "ScrollBarImageColor3", "Accent")

                for idx, val in ipairs(values) do
                    local isSelected = multi and (curVal[val] == true) or (curVal == val)
                    local item = Create("TextButton", {
                        Size = UDim2.new(1, 0, 0, 20),
                        BackgroundTransparency = isSelected and 0 or 1,
                        Text = "",
                        AutoButtonColor = false,
                        BorderSizePixel = 0,
                        LayoutOrder = idx,
                        ZIndex = 72,
                        Parent = scroll,
                    })
                    RegisterTheme(item, "BackgroundColor3", "Element")

                    local selBar = Create("Frame", {
                        Visible = isSelected,
                        Size = UDim2.new(0, 2, 1, -4),
                        Position = UDim2.fromOffset(0, 2),
                        BorderSizePixel = 0,
                        ZIndex = 73,
                        Parent = item,
                    })
                    RegisterTheme(selBar, "BackgroundColor3", "Accent")

                    local checkBox, checkIcon
                    local textX = 8
                    if multi then
                        local cbO, cbI = MakeDoubleBox({
                            Size = UDim2.fromOffset(11, 11),
                            Position = UDim2.new(0, 6, 0.5, -5.5),
                            ZIndex = 73,
                            Parent = item,
                        }, "Border", "Element")
                        checkBox = cbI
                        checkIcon = MakeCheckmark(cbI, 74, GetContrastInk(Library.Theme.Accent), 0.8)
                        checkIcon.Frame.Visible = isSelected
                        cbI.BackgroundColor3 = isSelected and Library.Theme.Accent or Library.Theme.Element
                        cbO.BackgroundTransparency = 0
                        textX = 22
                    end

                    local itemLbl = Create("TextLabel", {
                        Size = UDim2.new(1, -(textX + 6), 1, 0),
                        Position = UDim2.fromOffset(textX, 0),
                        BackgroundTransparency = 1,
                        TextSize = 12,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Text = tostring(val),
                        ZIndex = 73,
                        Parent = item,
                    })
                    RegisterFont(itemLbl, false)
                    itemLbl.TextColor3 = isSelected and Library.Theme.Accent or Library.Theme.Text

                    table.insert(itemWidgets, {
                        Value = val,
                        Key = string.lower(tostring(val)),
                        Row = item,
                        Label = itemLbl,
                        Bar = selBar,
                        CheckBox = checkBox,
                        Check = checkIcon,
                    })

                    item.MouseEnter:Connect(function()
                        item.BackgroundTransparency = 0
                        item.BackgroundColor3 = Library.Theme.ElementHover
                    end)
                    item.MouseLeave:Connect(function()
                        local selNow = multi and (curVal[val] == true) or (curVal == val)
                        item.BackgroundTransparency = selNow and 0 or 1
                        item.BackgroundColor3 = Library.Theme.Element
                    end)

                    item.MouseButton1Click:Connect(function()
                        if multi then
                            local nextSel = table.clone(curVal)
                            nextSel[val] = not nextSel[val] or nil
                            obj:SetValue(nextSel)
                            SyncAllItems()
                        else
                            if dOpts.AllowNull and curVal == val then
                                obj:SetValue(nil)
                            else
                                obj:SetValue(val)
                            end
                            CloseOpenPopup()
                        end
                    end)
                end

                local emptyLbl = Create("TextLabel", {
                    Visible = (#values == 0),
                    Size = UDim2.new(1, 0, 0, 20),
                    BackgroundTransparency = 1,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    Text = (#values == 0) and "No options" or "No matches",
                    LayoutOrder = 99999,
                    ZIndex = 72,
                    Parent = scroll,
                })
                RegisterTheme(emptyLbl, "TextColor3", "MutedText")
                RegisterFont(emptyLbl, true)

                if filterBox then
                    filterBox:GetPropertyChangedSignal("Text"):Connect(function()
                        local q = string.lower(filterBox.Text)
                        local shownCount = 0
                        for _, w in ipairs(itemWidgets) do
                            local show = (q == "") or (string.find(w.Key, q, 1, true) ~= nil)
                            w.Row.Visible = show
                            if show then shownCount += 1 end
                        end
                        emptyLbl.Text = (#values == 0) and "No options" or "No matches"
                        emptyLbl.Visible = (shownCount == 0)
                        scroll.ScrollingEnabled = (shownCount > visibleRows)
                        scroll.CanvasPosition = Vector2.zero
                    end)
                    filterBox.FocusLost:Connect(function(enterPressed)
                        if not enterPressed or multi then return end
                        local q = string.lower(filterBox.Text)
                        for _, w in ipairs(itemWidgets) do
                            if (q == "") or (string.find(w.Key, q, 1, true) ~= nil) then
                                obj:SetValue(w.Value)
                                CloseOpenPopup()
                                return
                            end
                        end
                    end)
                end

                RegisterOpenPopup(popup, "dd_" .. id, ddOuter, function()
                    ddOuter.BackgroundColor3 = Library.Theme.Border
                    chevron:SetDirection("down")
                end)
            end)

            Library.Options[id] = obj
            Library.Flags[id] = curVal
            return obj
        end

        function Section:AddInput(id, iOpts)
            iOpts = iOpts or {}
            local curVal = tostring(iOpts.Default or "")
            local disabled = iOpts.Disabled == true
            local numeric = iOpts.Numeric == true
            local maxLen = tonumber(iOpts.MaxLength)
            local callbacks = {}

            local holder = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 36),
                BackgroundTransparency = 1,
                ZIndex = 6,
                Parent = container,
            })

            local title = Create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 14),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = iOpts.Text or id,
                ZIndex = 6,
                Parent = holder,
            })
            RegisterTheme(title, "TextColor3", "Text")
            RegisterFont(title, false)
            AttachTooltip(holder, iOpts.Tooltip)
            TrackSearch(holder, iOpts.Text or id)

            local boxOuter, boxInner = MakeDoubleBox({
                Size = UDim2.new(1, 0, 0, 20),
                Position = UDim2.fromOffset(0, 16),
                ZIndex = 6,
                Parent = holder,
            }, "Border", "Element")

            local tb = Create("TextBox", {
                Size = UDim2.new(1, -12, 1, 0),
                Position = UDim2.fromOffset(6, 0),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = curVal,
                PlaceholderText = iOpts.Placeholder or "",
                ClearTextOnFocus = iOpts.ClearTextOnFocus == true,
                TextEditable = not disabled,
                ZIndex = 7,
                Parent = boxInner,
            })
            RegisterTheme(tb, "TextColor3", "Text")
            RegisterTheme(tb, "PlaceholderColor3", "MutedText")
            RegisterFont(tb, true)

            local obj = {
                Type = "Input",
                Value = curVal,
                Disabled = disabled,
                IgnoreConfig = iOpts.IgnoreConfig,
            }

            local function Emit(val)
                if iOpts.Callback then iOpts.Callback(val) end
                for _, fn in ipairs(callbacks) do fn(val) end
            end

            function obj:GetValue()
                return curVal
            end

            function obj:SetDisabled(state)
                disabled = state == true
                obj.Disabled = disabled
                tb.TextEditable = not disabled
                title.TextTransparency = disabled and 0.5 or 0
                tb.TextTransparency = disabled and 0.5 or 0
            end

            function obj:OnChanged(fn)
                table.insert(callbacks, fn)
            end

            local updatingText = false
            function obj:SetValue(v, silent)
                local nextStr = tostring(v or "")
                if numeric then
                    nextStr = SanitizeNumeric(nextStr)
                end
                if maxLen and #nextStr > maxLen then
                    nextStr = string.sub(nextStr, 1, maxLen)
                end
                local changed = (nextStr ~= curVal)
                curVal = nextStr
                obj.Value = curVal
                Library.Flags[id] = curVal
                if tb.Text ~= curVal then
                    updatingText = true
                    tb.Text = curVal
                    updatingText = false
                end
                if changed and not silent then Emit(curVal) end
            end

            boxOuter.MouseEnter:Connect(function()
                if not disabled and not tb:IsFocused() then
                    boxOuter.BackgroundColor3 = Library.Theme.Accent
                end
            end)
            boxOuter.MouseLeave:Connect(function()
                if not tb:IsFocused() then
                    boxOuter.BackgroundColor3 = Library.Theme.Border
                end
            end)

            tb.Focused:Connect(function()
                boxOuter.BackgroundColor3 = Library.Theme.Accent
            end)
            tb.FocusLost:Connect(function()
                boxOuter.BackgroundColor3 = Library.Theme.Border
                if iOpts.Finished == true then
                    obj:SetValue(tb.Text)
                else
                    local prev = curVal
                    obj:SetValue(tb.Text, true)
                    if prev ~= curVal then Emit(curVal) end
                end
            end)
            tb:GetPropertyChangedSignal("Text"):Connect(function()
                if updatingText then return end
                local raw = tb.Text
                if numeric then
                    local clean = SanitizeNumeric(raw)
                    if clean ~= raw then
                        updatingText = true
                        tb.Text = clean
                        updatingText = false
                        raw = clean
                    end
                end
                if maxLen and #raw > maxLen then
                    raw = string.sub(raw, 1, maxLen)
                    updatingText = true
                    tb.Text = raw
                    updatingText = false
                end
                if raw ~= curVal then
                    curVal = raw
                    obj.Value = curVal
                    Library.Flags[id] = curVal
                    if iOpts.Finished ~= true then
                        Emit(curVal)
                    end
                end
            end)

            Library.Options[id] = obj
            Library.Flags[id] = curVal
            return obj
        end

        function Section:AddButton(textOrOpts, fn)
            local bOpts = type(textOrOpts) == "table" and textOrOpts or { Text = textOrOpts, Func = fn }
            local row = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 22),
                BackgroundTransparency = 1,
                ZIndex = 6,
                Parent = container,
            })
            Create("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6),
                Parent = row,
            })

            local buttons = {}
            local searchParts = {}

            local function ResizeButtons()
                local n = #buttons
                local gapOff = (n > 1) and math.ceil((6 * (n - 1)) / n) or 0
                for _, rec in ipairs(buttons) do
                    rec.Outer.Size = UDim2.new(1 / n, -gapOff, 1, 0)
                end
            end

            local function MakeBtn(cfg)
                local isPrimary = cfg.Primary == true
                local isDanger = cfg.Danger == true
                local disabled = cfg.Disabled == true
                local fillKey = isPrimary and "Accent" or "Element"
                local borderKey = isPrimary and "Accent" or (isDanger and "Danger" or "Border")

                local bOuter, bInner = MakeDoubleBox({
                    Size = UDim2.fromScale(1, 1),
                    LayoutOrder = #buttons + 1,
                    ZIndex = 6,
                    Parent = row,
                }, borderKey, fillKey, { ClipsDescendants = true })
                MakeButtonGradient(bInner)

                local confirmBar = Create("Frame", {
                    Visible = false,
                    Size = UDim2.new(1, 0, 0, 2),
                    Position = UDim2.new(0, 0, 1, -2),
                    BorderSizePixel = 0,
                    ZIndex = 8,
                    Parent = bInner,
                })
                RegisterTheme(confirmBar, "BackgroundColor3", "Danger")

                local b = Create("TextButton", {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    TextSize = 12,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = cfg.Text or "Button",
                    AutoButtonColor = false,
                    ZIndex = 7,
                    Parent = bInner,
                }, {
                    Create("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }),
                })
                RegisterFont(b, false)
                AttachTooltip(b, cfg.Tooltip)

                local armed = false
                local hovered = false
                local armToken = 0
                local function RenderBtn()
                    if disabled then
                        b.TextTransparency = 0.5
                        bInner.BackgroundColor3 = Library.Theme.Element
                        bOuter.BackgroundColor3 = Library.Theme.Border
                        b.TextColor3 = Library.Theme.MutedText
                        return
                    end
                    b.TextTransparency = 0
                    if armed then
                        bOuter.BackgroundColor3 = Library.Theme.Danger
                        bInner.BackgroundColor3 = Library.Theme.ElementHover
                        b.TextColor3 = Library.Theme.Danger
                    elseif isPrimary then
                        bOuter.BackgroundColor3 = hovered and Library.Theme.AccentSecondary or Library.Theme.Accent
                        bInner.BackgroundColor3 = Library.Theme.Accent
                        b.TextColor3 = GetContrastInk(Library.Theme.Accent)
                    elseif isDanger then
                        bOuter.BackgroundColor3 = hovered and Library.Theme.Danger or Library.Theme.Border
                        bInner.BackgroundColor3 = hovered and Library.Theme.ElementHover or Library.Theme.Element
                        b.TextColor3 = hovered and Library.Theme.Danger or Library.Theme.Text
                    else
                        bOuter.BackgroundColor3 = hovered and Library.Theme.Accent or Library.Theme.Border
                        bInner.BackgroundColor3 = hovered and Library.Theme.ElementHover or Library.Theme.Element
                        b.TextColor3 = Library.Theme.Text
                    end
                end
                RenderBtn()

                b.MouseEnter:Connect(function()
                    hovered = true
                    RenderBtn()
                end)
                b.MouseLeave:Connect(function()
                    hovered = false
                    RenderBtn()
                end)
                b.MouseButton1Click:Connect(function()
                    if disabled then return end
                    if cfg.DoubleClick and not armed then
                        armed = true
                        armToken += 1
                        local myToken = armToken
                        b.Text = cfg.ConfirmText or "Confirm?"
                        confirmBar.Visible = true
                        confirmBar.Size = UDim2.new(1, 0, 0, 2)
                        Tween(confirmBar, 2.2, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
                        RenderBtn()
                        task.delay(2.2, function()
                            if armed and armToken == myToken and b and b.Parent then
                                armed = false
                                confirmBar.Visible = false
                                b.Text = cfg.Text or "Button"
                                RenderBtn()
                            end
                        end)
                        return
                    end
                    armed = false
                    armToken += 1
                    confirmBar.Visible = false
                    if cfg.DoubleClick then
                        b.Text = cfg.Text or "Button"
                    end
                    RenderBtn()
                    if cfg.Func then cfg.Func() end
                end)

                local rec = {
                    Outer = bOuter,
                    Refresh = RenderBtn,
                    Btn = b,
                    Cfg = cfg,
                    Index = #buttons + 1,
                    SetDisabled = function(state)
                        disabled = state == true
                        RenderBtn()
                    end,
                }
                table.insert(buttons, rec)
                table.insert(searchParts, tostring(cfg.Text or "Button"))
                ResizeButtons()
                return rec
            end

            local firstRec = MakeBtn(bOpts)
            local searchEntry
            if shouldSearch and tabCtx and groupCtx then
                searchEntry = {
                    Row = row,
                    Key = string.lower(table.concat(searchParts, " ")),
                    Group = groupCtx,
                    SearchMatch = true,
                }
                table.insert(tabCtx.SearchItems, searchEntry)
            end

            local btnApi = { Buttons = buttons }
            local function SetRecText(rec, newText)
                if not rec then return end
                local s = tostring(newText)
                rec.Cfg.Text = s
                rec.Btn.Text = s
                searchParts[rec.Index] = s
                if searchEntry then
                    searchEntry.Key = string.lower(table.concat(searchParts, " "))
                end
            end
            function btnApi:SetText(newText)
                SetRecText(firstRec, newText)
            end
            function btnApi:SetDisabled(state)
                firstRec.SetDisabled(state)
            end
            function btnApi:SetButtonText(idx, newText)
                SetRecText(buttons[idx], newText)
            end
            function btnApi:SetButtonDisabled(idx, state)
                if buttons[idx] then buttons[idx].SetDisabled(state) end
            end
            function btnApi:AddButton(subOptsOrText, subFn)
                local subOpts = type(subOptsOrText) == "table" and subOptsOrText or { Text = subOptsOrText, Func = subFn }
                MakeBtn(subOpts)
                if searchEntry then
                    searchEntry.Key = string.lower(table.concat(searchParts, " "))
                end
                return btnApi
            end
            table.insert(Window._buttons, buttons)
            return btnApi
        end

        function Section:AddDependencyBox()
            local depFrame = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Visible = false,
                ZIndex = 6,
                Parent = container,
            }, {
                Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5) }),
            })

            local depSection = AttachElementMethods(depFrame, tabCtx, groupCtx, true)
            local rules = {}
            local ruleGen = 0

            function depSection:Check(searching)
                if searching then
                    local anyVisible = false
                    if tabCtx then
                        for _, item in ipairs(tabCtx.SearchItems) do
                            if item.SearchMatch and item.Row and item.Row.Parent and item.Row:IsDescendantOf(depFrame) then
                                anyVisible = true
                                break
                            end
                        end
                    end
                    depFrame.Visible = anyVisible
                    return
                end
                local allPass = true
                for _, rule in ipairs(rules) do
                    local target, expected = rule[1], rule[2]
                    if not target then
                        allPass = false
                        break
                    end
                    local val
                    if target.GetValue then
                        val = target:GetValue()
                    else
                        val = target.Value
                    end
                    if type(expected) == "function" then
                        if not expected(val) then
                            allPass = false
                            break
                        end
                    elseif target.Multi and type(val) == "table" then
                        if not val[expected] then
                            allPass = false
                            break
                        end
                    elseif val ~= expected then
                        allPass = false
                        break
                    end
                end
                depFrame.Visible = allPass
            end

            function depSection:SetupDependencies(deps)
                rules = deps or {}
                ruleGen += 1
                local myGen = ruleGen
                for _, rule in ipairs(rules) do
                    local target = rule[1]
                    if target and target.OnChanged then
                        target:OnChanged(function()
                            if ruleGen ~= myGen then return end
                            local q = string.gsub(searchInput.Text, "^%s*(.-)%s*$", "%1")
                            depSection:Check(q ~= "")
                        end)
                    end
                end
                depSection:Check(false)
            end

            if tabCtx then
                table.insert(tabCtx.DepBoxes, depSection)
            end
            return depSection
        end

        return Section
    end

    Library._onThemeChange = function()
        RefreshFooter()
        if Window._activeTab then
            Window._activeTab.Outer.BackgroundColor3 = Library.Theme.Accent
            Window._activeTab.Inner.BackgroundColor3 = Library.Theme.Surface
            Window._activeTab.Btn.TextColor3 = Library.Theme.Text
            Window._activeTab.TopBar.Visible = true
        end
        for _, tb in ipairs(Window._tabboxes) do
            for _, entry in ipairs(tb._tabs) do
                if entry == tb._active then
                    entry.Btn.BackgroundColor3 = Library.Theme.Background
                    entry.Btn.TextColor3 = Library.Theme.Text
                    entry.Line.Visible = false
                    entry.TopBar.Visible = true
                else
                    entry.Btn.BackgroundColor3 = Library.Theme.SurfaceAlt
                    entry.Btn.TextColor3 = Library.Theme.MutedText
                    entry.Line.Visible = true
                    entry.TopBar.Visible = false
                end
            end
        end
        for _, group in ipairs(Window._buttons) do
            for _, rec in ipairs(group) do
                if rec.Refresh then rec.Refresh() end
            end
        end
    end

    --//=======================================================================
    --// Window Methods
    --//=======================================================================

    function Window:SelectTab(tabOrName)
        local target = type(tabOrName) == "string" and self.Tabs[tabOrName] or tabOrName
        if target and target._select then
            target._select()
        end
    end

    function Window:ToggleVisible(state)
        if state == nil then
            main.Visible = not main.Visible
        else
            main.Visible = state == true
        end
        if not main.Visible then
            CloseOpenPopup()
            ttOuter.Visible = false
        end
    end

    function Window:SetMinimized(state)
        minimized = state == true
        CloseOpenPopup()
        ReflowChrome()
    end

    function Window:SetTitle(title, subtitle, tagline)
        if title ~= nil then titleLabel.Text = tostring(title) end
        if subtitle ~= nil then
            subtitleLabel.Text = tostring(subtitle)
            subPill.Visible = tostring(subtitle) ~= ""
        end
        if tagline ~= nil then
            opts.Tagline = tagline
            taglineLabel.Text = tostring(tagline)
        end
    end

    function Window:AddTab(name, iconAsset)
        local tabOuter, tabInner = MakeDoubleBox({
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 24),
            LayoutOrder = #Window._tabList + 1,
            ZIndex = 4,
            Parent = tabBar,
        }, "Border", "SurfaceAlt", { ClipsDescendants = true })

        local tabTopBar = Create("Frame", {
            Visible = false,
            Size = UDim2.new(1, 0, 0, 2),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            ZIndex = 6,
            Parent = tabInner,
        })
        MakeAccentGradient(tabTopBar, 0, false)

        local tabBtn = Create("TextButton", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 5,
            Parent = tabInner,
        }, {
            Create("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 5),
            }),
            Create("UIPadding", { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11) }),
        })

        if iconAsset then
            local icon = Create("ImageLabel", {
                Size = UDim2.fromOffset(13, 13),
                BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Fit,
                LayoutOrder = 1,
                ZIndex = 6,
                Parent = tabBtn,
            })
            LoadAssetImage(icon, iconAsset, 150)
        end

        local tabText = Create("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundTransparency = 1,
            TextSize = 12,
            Text = name,
            LayoutOrder = 2,
            ZIndex = 6,
            Parent = tabBtn,
        })
        RegisterTheme(tabText, "TextColor3", "MutedText")
        RegisterFont(tabText, false)

        local tabPage = Create("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 4,
            Parent = contentFill,
        })

        local function MakeColumn(xScale, xOff)
            local col = Create("ScrollingFrame", {
                Size = UDim2.new(0.5, -10, 1, -12),
                Position = UDim2.new(xScale, xOff, 0, 6),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 2,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.fromOffset(0, 0),
                ZIndex = 4,
                Parent = tabPage,
            }, {
                Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }),
                Create("UIPadding", { PaddingTop = UDim.new(0, 1), PaddingLeft = UDim.new(0, 1), PaddingRight = UDim.new(0, 5), PaddingBottom = UDim.new(0, 6) }),
            })
            RegisterTheme(col, "ScrollBarImageColor3", "Accent")
            col:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                CloseOpenPopup()
                if ttOuter then ttOuter.Visible = false end
            end)
            return col
        end

        local leftCol = MakeColumn(0, 6)
        local rightCol = MakeColumn(0.5, 4)

        local tabCtx = {
            Page = tabPage,
            Btn = tabText,
            Inner = tabInner,
            Outer = tabOuter,
            TopBar = tabTopBar,
            SearchItems = {},
            DepBoxes = {},
            Groups = {},
        }

        local Tab = {}
        local function Select()
            if Window._activeTab == tabCtx then return end
            CloseOpenPopup()
            if Window._activeTab then
                Window._activeTab.Page.Visible = false
                Window._activeTab.Btn.TextColor3 = Library.Theme.MutedText
                Window._activeTab.Inner.BackgroundColor3 = Library.Theme.SurfaceAlt
                Window._activeTab.Outer.BackgroundColor3 = Library.Theme.Border
                Window._activeTab.TopBar.Visible = false
            end
            tabPage.Visible = true
            tabText.TextColor3 = Library.Theme.Text
            tabInner.BackgroundColor3 = Library.Theme.Surface
            tabOuter.BackgroundColor3 = Library.Theme.Accent
            tabTopBar.Visible = true
            Window._activeTab = tabCtx
            ApplySearchFilter()
        end
        Tab._select = Select

        tabBtn.MouseEnter:Connect(function()
            if Window._activeTab ~= tabCtx then
                tabInner.BackgroundColor3 = Library.Theme.ElementHover
                tabText.TextColor3 = Library.Theme.Text
            end
        end)
        tabBtn.MouseLeave:Connect(function()
            if Window._activeTab ~= tabCtx then
                tabInner.BackgroundColor3 = Library.Theme.SurfaceAlt
                tabText.TextColor3 = Library.Theme.MutedText
            end
        end)
        tabBtn.MouseButton1Click:Connect(Select)

        table.insert(Window._tabList, tabCtx)
        if not Window._activeTab then Select() end

        local function AddGroupbox(col, title, gOpts)
            gOpts = gOpts or {}
            local collapsible = gOpts.Collapsible == true
            local collapsed = gOpts.Collapsed == true

            local boxOuter, boxInner = MakeDoubleBox({
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
                ZIndex = 5,
                Parent = col,
            }, "Border", "Background")

            Create("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = boxInner,
            })

            local accentBar = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 2),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                LayoutOrder = 1,
                ZIndex = 6,
                Parent = boxInner,
            })
            MakeAccentGradient(accentBar, 0, false)

            local headerBar = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 23),
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                Active = collapsible,
                LayoutOrder = 2,
                ZIndex = 6,
                Parent = boxInner,
            })
            RegisterTheme(headerBar, "BackgroundColor3", "SurfaceAlt")

            local titleLbl = Create("TextLabel", {
                Size = UDim2.new(1, collapsible and -28 or -14, 1, 0),
                Position = UDim2.fromOffset(8, 0),
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = title,
                ZIndex = 7,
                Parent = headerBar,
            })
            RegisterTheme(titleLbl, "TextColor3", gOpts.AccentTitle and "Accent" or "Text")
            RegisterFont(titleLbl, false)

            local chev
            if collapsible then
                local chevSlot = Create("Frame", {
                    Size = UDim2.fromOffset(20, 23),
                    Position = UDim2.new(1, -22, 0, 0),
                    BackgroundTransparency = 1,
                    ZIndex = 7,
                    Parent = headerBar,
                })
                chev = MakeChevron(chevSlot, 8, collapsed and "right" or "down", 7, "MutedText")
            elseif type(gOpts.RightText) == "string" and gOpts.RightText ~= "" then
                local rt = Create("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.new(0, 0, 1, 0),
                    Position = UDim2.new(1, -8, 0, 0),
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    TextSize = 10,
                    Text = gOpts.RightText,
                    ZIndex = 7,
                    Parent = headerBar,
                })
                RegisterTheme(rt, "TextColor3", "MutedText")
                RegisterFont(rt, true)
            end

            local headerDiv = Create("Frame", {
                Visible = not collapsed,
                Size = UDim2.new(1, 0, 0, 1),
                BorderSizePixel = 0,
                LayoutOrder = 3,
                ZIndex = 6,
                Parent = boxInner,
            })
            RegisterTheme(headerDiv, "BackgroundColor3", "Border")

            local body = Create("Frame", {
                Visible = not collapsed,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                LayoutOrder = 4,
                ZIndex = 5,
                Parent = boxInner,
            }, {
                Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }),
                Create("UIPadding", {
                    PaddingTop = UDim.new(0, 6),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                }),
            })

            local groupCtx = {
                Outer = boxOuter,
                ForceExpandForSearch = function()
                    body.Visible = true
                    headerDiv.Visible = true
                    if chev then chev:SetDirection("down") end
                end,
                RestoreCollapse = function()
                    body.Visible = not collapsed
                    headerDiv.Visible = not collapsed
                    if chev then chev:SetDirection(collapsed and "right" or "down") end
                end,
            }
            table.insert(tabCtx.Groups, groupCtx)

            if collapsible then
                headerBar.MouseButton1Click:Connect(function()
                    CloseOpenPopup()
                    collapsed = not collapsed
                    groupCtx.RestoreCollapse()
                end)
                headerBar.MouseEnter:Connect(function()
                    headerBar.BackgroundColor3 = Library.Theme.ElementHover
                end)
                headerBar.MouseLeave:Connect(function()
                    headerBar.BackgroundColor3 = Library.Theme.SurfaceAlt
                end)
            end

            local sec = AttachElementMethods(body, tabCtx, groupCtx, true)
            function sec:SetCollapsed(state)
                collapsed = state == true
                groupCtx.RestoreCollapse()
            end
            return sec
        end

        local function AddTabbox(col)
            local boxOuter, boxInner = MakeDoubleBox({
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
                ZIndex = 5,
                Parent = col,
            }, "Border", "Background")

            Create("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = boxInner,
            })

            local accentBar = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 2),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                LayoutOrder = 1,
                ZIndex = 6,
                Parent = boxInner,
            })
            MakeAccentGradient(accentBar, 0, false)

            local subHeader = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 24),
                BorderSizePixel = 0,
                LayoutOrder = 2,
                ZIndex = 6,
                Parent = boxInner,
            }, {
                Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }),
            })
            RegisterTheme(subHeader, "BackgroundColor3", "SurfaceAlt")

            local bodyHolder = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                ZIndex = 5,
                Parent = boxInner,
            })

            local Tabbox = { _tabs = {}, _active = nil }
            table.insert(Window._tabboxes, Tabbox)

            local groupCtx
            groupCtx = {
                Outer = boxOuter,
                KeepVisibleOnSearch = true,
                ForceExpandForSearch = function() end,
                RestoreCollapse = function() end,
                FocusSearchMatch = function()
                    if Tabbox._active then
                        for _, item in ipairs(tabCtx.SearchItems) do
                            if item.Group == groupCtx and item.SearchMatch and item.Row and item.Row:IsDescendantOf(Tabbox._active.Body) then
                                return
                            end
                        end
                    end
                    for _, entry in ipairs(Tabbox._tabs) do
                        for _, item in ipairs(tabCtx.SearchItems) do
                            if item.Group == groupCtx and item.SearchMatch and item.Row and item.Row:IsDescendantOf(entry.Body) then
                                if entry.Select then entry.Select() end
                                return
                            end
                        end
                    end
                end,
            }
            table.insert(tabCtx.Groups, groupCtx)

            local function ResizeButtons()
                local n = #Tabbox._tabs
                if n == 0 then return end
                for i, item in ipairs(Tabbox._tabs) do
                    item.Btn.Size = UDim2.new(1 / n, 0, 1, 0)
                    item.RightSep.Visible = (i < n)
                end
            end

            function Tabbox:AddTab(subName)
                local subBtn = Create("TextButton", {
                    Size = UDim2.fromScale(1, 1),
                    BorderSizePixel = 0,
                    TextSize = 12,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = subName,
                    AutoButtonColor = false,
                    ZIndex = 6,
                    Parent = subHeader,
                })
                RegisterTheme(subBtn, "BackgroundColor3", "SurfaceAlt")
                RegisterTheme(subBtn, "TextColor3", "MutedText")
                RegisterFont(subBtn, false)

                local topBar = Create("Frame", {
                    Visible = false,
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    ZIndex = 7,
                    Parent = subBtn,
                })
                RegisterTheme(topBar, "BackgroundColor3", "Accent")

                local bottomBorder = Create("Frame", {
                    Size = UDim2.new(1, 0, 0, 1),
                    Position = UDim2.new(0, 0, 1, -1),
                    BorderSizePixel = 0,
                    ZIndex = 7,
                    Parent = subBtn,
                })
                RegisterTheme(bottomBorder, "BackgroundColor3", "Border")

                local rightSep = Create("Frame", {
                    Size = UDim2.new(0, 1, 1, 0),
                    Position = UDim2.new(1, -1, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 7,
                    Parent = subBtn,
                })
                RegisterTheme(rightSep, "BackgroundColor3", "Border")

                local subBody = Create("Frame", {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Visible = false,
                    ZIndex = 5,
                    Parent = bodyHolder,
                }, {
                    Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }),
                    Create("UIPadding", {
                        PaddingTop = UDim.new(0, 7),
                        PaddingBottom = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8),
                        PaddingRight = UDim.new(0, 8),
                    }),
                })

                local entry = {
                    Btn = subBtn,
                    Line = bottomBorder,
                    RightSep = rightSep,
                    TopBar = topBar,
                    Body = subBody,
                }
                table.insert(Tabbox._tabs, entry)
                ResizeButtons()

                local function SelectSub()
                    if Tabbox._active ~= entry then
                        CloseOpenPopup()
                    end
                    if Tabbox._active then
                        Tabbox._active.Body.Visible = false
                        Tabbox._active.Line.Visible = true
                        Tabbox._active.TopBar.Visible = false
                        Tabbox._active.Btn.BackgroundColor3 = Library.Theme.SurfaceAlt
                        Tabbox._active.Btn.TextColor3 = Library.Theme.MutedText
                    end
                    subBody.Visible = true
                    bottomBorder.Visible = false
                    topBar.Visible = true
                    subBtn.BackgroundColor3 = Library.Theme.Background
                    subBtn.TextColor3 = Library.Theme.Text
                    Tabbox._active = entry
                end

                subBtn.MouseEnter:Connect(function()
                    if Tabbox._active ~= entry then
                        subBtn.BackgroundColor3 = Library.Theme.ElementHover
                        subBtn.TextColor3 = Library.Theme.Text
                    end
                end)
                subBtn.MouseLeave:Connect(function()
                    if Tabbox._active ~= entry then
                        subBtn.BackgroundColor3 = Library.Theme.SurfaceAlt
                        subBtn.TextColor3 = Library.Theme.MutedText
                    end
                end)
                entry.Select = SelectSub
                subBtn.MouseButton1Click:Connect(SelectSub)
                if not Tabbox._active then SelectSub() end

                return AttachElementMethods(subBody, tabCtx, groupCtx, true)
            end

            return Tabbox
        end

        function Tab:AddLeftGroupbox(title, gOpts) return AddGroupbox(leftCol, title, gOpts) end
        function Tab:AddRightGroupbox(title, gOpts) return AddGroupbox(rightCol, title, gOpts) end
        function Tab:AddLeftTabbox() return AddTabbox(leftCol) end
        function Tab:AddRightTabbox() return AddTabbox(rightCol) end

        Window.Tabs[name] = Tab
        return Tab
    end

    --//=======================================================================
    --// Built-in Settings / Theme / Config Tab
    --//=======================================================================

    function Window:BuildSettingsTab(tabName, configFolder)
        configFolder = configFolder or "Hellion/configs"
        local tab = self:AddTab(tabName or "Settings")

        local menuBox = tab:AddLeftGroupbox("Menu", { RightText = "v" .. Library.Version })
        menuBox:AddToggle("UI_ShowWatermark", {
            Text = "Show Watermark",
            Default = opts.Watermark == true,
            IgnoreConfig = true,
            Callback = function(v) Library:SetWatermarkVisible(v) end,
        })
        menuBox:AddToggle("UI_WatermarkStats", {
            Text = "Watermark Live FPS & Ping",
            Default = watermarkStatsEnabled,
            IgnoreConfig = true,
            Callback = function(v) Library:SetWatermarkStats(v) end,
        })
        menuBox:AddToggle("UI_ShowKeybinds", {
            Text = "Show Keybinds",
            Default = opts.KeybindList == true,
            IgnoreConfig = true,
            Callback = function(v) Library:SetKeybindListVisible(v) end,
        })
        menuBox:AddToggle("UI_ShowBanner", {
            Text = "Show Header Banner",
            Default = bannerEnabled,
            IgnoreConfig = true,
            Callback = function(v) Library:SetBannerVisible(v) end,
        })
        menuBox:AddToggle("UI_ShowTogglePill", {
            Text = "Show Floating Toggle Button",
            Default = pillOuter.Visible,
            IgnoreConfig = true,
            Tooltip = "Handy draggable pill to open/close the UI on touch or mouse.",
            Callback = function(v) Library:SetTogglePillVisible(v) end,
        })
        menuBox:AddLabel("Menu keybind"):AddKeyPicker("UI_MenuKeybind", {
            Default = Library.ToggleKey,
            NoUI = true,
            KeyboardOnly = true,
            IgnoreConfig = true,
            BindChanged = function(newKey)
                if typeof(newKey) == "EnumItem" and newKey.EnumType == Enum.KeyCode then
                    Library.ToggleKey = newKey
                    RefreshFooter()
                end
            end,
        })
        menuBox:AddButton({
            Text = "Unload UI",
            DoubleClick = true,
            ConfirmText = "Click again to unload",
            Danger = true,
            Func = function() Library:Unload() end,
        })

        local themeBox = tab:AddLeftGroupbox("Theme & Appearance")
        local themeNames = {}
        for tName in pairs(Library.Themes) do table.insert(themeNames, tName) end
        table.sort(themeNames)

        local accentPicker
        themeBox:AddDropdown("UI_ThemePreset", {
            Values = themeNames,
            Default = Library._themeName,
            Text = "Theme Preset",
            IgnoreConfig = true,
            Callback = function(v)
                Library:ApplyTheme(v)
                if accentPicker and accentPicker.SetValueSilent then
                    accentPicker:SetValueSilent(Library.Theme.Accent, 0)
                end
            end,
        })

        local accentRow = themeBox:AddLabel("Accent Color")
        accentRow:AddColorPicker("UI_AccentColor", {
            Default = Library.Theme.Accent,
            Title = "Accent Color",
            IgnoreConfig = true,
            Callback = function(col)
                Library:SetAccent(col)
            end,
        })
        accentPicker = Library.Options.UI_AccentColor

        themeBox:AddDropdown("UI_Font", {
            Values = Library.FontPresets,
            Default = Library._fontName,
            Text = "UI Font",
            IgnoreConfig = true,
            Callback = function(v)
                Library:ApplyFont(v)
            end,
        })

        themeBox:AddButton({
            Text = "Reset Preset Colors",
            Func = function()
                local preset = Library.Themes[Library._themeName]
                if preset then
                    Library:ApplyTheme(Library._themeName)
                    if accentPicker then accentPicker:SetValueSilent(preset.Accent, 0) end
                    Library:Notify({ Text = "Reset colors for " .. Library._themeName, Type = "success", Duration = 2 })
                end
            end,
        })

        local cfgBox = tab:AddRightGroupbox("Configuration")
        local cfgName = cfgBox:AddInput("UI_ConfigName", {
            Text = "Config name",
            Placeholder = "e.g. heaven",
            IgnoreConfig = true,
        })
        local cfgList = cfgBox:AddDropdown("UI_ConfigList", {
            Values = Library:ListConfigs(configFolder),
            AllowNull = true,
            Text = "Config list",
            IgnoreConfig = true,
        })
        local autoloadLabel = cfgBox:AddLabel("Autoload: " .. (Library:GetAutoload(configFolder) or "none"))

        local function RefreshList()
            cfgList:SetValues(Library:ListConfigs(configFolder))
            autoloadLabel:SetText("Autoload: " .. (Library:GetAutoload(configFolder) or "none"))
        end

        cfgBox:AddButton({
            Text = "Create",
            Primary = true,
            Func = function()
                local target = SanitizeFileName(cfgName.Value)
                if target == "" then
                    Library:Notify({ Text = "Enter a valid config name first.", Type = "warning", Duration = 2.5 })
                    return
                end
                local ok, info = Library:SaveConfig(target, configFolder)
                if ok then
                    RefreshList()
                    cfgList:SetValue(target)
                    Library:Notify({ Title = "Config Saved", Text = target .. " (" .. tostring(info) .. ")", Type = "success", Duration = 2.5 })
                end
            end,
        }):AddButton({
            Text = "Refresh",
            Func = RefreshList,
        })

        cfgBox:AddButton({
            Text = "Load",
            Func = function()
                if not cfgList.Value then
                    Library:Notify({ Text = "Select a config first.", Type = "warning", Duration = 2.2 })
                    return
                end
                local ok, res = Library:LoadConfig(cfgList.Value, configFolder)
                if ok then
                    Library:Notify({ Title = "Config Loaded", Text = cfgList.Value .. " (" .. tostring(res) .. " items)", Type = "success", Duration = 2.5 })
                else
                    Library:Notify({ Title = "Load Failed", Text = tostring(res), Type = "error", Duration = 3 })
                end
            end,
        }):AddButton({
            Text = "Overwrite",
            DoubleClick = true,
            Func = function()
                local target = SanitizeFileName(cfgList.Value or cfgName.Value)
                if target == "" then
                    Library:Notify({ Text = "Select or name a config first.", Type = "warning", Duration = 2.2 })
                    return
                end
                local ok, info = Library:SaveConfig(target, configFolder)
                if ok then
                    RefreshList()
                    Library:Notify({ Text = "Overwrote '" .. target .. "' (" .. tostring(info) .. ")", Type = "success", Duration = 2.5 })
                end
            end,
        })

        cfgBox:AddButton({
            Text = "Set Autoload",
            Func = function()
                if not cfgList.Value then
                    Library:Notify({ Text = "Select a config first.", Type = "warning", Duration = 2.2 })
                    return
                end
                Library:SetAutoload(cfgList.Value, configFolder)
                RefreshList()
                Library:Notify({ Text = "Autoload set to '" .. cfgList.Value .. "'", Type = "success", Duration = 2.5 })
            end,
        }):AddButton({
            Text = "Clear",
            Func = function()
                Library:SetAutoload("", configFolder)
                RefreshList()
                Library:Notify({ Text = "Cleared autoload config", Type = "info", Duration = 2 })
            end,
        }):AddButton({
            Text = "Delete",
            DoubleClick = true,
            Danger = true,
            Func = function()
                if not cfgList.Value then return end
                local target = cfgList.Value
                if Library:DeleteConfig(target, configFolder) then
                    RefreshList()
                    Library:Notify({ Text = "Deleted '" .. target .. "'", Type = "info", Duration = 2.2 })
                end
            end,
        })

        cfgBox:AddDivider("Import / Export")
        local transferInput = cfgBox:AddInput("UI_ConfigString", {
            Text = "Config string",
            Placeholder = "HELLION:... or JSON",
            IgnoreConfig = true,
        })
        cfgBox:AddButton({
            Text = "Export",
            Func = function()
                local str = Library:ExportConfig()
                transferInput:SetValue(str, true)
                if type(setclipboard) == "function" then
                    pcall(setclipboard, str)
                    Library:Notify({ Text = "Exported config copied to clipboard.", Type = "success", Duration = 2.5 })
                else
                    Library:Notify({ Text = "Exported config placed in text box.", Type = "info", Duration = 2.5 })
                end
            end,
        }):AddButton({
            Text = "Import",
            Func = function()
                local ok, res = Library:ImportConfig(transferInput.Value)
                if ok then
                    Library:Notify({ Title = "Import Complete", Text = "Applied " .. tostring(res) .. " settings.", Type = "success", Duration = 2.5 })
                else
                    Library:Notify({ Title = "Import Failed", Text = tostring(res), Type = "error", Duration = 3 })
                end
            end,
        })

        if opts.AutoLoadConfig ~= false then
            task.defer(function()
                if not Library.Unloaded then
                    pcall(function() Library:LoadAutoload(configFolder) end)
                    RefreshList()
                end
            end)
        end

        return tab
    end

    return Window
end

return Library
