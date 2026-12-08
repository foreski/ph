-- ====================================================================
-- PHANTOMWARE COMPATIBLE UI (Modern Edition)
-- ====================================================================
-- Copy this entire block for your loadstring
local UI = {}
local Theme = {
    Accent = Color3.fromRGB(118, 98, 230),
    AccentLight = Color3.fromRGB(148, 127, 247),
    Background = Color3.fromRGB(20, 20, 25),
    Secondary = Color3.fromRGB(30, 30, 38),
    Tertiary = Color3.fromRGB(40, 40, 50),
    Foreground = Color3.fromRGB(240, 240, 255),
    SubText = Color3.fromRGB(160, 160, 180),
    Stroke = Color3.fromRGB(60, 60, 75),
    Danger = Color3.fromRGB(235, 80, 100),
    Radius = UDim.new(0, 10),
    Font = Enum.Font.GothamMedium,
    FontBold = Enum.Font.GothamBold
}

local function Create(class, props, children)
    local inst = Instance.new(class)
    for prop, value in pairs(props) do
        (inst :: any)[prop] = value
    end
    if children then
        for _, child in ipairs(children) do
            child.Parent = inst
        end
    end
    return inst
end

local function Tween(obj, time, props, style)
    local tween = game:GetService("TweenService"):Create(
        obj,
        TweenInfo.new(time, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        props
    )
    tween:Play()
    return tween
end

local function AddCorner(parent, radius)
    if not then return end
    return Instance.new("UICorner", parent)
    parent.CornerRadius = radius or Theme.Radius
end

function UI:Init(Title, SubTitle, Size)
    local Window = {}
    Title = Title or "PhantomWARE"
    SubTitle = SubTitle or "v2.0"
    Size = Size or Vector2.new(600, 450)

    local LocalPlayer = game:GetService("Players").LocalPlayer
    local old = LocalPlayer:FindFirstChild("PhantomWARE_UI")
    if old then old:Destroy() end

    local ScreenGui = Create("ScreenGui", {
        Name = "PhantomWARE_UI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    
    local parentToUse = nil
    if gethui ~= nil then
        pcall(function() parentToUse = gethui() end)
    end
    if not parentToUse then parentToUse = LocalPlayer:WaitForChild("PlayerGui") end
    ScreenGui.Parent = parentToUse

    local Main = Create("Frame", {
        Name = "Main",
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.Background,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.fromOffset(Size.X, Size.Y),
        ClipsDescendants = true,
        Active = true,
        Parent = ScreenGui,
    }, {
        Instance.new("UIStroke", { Color = Theme.Stroke, Thickness = 1, Transparency = 0.4 }),
        Instance.new("UICorner", { CornerRadius = Theme.Radius })
    })

    local TitleBar = Create("Frame", {
        BackgroundColor3 = Theme.Secondary,
        Size = UDim2.new(1, 0, 0, 46),
        Parent = Main,
    }, {
        Instance.new("UICorner", { CornerRadius = Theme.Radius }),
        Instance.new("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 16, 0, 0),
            Size = UDim2.new(1, -140, 1, 0),
            Font = Theme.FontBold, Text = Title, TextColor3 = Theme.Foreground, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left,
        }),
        Instance.new("TextLabel", {
            BackgroundTransparency = 1, Position = UDim2.new(0, 16, 0, 22), Size = UDim2.new(1, -140, 0, 18),
            Font = Theme.Font, Text = SubTitle, TextColor3 = Theme.SubText, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
        })
    })

    -- Dragging
    local Dragging, StartPos, StartPosOffset = false, nil, nil
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            Dragging = true
            StartPos = input.Position
            StartPosOffset = Main.Position
        end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if Dragging then
            Main.Position = UDim2.new(StartPosOffset.X.Scale, StartPosOffset.X.Offset + input.Position.X - StartPos.X,
                                      StartPosOffset.Y.Scale, StartPosOffset.Y.Offset + input.Position.Y - StartPos.Y)
        end
    end)
    game:GetService("UserInputService").InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then Dragging = false end
    end)

    -- Button
    local CloseBtn = Create("TextButton", {
        BackgroundColor3 = Theme.Danger, Size = UDim2.fromOffset(24, 24),
        Position = UDim2.new(1, -16, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
        Font = Theme.FontBold, Text = "✕", TextColor3 = Theme.Background, TextSize = 14,
        Parent = TitleBar
    }, { Instance.new("UICorner", { CornerRadius = UDim.new(1,0) }) })
    CloseBtn.MouseButton1Click:Connect(function()
        Tween(Main, 0.2, { Size = Main.Size - UDim2.fromOffset(30, 30) })
        wait(0.2) ScreenGui:Destroy()
    end)

    -- Tabs Area
    local TabHolder = Create("Frame", { BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 46), Size = UDim2.new(0, 140, 1, -46), Parent = Main })
    Instance.new("UIListLayout", TabHolder).Padding = UDim.new(0, 6)
    Instance.new("UIPadding", TabHolder).PaddingTop = UDim.new(0, 8)

    local ContentFrame = Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 148, 0, 54),
        Size = UDim2.new(1, -162, 1, -66),
        CanvasSize = UDim2.new(0, 0, 0, 300),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = Main,
    }, { Instance.new("UICorner", { CornerRadius = Theme.Radius }) })
    Instance.new("UIListLayout", ContentFrame)

    -- Notify System
    local NotifContainer = Create("Frame", {
        Name = "Notifications", BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(260, 400), Parent = ScreenGui
    })
    Instance.new("UIListLayout", NotifContainer)
    Instance.new("UIPadding", NotifContainer).PaddingTop = UDim.new(0, 8)

    function Window:Notify(Title, Message, Time)
        Time = Time or 4
        local N = Create("Frame", {
            BackgroundColor3 = Theme.Secondary, Size = UDim2.new(1, 0, 0, 60), Parent = NotifContainer
        }, {
            Instance.new("UICorner", { CornerRadius = UDim.new(0, 6) }),
            Instance.new("Frame", { BackgroundColor3 = Theme.Accent, Size = UDim2.new(0, 3, 1, 0) }),
            Instance.new("TextLabel", {
                BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 8), Size = UDim2.new(1, -20, 0, 20),
                Font = Theme.FontBold, Text = Title, TextColor3 = Theme.Foreground, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left
            }),
            Instance.new("TextLabel", {
                BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 30), Size = UDim2.new(1, -20, 0, 24),
                Font = Theme.Font, Text = Message or "", TextColor3 = Theme.SubText, TextSize = 12,
            })
        })
        Tween(N, 0.3, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Back)
        task.delay(Time, function()
            Tween(N, 0.3, { Position = UDim2.new(1, 50, 0, 0) })
            wait(0.35) N:Destroy()
        end)
    end

    function Window:Destroy() ScreenGui:Destroy() end

    function Window:CreateTab(Name, Icon)
        local Tab = {}
        local TabBtn = Create("TextButton", {
            BackgroundColor3 = Theme.Tertiary, Size = UDim2.new(1, -8, 0, 34),
            Font = Theme.Font, Text = (Icon or "") .. " " .. (Name or "Tab"),
            TextColor3 = Theme.SubText, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
            Parent = TabHolder
        }, {
            Instance.new("UICorner", { CornerRadius = Theme.Radius }),
            Instance.new("UIPadding", { PaddingLeft = UDim.new(0, 12) }),
            Instance.new("Frame", {
                Name = "Indicator", BackgroundColor3 = Theme.Accent, Size = UDim2.new(0, 0, 0.55, 0),
                Position = UDim2.new(1, -3, 0.2, 0),
                Parent = TabBtn,
                Parent = TabBtn -- Correction logic in loop
            })
        })
        -- Fix Indicator Parent
        local Ind = Create("Frame", {
            BackgroundColor3 = Theme.Accent, Size = UDim2.new(0, 0, 0.55, 0), Position = UDim2.new(1, -3, 0.2, 0)
        }, { Instance.new("UICorner", { CornerRadius = UDim.new(0, 3) }) })
        Ind.Parent = TabBtn

        local ContentContainer = Create("Frame", {
            Name = "TabContent_" .. #ContentFrame:GetChildren(),
            BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), Parent = ContentFrame
        })
        Instance.new("UICorner", ContentContainer).CornerRadius = Theme.Radius
        local List = Instance.new("UIListLayout", ContentContainer).Padding = UDim.new(0, 8)
        local Pad = Instance.new("UIPadding", ContentContainer)
        Pad.PaddingLeft = UDim.new(0, 8); Pad.PaddingRight = UDim.new(0, 8); Pad.PaddingTop = UDim.new(0, 8)

        TabBtn.MouseButton1Click:Connect(function()
            for _, T in pairs(TabHolder:GetChildren()) do
                if T:IsA("TextButton") then
                    Tween(T, 0.15, { TextColor3 = Theme.SubText })
                    if T:FindFirstChild("Indicator") then Tween(T.Indicator, 0.15, { Size = UDim2.new(0, 0, 0.55, 0) }) end
                end
            end
            for _, C in pairs(ContentFrame:GetChildren()) do
                if C:IsA("Frame") and C ~= ContentFrame then
                    await Tween(C, 0.2, { Size = UDim2.new(1, 0, 0, 0) })
                end
            end
            Tween(TabBtn, 0.15, { TextColor3 = Theme.Foreground })
            Tween(Ind, 0.15, { Size = UDim2.new(0, 3, 0.55, 0) })
            Tween(ContentContainer, 0.35, { Size = UDim2.new(1, 0, 0, ContentContainer.AbsoluteContentSize.Y + 10) }, Enum.EasingStyle.Back)
        end)
        TabBtn:Click() -- Open first tab

        function Tab:CreateButton(Text, Callback)
            local Btn = Create("TextButton", {
                BackgroundColor3 = Theme.Tertiary, Size = UDim2.new(1, -10, 0, 36),
                Font = Theme.FontBold, Text = Text, TextColor3 = Theme.Foreground, TextSize = 14,
                Parent = ContentContainer, AutoButtonColor = false
            }, { Instance.new("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            Btn.MouseButton1Click:Connect(function()
                Tween(Btn, 0.15, { BackgroundColor3 = Theme.Accent })
                task.wait(0.1) pcall(Callback)
                Tween(Btn, 0.2, { BackgroundColor3 = Theme.Tertiary })
            end)
            return Btn
        end

        function Tab:CreateToggle(Text, Default, Callback)
            Default = Default or false
            local ToggleBox = Create("TextButton", {
                BackgroundColor3 = Theme.Tertiary, Size = UDim2.new(1, -10, 0, 38),
                Font = Theme.Font, Text = "", TextSize = 14,
                Parent = ContentContainer, AutoButtonColor = false
            }, {
                Instance.new("UICorner", { CornerRadius = UDim.new(0, 6) }),
                Instance.new("TextLabel", {
                    BackgroundTransparency = 1, Position = UDim2.new(0, 12, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(1, -80, 0, 20), Font = Theme.Font, Text = Text, TextColor3 = Theme.Foreground, TextSize = 14
                }),
                Instance.new("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
                    BackgroundColor3 = Theme.Stroke, Size = UDim2.fromOffset(44, 22),
                    Parent = ToggleBox
                }),
                Instance.new("Frame", {
                    AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0),
                    BackgroundColor3 = Default and Theme.Accent or Theme.Foreground,
                    Size = UDim2.fromOffset(18, 18),
                    Parent = ToggleBox
                })
            })
            local Track = ToggleBox:FindFirstChildWhichIsA("Frame")
            local Knob = ToggleBox:FindAllChildrenWithClass("Frame")[2] -- Roughly
            -- Fix specific selection:
            local Track = ToggleBox:FindFirstChildWhichIsA("Frame") -- 1st Frame
            local Knob = ToggleBox:FindChildrenWhichIsA("Frame")[2] -- 2nd Frame
            
            instance.new("UICorner", Track).CornerRadius = UDim.new(1,0)
            instance.new("UICorner", Knob).CornerRadius = UDim.new(1,0)

            local val = Default
            if val then
                Tween(Track, 0.2, { BackgroundColor3 = Theme.Accent })
                Tween(Knob, 0.2, { BackgroundColor3 = Theme.AccentLight, Position = UDim2.new(1, -20, 0.5, 0) })
            end
            
            ToggleBox.MouseButton1Click:Connect(function()
                val = not val
                if val then
                    Tween(Track, 0.2, { BackgroundColor3 = Theme.Accent })
                    Tween(Knob, 0.2, { BackgroundColor3 = Theme.AccentLight, Position = UDim2.new(1, -20, 0.5, 0) })
                else
                    Tween(Track, 0.2, { BackgroundColor3 = Theme.Stroke })
                    Tween(Knob, 0.2, { BackgroundColor3 = Theme.Foreground, Position = UDim2.new(0, 2, 0.5, 0) })
                end
                pcall(Callback, val)
            end)

            function ToggleBox.SetState(bool) val = bool; ToggleBox:Click() end
            function ToggleBox.GetState() return val end
            return ToggleBox
        end

        function Tab:CreateSlider(Text, Min, Max, Default, Callback)
            Min = Min or 0; Max = Max or 100; Default = Default or 50
            local SliderBox = Create("Frame", { BackgroundColor3 = Theme.Tertiary, Size = UDim2.new(1, -10, 0, 50), Parent = ContentContainer }, {
                Instance.new("UICorner", { CornerRadius = UDim.new(0, 6) }),
                Instance.new("TextLabel", { BackgroundTransparency = 1, Position = UDim2.new(0, 12, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(1, -60, 0, 20), Font = Theme.Font, Text = Text, TextColor3 = Theme.Foreground, TextSize = 14 }),
                Instance.new("TextLabel", { BackgroundTransparency = 1, Position = UDim2.new(1, -30, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(20, 20), Font = Theme.FontBold, Text = Default, TextColor3 = Theme.AccentLight, TextSize = 14, Parent = SliderBox }),
                Instance.new("Frame", { BackgroundColor3 = Theme.Stroke, Position = UDim2.new(0, 12, 0, 46), Size = UDim2.new(1, -24, 0, 4), Parent = SliderBox }),
                Instance.new("Frame", { BackgroundColor3 = Theme.Accent, Size = UDim2.new((Default - Min) / (Max - Min), 1), ClippChildren = true , Parent = SliderBox }),
                Instance.new("Frame", { BackgroundColor3 = Theme.Foreground, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new((Default - Min) / (Max - Min), 0.5, 0.5), Size = UDim2.fromOffset(10, 10), Parent = SliderBox })
            })
            
            local Track = SliderBox:FindChildrenWhichIsA("Frame")[1] -- 1st Frame is Track
            local Fill = SliderBox:FindChildrenWhichIsA("Frame")[2] -- 2nd Frame is Fill
            local Knob = SliderBox:FindChildrenWhichIsA("Frame")[3] -- 3rd Frame is Knob
            local ValLbl = SliderBox:FindChildrenWhichIsA("TextLabel")[1]

            local dragging = false
            local function SetValue(X)
                local rel = math.clamp((X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
                local Val = math.floor(Min + (Max - Min) * rel)
                Fill.Size = UDim2.new(rel, 0, 1, 0)
                Knob.Position = UDim2.new(rel, 0, 0.5, 0)
                ValLbl.Text = tostring(Val)
                pcall(Callback, Val)
            end

            Track.InputBegan:Connect(function(Input) if Input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; SetValue(Input.Position.X) end end)
            game:GetService("UserInputService").InputChanged:Connect(function(Input) if dragging then SetValue(Input.Position.X) end end)
            game:GetService("UserInputService").InputEnded:Connect(function(Input) if Input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
            return SliderBox
        end

        function Tab:CreateDropdown(Text, Options, Default, Callback)
            local DropBox = Create("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(120, 30), BackgroundColor3 = Theme.Secondary, Font = Theme.Font, Text = Default or (Options[1] or "Select"), TextColor3 = Theme.SubText, TextSize = 12, Parent = ContentContainer }, {
                Instance.new("UICorner", { CornerRadius = UDim.new(0, 6) }),
                Instance.new("TextLabel", { BackgroundTransparency = 1, Position = UDim2.new(0, 12, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(1, -140, 0, 20), Font = Theme.Font, Text = Text, TextColor3 = Theme.Foreground, TextSize = 14 })
            })
            local Open = false; local List = nil
            DropBox.MouseButton1Click:Connect(function()
                Open = not Open
                if Open then
                    List = Create("Frame", { BackgroundColor3 = Theme.Secondary, Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(1, -20, 0, #Options * 28), BorderSizePixel = 0, Parent = DropBox }, { Instance.new("UICorner", { CornerRadius = UDim.new(0, 4) }) })
                    Instance.new("UIListLayout", List), Instance.new("UIPadding", List).PaddingTop = UDim.new(0, 4)
                    for _, Opt in pairs(Options) do
                        local OptBtn = Create("TextButton", { BackgroundColor3 = Theme.Tertiary, Size = UDim2.new(1, -8, 0, 24), Font = Theme.Font, Text = Opt, TextColor3 = Opt == Default and Theme.AccentLight or Theme.Foreground, TextSize = 12, Parent = List }, { Instance.new("UICorner", { CornerRadius = UDim.new(0, 3) }) })
                        OptBtn.MouseButton1Click:Connect(function()
                            DropBox.Text = Opt; DropBox.TextColor3 = Theme.SubText; pcall(Callback, Opt); Open = false; List:Destroy()
                        end)
                    end
                else
                    if List then List:Destroy() end
                end
            end)
            return DropBox
        end

        function Tab:CreateKeybind(Text, Default, Callback)
            Default = Default or Enum.KeyCode.LeftControl
            local KeyBox = Create("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(100, 30), BackgroundColor3 = Theme.Secondary, Font = Theme.FontBold, Text = Default.Name, TextColor3 = Theme.AccentLight, TextSize = 12, Parent = ContentContainer }, {
                Instance.new("UICorner", { CornerRadius = UDim.new(0, 6) }),
                Instance.new("TextLabel", { BackgroundTransparency = 1, Position = UDim2.new(0, 12, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(1, -120, 0, 20), Font = Theme.Font, Text = Text, TextColor3 = Theme.Foreground, TextSize = 14 })
            })
            KeyBox.MouseButton1Click:Connect(function()
                KeyBox.Text = "Wait..."
                local Conn = game:GetService("UserInputService").InputBegan:Connect(function(Input)
                    if Input.KeyCode ~= Enum.KeyCode.Unknown then
                        KeyBox.Text = Input.KeyCode.Name; pcall(Callback, Input.KeyCode); Conn:Disconnect()
                    end
                end)
            end)
            return KeyBox
        end
        
        -- Aliases for older compat
        function Tab:Toggle(...) return Tab:CreateToggle(...) end
        function Tab:Button(...) return Tab:CreateButton(...) end
        function Tab:Slider(...) return Tab:CreateSlider(...) end
        function Tab:Dropdown(...) return Tab:CreateDropdown(...) end

        return Tab
    end

    return Window
end

return UI
