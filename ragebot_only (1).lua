if not LPH_OBFUSCATED then
    loadstring([[function LPH_NO_VIRTUALIZE(f) return f end]])()
end

local __Library=(function()
do 

    if getgenv().Library and getgenv().Library.Exit then
        getgenv().Library:Exit()
    end

    local cloneref = cloneref or function(Object) return Object end

    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local HttpService = game:GetService("HttpService")
    local TweenService = game:GetService("TweenService")
    local GuiService = game:GetService("GuiService")
    local CoreGui = cloneref(game:GetService("CoreGui"))

    local gethui = gethui or function() return CoreGui end

    local LocalPlayer = Players.LocalPlayer
    local IsMobile = UserInputService.TouchEnabled or false
    local GuiInset = GuiService:GetGuiInset().Y
    local Mouse = cloneref(LocalPlayer:GetMouse())

    Library = {
        Flags = { },
        MenuKeybind = tostring(Enum.KeyCode.RightShift),

        Directory = "Eteritum",
        Folders = {
            Assets = "/Assets",
            Configs = "/Configs",
            CustomWraps = "/customwrap",
            CustomCharms = "/customcharm"
        },

        FontSize = 12,

        Animation = {
            Time = 0.3,
            Style = "Exponential",
            Direction = "Out"
        },

        ZIndexOrder = {
            ["OptionHolder"] = 4,
            ["KeybindWindow"] = 4, -- burp
            ["ColorpickerWindow"] = 6
        },

        Theme = nil,

        Threads = { },
        Connections = { },
        SetFlags = { },

        ThemingStuff = { },
        ThemeMap = { },

        OpenFrames = { },

        Holder = nil,
        UnusedHolder = nil,

        Font = nil,
        BoldFont = nil,
    }

    do
        Library.__index = Library

        local Flags = Library.Flags
        local SetFlags = Library.SetFlags
        local ConfigsFolder = Library.Directory .. Library.Folders.Configs .. "/"
        local ConfigSelected
        local ConfigName

        local Keys = {
            ["Unknown"]           = "Unknown",
            ["Backspace"]         = "Back",
            ["Tab"]               = "Tab",
            ["Clear"]             = "Clear",
            ["Return"]            = "Return",
            ["Pause"]             = "Pause",
            ["Escape"]            = "Escape",
            ["Space"]             = "Space",
            ["QuotedDouble"]      = '"',
            ["Hash"]              = "#",
            ["Dollar"]            = "$",
            ["Percent"]           = "%",
            ["Ampersand"]         = "&",
            ["Quote"]             = "'",
            ["LeftParenthesis"]   = "(",
            ["RightParenthesis"]  = " )",
            ["Asterisk"]          = "*",
            ["Plus"]              = "+",
            ["Comma"]             = ",",
            ["Minus"]             = "-",
            ["Period"]            = ".",
            ["Slash"]             = "`",
            ["Three"]             = "3",
            ["Seven"]             = "7",
            ["Eight"]             = "8",
            ["Colon"]             = ":",
            ["Semicolon"]         = ";",
            ["LessThan"]          = "<",
            ["GreaterThan"]       = ">",
            ["Question"]          = "?",
            ["Equals"]            = "=",
            ["At"]                = "@",
            ["LeftBracket"]       = "LeftBracket",
            ["RightBracket"]      = "RightBracked",
            ["BackSlash"]         = "BackSlash",
            ["Caret"]             = "^",
            ["Underscore"]        = "_",
            ["Backquote"]         = "`",
            ["LeftCurly"]         = "{",
            ["Pipe"]              = "|",
            ["RightCurly"]        = "}",
            ["Tilde"]             = "~",
            ["Delete"]            = "Delete",
            ["End"]               = "End",
            ["KeypadZero"]        = "Keypad0",
            ["KeypadOne"]         = "Keypad1",
            ["KeypadTwo"]         = "Keypad2",
            ["KeypadThree"]       = "Keypad3",
            ["KeypadFour"]        = "Keypad4",
            ["KeypadFive"]        = "Keypad5",
            ["KeypadSix"]         = "Keypad6",
            ["KeypadSeven"]       = "Keypad7",
            ["KeypadEight"]       = "Keypad8",
            ["KeypadNine"]        = "Keypad9",
            ["KeypadPeriod"]      = "KeypadP",
            ["KeypadDivide"]      = "KeypadD",
            ["KeypadMultiply"]    = "KeypadM",
            ["KeypadMinus"]       = "KeypadM",
            ["KeypadPlus"]        = "KeypadP",
            ["KeypadEnter"]       = "KeypadE",
            ["KeypadEquals"]      = "KeypadE",
            ["Insert"]            = "Insert",
            ["Home"]              = "Home",
            ["PageUp"]            = "PageUp",
            ["PageDown"]          = "PageDown",
            ["RightShift"]        = "RightShift",
            ["LeftShift"]         = "LeftShift",
            ["RightControl"]      = "RightControl",
            ["LeftControl"]       = "LeftControl",
            ["LeftAlt"]           = "LeftAlt",
            ["RightAlt"]          = "RightAlt"
        }

        if not isfolder(Library.Directory) then
            makefolder(Library.Directory)
        end

        for _, Folder in Library.Folders do
            if not isfolder(Library.Directory .. Folder) then
                makefolder(Library.Directory .. Folder)
            end
        end

        local Themes = {
            ["Preset"] = {
                ["Background"] = Color3.fromRGB(23, 23, 23),
                ["Inline"] = Color3.fromRGB(22, 22, 22),
                ["Content"] = Color3.fromRGB(21, 21, 21),
                ["Text"] = Color3.fromRGB(200, 200, 200),
                ["TextOutline"] = Color3.fromRGB(23, 23, 23),
                ["Outline 1"] = Color3.fromRGB(35, 35, 35),
                ["Outline 2"] = Color3.fromRGB(30, 30, 30),
                ["Outline 3"] = Color3.fromRGB(15, 15, 15),
                ["Outline 4"] = Color3.fromRGB(10, 10, 10),
                ["Inactive Text"] = Color3.fromRGB(135, 135, 135),
                ["Accent"] = Color3.fromRGB(126, 192, 255), -- 126, 192, 255
                ["Glow"] = Color3.fromRGB(126, 192, 255),
                ["Hovered Element"] = Color3.fromRGB(35, 35, 35),
            }
        }

        Library.Theme = Themes.Preset

        local CustomFont = { } do
            function CustomFont:New(Name, Weight, Style, Data)
                if not isfile(Data.Id) then
                    writefile(Data.Id, game:HttpGet(Data.Url))
                end

                local Data = {
                    name = Name,
                    faces = {
                        {
                            name = Name,
                            weight = Weight,
                            style = Style,
                            assetId = getcustomasset(Data.Id)
                        }
                    }
                }

                local FontPath = Library.Directory .. Library.Folders.Assets .. "/" .. Name .. ".font"
                writefile(FontPath, HttpService:JSONEncode(Data))
                return Font.new(getcustomasset(FontPath))
            end

            Library.Font = CustomFont:New("WindowsXPTAHOMA", 400, "Regular", {
                Id = "WindowsXPTAHOMA",
                Url = "https://github.com/sametexe001/luas/raw/refs/heads/main/fonts/windows-xp-tahoma.ttf"
            })

            Library.BoldFont = CustomFont:New("Tahoma8PTBOLD", 400, "Regular", {
                Id = "Tahoma8PTBOLD",
                Url = "https://github.com/sametexe001/luas/raw/refs/heads/main/fonts/TAHOMA-8PT-BOLD-WINDOWS-XP.TTF"
            })
        end

        Library.Exit = function(Self)
            for _, Connection in Library.Connections do
                Connection:Disconnect()
            end

            for _, Thread in Library.Threads do
                coroutine.close(Thread)
            end

            if Self.Holder then
                Self.Holder.Instance:Destroy()
            end

            if Self.UnusedHolder then
                Self.UnusedHolder.Instance:Destroy()
            end

            Library = nil
            getgenv().Library = nil
        end

        Library.Create = function(Self, Class, Properties)
            local Data = {
                Class = Class,
                Properties = Properties,
                Instance = Instance.new(Class)
            }

            for Index, Property in Properties do
                if Property == "FontFace" then
                    Data.Instance[Property] = Library.Font
                elseif Property == "TextSize" then
                    Data.Instance[Property] = Library.FontSize
                elseif Property == "Name" then
                    Data.Instance[Property] = "\0"
                elseif Class == "TextButton" and Property == "AutoButtonColor" then
                    Data.Instance[Property] = false
                elseif Class == "TextButton" and Property == "Text" then
                    Data.Instance[Property] = ""
                else
                    Data.Instance[Index] = Property
                end
            end

            if Class == "UIStroke" and Properties.Color == nil then
                local Outline = Library.Theme.TextOutline or Library.Theme.Text

                if Outline then
                    Data.Instance.Color = Outline
                end

                local ThemeData = {
                    Item = Data.Instance,
                    Properties = { Color = 'TextOutline' }
                }

                table.insert(Library.ThemingStuff, ThemeData)
                Library.ThemeMap[Data.Instance] = ThemeData
            end

            return setmetatable(Data, Library)
        end

        Library.Thread = function(Self, Function)
            local NewThread = coroutine.create(Function)

            coroutine.wrap(function()
                coroutine.resume(NewThread)
            end)()

            table.insert(Library.Threads, NewThread)
            return NewThread
        end

        Library.Connect = function(Self, Signal, Callback)
            local Connection

            if Self.Instance then
                if Self.Instance[Signal] then
                    if IsMobile and Signal == "MouseButton1Down" then
                        Connection = Self.Instance.InputBegan:Connect(function(Input)
                            if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                                Callback(Input)
                            end
                        end)

                        return
                    end

                    Connection = Self.Instance[Signal]:Connect(Callback)
                else
                    Connection = Signal:Connect(Callback)
                end
            else
                Connection = Signal:Connect(Callback)
            end

            table.insert(Library.Connections, Connection)
            return Connection
        end

        Library.Tween = function(Self, Properties, Info, IsRawItem)
            local Object = Self.Instance or IsRawItem
            local EasingStyle = Enum.EasingStyle.Linear
            local EasingDirection = Enum.EasingDirection.Out

            if Library.Animation.Style == 'Quad' then
                EasingStyle = Enum.EasingStyle.Quad
            elseif Library.Animation.Style == 'Quart' then
                EasingStyle = Enum.EasingStyle.Quart
            elseif Library.Animation.Style == 'Cubic' then
                EasingStyle = Enum.EasingStyle.Cubic
            elseif Library.Animation.Style == 'Back' then
                EasingStyle = Enum.EasingStyle.Back
            elseif Library.Animation.Style == 'Bounce' then
                EasingStyle = Enum.EasingStyle.Bounce
            elseif Library.Animation.Style == 'Circular' then
                EasingStyle = Enum.EasingStyle.Circular
            elseif Library.Animation.Style == 'Elastic' then
                EasingStyle = Enum.EasingStyle.Elastic
            elseif Library.Animation.Style == 'Exponential' then
                EasingStyle = Enum.EasingStyle.Exponential
            elseif Library.Animation.Style == 'Sine' then
                EasingStyle = Enum.EasingStyle.Sine
            elseif Library.Animation.Style == 'Quint' then
                EasingStyle = Enum.EasingStyle.Quint
            end

            if Library.Animation.Direction == 'In' then
                EasingDirection = Enum.EasingDirection.In
            elseif Library.Animation.Direction == 'InOut' then
                EasingDirection = Enum.EasingDirection.InOut
            end

            Info = Info or TweenInfo.new(Library.Animation.Time, EasingStyle, EasingDirection)

            if not Object then
                return
            end

            local NewTween = TweenService:Create(Object, Info, Properties)
            NewTween:Play()

            if Object:IsA("TextLabel") then
                local Stroke = Object:FindFirstChildOfClass("UIStroke")

                if Stroke and Properties.TextTransparency then
                    TweenService:Create(Stroke, Info, {
                        Transparency = Properties.TextTransparency
                    }):Play()
                end
            end

            return NewTween
        end

        Library.GetTweenProperty = function(Self, IsRawItem)
            local Object = Self.Instance or IsRawItem

            if not Object then
                return { }
            end

            if Object:IsA("Frame") then
                return { "BackgroundTransparency" }
            elseif Object:IsA("TextLabel") or Object:IsA("TextButton") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
                return { "BackgroundTransparency", "ImageTransparency" }
            elseif Object:IsA("ScrollingFrame") then
                return { "BackgroundTransparency", "ScrollBarImageTransparency" }
            elseif Object:IsA("TextBox") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Object:IsA("UIStroke") then
                return { "Transparency" }
            end

            return { }
        end

        Library.DragLockCount = 0

        Library.SetDragLock = function(Self, Locked)
            if Locked then
                Library.DragLockCount = Library.DragLockCount + 1

                if not Library.DragLock and Library.Holder and Library.Holder.Instance then
                    local DragLockFrame = Instance.new('Frame')
                    DragLockFrame.Name = '\0'
                    DragLockFrame.BackgroundColor3 = Color3.new(0, 0, 0)
                    DragLockFrame.BackgroundTransparency = 1
                    DragLockFrame.BorderSizePixel = 0
                    DragLockFrame.Size = UDim2.fromScale(1, 1)
                    DragLockFrame.Active = true
                    DragLockFrame.Visible = false
                    DragLockFrame.Parent = Library.Holder.Instance
                    Library.DragLock = DragLockFrame
                end

                if Library.DragLock then
                    Library.DragLock.ZIndex = 2147483000
                    Library.DragLock.Visible = true
                end
            else
                Library.DragLockCount = math.max(0, Library.DragLockCount - 1)

                if Library.DragLockCount == 0 and Library.DragLock then
                    Library.DragLock.Visible = false
                end
            end
        end

        Library:Connect(UserInputService.InputEnded, LPH_NO_VIRTUALIZE(function(Input)
            if Input.UserInputType ~= Enum.UserInputType.Touch and Input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                return
            end

            if Library.DragLockCount <= 0 then
                return
            end

            Library.DragLockCount = 0

            if Library.DragLock then
                Library.DragLock.Visible = false
            end
        end))

        Library.IsOverControl = LPH_NO_VIRTUALIZE(function(Self, Input)
            if not Library.Holder or not Library.Holder.Instance then
                return false
            end

            local Position = Vector2.new(Input.Position.X, Input.Position.Y)

            for _, Object in Library.Holder.Instance:GetDescendants() do
                if Object:IsA("GuiButton") or Object:IsA("TextBox") then
                    local ObjectPosition = Object.AbsolutePosition
                    local ObjectSize = Object.AbsoluteSize

                    if ObjectSize.X > 0 and ObjectSize.Y > 0 and Position.X >= ObjectPosition.X and Position.X <= ObjectPosition.X + ObjectSize.X and Position.Y >= ObjectPosition.Y and Position.Y <= ObjectPosition.Y + ObjectSize.Y then
                        local FullyVisible = true
                        local Current = Object

                        while Current and Current ~= Library.Holder.Instance do
                            if Current:IsA("GuiObject") and not Current.Visible then
                                FullyVisible = false
                                break
                            end

                            Current = Current.Parent
                        end

                        if FullyVisible then
                            return true
                        end
                    end
                end
            end

            return false
        end)

        Library.LockedResting = { }

        Library.Fade = function(Self, Property, Visibility, IsRawItem)
            local Object = Self.Instance or IsRawItem

            if not Object then
                return
            end

            local RestingKey = 'Resting' .. Property
            local TokenKey = 'Fading' .. Property
            local CurrentValue = Object[Property]
            local Target

            if Visibility then
                Target = Object:GetAttribute(RestingKey) or CurrentValue
                Object:SetAttribute(RestingKey, Target)
                Object[Property] = 1
            else
                Target = 1

                if not Object:GetAttribute(RestingKey) then
                    Object:SetAttribute(RestingKey, CurrentValue)
                end
            end

            local Token = (Object:GetAttribute(TokenKey) or 0) + 1
            Object:SetAttribute(TokenKey, Token)

            local NewTween = Library:Tween({
                [Property] = Target
            }, nil, Object)

            Library:Connect(NewTween.Completed, function()
                if Object:GetAttribute(TokenKey) ~= Token then
                    return
                end

                if Visibility then
                    Object[Property] = Target
                else
                    task.wait()

                    if Object:GetAttribute(TokenKey) == Token then
                        Object[Property] = Object:GetAttribute(RestingKey) or CurrentValue
                    end
                end
            end)

            return NewTween
        end

        Library.FadeDescendants = function(Self, Visibility, Callback)
            if Visibility then
                Self.Instance.Visible = true
            end

            local NewTween

            if not Self.Instance then
                return NewTween
            end

            local Children = Self.Instance:GetDescendants()
            table.insert(Children, Self.Instance)

            for _, Child in Children do
                local TransparencyProperty = Library:GetTweenProperty(Child)

                if TransparencyProperty then
                    if type(TransparencyProperty) == "table" then
                        for _, Property in TransparencyProperty do
                            NewTween = Library:Fade(Property, Visibility, Child)
                        end
                    else
                        NewTween = Library:Fade(TransparencyProperty, Visibility, Child)
                    end
                end
            end

            Library:Connect(NewTween.Completed, function()
                if Callback and type(Callback) == "function" then
                    Callback()
                end

                Self.Instance.Visible = Visibility
            end)
        end

        Library:Connect(UserInputService.InputChanged, function(Input)
            if Input.UserInputType ~= Enum.UserInputType.MouseWheel then
                return
            end

            local Holder = Library.Holder

            if not Holder then
                return
            end

            local Gui = Holder.Instance

            while Gui and not Gui:IsA('ScreenGui') do
                Gui = Gui.Parent
            end

            if not Gui then
                return
            end

            local MouseLocation = UserInputService:GetMouseLocation();
            local MousePosition = Vector2.new(MouseLocation.X, MouseLocation.Y - (Gui.IgnoreGuiInset and 0 or GuiInset));

            for _, Object in Gui:GetGuiObjectsAtPosition(MousePosition.X, MousePosition.Y) do
                if Object:IsA('ScrollingFrame') then
                    local HorizontalOverflow = Object.AbsoluteCanvasSize.X - Object.AbsoluteSize.X;

                    if HorizontalOverflow > 4 then
                        local Step = -Input.Position.Z * 50;
                        Object.CanvasPosition = Vector2.new(math.clamp(Object.CanvasPosition.X + Step, 0, HorizontalOverflow), Object.CanvasPosition.Y);
                    end

                    break
                end
            end
        end)

        Library.WireMultiDrag = function(Self, Multi)
            for _, Tab in Multi.Sections do
                if not Tab.MultiDragWired then
                    Tab.MultiDragWired = true

                    if not Tab.FromNetic then
                        continue
                    end

                    do
                        local PendingInput = nil

                        Tab.MakeDraggable = function() end

                        Library:Connect(Tab.Items['Inactive'].Instance.InputBegan, function(Input)
                            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end

                            Tab:Turn()
                            PendingInput = Input
                        end)

                        Library:Connect(UserInputService.InputChanged, LPH_NO_VIRTUALIZE(function(Input)
                            if not PendingInput then
                                return
                            end

                            if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end

                            if (Vector2.new(Input.Position.X, Input.Position.Y) - Vector2.new(PendingInput.Position.X, PendingInput.Position.Y)).Magnitude > 8 then
                                PendingInput = nil

                                local Float = Tab:TearOff()

                                if Float then
                                    local Starter = Library.DragStarters and Library.DragStarters[Float.Items['Text'].Instance]

                                    if Starter then
                                        Starter(Input, Vector2.new(0, 10), true)
                                    end
                                end
                            end
                        end))

                        Library:Connect(UserInputService.InputEnded, function(Input)
                            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                                PendingInput = nil
                            end
                        end)
                    end
                end
            end
        end

        Library.MakeDraggable = function(Self, Handle, BlockMarked, DragParents, MultiTargets, Page, DragGuard)
            if not Self.Instance then
                return
            end

            local Gui = Self.Instance
            local DragHandle = Handle and (Handle.Instance or Handle) or Gui

            if IsMobile then
                if Gui:IsA('GuiObject') then
                    Gui.Active = true
                end

                if DragHandle ~= Gui and DragHandle:IsA('GuiObject') then
                    DragHandle.Active = true
                end
            end

            local Dragging = false
            local DragStart
            local DragOffset
            local TargetPosition
            local DragConnection
            local StartSize
            local OriginalSize
            local OriginalParent
            local CurrentParent
            local Placeholder
            local Preview
            local DropPosition
            local MultiHover
            local PreviewTab
            local PreviewTabName
            local DragSourceContent
            local SlotIndex
            local PushSpacer

            local IsBlocked = function(Input)
                if not BlockMarked then
                    return false
                end

                for _, Object in Library.Holder.Instance:GetDescendants() do
                    if Object:GetAttribute('DragBlock') then
                        local Position = Object.AbsolutePosition
                        local Size = Object.AbsoluteSize
                        if Input.Position.X >= Position.X and Input.Position.X <= Position.X + Size.X and Input.Position.Y >= Position.Y and Input.Position.Y <= Position.Y + Size.Y then
                            return true
                        end
                    end
                end

                return false
            end

            local HidePreviewTab = function()
                if PreviewTab then
                    PreviewTab:Destroy()
                    PreviewTab = nil
                end
            end

            local ShowPreviewTab = function(Multi)
                local TabBar = Multi.Items and Multi.Items['Sections'] and Multi.Items['Sections'].Instance

                if not TabBar then
                    return
                end

                if not PreviewTab then
                    PreviewTab = Instance.new('TextButton')
                    PreviewTab.Name = '\0'
                    PreviewTab.AutoButtonColor = false
                    PreviewTab.Text = ''
                    PreviewTab.BorderSizePixel = 0
                    PreviewTab.BackgroundColor3 = Library.Theme['Accent']
                    PreviewTab.BackgroundTransparency = 0.55
                    PreviewTab.Size = UDim2.new(0, 0, 1, 0)
                    PreviewTab.AutomaticSize = Enum.AutomaticSize.X
                    PreviewTab.LayoutOrder = 1000000

                    local Padding = Instance.new('UIPadding')
                    Padding.PaddingLeft = UDim.new(0, 7)
                    Padding.PaddingRight = UDim.new(0, 7)
                    Padding.Parent = PreviewTab

                    local Label = Instance.new('TextLabel')
                    Label.BackgroundTransparency = 1
                    Label.AnchorPoint = Vector2.new(0, 0.5)
                    Label.Position = UDim2.new(0, 0, 0.5, 1)
                    Label.Size = UDim2.new(0, 0, 0, 15)
                    Label.AutomaticSize = Enum.AutomaticSize.X
                    Label.TextSize = Library.FontSize
                    Label.FontFace = Library.Font
                    Label.TextColor3 = Library.Theme['Text']
                    Label.Parent = PreviewTab
                end

                if PreviewTab.Parent ~= TabBar then
                    PreviewTab.Parent = TabBar
                end

                local Label = PreviewTab:FindFirstChildOfClass('TextLabel')
                if Label then
                    Label.Text = PreviewTabName or 'Section'
                end

                PreviewTab.Visible = true
            end

            local UpdatePushSpacer = LPH_NO_VIRTUALIZE(function(Parent, InsertIndex)
                if not PushSpacer then
                    return
                end

                if PushSpacer.Parent ~= Parent then
                    PushSpacer.Parent = Parent
                end

                local Children = { }

                for _, Child in Parent:GetChildren() do
                    if Child:IsA('GuiObject') and Child ~= Gui and Child ~= Preview and Child ~= PushSpacer then
                        table.insert(Children, Child)
                    end
                end

                table.sort(Children, function(First, Second)
                    return First.AbsolutePosition.Y < Second.AbsolutePosition.Y
                end)

                for Index, Child in Children do
                    if Index < InsertIndex then
                        Child.LayoutOrder = Index
                    else
                        Child.LayoutOrder = Index + 1
                    end
                end

                PushSpacer.LayoutOrder = InsertIndex
                PushSpacer.Visible = true
            end)

            local GetMultiAt = LPH_NO_VIRTUALIZE(function(Input)
                if not MultiTargets then
                    return nil
                end

                for _, Multi in MultiTargets do
                    local MultiGui = Multi and Multi.Items and Multi.Items['MultiSection'] and Multi.Items['MultiSection'].Instance

                    if MultiGui and MultiGui.Parent and MultiGui.Visible and MultiGui ~= Gui and not MultiGui:IsDescendantOf(Gui) and not Gui:IsDescendantOf(MultiGui) then
                        local Position = MultiGui.AbsolutePosition
                        local Size = MultiGui.AbsoluteSize

                        if Input.Position.X >= Position.X - 6 and Input.Position.X <= Position.X + Size.X + 6 and Input.Position.Y >= Position.Y - 6 and Input.Position.Y <= Position.Y + Size.Y + 6 then
                            return Multi
                        end
                    end
                end

                return nil
            end)

            local LastLayoutInput
            local LastLayoutAt = 0
            local Move = LPH_NO_VIRTUALIZE(function(Input)
                if BlockMarked and Library and Library.DraggingSection then
                    return
                end

                if not DragOffset then
                    Dragging = false

                    if DragConnection then
                        DragConnection:Disconnect()
                        DragConnection = nil
                    end

                    return
                end

                local HolderPosition = Library.Holder.Instance.AbsolutePosition
                TargetPosition = UDim2.fromOffset(Input.Position.X - HolderPosition.X - DragOffset.X, Input.Position.Y - HolderPosition.Y - DragOffset.Y)

                if Dragging and Gui and Gui.Parent == Library.Holder.Instance then
                    local ScreenSize = Library.Holder.Instance.AbsoluteSize
                    local GuiSize = Gui.AbsoluteSize

                    if ScreenSize.X > 0 and ScreenSize.Y > 0 and GuiSize.X > 0 and GuiSize.Y > 0 then
                        local ClampedX = math.clamp(TargetPosition.X.Offset, 4, math.max(4, ScreenSize.X - GuiSize.X - 4))
                        local ClampedY = math.clamp(TargetPosition.Y.Offset, 4, math.max(4, ScreenSize.Y - GuiSize.Y - 4))

                        TargetPosition = UDim2.fromOffset(ClampedX, ClampedY)
                    end
                end

                local CurrentInput = Vector2.new(Input.Position.X, Input.Position.Y)
                local SinceLayout = os.clock() - LastLayoutAt
                if LastLayoutInput and SinceLayout < (1 / 30) and (CurrentInput - LastLayoutInput).Magnitude < 6 then
                    return
                end

                LastLayoutInput = CurrentInput
                LastLayoutAt = os.clock()

                if DragParents then
                    for _, Parent in DragParents do
                        local Position = Parent.AbsolutePosition
                        local Size = Parent.AbsoluteSize
                        if Input.Position.X >= Position.X and Input.Position.X <= Position.X + Size.X and Input.Position.Y >= Position.Y and Input.Position.Y <= Position.Y + Size.Y then
                            CurrentParent = Parent
                            if Preview then
                                Preview.Parent = Library.Holder.Instance
                            end
                            break
                        end
                    end
                end

                if MultiTargets and DragSourceContent then
                    MultiHover = GetMultiAt(Input)

                    if MultiHover then
                        if Preview then
                            Preview.Visible = false
                        end

                        if PushSpacer then
                            PushSpacer.Visible = false
                        end

                        DropPosition = nil
                        ShowPreviewTab(MultiHover)
                        return
                    end

                    HidePreviewTab()
                end

                if not Preview then
                    if PushSpacer then
                        PushSpacer.Visible = false
                    end

                    return
                end

                Preview.Visible = false
                DropPosition = nil
                SlotIndex = nil
                local Parent = CurrentParent or OriginalParent
                local Slots = { }
                local SlotGap = 8
                local SpacerTop = nil
                local SpacerHeight = nil

                for _, Child in Parent:GetChildren() do
                    if Child:IsA('UIListLayout') then
                        SlotGap = Child.Padding.Offset
                        break
                    end
                end

                if PushSpacer and PushSpacer.Visible and PushSpacer.Parent == Parent then
                    SpacerTop = PushSpacer.AbsolutePosition.Y
                    SpacerHeight = PushSpacer.AbsoluteSize.Y
                end

                for _, Target in Parent:GetChildren() do
                    if Target:IsA("GuiObject") and Target.Visible and Target ~= Gui and Target ~= Preview and Target:GetAttribute('DragBlock') then
                        local SlotY = Target.AbsolutePosition.Y

                        if SpacerTop and SlotY > SpacerTop + SpacerHeight then
                            SlotY = SlotY - StartSize.Y - SlotGap
                        end

                        table.insert(Slots, { X = Target.AbsolutePosition.X, Y = SlotY, Height = Target.AbsoluteSize.Y })
                    end
                end

                if #Slots > 0 then
                    table.sort(Slots, function(First, Second)
                        return First.Y < Second.Y
                    end)

                    local InsertIndex = #Slots + 1
                    local MouseY = Input.Position.Y

                    if SpacerTop and MouseY > SpacerTop + SpacerHeight then
                        MouseY = MouseY - StartSize.Y - SlotGap
                    end

                    for Index, Target in Slots do
                        if MouseY < Target.Y + Target.Height * 0.5 then
                            InsertIndex = Index
                            break
                        end
                    end

                    SlotIndex = InsertIndex

                    local PreviewPos

                    if InsertIndex > #Slots then
                        local Last = Slots[#Slots]
                        PreviewPos = Vector2.new(Last.X, Last.Y + Last.Height + SlotGap)
                    else
                        local Target = Slots[InsertIndex]
                        PreviewPos = Vector2.new(Target.X, Target.Y)
                    end

                    local HolderPosition = Library.Holder.Instance.AbsolutePosition
                    DropPosition = UDim2.fromOffset(PreviewPos.X - HolderPosition.X, PreviewPos.Y - HolderPosition.Y)
                    Preview.Position = DropPosition
                    Preview.Visible = true

                    if PushSpacer then
                        UpdatePushSpacer(Parent, SlotIndex)
                    end
                else
                    SlotIndex = 1
                    local TopPad = 0
                    local SidePad = 0

                    for _, Child in Parent:GetChildren() do
                        if Child:IsA('UIPadding') then
                            TopPad = Child.PaddingTop.Offset
                            SidePad = Child.PaddingLeft.Offset
                            break
                        end
                    end

                    local HolderPosition = Library.Holder.Instance.AbsolutePosition
                    DropPosition = UDim2.fromOffset(Parent.AbsolutePosition.X - HolderPosition.X + SidePad, Parent.AbsolutePosition.Y - HolderPosition.Y + TopPad)
                    Preview.Position = DropPosition
                    Preview.Visible = true

                    if PushSpacer then
                        UpdatePushSpacer(Parent, 1)
                    end
                end
            end)

            local ApplyColumnDrop = function()
                local Children = { }

                for _, Child in CurrentParent:GetChildren() do
                    if Child:IsA("GuiObject") and Child.Visible and Child ~= Gui and Child ~= Preview then
                        table.insert(Children, Child)
                    end
                end

                table.sort(Children, function(First, Second)
                    return First.AbsolutePosition.Y < Second.AbsolutePosition.Y
                end)

                local InsertIndex = math.clamp(SlotIndex or (#Children + 1), 1, #Children + 1)

                for Index, Child in Children do
                    if Index < InsertIndex then
                        Child.LayoutOrder = Index
                    else
                        Child.LayoutOrder = Index + 1
                    end
                end

                Gui.LayoutOrder = InsertIndex
            end

            local BeginDrag = function(Input, OffsetOverride, Synthetic)
                if not Synthetic and Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                if not Synthetic and IsBlocked(Input) then
                    return
                end                    if DragGuard and DragGuard(Input) then
                        return
                    end

                    if Library.DraggingSection or Library:IsOverControl(Input) then
                        return
                    end

                    if DragConnection then
                        return
                    end

                    Dragging = true
                LastLayoutInput = nil
                LastLayoutAt = 0

                Library:SetDragLock(true)

                PreviewTabName = nil
                DragSourceContent = nil

                MultiTargets = (Page and Page.MultiSections) or MultiTargets

                if MultiTargets then
                    if DragHandle and (DragHandle:IsA("TextLabel") or DragHandle:IsA("TextButton")) then
                        PreviewTabName = (DragHandle.Text ~= "" and DragHandle.Text) or nil
                    end

                    for _, Child in Gui:GetChildren() do
                        if Child:IsA('Frame') and Child:FindFirstChildOfClass('UIListLayout') and Child:GetAttribute('NeticContent') then
                            DragSourceContent = Child
                            break
                        end
                    end
                end

                local GrabbedPosition = Gui.AbsolutePosition - Library.Holder.Instance.AbsolutePosition
                TargetPosition = UDim2.fromOffset(GrabbedPosition.X, GrabbedPosition.Y)
                DragConnection = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function(DeltaTime)
                    if Dragging and TargetPosition then
                        local Smoothness = 1 - math.exp(-20 * DeltaTime)
                        Gui.Position = Gui.Position:Lerp(TargetPosition, Smoothness)
                    end
                end))
                DragStart = Input.Position
                DragOffset = OffsetOverride or Vector2.new(
                    Input.Position.X - Gui.AbsolutePosition.X,
                    Input.Position.Y - Gui.AbsolutePosition.Y
                )
                StartSize = Gui.AbsoluteSize
                OriginalSize = Gui.Size
                OriginalParent = Gui.Parent
                CurrentParent = OriginalParent

                if Handle and not BlockMarked then
                    if Library then
                        Library.DraggingSection = true
                    end
                    Placeholder = Gui:Clone()
                    Placeholder.Name = '\0'
                    Placeholder.Visible = false
                    Placeholder.LayoutOrder = Gui.LayoutOrder
                    Placeholder.Parent = OriginalParent

                    Gui.Size = UDim2.fromOffset(StartSize.X, StartSize.Y)
                    Gui.Parent = Library.Holder.Instance
                    Gui.Position = TargetPosition
                    Preview = Instance.new('Frame')
                    Preview.Name = '\0'
                    Preview.BackgroundColor3 = Library.Theme['Accent']
                    Preview.BackgroundTransparency = 0.58
                    Preview.BorderSizePixel = 0
                    Preview.Size = UDim2.fromOffset(StartSize.X, StartSize.Y)
                    Preview.Visible = false
                    Preview.Parent = Library.Holder.Instance

                    local Stroke = Instance.new('UIStroke')
                    Stroke.Color = Library.Theme['Accent']
                    Stroke.Thickness = 1
                    Stroke.Parent = Preview

                    if PushSpacer then
                        PushSpacer:Destroy()
                    end

                    PushSpacer = Instance.new('Frame')
                    PushSpacer.Name = '\0'
                    PushSpacer.BorderSizePixel = 0
                    PushSpacer.BackgroundTransparency = 1
                    PushSpacer.Size = UDim2.fromOffset(StartSize.X, StartSize.Y)
                    PushSpacer.Visible = false
                    PushSpacer.Parent = OriginalParent
                end

                local EndDrag = function()
                    if not Dragging then
                        return
                    end

                    Dragging = false
                    LastLayoutInput = nil
                    LastLayoutAt = 0

                    Library:SetDragLock(false)

                    if DragConnection then
                        DragConnection:Disconnect()
                        DragConnection = nil
                    end
                    if Handle and not BlockMarked then
                        if PushSpacer then
                            PushSpacer:Destroy()
                            PushSpacer = nil
                        end

                        if MultiHover then
                            local Docked = false

                            pcall(function()
                                local NewTab = MultiHover:Add(PreviewTabName or 'Section')
                                NewTab.FromNetic = true

                                if DragSourceContent then
                                    for _, Child in DragSourceContent:GetChildren() do
                                        if not Child:IsA('UIListLayout') and not Child:IsA('UIPadding') then
                                            Child.Parent = NewTab.Items['Content'].Instance
                                        end
                                    end
                                end

                                if MultiHover.Current then
                                    MultiHover.Current.Debounce = false
                                end

                                NewTab.Debounce = false
                                NewTab:Turn()

                                Library:WireMultiDrag(MultiHover)

                                if Page and Page.Groupboxes then
                                    for Key, Existing in Page.Groupboxes do
                                        if Existing.section and Existing.section.Items and Existing.section.Items['Section'] and Existing.section.Items['Section'].Instance == Gui then
                                            Page.Groupboxes[Key] = { multi = MultiHover }
                                        end
                                    end
                                end

                                Docked = true
                            end)

                            if Docked then
                                Gui:Destroy()
                            elseif OriginalParent and OriginalParent.Parent then
                                pcall(function()
                                    Gui.Parent = OriginalParent
                                end)

                                Gui.Size = OriginalSize
                            end
                        else
                            if DropPosition and CurrentParent and CurrentParent.Parent then
                                pcall(function()
                                    ApplyColumnDrop()

                                    Gui.Parent = CurrentParent
                                    Gui.Position = DropPosition
                                end)
                            elseif OriginalParent and OriginalParent.Parent then
                                pcall(function()
                                    Gui.Parent = OriginalParent
                                end)
                            end

                            Gui.Size = OriginalSize
                        end

                        if Placeholder then
                            Placeholder:Destroy()
                        end
                        if Preview then
                            Preview:Destroy()
                        end
                        HidePreviewTab()

                        Placeholder = nil
                        Preview = nil
                        DropPosition = nil
                        MultiHover = nil
                        if Library then
                            Library.DraggingSection = false
                        end

                        if Library.SaveNeticLayout then
                            local Layout = Library:SaveNeticLayout()

                            if Layout and Library.ActiveConfigName then
                                local Ok = pcall(function()
                                    local Path = Library.Directory .. Library.Folders.Configs .. '/' .. Library.ActiveConfigName .. '.json'
                                    local Contents = isfile(Path) and readfile(Path) or '{}'
                                    local Decoded = HttpService:JSONDecode(Contents)
                                    Decoded['__netic_layout'] = Layout
                                    writefile(Path, HttpService:JSONEncode(Decoded))
                                end)
                            end
                        end
                    end
                end

                Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.End then
                        EndDrag()
                    end
                end)

                Library:Connect(UserInputService.InputEnded, function(EndInput)
                    if EndInput.UserInputType == Enum.UserInputType.MouseButton1 or EndInput.UserInputType == Enum.UserInputType.Touch then
                        EndDrag()
                    end
                end)
            end

            Library.DragStarters = Library.DragStarters or { }
            Library.DragStarters[DragHandle] = BeginDrag

            Library:Connect(DragHandle.InputBegan, BeginDrag)

            Library:Connect(UserInputService.InputChanged, LPH_NO_VIRTUALIZE(function(Input)
                if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
                    Move(Input)
                end
            end))

            if true then
                return Dragging
            end

            local Gui = Self.Instance
            local DragHandle = Handle and (Handle.Instance or Handle) or Gui
            local Dragging = false
            local DragStart
            local StartPosition
            local StartSize
            local OriginalSize
            local Layout
            local LayoutParent
            local Preview
            local PreviewStroke
            local DropPosition
            local CurrentParent
            local SiblingSizes = {}

            local CaptureSiblingSizes = function(Parent)
                for _, Child in Parent:GetChildren() do
                    if Child:IsA('GuiObject') and Child ~= Gui then
                        SiblingSizes[Child] = Child.Size
                    end
                end
            end

            local RestoreSiblingSizes = function()
                for Child, Size in SiblingSizes do
                    if Child and Child.Parent then
                        Child.Size = Size
                    end
                end

                table.clear(SiblingSizes)
            end

            local IsBlocked = function(Input)
                if not BlockMarked then
                    return false
                end

                for _, Object in Library.Holder.Instance:GetDescendants() do
                    if Object:GetAttribute('DragBlock') then
                        local Position = Object.AbsolutePosition
                        local Size = Object.AbsoluteSize
                        local WithinX = Input.Position.X >= Position.X and Input.Position.X <= Position.X + Size.X
                        local WithinY = Input.Position.Y >= Position.Y and Input.Position.Y <= Position.Y + Size.Y

                        if WithinX and WithinY then
                            return true
                        end
                    end
                end

                return false
            end

            local Set = function(Input)
                if BlockMarked and Library.DraggingSection then
                    return
                end

                local DragDelta = Input.Position - DragStart

                if DragParents then
                    for _, Parent in DragParents do
                        local ParentPosition = Parent.AbsolutePosition
                        local ParentSize = Parent.AbsoluteSize
                        local WithinParent = Input.Position.X >= ParentPosition.X and Input.Position.X <= ParentPosition.X + ParentSize.X

                        if WithinParent and Gui.Parent ~= Parent then
                            if Layout then
                                Layout.Parent = LayoutParent
                            end

                            Gui.Parent = Parent
                            CaptureSiblingSizes(Parent)
                            if Preview then
                                Preview.Parent = Parent
                            end
                            CurrentParent = Parent
                            Gui.Position = UDim2.fromOffset(
                                Input.Position.X - Parent.AbsolutePosition.X,
                                Input.Position.Y - Parent.AbsolutePosition.Y
                            )
                            StartPosition = Gui.Position
                            DragStart = Input.Position
                            Layout = Parent:FindFirstChildOfClass('UIListLayout')
                            LayoutParent = Layout and Layout.Parent or Parent

                            if Layout then
                                Layout.Parent = nil
                            end

                            break
                        end
                    end
                end

                Layout = Layout or (Gui.Parent and Gui.Parent:FindFirstChildOfClass("UIListLayout"))
                if Layout then
                    Gui.Position = UDim2.new(StartPosition.X.Scale, StartPosition.X.Offset + DragDelta.X, StartPosition.Y.Scale, StartPosition.Y.Offset + DragDelta.Y)
                    if Preview then
                        Preview.Position = Gui.Position
                        Preview.Visible = false

                        DropPosition = nil
                        local ClosestDistance = math.huge
                        for _, Target in LayoutParent:GetChildren() do
                            if Target ~= Gui and Target:GetAttribute('DragBlock') then
                                local Distance = math.abs(Input.Position.Y - Target.AbsolutePosition.Y)
                                if Distance < ClosestDistance and Distance <= math.max(Target.AbsoluteSize.Y * 1.5, 80) then
                                    ClosestDistance = Distance
                                    local InsertBelow = Input.Position.Y > Target.AbsolutePosition.Y + Target.AbsoluteSize.Y * 0.5
                                    local OffsetY = Target.Position.Y.Offset

                                    if InsertBelow then
                                        OffsetY = OffsetY + Target.AbsoluteSize.Y + 8
                                    end

                                    DropPosition = UDim2.new(0, 0, 0, OffsetY)
                                    Preview.Position = DropPosition
                                    Preview.Visible = true
                                end
                            end
                        end
                    end
                    return
                end

                local NewX = StartPosition.X.Offset + DragDelta.X
                local NewY = StartPosition.Y.Offset + DragDelta.Y

                local ScreenSize = Gui.Parent.AbsoluteSize
                local GuiSize = Gui.AbsoluteSize

                NewX = math.clamp(NewX, 0, ScreenSize.X - GuiSize.X)
                NewY = math.clamp(NewY, 0, ScreenSize.Y - GuiSize.Y)

                Self:Tween({Position = UDim2.new(0, NewX, 0, NewY)}, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
            end

            local InputChanged

            Library:Connect(DragHandle.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if IsBlocked(Input) then
                        return
                    end

                    Dragging = true

                    Library:SetDragLock(true)

                    if Handle and not BlockMarked then
                        Library.DraggingSection = true
                    end
                    DragStart = Input.Position
                    StartPosition = Gui.Position
                    StartSize = Gui.AbsoluteSize
                    OriginalSize = Gui.Size
                    Gui.Size = UDim2.fromOffset(StartSize.X, StartSize.Y)
                    CurrentParent = Gui.Parent
                    CaptureSiblingSizes(CurrentParent)
                    Layout = Gui.Parent and Gui.Parent:FindFirstChildOfClass("UIListLayout")

                    if Layout then
                        LayoutParent = Layout.Parent
                        Layout.Parent = nil
                    end

                    if Handle and not BlockMarked then
                        Preview = Instance.new('Frame')
                        Preview.Name = '\0'
                        Preview.Parent = LayoutParent or Gui.Parent
                        Preview.BackgroundColor3 = Library.Theme['Accent']
                        Preview.BackgroundTransparency = 0.7
                        Preview.Visible = false
                        Preview.BorderSizePixel = 0
                        Preview.Position = Gui.Position
                        Preview.Size = UDim2.fromOffset(StartSize.X, StartSize.Y)
                        Preview.ZIndex = Gui.ZIndex

                        PreviewStroke = Instance.new('UIStroke')
                        PreviewStroke.Color = Library.Theme['Accent']
                        PreviewStroke.Thickness = 1
                        PreviewStroke.Transparency = 0.1
                        PreviewStroke.Parent = Preview

                        TweenService:Create(Preview, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 0.58
                        }):Play()
                    end

                    if InputChanged then
                        return
                    end

                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Library:SetDragLock(false)

                            Dragging = false
                            if DropPosition then
                                Gui.Position = DropPosition
                            end
                            if OriginalSize then
                                Gui.Size = OriginalSize
                            end
                            RestoreSiblingSizes()
                            DropPosition = nil
                            if Handle and not BlockMarked then
                                Library.DraggingSection = false
                            end
                            if Layout then
                                Layout.Parent = LayoutParent
                            end
                            if Preview then
                                Preview:Destroy()
                                Preview = nil
                                PreviewStroke = nil
                            end
                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Dragging then
                        Set(Input)
                    end
                end
            end)

            return Dragging
        end

        Library.MakeResizeable = function(Self, Minimum)
            if not Self.Instance then
                return
            end

            local Gui = Self.Instance

            local Resizing = false
            local CurrentSide = nil

            local StartMouse = nil
            local StartPosition = nil
            local StartSize = nil

            local EdgeThickness = 2

            local MakeEdge = function(Name, Position, Size)
                local Button = Library:Create("TextButton", {
                    Name = "\0",
                    Size = Size,
                    Position = Position,
                    BackgroundColor3 = Color3.fromRGB(166, 147, 243),
                    BackgroundTransparency = 1,
                    Text = "",
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Parent = Gui,
                    ZIndex = 99999,
                })

                Button:AddToTheme({BackgroundColor3 = "Accent"})

                return Button
            end

            local Edges = {
                {Button = MakeEdge(
                    "Left",
                    UDim2.new(0, 0, 0, 0),
                    UDim2.new(0, EdgeThickness, 1, 0)),
                    Side = "L"
                },

                {Button = MakeEdge(
                    "Right",
                    UDim2.new(1, -EdgeThickness, 0, 0),
                    UDim2.new(0, EdgeThickness, 1, 0)),
                    Side = "R"
                },

                {Button = MakeEdge(
                    "Top", UDim2.new(0, 0, 0, 0),
                    UDim2.new(1, 0, 0, EdgeThickness)),
                    Side = "T"
                },

                {Button = MakeEdge(
                    "Bottom",
                    UDim2.new(0, 0, 1, -EdgeThickness),
                    UDim2.new(1, 0, 0, EdgeThickness)),
                    Side = "B"
                },
            }

            local BeginResizing = function(Side)
                Resizing = true
                CurrentSide = Side

                StartMouse = UserInputService:GetMouseLocation()

                StartPosition = Vector2.new(Gui.Position.X.Offset, Gui.Position.Y.Offset)
                StartSize = Vector2.new(Gui.Size.X.Offset, Gui.Size.Y.Offset)

                for Index, Value in Edges do
                    Value.Button.Instance.BackgroundTransparency = (Value.Side == Side) and 0 or 1
                end
            end

            local EndResizing = function()
                Resizing = false
                CurrentSide = nil

                for Index, Value in Edges do
                    Value.Button.Instance.BackgroundTransparency = 1
                end
            end

            for Index, Value in Edges do
                Value.Button:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        BeginResizing(Value.Side)
                    end
                end)
            end

            Library:Connect(UserInputService.InputEnded, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Resizing then
                        EndResizing()
                    end
                end
            end)

            Library:Connect(RunService.RenderStepped, function()
                if not Resizing or not CurrentSide then
                    return
                end

                local MouseLocation = UserInputService:GetMouseLocation()
                local dx = MouseLocation.X - StartMouse.X
                local dy = MouseLocation.Y - StartMouse.Y

                local x, y = StartPosition.X, StartPosition.Y
                local w, h = StartSize.X, StartSize.Y

                if CurrentSide == "L" then
                    x = StartPosition.X + dx
                    w = StartSize.X - dx
                elseif CurrentSide == "R" then
                    w = StartSize.X + dx
                elseif CurrentSide == "T" then
                    y = StartPosition.Y + dy
                    h = StartSize.Y - dy
                elseif CurrentSide == "B" then
                    h = StartSize.Y + dy
                end

                if w < Minimum.X then
                    if CurrentSide == "L" then
                        x = x - (Minimum.X - w)
                    end
                    w = Minimum.X
                end
                if h < Minimum.Y then
                    if CurrentSide == "T" then
                        y = y - (Minimum.Y - h)
                    end
                    h = Minimum.Y
                end

                Self:Tween({Position = UDim2.fromOffset(x, y)}, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Self:Tween({Size = UDim2.fromOffset(w, h)}, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
            end)
        end

        Library.IsMouseOverFrame = function(Self)
            if not Self.Instance then
                return
            end

            local Object = Self.Instance

            local MousePosition = Vector2.new(Mouse.X, Mouse.Y)

            return MousePosition.X >= Object.AbsolutePosition.X and MousePosition.X <= Object.AbsolutePosition.X + Object.AbsoluteSize.X
            and MousePosition.Y >= Object.AbsolutePosition.Y and MousePosition.Y <= Object.AbsolutePosition.Y + Object.AbsoluteSize.Y
        end

        Library.SafeCall = function(Self, Function, ...)
            local Arguements = { ... }
            local Success, Result = pcall(Function, table.unpack(Arguements))

            if not Success then
                warn(Result)
                return false
            end

            return Success, Result
        end

        Library.Round = function(Self, Number, Float)
            local Multiplier = 1 / (Float or 1)
            return math.floor(Number * Multiplier) / Multiplier
        end

        Library.GetConfig = function(Self)
            local Config = { }

            local Success, Result = Library:SafeCall(function()
                for Index, Value in Library.Flags do
                    if type(Value) == "table" and Value.Key then
                        Config[Index] = {Key = tostring(Value.Key), Mode = Value.Mode, Toggled = Value.Toggled};
                    elseif type(Value) == "table" and Value.Color then
                        Config[Index] = {Color = "#" .. Value.HexValue, Alpha = Value.Alpha};
                    else
                        Config[Index] = Value;
                    end;
                end;

                if Library.MainFrame then
                    local MainPos = Library.MainFrame.Instance.Position;
                    local MainSize = Library.MainFrame.Instance.Size;
                    Config['__ui_position'] = {X = MainPos.X.Offset, Y = MainPos.Y.Offset};
                    Config['__ui_size'] = {X = MainSize.X.Offset, Y = MainSize.Y.Offset};
                end;

                if Library.SaveNeticLayout then
                    Config['__netic_layout'] = Library:SaveNeticLayout();
                end;
            end)

            if not Success then
                warn("report this \n"..Result)
                return
            end

            return HttpService:JSONEncode(Config)
        end

        Library.LoadConfig = function(Self, Config)
            local Decoded = HttpService:JSONDecode(Config)

            local Success, Result = Library:SafeCall(function()
                for Index, Value in Decoded do
                    if Index == '__ui_position' then
                        if Library.MainFrame then
                            Library.MainFrame.Instance.Position = UDim2.fromOffset(Value.X, Value.Y);
                        end;
                    elseif Index == '__ui_size' then
                        if Library.MainFrame then
                            local MinimumSize = Library.MinimumWindowSize or Vector2.zero;
                            Library.MainFrame.Instance.Size = UDim2.fromOffset(
                                math.max(Value.X, MinimumSize.X),
                                math.max(Value.Y, MinimumSize.Y)
                            );
                        end;
                    else
                        local SetFunction = Library.SetFlags[Index];

                        if SetFunction then
                            if type(Value) == "table" and Value.Key then
                                SetFunction(Value);
                            elseif type(Value) == "table" and Value.Color then
                                SetFunction(Value.Color, Value.Alpha);
                            else
                                SetFunction(Value);
                            end;
                        end;
                    end;
                end;
            end)

            return Success, Result
        end

        Library.GetConfigsList = function(Self, Element)
            local List = { }
            local ReturnList = { }

            List = listfiles(Library.Directory .. Library.Folders.Configs)

            for Index = 1, #List do
                local File = List[Index]

                if File:sub(-5) == ".json" then
                    local Position = File:find(".json", 1, true)
                    local StartPosition = Position

                    local Character = File:sub(Position, Position)
                    while Character ~= "/" and Character ~= "\\" and Character ~= "" do
                        Position = Position - 1
                        Character = File:sub(Position, Position)
                    end

                    if Character == "/" or Character == "\\" then
                        table.insert(ReturnList, File:sub(Position + 1, StartPosition - 1))
                    end
                end
            end

            Element:Refresh(ReturnList)
        end

        Library.AddToTheme = function(Self, Properties)
            local Object = Self.Instance

            local ThemeData = {
                Item = Object,
                Properties = Properties,
            }

            for Property, Value in ThemeData.Properties do
                if type(Value) == "string" then
                    if not Library.Theme[Value] then
                        Object[Property] = Value
                    end

                    Object[Property] = Library.Theme[Value]
                else
                    Object[Property] = Value()
                end
            end

            table.insert(Library.ThemingStuff, ThemeData)
            Library.ThemeMap[Object] = ThemeData
            return Self
        end

        Library.ChangeItemTheme = function(Self, Properties)
            local Object = Self.Instance

            if not Library.ThemeMap[Object] then
                return
            end

            Library.ThemeMap[Object].Properties = Properties
            Library.ThemeMap[Object] = Library.ThemeMap[Object]
        end

        Library.ChangeTheme = function(Self, Theme, Color)
            Library.Theme[Theme] = Color

            for _, Item in Library.ThemingStuff do
                for Property, Value in Item.Properties do
                    if type(Value) == "string" and Value == Theme then
                        Item.Item[Property] = Color
                    elseif type(Value) == "function" then
                        Item.Item[Property] = Value()
                    end
                end
            end
        end

        Library.OnHover = function(Self, OnHoverEnter, OnHoverLeave)
            local Object = Self.Instance

            if not Object then
                return
            end

            Library:Connect(Object.MouseEnter, OnHoverEnter)
            Library:Connect(Object.MouseLeave, OnHoverLeave)
        end

        Library.Holder = Library:Create("ScreenGui", {
            Parent = gethui(),
            IgnoreGuiInset = true,
            Name = "\0",
            ZIndexBehavior = Enum.ZIndexBehavior.Global,
            ResetOnSpawn = false
        })

        Library.UnusedHolder = Library:Create("ScreenGui", {
            Parent = gethui(),
            Name = "\0",
            Enabled = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Global,
            ResetOnSpawn = false
        })

        Library.NotifHolder = Library:Create("Frame", {
            Name = "\0",
            Parent = Library.Holder.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 1, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X
        })

        Library:Create("UIListLayout", {
            Name = "\0",
            Parent = Library.NotifHolder.Instance,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })

        Library:Create("UIPadding", {
            Name = "\0",
            Parent = Library.NotifHolder.Instance,
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8)
        })

        do
            Library.CreateColorpicker = function(Self, Data)
                local Colorpicker = {
                    Hue = 0,
                    Saturation = 0,
                    Value = 0,

                    Alpha = 0,

                    Color = Color3.fromRGB(255, 255, 255),
                    HexValue = "#FFFFFF",

                    Flag = Data.Flag,
                    IsOpen = false,

                    Items = { }
                }

                local Items = { } do
                    Items["ColorpickerButton"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Data.Parent.Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Size = UDim2.new(0, 20, 0, 8),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(255, 143, 203)
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["ColorpickerButton"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["ColorpickerButton"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Items["ColorpickerWindow"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Library.UnusedHolder.Instance,
                        Visible = false,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Position = UDim2.new(0, 1011, 0, 100),
                        Size = UDim2.new(0, 204, 0, 178),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Items["CurrentColor"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["ColorpickerWindow"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, 8, 1, -8),
                        Size = UDim2.new(0, 14, 0, 14),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(255, 143, 203)
                    })

                    Items["Checkers"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["CurrentColor"].Instance,
                        ScaleType = Enum.ScaleType.Tile,
                        ImageTransparency = 0.6000000238418579,
                        TileSize = UDim2.new(0, 6, 0, 6),
                        Image = "http://www.roblox.com/asset/?id=18274452449",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0
                    })

                    Items["Hue"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["ColorpickerWindow"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Position = UDim2.new(0, 8, 0, 8),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        Size = UDim2.new(0, 14, 1, -38),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["Hue"].Instance,
                        Rotation = 90,
                        Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
                    }
                    })

                    Items["HueDragger"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Hue"].Instance,
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        Size = UDim2.new(1, 0, 0, 1),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["HueDragger"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Color3.fromRGB(6, 7, 7)
                    })

                    Items["Alpha"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["ColorpickerWindow"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.new(1, -8, 1, -8),
                        Size = UDim2.new(1, -38, 0, 14),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(255, 143, 203)
                    })

                    Items["CheckersAlpha"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["Alpha"].Instance,
                        ScaleType = Enum.ScaleType.Tile,
                        TileSize = UDim2.new(0, 6, 0, 6),
                        Image = "http://www.roblox.com/asset/?id=18274452449",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0
                    })

                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["CheckersAlpha"].Instance,
                        Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0),
                        },
                    })

                    Items["AlphaDragger"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Alpha"].Instance,
                        Size = UDim2.new(0, 1, 1, 0),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["AlphaDragger"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Color3.fromRGB(6, 7, 7)
                    })

                    Items["Palette"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["ColorpickerWindow"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Position = UDim2.new(0, 30, 0, 8),
                        Size = UDim2.new(1, -38, 1, -38),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(255, 143, 203)
                    })

                    Items["Saturation"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["Saturation"].Instance,
                        Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                    })

                    Items["Value"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    })

                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["Value"].Instance,
                        Rotation = 90,
                        Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                    })

                    Items["PaletteDragger"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        Size = UDim2.new(0, 1, 0, 1),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["PaletteDragger"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Color3.fromRGB(6, 7, 7)
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["ColorpickerWindow"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["ColorpickerWindow"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Colorpicker.Items = Items
                end

                Colorpicker.Holder = Items["ColorpickerWindow"]

                function Colorpicker:SetVisibility(Bool)
                    Items["ColorpickerButton"].Instance.Visible = Bool
                end

                function Colorpicker:Update(IsFromAlpha)
                    local Hue, Saturation, Value = Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value
                    Colorpicker.Color = Color3.fromHSV(Hue, Saturation, Value)
                    Colorpicker.HexValue = Colorpicker.Color:ToHex()

                    Items["ColorpickerButton"]:Tween({BackgroundColor3 = Colorpicker.Color})
                    Items["Palette"]:Tween({BackgroundColor3 = Color3.fromHSV(Hue, 1, 1)})

                    Flags[Colorpicker.Flag] = {
                        Alpha = Colorpicker.Alpha,
                        Color = Colorpicker.Color,
                        HexValue = Colorpicker.HexValue,
                        Transparency = 1 - Colorpicker.Alpha
                    }

                    if not IsFromAlpha then
                        Items["Alpha"]:Tween({BackgroundColor3 = Colorpicker.Color})
                    end

                    Items["CurrentColor"]:Tween({BackgroundColor3 = Colorpicker.Color})
                    Items["Checkers"]:Tween({ImageTransparency = 1 - Colorpicker.Alpha})

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
                    end
                end

                local Debounce = false
                local ColorpickerWindow = Items["ColorpickerWindow"].Instance
                local ColorpickerButton = Items["ColorpickerButton"].Instance

                local IsSettings = Data.Section and Data.Section.IsSettings

                function Colorpicker:SetOpen(Bool)
                    if Debounce then
                        return
                    end

                    Colorpicker.IsOpen = Bool

                    Debounce = true

                    if Colorpicker.IsOpen then
                        ColorpickerWindow.Position = UDim2.new(0, ColorpickerButton.AbsolutePosition.X, 0, ColorpickerButton.AbsolutePosition.Y + ColorpickerButton.AbsoluteSize.Y + GuiInset)

                        ColorpickerWindow.Parent = Library.Holder.Instance
                        ColorpickerWindow.Visible = true
                        Items["ColorpickerWindow"]:Tween({Position = UDim2.new(0, ColorpickerButton.AbsolutePosition.X, 0, ColorpickerButton.AbsolutePosition.Y + ColorpickerButton.AbsoluteSize.Y + 10 + GuiInset)})

                        Items["ColorpickerWindow"]:FadeDescendants(true, function()
                            Debounce = false
                        end)

                        for Index, Value in Library.OpenFrames do
                            if Value ~= IsSettings then
                                Value:SetOpen(false)
                            end
                        end

                        Library.OpenFrames[Colorpicker] = Colorpicker
                    else
                        Items["ColorpickerWindow"]:Tween({Position = UDim2.new(0, ColorpickerButton.AbsolutePosition.X, 0, ColorpickerButton.AbsolutePosition.Y + ColorpickerButton.AbsoluteSize.Y - 10 + GuiInset)})
                        Items["ColorpickerWindow"]:FadeDescendants(false, function()
                            ColorpickerWindow.Parent = Library.UnusedHolder.Instance
                            Debounce = false
                        end)

                        if Library.OpenFrames[Colorpicker] then
                            Library.OpenFrames[Colorpicker] = nil
                        end
                    end

                    local Descendants = ColorpickerWindow:GetDescendants()
                    table.insert(Descendants, ColorpickerWindow)

                    for Index, Value in Descendants do
                        if not Value.ClassName:find("UI") then
                            if IsSettings then
                                Value.ZIndex = Colorpicker.IsOpen and Library.ZIndexOrder.ColorpickerWindow + 4 or 1
                            else
                                Value.ZIndex = Colorpicker.IsOpen and Library.ZIndexOrder.ColorpickerWindow or 1
                            end
                        end
                    end
                end

                local SlidingPalette = false
                local PaletteChanged

                function Colorpicker:SlidePalette(Input)
                    if not Input or not SlidingPalette then
                        return
                    end

                    local ValueX = math.clamp(1 - (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                    local ValueY = math.clamp(1 - (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)

                    Colorpicker.Saturation = ValueX
                    Colorpicker.Value = ValueY

                    local SlideX = math.clamp((Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 0.99)
                    local SlideY = math.clamp((Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 0.99)

                    Items["PaletteDragger"]:Tween({Position = UDim2.new(SlideX, 0, SlideY, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    Colorpicker:Update()
                end

                local SlidingHue = false
                local HueChanged

                function Colorpicker:SlideHue(Input)
                    if not Input or not SlidingHue then
                        return
                    end

                    local ValueY = math.clamp((Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y, 0, 1)

                    local SlideY = math.clamp((Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y, 0, 0.99)

                    Colorpicker.Hue = ValueY

                    Items["HueDragger"]:Tween({Position = UDim2.new(0, 0, SlideY, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    Colorpicker:Update()
                end

                local SlidingAlpha = false
                local AlphaChanged

                function Colorpicker:SlideAlpha(Input)
                    if not Input or not SlidingAlpha then
                        return
                    end

                    local ValueX = math.clamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 1)

                    Colorpicker.Alpha = ValueX

                    local SlideX = math.clamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 0.985)

                    Items["AlphaDragger"]:Tween({Position = UDim2.new(SlideX, 0, 0, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    Colorpicker:Update(true)
                end

                function Colorpicker:Set(Color, Alpha)
                    if type(Color) == "table" then
                        Color = Color3.fromRGB(Color[1], Color[2], Color[3])
                    elseif type(Color) == "string" then
                        Color = Color3.fromHex(Color)
                    else
                        Color = Color -- lul
                    end

                    Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
                    Colorpicker.Alpha = Alpha or 0

                    local PaletteValueX = math.clamp(1 - Colorpicker.Saturation, 0, 0.99)
                    local PaletteValueY = math.clamp(1 - Colorpicker.Value, 0, 0.99)

                    local AlphaPositionX = math.clamp(Colorpicker.Alpha, 0, 0.99)

                    local HuePositionY = math.clamp(Colorpicker.Hue, 0, 0.99)

                    Items["PaletteDragger"]:Tween({Position = UDim2.new(PaletteValueX, 0, PaletteValueY, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    Items["HueDragger"]:Tween({Position = UDim2.new(0, 0, HuePositionY, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    Items["AlphaDragger"]:Tween({Position = UDim2.new(AlphaPositionX, 0, 0, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    Colorpicker:Update()
                end

                Items["ColorpickerButton"]:Connect("MouseButton1Down", function()
                    Colorpicker:SetOpen(not Colorpicker.IsOpen)
                end)

                Items["Palette"]:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        SlidingPalette = true

                        Colorpicker:SlidePalette(Input)

                        if PaletteChanged then
                            return
                        end

                        PaletteChanged = Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                SlidingPalette = false

                                PaletteChanged:Disconnect()
                                PaletteChanged = nil
                            end
                        end)
                    end
                end)

                Items["Hue"]:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        SlidingHue = true

                        Colorpicker:SlideHue(Input)

                        if HueChanged then
                            return
                        end

                        HueChanged = Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                SlidingHue = false

                                HueChanged:Disconnect()
                                HueChanged = nil
                            end
                        end)
                    end
                end)

                Items["Alpha"]:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        SlidingAlpha = true

                        Colorpicker:SlideAlpha(Input)

                        if AlphaChanged then
                            return
                        end

                        AlphaChanged = Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                SlidingAlpha = false

                                AlphaChanged:Disconnect()
                                AlphaChanged = nil
                            end
                        end)
                    end
                end)

                Library:Connect(UserInputService.InputChanged, LPH_NO_VIRTUALIZE(function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                        if SlidingPalette then
                            Colorpicker:SlidePalette(Input)
                        end

                        if SlidingHue then
                            Colorpicker:SlideHue(Input)
                        end

                        if SlidingAlpha then
                            Colorpicker:SlideAlpha(Input)
                        end
                    end
                end))

                Library:Connect(UserInputService.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        if Colorpicker.IsOpen then
                            if Items["ColorpickerWindow"]:IsMouseOverFrame() then
                                return
                            end

                            Colorpicker:SetOpen(false)
                        end
                    end
                end)

                if Data.Default then
                    Colorpicker:Set(Data.Default, Data.Alpha)
                end

                SetFlags[Colorpicker.Flag] = function(Value, Alpha)
                    Colorpicker:Set(Value, Alpha)
                end

                return Colorpicker, Items
            end

            Library.CreateKeybind = function(Self, Data)
                local Keybind = {
                    Flag = Data.Flag,
                    IsOpen = false,

                    Key = "",
                    Mode = "",
                    Value = "",
                    Press = nil,

                    Toggled = false,
                    Picking = false,

                    Items = { },
                }

                local Items = { } do
                    Items["KeyButton"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Data.Parent.Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = "mb2",
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 12),
                        TextXAlignment = Enum.TextXAlignment.Right,
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["KeyButton"].Instance
                    })

                    Library:Create("UIPadding", {
                        Parent = Items["KeyButton"].Instance,
                        PaddingRight = UDim.new(0, -1)
                    })

                    Items["KeybindWindow"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Library.UnusedHolder.Instance,
                        Visible = false,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Size = UDim2.new(0, 200, 0, 50),
                        Position = UDim2.new(0, 1030, 0, 197),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["KeybindWindow"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["KeybindWindow"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["KeybindWindow"].Instance,
                        PaddingTop = UDim.new(0, 6),
                        PaddingBottom = UDim.new(0, 6),
                        PaddingRight = UDim.new(0, 6),
                        PaddingLeft = UDim.new(0, 6)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["KeybindWindow"].Instance,
                        Padding = UDim.new(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Keybind.Items = Items
                end

                Keybind.Holder = Items["KeybindWindow"]

                local Debounce = false
                local KeybindWindow = Items["KeybindWindow"].Instance
                local KeyButton = Items["KeyButton"].Instance

                local ModeOptions = IsMobile and { "Button (Toggle)", "Always On", "While Aiming (Hold)", "While Shooting (Hold)" } or { "Toggle", "Hold", "Always" }
                local ModeFromLabel = { ["Button (Toggle)"] = "Toggle", ["Always On"] = "Always", ["While Aiming (Hold)"] = "Aiming", ["While Shooting (Hold)"] = "Shooting" }
                local ModeToLabel = { Toggle = "Button (Toggle)", Always = "Always On", Hold = "While Aiming (Hold)", Aiming = "While Aiming (Hold)", Shooting = "While Shooting (Hold)", ["While Aiming/Shooting (Hold)"] = "While Aiming (Hold)" }

                local IsSettings = Data.Section and Data.Section.IsSettings

                function Keybind:SetOpen(Bool)
                    if Debounce then
                        if Bool then
                            return
                        end

                        -- close requested mid-fade: never drop it on mobile, finish instantly
                        Keybind.IsOpen = false

                        if ModeDropdown and ModeDropdown.SetOpen and ModeDropdown.IsOpen then
                            ModeDropdown:SetOpen(false)
                        end

                        Items["KeybindWindow"].Instance.Parent = Library.UnusedHolder.Instance
                        Library.OpenFrames[Keybind] = nil
                        Debounce = false
                        return
                    end

                    Keybind.IsOpen = Bool

                    Debounce = true

                    if Keybind.IsOpen then
                        KeybindWindow.Position = UDim2.new(0, KeyButton.AbsolutePosition.X, 0, KeyButton.AbsolutePosition.Y + KeyButton.AbsoluteSize.Y + GuiInset)

                        KeybindWindow.Parent = Library.Holder.Instance
                        Items["KeybindWindow"]:Tween({Position = UDim2.new(0, KeyButton.AbsolutePosition.X, 0, KeyButton.AbsolutePosition.Y + KeyButton.AbsoluteSize.Y + 10 + GuiInset)})

                        Items["KeybindWindow"]:FadeDescendants(true, function()
                            Debounce = false
                        end)

                        for Index, Value in Library.OpenFrames do
                            if Value ~= IsSettings then
                                Value:SetOpen(false)
                            end
                        end

                        Library.OpenFrames[Keybind] = Keybind
                    else
                        if ModeDropdown and ModeDropdown.SetOpen and ModeDropdown.IsOpen then
                            ModeDropdown:SetOpen(false)
                        end

                        Items["KeybindWindow"]:Tween({Position = UDim2.new(0, KeyButton.AbsolutePosition.X, 0, KeyButton.AbsolutePosition.Y + KeyButton.AbsoluteSize.Y - 10 + GuiInset)})
                        Items["KeybindWindow"]:FadeDescendants(false, function()
                            Items["KeybindWindow"].Instance.Parent = Library.UnusedHolder.Instance
                            Debounce = false
                        end)

                        if Library.OpenFrames[Keybind] then
                            Library.OpenFrames[Keybind] = nil
                        end
                    end

                    local Descendants = KeybindWindow:GetDescendants()
                    table.insert(Descendants, KeybindWindow)

                    for Index, Value in Descendants do
                        if not Value.ClassName:find("UI") then
                            if IsSettings then
                                Value.ZIndex = Keybind.IsOpen and Library.ZIndexOrder.KeybindWindow or 1
                            else
                                Value.ZIndex = Keybind.IsOpen and Library.ZIndexOrder.KeybindWindow + 1 or 1
                            end
                        end
                    end
                end

                local KeybindObject
                local UpdateMobileKeyButton = function() end

                local Update = function()
                    if KeybindObject then
                        local HasKey = Keybind.Value ~= "None" and Keybind.Value ~= ""
                        local Gated = Data.Toggle ~= nil and not Data.Toggle.Value

                        KeybindObject:Set(Data.Name, Keybind.Mode)
                        KeybindObject:SetKey(HasKey and not Gated)
                        KeybindObject:SetStatus(Keybind.Toggled)

                        if Keybind.Mode == "Hold" then
                            KeybindObject:SetMode(Keybind.Toggled and "holding" or "off")
                        elseif Keybind.Mode == "Always" then
                            KeybindObject:SetMode("always on")
                        elseif Keybind.Mode == "Aiming" then
                            KeybindObject:SetMode(Keybind.Toggled and "aiming" or "off")
                        elseif Keybind.Mode == "Shooting" then
                            KeybindObject:SetMode(Keybind.Toggled and "shooting" or "off")
                        else
                            KeybindObject:SetMode(Keybind.Toggled and "toggled" or "off")
                        end
                    end

                    UpdateMobileKeyButton()
                end

                if Library.KeyList then
                    KeybindObject = Library.KeyList:Add("", "")
                else
                    Library.PendingKeybinds = Library.PendingKeybinds or { }
                    table.insert(Library.PendingKeybinds, function(Row)
                        KeybindObject = Row
                        Update()
                    end)
                end

                local ModeDropdown

                function Keybind:SetMode(NewMode)
                    if NewMode then
                        Keybind.Mode = NewMode
                    end

                    if ModeDropdown then
                        local DisplayValue = IsMobile and (ModeToLabel[Keybind.Mode] or Keybind.Mode) or Keybind.Mode

                        if ModeDropdown.Value ~= DisplayValue then
                            ModeDropdown:Set(DisplayValue)
                        end
                    end

                    Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end

                function Keybind:Press(Bool)
                    if Keybind.Mode == "Toggle" then
                        Keybind.Toggled = not Keybind.Toggled
                    elseif Keybind.Mode == "Hold" then
                        Keybind.Toggled = Bool
                    elseif Keybind.Mode == "Always" then
                        Keybind.Toggled = true
                    elseif Keybind.Mode == "Aiming" or Keybind.Mode == "Shooting" then
                        Keybind.StateMode = true
                        Keybind.Toggled = Bool and true or false
                    end

                    Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback then
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end

                local MobileKeyButton = nil

                -- default mobile keybinds get NO button; a chip only spawns when the user
                -- explicitly picks Button (Toggle) from the mode dropdown
                Keybind.MobileToggleChosen = false

                local SyncMobileKeyButton = function()
                    local IsInit = not Keybind.MobileInitSyncDone
                    Keybind.MobileInitSyncDone = true

                    -- every default keybind on mobile shows nothing; nothing spawns until the
                    -- user picks Button (Toggle) in the mode dropdown, no init exceptions
                    local Wanted = IsMobile and Keybind.Mode == "Toggle" and Keybind.MobileToggleChosen

                    if Wanted and not MobileKeyButton then
                        Library.MobileKeyBindCount = (Library.MobileKeyBindCount or 0) + 1

                        MobileKeyButton = Library:Create("TextButton", {
                            Name = "\0",
                            FontFace = Library.Font,
                            Text = "",
                            Parent = Library.Holder.Instance,
                            BackgroundColor3 = Library.Theme["Background"],
                            AutoButtonColor = false,
                            AnchorPoint = Vector2.new(1, 0),
                            Position = UDim2.new(1, -12, 0, 12 + 29 * (Library.MobileKeyBindCount - 1)),
                            Size = UDim2.new(0, 164, 0, 25),
                            BorderSizePixel = 0,
                            ZIndex = 999999
                        }):AddToTheme({BackgroundColor3 = 'Background'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = MobileKeyButton.Instance,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            LineJoinMode = Enum.LineJoinMode.Miter,
                            Color = Library.Theme["Outline 1"]
                        }):AddToTheme({Color = 'Outline 1'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = MobileKeyButton.Instance,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            LineJoinMode = Enum.LineJoinMode.Miter,
                            Color = Library.Theme["Outline 3"],
                            BorderOffset = UDim.new(0, 1)
                        }):AddToTheme({Color = 'Outline 3'})

                        local MobileRail = Library:Create("Frame", {
                            Name = "\0",
                            Parent = MobileKeyButton.Instance,
                            BackgroundColor3 = Library.Theme["Outline 1"],
                            Position = UDim2.new(0, 6, 0, 5),
                            Size = UDim2.new(0, 2, 1, -10),
                            BorderSizePixel = 0,
                            ZIndex = 999999
                        }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                        local MobileText = Library:Create("TextLabel", {
                            Name = "\0",
                            Parent = MobileKeyButton.Instance,
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.new(0, 14, 0.5, 0),
                            Size = UDim2.new(1, -48, 0, 15),
                            TextColor3 = Library.Theme["Inactive Text"],
                            TextSize = Library.FontSize,
                            FontFace = Library.Font,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Text = tostring(Data.Name or Keybind.Flag),
                            ZIndex = 999999
                        }):AddToTheme({TextColor3 = 'Inactive Text'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = MobileText.Instance
                        })

                        local MobileStatus = Library:Create("TextLabel", {
                            Name = "\0",
                            Parent = MobileKeyButton.Instance,
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(1, 0.5),
                            Position = UDim2.new(1, -7, 0.5, 0),
                            Size = UDim2.new(0, 28, 0, 15),
                            TextColor3 = Library.Theme["Inactive Text"],
                            TextSize = Library.FontSize,
                            FontFace = Library.Font,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            Text = "off",
                            ZIndex = 999999
                        }):AddToTheme({TextColor3 = 'Inactive Text'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = MobileStatus.Instance
                        })

                        UpdateMobileKeyButton = function()
                            if not MobileKeyButton then
                                return
                            end

                            local Enabled = Keybind.Toggled

                            MobileKeyButton:Tween({BackgroundColor3 = Library.Theme[Enabled and "Hovered Element" or "Background"]})
                            MobileRail:Tween({BackgroundColor3 = Library.Theme[Enabled and "Accent" or "Outline 1"]})
                            MobileText:Tween({TextColor3 = Library.Theme[Enabled and "Text" or "Inactive Text"]})
                            MobileStatus:Tween({TextColor3 = Library.Theme[Enabled and "Accent" or "Inactive Text"]})
                            MobileStatus.Instance.Text = Enabled and "on" or "off"
                        end

                        UpdateMobileKeyButton()

                        -- tapping the chip toggles the keybind for real
                        MobileKeyButton:Connect("MouseButton1Click", function()
                            if Keybind.Mode == "Toggle" then
                                Keybind:Press(true)
                            end
                        end)
                    elseif not Wanted and MobileKeyButton then
                        MobileKeyButton.Instance:Destroy()
                        MobileKeyButton = nil

                        Library.MobileKeyBindCount = math.max(0, (Library.MobileKeyBindCount or 1) - 1)
                    end
                end

                ModeDropdown = Library:Dropdown({
                    Name = "mode",
                    Flag = Keybind.Flag .. "ModeDropdown",
                    Parent = Items["KeybindWindow"],
                    Items = ModeOptions,
                    Default = IsMobile and (ModeToLabel[Data.Mode or "Toggle"] or Data.Mode or "Button (Toggle)") or (Data.Mode or "Toggle"),
                    Callback = function(Value)
                        if IsMobile then
                            Value = ModeFromLabel[Value]
                        end

                        if not Value or not table.find({ "Toggle", "Hold", "Always", "Aiming", "Shooting" }, Value) then
                            return
                        end

                        if Keybind.Mode ~= Value then
                            Keybind.Toggled = false
                        end

                        Keybind.Mode = Value

                        if Value == "Toggle" then
                            Keybind.MobileToggleChosen = true
                        else
                            Keybind.MobileToggleChosen = false
                        end

                        Keybind:SetMode()

                        if Value == "Always" then
                            Keybind:Press(true)
                        end

                        SyncMobileKeyButton()
                    end
                })

                local ShowInKeybindsList = Library:Toggle({
                    Name = "show in keybinds list",
                    Flag = Data.Flag .. "ShowInKeybindsList",
                    Parent = Items["KeybindWindow"],
                    Default = true,
                    Callback = function(Value)
                        if KeybindObject then
                            KeybindObject:SetVis(Value)
                            Update()
                        end
                    end
                })

                if Data.Toggle then
                    local ParentCallback = Data.Toggle.Callback

                    Data.Toggle.Callback = function(Value)
                        Library:SafeCall(ParentCallback, Value)
                        Update()
                    end
                end

                function Keybind:Set(Key)
                    if string.find(tostring(Key), "Enum") then
                        if Key.Name == "Backspace" or Key.Name == "Escape" then
                            Keybind.Key = "None"
                            Key = "None"
                        else
                            Keybind.Key = tostring(Key)
                            Key = Key.Name
                        end

                        local KeyString = Keys[Keybind.Key] or string.gsub(Key, "Enum.", "") or "None"
                        local TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"

                        Keybind.Value = TextToDisplay
                        Items["KeyButton"].Instance.Text = TextToDisplay

                        Flags[Keybind.Flag] = {
                            Mode = Keybind.Mode,
                            Key = Keybind.Key,
                            Toggled = Keybind.Toggled
                        }

                        if Data.Callback then
                            Library:SafeCall(Data.Callback, Keybind.Toggled)
                        end

                        Update()
                    elseif type(Key) == "table" then
                        local RealKey = Key.Key == "Backspace" and "None" or Key.Key
                        Keybind.Key = tostring(Key.Key)

                        if Key.Mode then
                            Keybind.Mode = Key.Mode
                            Keybind:SetMode(Key.Mode)
                        else
                            Keybind.Mode = "Toggle"
                            Keybind:SetMode("Toggle")
                        end

                        if Key.Toggled ~= nil then
                            Keybind.Toggled = Key.Toggled and true or false
                        end

                        local KeyString = Keys[Keybind.Key] or string.gsub(tostring(RealKey), "Enum.", "") or RealKey
                        local TextToDisplay = KeyString and string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"

                        TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "")

                        Keybind.Value = TextToDisplay
                        Items["KeyButton"].Instance.Text = TextToDisplay

                        if Data.Callback then
                            Library:SafeCall(Data.Callback, Keybind.Toggled)
                        end

                        Update()
                    elseif table.find({"Toggle", "Hold", "Always", "Aiming", "Shooting"}, Key) then
                        Keybind.Mode = Key
                        Keybind:SetMode(Key)

                        if Data.Callback then
                            Library:SafeCall(Data.Callback, Keybind.Toggled)
                        end
                    end

                    Keybind.Picking = false
                end

                Items["KeyButton"]:Connect("MouseButton1Click", function()
                    if IsMobile then
                        Keybind:SetOpen(not Keybind.IsOpen)

                        return
                    end

                    Keybind.Picking = true

                    Items["KeyButton"].Instance.Text = ". . ."
                    Items["KeyButton"]:Tween({TextColor3 = Library.Theme.Text})

                    local InputBegan
                    InputBegan = UserInputService.InputBegan:Connect(function(Input)
                        if Input.UserInputType == Enum.UserInputType.Keyboard then
                            Keybind:Set(Input.KeyCode)
                        else
                            Keybind:Set(Input.UserInputType)
                        end

                        Items["KeyButton"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})

                        InputBegan:Disconnect()
                        InputBegan = nil
                    end)
                end)

                Items["KeyButton"]:Connect("MouseButton2Down", function()
                    Keybind:SetOpen(not Keybind.IsOpen)
                end)

                Library:Connect(UserInputService.InputBegan, function(Input, GPE)
                    if Keybind.Value == "None" then
                        return
                    end

                    if Keybind.IsOpen and not Items["KeybindWindow"]:IsMouseOverFrame() and not ModeDropdown.Items.OptionHolder:IsMouseOverFrame() then
                        Keybind:SetOpen(false)
                    end

                    if Data.Toggle and not Data.Toggle.Value then
                        return
                    end

                    if not GPE then
                        if tostring(Input.KeyCode) == Keybind.Key then
                            if Keybind.Mode == "Toggle" then
                                Keybind:Press()
                            elseif Keybind.Mode == "Hold" then
                                Keybind:Press(true)
                            elseif Keybind.Mode == "Always" then
                                Keybind:Press(true)
                            end
                        elseif tostring(Input.UserInputType) == Keybind.Key then
                            if Keybind.Mode == "Toggle" then
                                Keybind:Press()
                            elseif Keybind.Mode == "Hold" then
                                Keybind:Press(true)
                            elseif Keybind.Mode == "Always" then
                                Keybind:Press(true)
                            end
                        end
                    end
                end)

                Library:Connect(UserInputService.InputEnded, function(Input, GPE)
                    if GPE then
                        return
                    end

                    if Keybind.Value == "None" then
                        return
                    end

                    if tostring(Input.KeyCode) == Keybind.Key then
                        if Keybind.Mode == "Hold" then
                            Keybind:Press(false)
                        elseif Keybind.Mode == "Always" then
                            Keybind:Press(true)
                        end
                    elseif tostring(Input.UserInputType) == Keybind.Key then
                        if Keybind.Mode == "Hold" then
                            Keybind:Press(false)
                        elseif Keybind.Mode == "Always" then
                            Keybind:Press(true)
                        end
                    end
                end)



                if IsMobile then
                    task.spawn(function()
                        local CombatModule
                        local CombatRetryAt = 0

                        while Library and Library.Holder and Library.Holder.Instance.Parent and Keybind.Flag do
                            if Keybind.Mode == "Aiming" or Keybind.Mode == "Shooting" then
                                local Fighter = nil

                                if CombatModule then
                                    local Ok = pcall(function()
                                        Fighter = CombatModule.LocalFighter
                                    end)

                                    if not Ok or not Fighter then
                                        CombatModule = nil
                                    end
                                elseif tick() > CombatRetryAt then
                                    CombatRetryAt = tick() + 2

                                    pcall(function()


                                        if FighterController then
                                            local Ok, Result = pcall(require, FighterController)

                                            if Ok and type(Result) == "table" then
                                                CombatModule = Result
                                            end
                                        end
                                    end)
                                end

                                local Toggled = false

                                if Fighter and Fighter.EquippedItem then
                                    pcall(function()
                                        local EquippedItem = Fighter.EquippedItem

                                        if Keybind.Mode == "Aiming" then
                                            Toggled = EquippedItem:Get("IsAiming") == true
                                        else
                                            local Cooldown = EquippedItem._attack_cooldown

                                            Toggled = EquippedItem:Get("IsShooting") == true or (type(Cooldown) == "number" and tick() < Cooldown)
                                        end
                                    end)
                                end

                                if Keybind.Toggled ~= Toggled then
                                    Keybind:Press(Toggled)
                                end
                            elseif Keybind.StateMode then
                                Keybind.StateMode = nil
                                Keybind.Toggled = false
                                Keybind:SetMode(Keybind.Mode)
                            end

                            task.wait(0.05)
                        end
                    end)
                end

                if Data.Default then
                    Keybind:Set({
                        Mode = Data.Mode or "Toggle",
                        Key = Data.Default,
                    })
                end

                SyncMobileKeyButton()

                SetFlags[Keybind.Flag] = function(Value)
                    Keybind:Set(Value)
                end

                return Keybind, Items
            end

            Library.Watermark = function(Self, Params)
                Params = Params or { }

                local Watermark = {
                    Name = Params.Name or Params.name or "Watermark",
                    SubName = Params.SubName or Params.subname,
                    SpawnOffset = 60,

                    Values = { },

                    Items = { }
                }

                local FieldOrder = { "Fps", "Ping", "Time", "Game", "Executor" }
                local Stats = game:GetService("Stats")

                Watermark.Order = FieldOrder

                local function MakeDivider(Parent)
                    return Library:Create("Frame", {
                        Name = "\0",
                        Parent = Parent.Instance,
                        Size = UDim2.new(0, 1, 0, 9),
                        BorderSizePixel = 0,
                        Visible = false,
                        BackgroundTransparency = 0.45,
                        BackgroundColor3 = Library.Theme["Inactive Text"]
                    }):AddToTheme({BackgroundColor3 = 'Inactive Text'})
                end

                local function MakeValue(Parent, Text)
                    local Value = Library:Create("TextLabel", {
                        Name = "\0",
                        Parent = Parent.Instance,
                        FontFace = Library.Font,
                        TextSize = Library.FontSize - 1,
                        RichText = true,
                        Text = Text,
                        TextColor3 = Library.Theme["Inactive Text"],
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(0, 0, 0, 12),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Value.Instance
                    })

                    return Value
                end

                local Items = { } do
                    Items["Watermark"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.Holder.Instance,
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, Watermark.SpawnOffset + GuiInset),
                        Size = UDim2.new(0, 0, 0, 16),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Items["Watermark"]:MakeDraggable()

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 2"],
                        BorderOffset = UDim.new(0, 2)
                    }):AddToTheme({Color = 'Outline 2'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 4"],
                        BorderOffset = UDim.new(0, 3)
                    }):AddToTheme({Color = 'Outline 4'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        PaddingLeft = UDim.new(0, 0),
                        PaddingRight = UDim.new(0, 3),
                        PaddingTop = UDim.new(0, 1),
                        PaddingBottom = UDim.new(0, 1)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 7)
                    })

                    Items["Accent"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        Size = UDim2.new(0, 2, 0, 16),
                        LayoutOrder = 1,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({BackgroundColor3 = 'Accent'})

                    Items["Title"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        Size = UDim2.new(0, 0, 0, 13),
                        LayoutOrder = 2,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 5)
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        RichText = true,
                        Text = Watermark.Name,
                        TextColor3 = Library.Theme["Text"],
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(0, 0, 0, 13),
                        LayoutOrder = 1,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["SubText"] = Library:Create("TextLabel", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        FontFace = Library.Font,
                        TextSize = Library.FontSize - 1,
                        RichText = true,
                        Text = Watermark.SubName or "",
                        TextColor3 = Library.Theme["Accent"],
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(0, 0, 0, 13),
                        LayoutOrder = 2,
                        Visible = Watermark.SubName ~= nil,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Accent'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["SubText"].Instance
                    })

                    Items["Fields"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Watermark"].Instance,
                        Size = UDim2.new(0, 0, 0, 14),
                        LayoutOrder = 3,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Visible = false
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Fields"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 5)
                    })

                    Items["Dividers"] = { }

                    for Index, Key in FieldOrder do
                        Items["Dividers"][Index] = MakeDivider(Items["Fields"])
                        Items[Key .. "Text"] = MakeValue(Items["Fields"], "")
                    end

                    Watermark.Items = Items
                end

                local FieldData = { }

                if type(Params.Fields) == "table" then
                    for Key, Value in Params.Fields do
                        FieldData[Key] = Value
                    end
                end

                Watermark.Fields = setmetatable({ }, {
                    __index = FieldData,
                    __newindex = function(_, Key, Value)
                        FieldData[Key] = Value

                        if Watermark.Refresh then
                            Watermark:Refresh()
                        end
                    end
                })

                function Watermark:Refresh()
                    local Order = { }

                    for Index, Key in Watermark.Order do
                        if FieldData[Key] == true and Watermark.Values[Key] ~= nil then
                            table.insert(Order, Key)
                        end
                    end

                    for Index, Key in FieldOrder do
                        local Label = Items[Key .. "Text"]
                        local Position = table.find(Order, Key)

                        if Position then
                            Label.Instance.Text = Watermark.Values[Key]
                            Label.Instance.LayoutOrder = Position * 2 + 1
                        end

                        Label.Instance.Visible = Position ~= nil
                    end

                    for Index, Divider in Items["Dividers"] do
                        Divider.Instance.LayoutOrder = Index * 2
                        Divider.Instance.Visible = Index <= #Order
                    end

                    Items["Fields"].Instance.Visible = #Order > 0
                end

                function Watermark:SetFields(List)
                    local Order = { }

                    for Index, Key in List do
                        table.insert(Order, Key)
                    end

                    for Index, Key in FieldOrder do
                        FieldData[Key] = table.find(Order, Key) ~= nil
                    end

                    Watermark.Order = Order

                    Watermark:Refresh()
                end

                function Watermark:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function Watermark:SetSubText(Text)
                    Items["SubText"].Instance.Text = tostring(Text or "")
                    Items["SubText"].Instance.Visible = Text ~= nil and Text ~= ""
                end

                function Watermark:SetVisibility(Bool)
                    Items["Watermark"].Instance.Visible = Bool
                end

                function Watermark:Center()
                    Items["Watermark"].Instance.Position = UDim2.new(0.5, 0, 0, Watermark.SpawnOffset + GuiInset)

                    task.wait()

                    local AbsPos = Items["Watermark"].Instance.AbsolutePosition
                    local Origin = Library.Holder.Instance.AbsolutePosition

                    Items["Watermark"].Instance.AnchorPoint = Vector2.new(0, 0)
                    Items["Watermark"].Instance.Position = UDim2.new(0, AbsPos.X - Origin.X, 0, AbsPos.Y - Origin.Y)
                end

                local Executor = "executor"

                pcall(function()
                    Executor = tostring(identifyexecutor())
                end)

                Watermark.Values.Executor = Executor

                task.spawn(function()
                    local Game = nil

                    pcall(function()
                        Game = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
                    end)

                    if type(Game) ~= "string" or Game == "" then
                        Game = tostring(game.Name)
                    end

                    Watermark.Values.Game = Game

                    Watermark:Refresh()
                end)

                local FrameCount = 0
                local FrameRate = 0

                Library:Connect(RunService.RenderStepped, LPH_NO_VIRTUALIZE(function()
                    FrameCount = FrameCount + 1
                end))

                task.spawn(function()
                    while Items["Watermark"].Instance.Parent do
                        task.wait(1)

                        FrameRate = FrameCount
                        FrameCount = 0

                        local Ping = 0

                        pcall(function()
                            Ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
                        end)

                        Watermark.Values.Fps = string.format("%dfps", FrameRate)
                        Watermark.Values.Ping = string.format("%dms", math.floor(Ping))
                        Watermark.Values.Time = os.date("%H:%M:%S")

                        if Items["Watermark"].Instance.Visible then
                            Watermark:Refresh()
                        end
                    end
                end)

                Watermark:Refresh()

                Watermark:Center()

                return setmetatable(Watermark, Library)
            end

            Library.KeybindList = function(Self, Params)
                Params = Params or { }

                local KeybindList = {
                    Name = Params.Name or Params.name or 'hot<font color="rgb(126, 192, 255)">keys</font>',

                    Items = { },
                }

                Library.KeyList = KeybindList

                local Items = { } do
                    Items["KeybindList"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.Holder.Instance,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 20, 0.5, 0),
                        Size = UDim2.new(0, 156, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Items["KeybindList"]:MakeDraggable()

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["KeybindList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["KeybindList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["KeybindList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 2"],
                        BorderOffset = UDim.new(0, 2)
                    }):AddToTheme({Color = 'Outline 2'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["KeybindList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 4"],
                        BorderOffset = UDim.new(0, 3)
                    }):AddToTheme({Color = 'Outline 4'})

                    Items["Title"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["KeybindList"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, -10, 0, 0),
                        Size = UDim2.new(0, 0, 0, 21),
                        ZIndex = -1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["_"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, -8, 1, -2),
                        Size = UDim2.new(1, 16, 0, 2),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        Position = UDim2.new(0, -1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        Parent = Items["Title"].Instance,
                        RichText = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = KeybindList.Name,
                        Size = UDim2.new(0, 0, 0, 15),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, -2),
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["KeybindList"].Instance,
                        PaddingBottom = UDim.new(0, 7),
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["Content"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["KeybindList"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0, 5),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    KeybindList.Items = Items
                end

                function KeybindList:Center()
                    local AbsPos = Items["KeybindList"].Instance.AbsolutePosition
                    Items["KeybindList"].Instance.AnchorPoint = Vector2.new(0, 0)
                    task.wait()
                    Items["KeybindList"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
                end

                function KeybindList:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function KeybindList:SetVisibility(Bool)
                Items["KeybindList"].Instance.Visible = Bool
                end

                function KeybindList:Add(Name, Mode)
                    local NewItems = { } do
                        NewItems["NewKey"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = Items["Content"].Instance,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, 180, 0, 15),
                            BorderSizePixel = 0,
                            Visible = false
                        })

                        NewItems["Holder"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = NewItems["NewKey"].Instance,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            BorderSizePixel = 0
                        })

                        NewItems["Rail"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = NewItems["Holder"].Instance,
                            BackgroundColor3 = Library.Theme["Outline 1"],
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 2, 1, -4),
                            Position = UDim2.new(0, 0, 0, 2)
                        }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                        NewItems["Text"] = Library:Create("TextLabel", {
                            Name = "\0",
                            FontFace = Library.Font,
                            TextSize = Library.FontSize,
                            Parent = NewItems["Holder"].Instance,
                            TextColor3 = Library.Theme["Text"],
                            Text = tostring(Name or ""),
                            AnchorPoint = Vector2.new(0, 0.5),
                            Size = UDim2.new(0, 0, 0, 15),
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0, 8, 0.5, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.X
                        }):AddToTheme({TextColor3 = 'Text'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = NewItems["Text"].Instance
                        })

                        NewItems["Mode"] = Library:Create("TextLabel", {
                            Name = "\0",
                            FontFace = Library.Font,
                            TextSize = Library.FontSize,
                            Parent = NewItems["Holder"].Instance,
                            TextColor3 = Library.Theme["Inactive Text"],
                            Text = tostring(Mode or ""),
                            AnchorPoint = Vector2.new(1, 0.5),
                            Size = UDim2.new(0, 0, 0, 15),
                            BackgroundTransparency = 1,
                            Position = UDim2.new(1, -4, 0.5, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.X
                        }):AddToTheme({TextColor3 = 'Inactive Text'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = NewItems["Mode"].Instance
                        })
                    end

                    local CanBeVisible = true
                    local HasKey = false
                    local CurrentStatus = false

                    local ApplyState = function()
                        NewItems["NewKey"].Instance.Visible = CanBeVisible and HasKey

                        if CurrentStatus then
                            NewItems["Rail"]:Tween({BackgroundColor3 = Library.Theme["Accent"]})
                            NewItems["Text"]:Tween({TextColor3 = Library.Theme["Text"]})
                            NewItems["Mode"]:Tween({TextColor3 = Library.Theme["Accent"]})
                        else
                            NewItems["Rail"]:Tween({BackgroundColor3 = Library.Theme["Outline 1"]})
                            NewItems["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                            NewItems["Mode"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                        end
                    end

                    function NewItems:SetVis(Bool)
                        CanBeVisible = Bool and true or false
                        ApplyState()
                    end

                    function NewItems:SetKey(Bool)
                        HasKey = Bool and true or false
                        ApplyState()
                    end

                    function NewItems:SetStatus(Bool)
                        CurrentStatus = Bool and true or false
                        ApplyState()
                    end

                    function NewItems:Set(Name, Mode)
                        NewItems["Text"].Instance.Text = tostring(Name)
                    end

                    function NewItems:SetMode(Mode)
                        NewItems["Mode"].Instance.Text = tostring(Mode)
                    end

                    return NewItems
                end

                if Library.PendingKeybinds then
                    for Index, Register in next, Library.PendingKeybinds do
                        Register(KeybindList:Add("", ""))
                    end

                    Library.PendingKeybinds = nil
                end

                KeybindList:Center()

                return setmetatable(KeybindList, Library)
            end

            Library.StaffList = function(Self, Params)
                Params = Params or { }

                local StaffList = {
                    Name = Params.Name or Params.name or 'staff<font color="rgb(126, 192, 255)"> list</font>',

                    Items = { }
                }

                local Items = { } do
                    Items["StaffList"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.Holder.Instance,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 20, 0.7, 0),
                        Size = UDim2.new(0, 156, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Items["StaffList"]:MakeDraggable()

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["StaffList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["StaffList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["StaffList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 2"],
                        BorderOffset = UDim.new(0, 2)
                    }):AddToTheme({Color = 'Outline 2'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["StaffList"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 4"],
                        BorderOffset = UDim.new(0, 3)
                    }):AddToTheme({Color = 'Outline 4'})

                    Items["Title"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["StaffList"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, -10, 0, 0),
                        Size = UDim2.new(0, 0, 0, 21),
                        ZIndex = -1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["_"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, -8, 1, -2),
                        Size = UDim2.new(1, 16, 0, 2),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        Position = UDim2.new(0, -1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        Parent = Items["Title"].Instance,
                        RichText = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = StaffList.Name,
                        Size = UDim2.new(0, 0, 0, 15),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, -2),
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["StaffList"].Instance,
                        PaddingBottom = UDim.new(0, 7),
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["Content"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["StaffList"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0, 5),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    StaffList.Items = Items
                end

                function StaffList:Center()
                    local AbsPos = Items["StaffList"].Instance.AbsolutePosition
                    Items["StaffList"].Instance.AnchorPoint = Vector2.new(0, 0)
                    task.wait()
                    Items["StaffList"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
                end

                function StaffList:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function StaffList:SetVisibility(Bool)
                Items["StaffList"].Instance.Visible = Bool
                end

                function StaffList:Add(Name, Rank)
                    local NewItems = { } do
                        NewItems["NewStaff"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = Items["Content"].Instance,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, 180, 0, 15),
                            BorderSizePixel = 0
                        })

                        NewItems["Text"] = Library:Create("TextLabel", {
                            Name = "\0",
                            FontFace = Library.Font,
                            TextSize = Library.FontSize,
                            Parent = NewItems["NewStaff"].Instance,
                            TextColor3 = Library.Theme["Text"],
                            Text = Name,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Size = UDim2.new(0, 0, 0, 15),
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0, 0, 0.5, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.X
                        }):AddToTheme({TextColor3 = 'Text'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = NewItems["Text"].Instance
                        })

                        NewItems["Rank"] = Library:Create("TextLabel", {
                            Name = "\0",
                            FontFace = Library.Font,
                            TextSize = Library.FontSize,
                            Parent = NewItems["NewStaff"].Instance,
                            TextColor3 = Library.Theme["Inactive Text"],
                            Text = Rank,
                            AnchorPoint = Vector2.new(1, 0.5),
                            Size = UDim2.new(0, 0, 0, 15),
                            BackgroundTransparency = 1,
                            Position = UDim2.new(1, 0, 0.5, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.X
                        }):AddToTheme({TextColor3 = 'Inactive Text'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = NewItems["Rank"].Instance
                        })
                    end

                    function NewItems:Set(Name)
                        NewItems["Text"].Instance.Text = Name
                    end

                    function NewItems:SetRank(Rank)
                        NewItems["Rank"].Instance.Text = Rank
                    end

                    return NewItems
                end

                StaffList:Center()

                return setmetatable(StaffList, Library)
            end

            Library.TargetIndicator = function(Self, Params)
                Params = Params or { }

                local Indicator = {
                    Name = Params.Name or Params.name or "Indicator",

                    Items = { }
                }

                local Items = { } do
                    Items["TargetIndicator"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.Holder.Instance,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0.6829608678817749, 20, 0.6088272929191589, 0),
                        Size = UDim2.new(0, 156, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Items["TargetIndicator"]:MakeDraggable()

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["TargetIndicator"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["TargetIndicator"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["TargetIndicator"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 2"],
                        BorderOffset = UDim.new(0, 2)
                    }):AddToTheme({Color = 'Outline 2'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["TargetIndicator"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 4"],
                        BorderOffset = UDim.new(0, 3)
                    }):AddToTheme({Color = 'Outline 4'})

                    Items["Title"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["TargetIndicator"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, -10, 0, 0),
                        Size = UDim2.new(0, 0, 0, 21),
                        ZIndex = -1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["_"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, -8, 1, -2),
                        Size = UDim2.new(1, 16, 0, 2),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        Position = UDim2.new(0, -1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        Parent = Items["Title"].Instance,
                        RichText = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = Indicator.Name,
                        Size = UDim2.new(0, 0, 0, 15),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, -2),
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["TargetIndicator"].Instance,
                        PaddingBottom = UDim.new(0, 7),
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["Content"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["TargetIndicator"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0, 8),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["Main"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 235, 0, 60),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y
                    })

                    Items["Avatar"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["Main"].Instance,
                        Image = "rbxassetid://125055486069298",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 55, 0, 55),
                        BorderSizePixel = 0
                    })

                    Items["Other"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Main"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 68, 0, 0),
                        Size = UDim2.new(1, -68, 1, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Other"].Instance,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["Status"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Other"].Instance,
                        RichText = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = "targeting",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 12),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Status"].Instance
                    })

                    Items["Name"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Other"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = "username",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 12),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Name"].Instance
                    })

                    Items["Healthbar"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Other"].Instance,
                        Size = UDim2.new(1, 0, 0, 3),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 4"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 4'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Healthbar"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 4"]
                    }):AddToTheme({Color = 'Outline 4'})

                    Items["Fill"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Healthbar"].Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                    })

                    Items["HealthText"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Other"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = "100/100",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 12),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["HealthText"].Instance
                    })

                    Items["Distance"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Other"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = "664ft",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 12),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Distance"].Instance
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Distance"].Instance,
                        PaddingTop = UDim.new(0, 1)
                    })

                    Items["Backpack"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 235, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y
                    })

                    Library:Create("UIGridLayout", {
                        Name = "\0",
                        Parent = Items["Backpack"].Instance,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        CellSize = UDim2.new(0, 55, 0, 55)
                    })

                    Indicator.Items = Items
                end

                function Indicator:Center()
                    local AbsPos = Items["TargetIndicator"].Instance.AbsolutePosition
                    Items["TargetIndicator"].Instance.AnchorPoint = Vector2.new(0, 0)
                    task.wait()
                    Items["TargetIndicator"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
                end

                function Indicator:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function Indicator:SetVisibility(Bool)
                    Items["TargetIndicator"].Instance.Visible = Bool
                end

                function Indicator:SetStatus(Text, Color)
                    if typeof(Color) == "Color3" then
                        Items["Status"].Instance.Text = '<font color="rgb(' .. math.floor(Color.R * 255) .. ', ' .. math.floor(Color.G * 255) .. ', ' .. math.floor(Color.B * 255) .. ')">' .. tostring(Text) .. '</font>'
                    else
                        Items["Status"].Instance.Text = tostring(Text)
                    end
                end

                local HealthConnection = nil
                local DistanceConnection = nil

                function Indicator:ResetConnection()
                    if HealthConnection then
                        HealthConnection:Disconnect()
                        HealthConnection = nil
                    end

                    if DistanceConnection then
                        DistanceConnection:Disconnect()
                        DistanceConnection = nil
                    end
                end

                function Indicator:SetTarget(Target)
                    Indicator:ResetConnection()

                    local Name = Target.Name

                    Items["Name"].Instance.Text = Name
                    Items["Avatar"].Instance.Image = Players:GetUserThumbnailAsync(Target.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)

                    local function updateHealth(Health)
                        pcall(function()
                            local MaxHealth = Target.Character.Humanoid.MaxHealth
                            Health = math.max(Health, 0)
                            Items["HealthText"].Instance.Text = math.floor(Health) .. "/" .. math.floor(MaxHealth)
                            local healthAlpha = math.clamp(Health / MaxHealth, 0, 1)
                            Items["Fill"]:Tween({Size = UDim2.new(healthAlpha, 0, 1, 0)})
                        end)
                    end

                    pcall(function()
                        updateHealth(Target.Character.Humanoid.Health)
                    end)

                    HealthConnection = Target.Character.Humanoid.HealthChanged:Connect(function(Health)
                        updateHealth(Health)
                    end)

                    DistanceConnection = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
                        pcall(function()
                            if not Target or not Target.Character then return end
                            local targetRoot = Target.Character:FindFirstChild('HumanoidRootPart')
                            local targetHuman = Target.Character:FindFirstChildOfClass('Humanoid')
                            if not targetRoot or not targetHuman or targetHuman.Health <= 0 then return end
                            if not LocalPlayer.Character then return end
                            local localRoot = LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                            if not localRoot then return end
                            local Distance = math.floor((localRoot.Position - targetRoot.Position).Magnitude)
                            Items["Distance"].Instance.Text = Distance .. " st"
                        end)
                    end))
                end

                function Indicator:ClearItems()
                    for Index, Value in Items["Backpack"].Instance:GetChildren() do
                        if Value:IsA("ImageLabel") then
                            Value:Destroy()
                        end
                    end
                end

                function Indicator:AddItem(Icon)
                    return Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["Backpack"].Instance,
                        Image = Icon,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 100, 0, 100),
                        BorderSizePixel = 0
                    })
                end

                Indicator:Center()

                return setmetatable(Indicator, Library)
            end

            Library.Notification = function(Self, Params)
                local Items = { } do
                    Items["Notification"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.NotifHolder.Instance,
                        Size = UDim2.new(0, 0, 0, 22),
                        BorderSizePixel = 0,
                        ClipsDescendants = true,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Items["Stroke1"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Notification"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Items["Stroke2"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Notification"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Notification"].Instance,
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Notification"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Params.Name,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Items["TextStroke"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })
                end

                for Index, Value in Items do
                    if Value.Instance:IsA("Frame") then
                        Value.Instance.BackgroundTransparency = 1
                    elseif Value.Instance:IsA("TextLabel") then
                        Value.Instance.TextTransparency = 1
                    elseif Value.Instance:IsA("UIStroke") then
                        Value.Instance.Transparency = 1
                    end
                end

                local GetSize = function()
                    local AbsSize = Items["Notification"].Instance.AbsoluteSize
                    Items["Notification"].Instance.AutomaticSize = Enum.AutomaticSize.None
                    task.wait()
                    Items["Notification"].Instance.Size = UDim2.new(0, AbsSize.X, 0, AbsSize.Y)
                    return AbsSize
                end

                local Size = GetSize()
                task.wait()
                Items["Notification"].Instance.Size = UDim2.new(0, 0, 0, Size.Y)

                local Info = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, 0)

                Library:Thread(function()
                    for Index, Value in Items do
                        if Value.Instance:IsA("Frame") then
                            Value:Tween({BackgroundTransparency = 0}, Info)
                        elseif Value.Instance:IsA("TextLabel") then
                            Value:Tween({TextTransparency = 0}, Info)
                        elseif Value.Instance:IsA("UIStroke") then
                            Value:Tween({Transparency = 0}, Info)
                        end
                    end

                    Items["Notification"]:Tween({Size = UDim2.new(0, Size.X, 0, Size.Y)}, Info)

                    task.delay(Params.Time + 0.1, function()
                        for Index, Value in Items do
                            if Value.Instance:IsA("Frame") then
                                Value:Tween({BackgroundTransparency = 1})
                            elseif Value.Instance:IsA("TextLabel") then
                                Value:Tween({TextTransparency = 1})
                            elseif Value.Instance:IsA("UIStroke") then
                                Value:Tween({Transparency = 1})
                            end
                        end

                        Items["Notification"]:Tween({Size = UDim2.new(0, 0, 0, 0)}, Info)
                        task.wait(0.5)
                        Items["Notification"].Instance:Destroy()
                    end)
                end)
            end

            Library.Window = function(Self, Params)
                Params = Params or { }

                local Window = {
                    Name = Params.Name or Params.name or "Window",
                    Subtitle = Params.Subtitle or Params.subtitle,

                    IsOpen = true,
                    GlowLevel = 0.4,
                    FastVisibility = false,
                    Pages = { },
                    SubPageOwners = { },
                    VisibilityCallbacks = { },
                    Items = { }
                }

                local Items = { } do
                    Items["MainFrame"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.Holder.Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(0, 485, 0, 417),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Items["MainFrame"]:MakeResizeable(Vector2.new(Items["MainFrame"].Instance.AbsoluteSize.X, Items["MainFrame"].Instance.AbsoluteSize.Y))

                    Library:Create("UIStroke", {
                        Name = "\0",
                         Parent = Items["MainFrame"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 2"],
                        BorderOffset = UDim.new(0, 2)
                    }):AddToTheme({Color = 'Outline 2'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 4"],
                        BorderOffset = UDim.new(0, 3)
                    }):AddToTheme({Color = 'Outline 4'})

                    Items["Pages"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 6, 0, 6),
                        Size = UDim2.new(1, -12, 0, 20),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Pages"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 3),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["SubPages"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 8, 0, 29),
                        Size = UDim2.new(1, -16, 0, 23),
                        Visible = false,
                        ZIndex = 2,
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["SubPages"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 14),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["SubPages"].Instance,
                        PaddingLeft = UDim.new(0, 5),
                        PaddingRight = UDim.new(0, 4)
                    })

                    Items["SubPageLine"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        Position = UDim2.new(0, 13, 0, 52),
                        Size = UDim2.new(1, -26, 0, 1),
                        Visible = false,
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Items["Content"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        Position = UDim2.new(0, 8, 0, 32),
                        Size = UDim2.new(1, -16, 1, -40),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Content"]
                    }):AddToTheme({BackgroundColor3 = 'Content'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 2"],
                        BorderOffset = UDim.new(0, 2)
                    }):AddToTheme({Color = 'Outline 2'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 4"],
                        BorderOffset = UDim.new(0, 3)
                    }):AddToTheme({Color = 'Outline 4'})

                    Items["Title"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["MainFrame"].Instance,
                        AnchorPoint = Vector2.new(1, 1),
                        BorderSizePixel = 0,
                        Active = true,
                        Position = UDim2.new(1, 2, 0, 0),
                        Size = UDim2.new(0, 0, 0, 21),
                        ZIndex = -1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["_"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, -8, 1, -2),
                        Size = UDim2.new(1, 16, 0, 2),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        Position = UDim2.new(0, -1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["_"].Instance,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 1, 0, 0),
                        Size = UDim2.new(0, 1, 0, 1),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Title"].Instance,
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["ActualTitle"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        Parent = Items["Title"].Instance,
                        RichText = true,
                        TextColor3 = Library.Theme["Text"],
                        Text = Window.Subtitle and (tostring(Window.Name) .. ' | <font color="rgb(126, 192, 255)">' .. tostring(Window.Subtitle) .. '</font>') or Window.Name,
                        Active = true,
                        Size = UDim2.new(0, 0, 0, 15),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, -3),
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["ActualTitle"].Instance
                    })

                    Items["GlowBands"] = { }

                    local GlowBandKinds = { "wl", "wr", "wb", "wtl", "wtr", "tl", "tr", "tt" }

                    for Index = 1, 16 do
                        for _, Kind in GlowBandKinds do
                            local BandFrame = Library:Create("Frame", {
                                Name = "\0",
                                Parent = Items["MainFrame"].Instance,
                                BorderSizePixel = 0,
                                BackgroundColor3 = Library.Theme["Glow"],
                                BackgroundTransparency = 1 - Window.GlowLevel * (0.6 - 0.57 * (Index - 1) / 15),
                                Position = UDim2.fromOffset(0, 0),
                                Size = UDim2.fromOffset(0, 0),
                                Visible = false,
                                ZIndex = -(Index + 1)
                            }):AddToTheme({BackgroundColor3 = 'Glow'})

                            table.insert(Items["GlowBands"], {
                                Frame = BandFrame,
                                Ring = Index,
                                Kind = Kind
                            })
                        end
                    end

                    local GlowSync = function()
                        if not Window.IsOpen then
                            return
                        end

                        local MainFrameFrame = Items["MainFrame"].Instance
                        local TitleFrame = Items["Title"].Instance

                        local MobileScaleFrame = Items["MobileScale"]
                        local MobileScaleValue = (IsMobile and MobileScaleFrame and MobileScaleFrame.Instance.Scale) or 1
                        local Left = 0
                        local Top = 0
                        -- UIScale on mobile already inflates AbsoluteSize/position deltas, divide it back out
                        local Width = MainFrameFrame.AbsoluteSize.X / MobileScaleValue
                        local Height = MainFrameFrame.AbsoluteSize.Y / MobileScaleValue
                        local TabLeft = (TitleFrame.AbsolutePosition.X - MainFrameFrame.AbsolutePosition.X) / MobileScaleValue
                        local TabTop = (TitleFrame.AbsolutePosition.Y - MainFrameFrame.AbsolutePosition.Y) / MobileScaleValue
                        local TabWidth = TitleFrame.AbsoluteSize.X
                        local TabHeight = Top - TabTop

                        for _, Band in Items["GlowBands"] do
                            local Distance = Band.Ring
                            local BandFrame = Band.Frame.Instance
                            local Kind = Band.Kind

                            if Kind == "wl" then
                                BandFrame.Visible = true
                                BandFrame.Position = UDim2.fromOffset(Left - Distance, Top - Distance + 1)
                                BandFrame.Size = UDim2.fromOffset(1, Height + Distance * 2 - 2)
                            elseif Kind == "wr" then
                                BandFrame.Visible = true
                                BandFrame.Position = UDim2.fromOffset(Left + Width + Distance - 1, Top - Distance + 1)
                                BandFrame.Size = UDim2.fromOffset(1, Height + Distance * 2 - 2)
                            elseif Kind == "wb" then
                                BandFrame.Visible = true
                                BandFrame.Position = UDim2.fromOffset(Left - Distance, Top + Height + Distance - 1)
                                BandFrame.Size = UDim2.fromOffset(Width + Distance * 2, 1)
                            elseif Kind == "wtl" then
                                local SegmentWidth = TabLeft - Left

                                BandFrame.Visible = SegmentWidth > 0
                                BandFrame.Position = UDim2.fromOffset(Left - Distance, Top - Distance)
                                BandFrame.Size = UDim2.fromOffset(math.max(SegmentWidth, 0), 1)
                            elseif Kind == "wtr" then
                                local SegmentWidth = Left + Width - TabLeft - TabWidth

                                BandFrame.Visible = SegmentWidth > 0
                                BandFrame.Position = UDim2.fromOffset(TabLeft + TabWidth + Distance, Top - Distance)
                                BandFrame.Size = UDim2.fromOffset(math.max(SegmentWidth, 0), 1)
                            elseif Kind == "tl" then
                                BandFrame.Visible = true
                                BandFrame.Position = UDim2.fromOffset(TabLeft - Distance, TabTop - Distance + 1)
                                BandFrame.Size = UDim2.fromOffset(1, TabHeight + Distance - 1)
                            elseif Kind == "tr" then
                                BandFrame.Visible = true
                                BandFrame.Position = UDim2.fromOffset(TabLeft + TabWidth + Distance - 1, TabTop - Distance + 1)
                                BandFrame.Size = UDim2.fromOffset(1, TabHeight + Distance - 1)
                            elseif Kind == "tt" then
                                BandFrame.Visible = true
                                BandFrame.Position = UDim2.fromOffset(TabLeft - Distance, TabTop - Distance)
                                BandFrame.Size = UDim2.fromOffset(TabWidth + Distance * 2, 1)
                            end
                        end
                    end

                    Library:Connect(Items["MainFrame"].Instance:GetPropertyChangedSignal("AbsoluteSize"), GlowSync)
                    Library:Connect(Items["Title"].Instance:GetPropertyChangedSignal("AbsoluteSize"), GlowSync)

                    if IsMobile then
                        Library:Connect(Items["MainFrame"].Instance:GetPropertyChangedSignal("AbsolutePosition"), GlowSync)
                        Library:Connect(Items["Title"].Instance:GetPropertyChangedSignal("AbsolutePosition"), GlowSync)
                    end

                    GlowSync()

                    Window.GlowSync = GlowSync
                    Window.Items = Items
                    Items["MainFrame"]:MakeDraggable(nil, true)
                    Library.MainFrame = Items["MainFrame"]
                    Library.MainWindow = Window

                    if IsMobile then
                        Items["MobileScale"] = Library:Create("UIScale", {
                            Name = "\0",
                            Parent = Items["MainFrame"].Instance,
                            Scale = 1
                        })

                        local ComputeFitScale = function()
                            local Screen = Library.Holder.Instance.AbsoluteSize
                            local Base = Items["MainFrame"].Instance.AbsoluteSize

                            if Screen.X <= 0 or Screen.Y <= 0 or Base.X <= 0 or Base.Y <= 0 then
                                return 1
                            end

                            local FitX = (Screen.X - 16) / Base.X
                            local FitY = (Screen.Y - 16) / Base.Y

                            return math.clamp(math.min(FitX, FitY, 0.67), 0.45, 0.67)
                        end

                        local ApplyFitScale = function()
                            Items["MobileScale"].Instance.Scale = ComputeFitScale()
                        end

                        Window.FitScale = ComputeFitScale
                        Window.ApplyFitScale = ApplyFitScale

                        ApplyFitScale()

                        Library:Connect(Items["MainFrame"].Instance:GetPropertyChangedSignal("AbsoluteSize"), function()
                            ApplyFitScale()

                            if Window.ClampToScreen then
                                task.defer(function()
                                    Window.ClampToScreen(Window)
                                end)
                            end
                        end)

                        Library:Connect(Library.Holder.Instance:GetPropertyChangedSignal("AbsoluteSize"), function()
                            ApplyFitScale()

                            if Window.ClampToScreen then
                                task.defer(function()
                                    Window.ClampToScreen(Window)
                                end)
                            end
                        end)
                    end

                    Library:Connect(UserInputService.InputBegan, LPH_NO_VIRTUALIZE(function(Input)
                        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end

                        if not Window.IsOpen or Library.DraggingSection then
                            return
                        end

                        local Frame = Items["MainFrame"].Instance
                        local FramePosition = Frame.AbsolutePosition
                        local FrameSize = Frame.AbsoluteSize
                        local PressPosition = Input.Position

                        if PressPosition.X < FramePosition.X or PressPosition.X > FramePosition.X + FrameSize.X then
                            return
                        end

                        if PressPosition.Y < FramePosition.Y or PressPosition.Y > FramePosition.Y + FrameSize.Y then
                            return
                        end

                        local IsControl = false

                        for _, Object in Library.Holder.Instance:GetDescendants() do
                            if Object:IsA("GuiButton") or Object:IsA("TextBox") then
                                local ObjectPosition = Object.AbsolutePosition
                                local ObjectSize = Object.AbsoluteSize

                                if ObjectSize.X > 0 and ObjectSize.Y > 0 and PressPosition.X >= ObjectPosition.X and PressPosition.X <= ObjectPosition.X + ObjectSize.X and PressPosition.Y >= ObjectPosition.Y and PressPosition.Y <= ObjectPosition.Y + ObjectSize.Y then
                                    local FullyVisible = true
                                    local Current = Object

                                    while Current and Current ~= Library.Holder.Instance do
                                        if Current:IsA("GuiObject") and not Current.Visible then
                                            FullyVisible = false
                                            break
                                        end

                                        Current = Current.Parent
                                    end

                                    if FullyVisible then
                                        IsControl = true
                                        break
                                    end
                                end
                            end
                        end

                        if IsControl then
                            return
                        end

                        local Starter = Library.DragStarters and Library.DragStarters[Frame]

                        if Starter then
                            Starter(Input, nil, true)
                        end
                        end))

                end

                local Debounce = false

                local MobileBindRoot = nil

                if IsMobile then
                    MobileBindRoot = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.Holder.Instance,
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.new(1, -10, 1, -10),
                        Size = UDim2.new(0, 46, 0, 46),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Background"],
                        BackgroundTransparency = 0.15,
                        ZIndex = 999999
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = MobileBindRoot.Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 2"]
                    }):AddToTheme({Color = 'Outline 2'})

                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = MobileBindRoot.Instance,
                        CornerRadius = UDim.new(0, 8)
                    })

                    local MenuIcon = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = 20,
                        Parent = MobileBindRoot.Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = "≡",
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 999999
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = MenuIcon.Instance
                    })

                    MobileBindRoot.Instance.Active = true

                    local MobileBindPress = nil

                    MobileBindRoot:Connect("InputBegan", function(Input)
                        if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                            MobileBindPress = { Start = Vector2.new(Input.Position.X, Input.Position.Y), Origin = MobileBindRoot.Instance.Position, Moved = false }

                            Library:SetDragLock(true)
                        end
                    end)

                    MobileBindRoot:Connect("InputEnded", function(Input)
                        if MobileBindPress then
                            local State = MobileBindPress

                            MobileBindPress = nil

                            Library:SetDragLock(false)

                            if not State.Moved then
                                task.defer(function()
                                    if UserInputService:GetFocusedTextBox() then
                                        return
                                    end

                                    Window:SetOpen(not Window.IsOpen)
                                end)
                            end
                        end
                    end)

                    Library:Connect(UserInputService.InputEnded, LPH_NO_VIRTUALIZE(function(Input)
                        if Input.UserInputType ~= Enum.UserInputType.Touch and Input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                            return
                        end

                        if MobileBindPress then
                            MobileBindPress = nil
                            Library:SetDragLock(false)
                        end
                    end))

                    Library:Connect(UserInputService.InputChanged, function(Input)
                        local State = MobileBindPress

                        if State and (Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseMovement) then
                            local Delta = Vector2.new(Input.Position.X, Input.Position.Y) - State.Start

                            if Delta.Magnitude > 8 then
                                State.Moved = true
                            end

                            if State.Moved then
                                MobileBindRoot.Instance.Position = UDim2.new(1, State.Origin.X.Offset + Delta.X, 1, State.Origin.Y.Offset + Delta.Y)
                            end
                        end
                    end)

                    Library:Connect(Library.Holder.Instance.Destroying, function()
                        if MobileBindRoot then
                            MobileBindRoot.Instance:Destroy()
                            MobileBindRoot = nil
                        end
                    end)
                end

                function Window:SetOpen(Bool)
                    if Debounce then
                        return
                    end

                    Debounce = true

                    Window.IsOpen = Bool

                    for _, Callback in Window.VisibilityCallbacks do
                        pcall(Callback, Bool)
                    end

                    if Window.FastVisibility then
                        for _, GlowBand in Items["GlowBands"] do
                            GlowBand.Frame.Instance.Visible = Bool
                        end

                        Items["MainFrame"].Instance.Visible = Bool
                        Debounce = false
                    else
                        for _, GlowBand in Items["GlowBands"] do
                            GlowBand.Frame:Fade("BackgroundTransparency", Bool)
                            GlowBand.Frame.Instance.Visible = Bool
                        end

                        if Bool then
                            Window.GlowSync()
                        end

                        Items["MainFrame"]:FadeDescendants(Bool, function()
                            Debounce = false
                        end)

                        -- fade callbacks can be orphaned on mobile; never let Debounce wedge the toggle forever
                        task.delay(0.5, function()
                            if Debounce then
                                Debounce = false
                            end
                        end)
                    end

                    for Index, Value in Library.OpenFrames do
                        Value:SetOpen(false)
                    end
                end

                if IsMobile then
                    function Window:ClampToScreen()
                        task.defer(function()
                            local Frame = Items["MainFrame"].Instance
                            local Screen = Library.Holder.Instance.AbsoluteSize
                            local FrameSize = Frame.AbsoluteSize

                            if Screen.X <= 0 or Screen.Y <= 0 then
                                return
                            end

                            local Position = Frame.Position
                            local X = Position.X.Offset
                            local Y = Position.Y.Offset
                            local NewX = math.clamp(X, 6, math.max(6, Screen.X - FrameSize.X - 6))
                            local NewY = math.clamp(Y, 6, math.max(6, Screen.Y - FrameSize.Y - 6))

                            if X ~= NewX or Y ~= NewY then
                                Frame.Position = UDim2.new(0, NewX, 0, NewY)
                            end
                        end)
                    end
                end

                function Window:Center()
                    local AbsPos = Items["MainFrame"].Instance.AbsolutePosition
                    Items["MainFrame"].Instance.AnchorPoint = Vector2.new(0, 0)
                    task.wait()
                    Items["MainFrame"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)

                    if IsMobile then
                        self:ClampToScreen()
                    end
                end

                Library:Connect(UserInputService.InputBegan, function(Input)
                    if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                        if UserInputService:GetFocusedTextBox() then
                            return
                        end

                        Window:SetOpen(not Window.IsOpen)
                    end
                end)

                if IsMobile and MobileBindRoot then
                    Library:Connect(UserInputService.InputBegan, function(Input)
                        if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                            task.defer(function()
                                if Window.ClampToScreen then
                                    Window.ClampToScreen(Window)
                                end
                            end)
                        end
                    end)
                end

                function Window:SetGlow(Level)
                    Window.GlowLevel = math.clamp(Level, 0, 1)

                    for _, GlowBand in Items["GlowBands"] do
                        local GlowTransparency = 1 - Window.GlowLevel * (0.6 - 0.57 * (GlowBand.Ring - 1) / 15)

                        GlowBand.Frame.Instance:SetAttribute('FadingBackgroundTransparency', (GlowBand.Frame.Instance:GetAttribute('FadingBackgroundTransparency') or 0) + 1)
                        GlowBand.Frame.Instance:SetAttribute('RestingBackgroundTransparency', GlowTransparency)

                        Library:Tween({
                            BackgroundTransparency = GlowTransparency
                        }, nil, GlowBand.Frame.Instance)
                    end
                end

                Window:Center()
                return setmetatable(Window, Library)
            end

            Library.Page = function(Self, Params)
                Params = Params or { }

                local Page = {
                    Name = Params.Name or Params.name or "Page",

                    Window = Self,
                    ColumnsData = { },
                    Items = { },
                    Active = false,
                    Debounce = false
                }

                local Items = { } do
                    Items["Inactive"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Page.Window.Items["Pages"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.new(0, 0, 1, 1),
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Inactive"].Instance,
                        PaddingRight = UDim.new(0, 7),
                        PaddingLeft = UDim.new(0, 7)
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        Parent = Items["Inactive"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Page.Name,
                        AutomaticSize = Enum.AutomaticSize.X,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Size = UDim2.new(0, 0, 0, 15),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, 0),
                        BorderSizePixel = 0,
                        ZIndex = 2
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Inactive"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Inactive"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["Hide"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Inactive"].Instance,
                        Visible = false,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, -7, 1, 4),
                        Size = UDim2.new(1, 14, 0, 4),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Hide"].Instance,
                        Size = UDim2.new(0, 1, 0, 3),
                        Position = UDim2.new(1, 0, 0, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Hide"].Instance,
                        AnchorPoint = Vector2.new(1, 0),
                        Size = UDim2.new(0, 1, 0, 3),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    Items["Hide2"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Inactive"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, -7, 1, 1),
                        Size = UDim2.new(1, 14, 0, 1),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Items["Page"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.Holder.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        Visible = false,
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Page"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalFlex = Enum.UIFlexAlignment.Fill,
                        Padding = UDim.new(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["LeftColumn"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = Items["Page"].Instance,
                        ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        CanvasSize = UDim2.new(0, 0, 0, 0)
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["LeftColumn"].Instance,
                        PaddingTop = UDim.new(0, 6),
                        PaddingBottom = UDim.new(0, 6),
                        PaddingRight = UDim.new(0, 2),
                        PaddingLeft = UDim.new(0, 6)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["LeftColumn"].Instance,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["RightColumn"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = Items["Page"].Instance,
                        ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        CanvasSize = UDim2.new(0, 0, 0, 0)
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["RightColumn"].Instance,
                        PaddingTop = UDim.new(0, 6),
                        PaddingBottom = UDim.new(0, 6),
                        PaddingRight = UDim.new(0, 6),
                        PaddingLeft = UDim.new(0, 2)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["RightColumn"].Instance,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Page.ColumnsData[1] = Items["LeftColumn"]
                    Page.ColumnsData[2] = Items["RightColumn"]

                    Page.Items = Items
                end

                local SubItems = { } do
                    SubItems["Bar"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Page.Window.Items["SubPages"].Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        Visible = false,
                        BorderSizePixel = 0,
                        ZIndex = 2
                    })

                    SubItems["Body"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Page.Window.Items["Content"].Instance,
                        Position = UDim2.new(0, 0, 0, 20),
                        Size = UDim2.new(1, 0, 1, -20),
                        BackgroundTransparency = 1,
                        Visible = false,
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = SubItems["Body"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalFlex = Enum.UIFlexAlignment.Fill,
                        Padding = UDim.new(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = SubItems["Bar"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalFlex = Enum.UIFlexAlignment.Fill,
                        Padding = UDim.new(0, 14),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })
                end

                Page.SubPages = { }
                Page.ActiveSub = nil
                Page.Items["Bar"] = SubItems["Bar"]
                Page.Items["Body"] = SubItems["Body"]

                function Page:SwitchSub(Sub)
                    if Page.ActiveSub == Sub then
                        return
                    end

                    local Old = Page.ActiveSub
                    Page.ActiveSub = Sub

                    if Old then
                        Old.Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        Old.Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})

                        Old.Items["Underline"]:Tween({BackgroundTransparency = 1})

                        Old.Items["Body"].Instance.Visible = false
                        Old.Items["Body"].Instance.Parent = Library.UnusedHolder.Instance
                    end

                    Sub.Items["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                    Sub.Items["Text"]:Tween({TextColor3 = Library.Theme.Text})

                    Sub.Items["Underline"]:Tween({BackgroundTransparency = 0})

                    Sub.Items["Body"].Instance.Parent = Items["Body"].Instance
                    Sub.Items["Body"].Instance.Visible = true
                end

                function Page:Turn()
                    local Old = Page.Window.Current

                    if Old == Page then
                        return
                    end

                    if Page.Debounce then
                        return
                    end

                    if Old and Old.Debounce then
                        return
                    end

                    Page.Debounce = true

                    if Old then
                        Old.Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        Old.Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})

                        Old.Items["Hide2"]:Tween({BackgroundTransparency = 0})
                        Old.Items["Hide"].Instance.Visible = false

                        Old.Items["Inactive"].Instance.Size = UDim2.new(0, 0, 0, 21)
                        Old.Items["Text"].Instance.Position = UDim2.new(0, 0, 0.5, 0)

                        if Old.SubPages then
                            pcall(function()
                                for _, Sub in Old.SubPages do
                                    Sub.Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                                    Sub.Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})

                                    Sub.Items["Underline"]:Tween({BackgroundTransparency = 1})

                                    Sub.Items["Body"].Instance.Visible = false
                                    Sub.Items["Body"].Instance.Parent = Library.UnusedHolder.Instance
                                end

                                Page.Window.SubPageOwners[Page.Window.Current] = nil
                                Old.Items["Bar"].Instance.Visible = false
                                Old.Items["Body"].Instance.Visible = false
                            end)
                        end

                        Old.Items["Page"].Instance.Visible = false
                        Old.Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                    end

                    Library.ActivateSubs(Page)

                    Items["Page"].Instance.Position = UDim2.new(0, 0, 0, #Page.SubPages > 0 and 20 or 0)
                    Items["Page"].Instance.Size = UDim2.new(1, 0, 1, #Page.SubPages > 0 and -20 or 0)
                    Items["Page"].Instance.Parent = Page.Window.Items["Content"].Instance
                    Items["Page"].Instance.Visible = true
                    Page.Debounce = false

                    Items["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                    Items["Text"]:Tween({TextColor3 = Library.Theme.Text})

                    Items["Hide2"]:Tween({BackgroundTransparency = 1})
                    Items["Hide"].Instance.Visible = true

                    Items["Inactive"].Instance.Size = UDim2.new(0, 0, 0, 20)
                    Items["Text"].Instance.Position = UDim2.new(0, 0, 0.5, 1)

                    Page.Window.Current = Page

                    Page.Window:UpdateSubTabs()
                end

                Items["Inactive"]:Connect("MouseButton1Down", function()
                    Page:Turn()
                end)

                if #Page.Window.Pages == 0 then
                    Page:Turn()
                end

                table.insert(Page.Window.Pages, Page)
                return setmetatable(Page, Library)
            end

            Library.ActivateSubs = function(Self)
                if not (Self.SubPages and #Self.SubPages > 0) then
                    return
                end

                pcall(function()
                    local Window = Self.Window

                    Window.SubPageOwners[Self] = true

                    for Owner in Window.SubPageOwners do
                        if Owner ~= Self and Owner.Items["Bar"] then
                            Owner.Items["Bar"].Instance.Visible = false
                        end
                    end

                    for Index, Sub in Self.SubPages do
                        Sub.Items["Tab"].Instance.LayoutOrder = Index
                    end

                    Self.Items["Bar"].Instance.Visible = true
                    Self.Items["Body"].Instance.Visible = true

                    Self.ColumnsData[1].Instance.Visible = false
                    Self.ColumnsData[2].Instance.Visible = false

                    for _, Sub in Self.SubPages do
                        Sub.Items["Body"].Instance.Visible = false
                    end

                    if not Self.ActiveSub then
                        Self.ActiveSub = Self.SubPages[1]
                    end

                    local Active = Self.ActiveSub

                    Active.Items["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                    Active.Items["Text"]:Tween({TextColor3 = Library.Theme.Text})

                    Active.Items["Underline"]:Tween({BackgroundTransparency = 0})

                    Active.Items["Body"].Instance.Parent = Self.Items["Body"].Instance
                    Active.Items["Body"].Instance.Visible = true
                end)
            end

            Library.UpdateSubTabs = function(Self)
                local Window = Self
                local Current = Window.Current

                if not (Current and Current.SubPages and #Current.SubPages > 0) then
                    Window.Items["SubPages"].Instance.Visible = false
                    Window.Items["SubPageLine"].Instance.Visible = false
                    return
                end

                pcall(function()
                    local MaxWidth = Window.Items["SubPages"].Instance.AbsoluteSize.X
                    local Width = -14

                    for _, Sub in Current.SubPages do
                        Width += Sub.Items["Tab"].Instance.AbsoluteSize.X + 14
                    end

                    local Padding = UDim.new(0, 14)

                    if Width > MaxWidth then
                        Padding = UDim.new(0, math.max(4, (MaxWidth + 14 - Width) / math.max(1, #Current.SubPages - 1)))
                    end

                    local Bar = Current.Items["Bar"]
                    local Layout = Bar.Instance:FindFirstChildOfClass("UIListLayout")

                    if Layout then
                        Layout.Padding = Padding
                    end

                    local OwnerActive = Window.SubPageOwners[Current] == true

                    Window.Items["SubPages"].Instance.Visible = OwnerActive
                    Window.Items["SubPageLine"].Instance.Visible = OwnerActive
                end)
            end

            Library.SubPage = function(Self, Params)
                Params = Params or { }

                if not Self.Items["Body"] then
                    return
                end

                local Sub = {
                    Name = Params.Name or Params.name or "SubPage",

                    Page = Self,
                    Window = Self.Window,
                    Items = { }
                }

                local Items = { } do
                    Items["Tab"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Self.Items["Bar"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = "",
                        AutoButtonColor = false,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.new(0, 0, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        ZIndex = 3
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        Parent = Items["Tab"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Sub.Name,
                        AutomaticSize = Enum.AutomaticSize.X,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.new(0, 0, 0, 15),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        BorderSizePixel = 0,
                        ZIndex = 3
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["Underline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Tab"].Instance,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, 0),
                        Size = UDim2.new(1, 0, 0, 1),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        BackgroundColor3 = Library.Theme["Text"]
                    }):AddToTheme({BackgroundColor3 = 'Text'})

                    Items["Body"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = Library.UnusedHolder.Instance,
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        Visible = false,
                        CanvasSize = UDim2.new(0, 0, 0, 0),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Body"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalFlex = Enum.UIFlexAlignment.Fill,
                        Padding = UDim.new(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["LeftColumn"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = Items["Body"].Instance,
                        ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        CanvasSize = UDim2.new(0, 0, 0, 0)
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["LeftColumn"].Instance,
                        PaddingTop = UDim.new(0, 6),
                        PaddingBottom = UDim.new(0, 6),
                        PaddingRight = UDim.new(0, 2),
                        PaddingLeft = UDim.new(0, 6)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["LeftColumn"].Instance,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["RightColumn"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = Items["Body"].Instance,
                        ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        CanvasSize = UDim2.new(0, 0, 0, 0)
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["RightColumn"].Instance,
                        PaddingTop = UDim.new(0, 6),
                        PaddingBottom = UDim.new(0, 6),
                        PaddingRight = UDim.new(0, 6),
                        PaddingLeft = UDim.new(0, 2)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["RightColumn"].Instance,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })
                end

                Sub.ColumnsData = { Items["LeftColumn"], Items["RightColumn"] }
                Sub.Items = Items

                function Sub:Turn()
                    Sub.Page:SwitchSub(Sub)
                end

                Items["Tab"]:Connect("MouseButton1Down", function()
                    Sub:Turn()
                end)

                table.insert(Self.SubPages, Sub)

                if Self.Window.Current == Self then
                    Self.Items["Page"].Instance.Position = UDim2.new(0, 0, 0, 20)
                    Self.Items["Page"].Instance.Size = UDim2.new(1, 0, 1, -20)

                    Self:ActivateSubs()
                    Self.Window:UpdateSubTabs()
                end

                return setmetatable(Sub, Library)
            end

            Library.Section = function(Self, Params)
                Params = Params or { }

                local Section = {
                    Name = Params.Name or Params.name or "Section",
                    Side = Params.Side or Params.side or 1,

                    Window = Self.Window,
                    Page = Self,
                    Items = { },
                }

                local Items = { } do
                    Items["Section"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Section.Page.ColumnsData[Section.Side].Instance,
                        Size = UDim2.new(1, 0, 0, 35),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Section"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Section"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.BoldFont,
                        TextSize = Library.FontSize,
                        Parent = Items["Section"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Section.Name,
                        Size = UDim2.new(1, -10, 0, 15),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 5, 0, 6),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0,
                        Active = true
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["Content"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Section"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 4, 0, 26),
                        Size = UDim2.new(1, -8, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        Padding = UDim.new(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Section"].Instance,
                        PaddingBottom = UDim.new(0, 6)
                    })

                    Section.Items = Items
                    Items["Section"].Instance:SetAttribute('DragBlock', true)
                    Items["Content"].Instance:SetAttribute('NeticContent', true)
                end

                function Section:MakeDraggable()
                    Library.MakeDraggable(Items['Section'], Items['Text'], false, {
                        Section.Page.ColumnsData[1].Instance,
                        Section.Page.ColumnsData[2].Instance
                    }, Section.Page.MultiSections, Section.Page)
                end

                return setmetatable(Section, Library)
            end

            Library.MultiSection = function(Self, Params)
                Params = Params or { }

                local MultiSection = {
                    Side = Params.Side or Params.side or 1,

                    Window = Self.Window,
                    Page = Self,
                    Items = { },
                    Current = nil,
                    Sections = { }
                }

                Self.MultiSections = Self.MultiSections or { }
                table.insert(Self.MultiSections, MultiSection)

                local Items = { } do
                    Items["MultiSection"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = MultiSection.Page.ColumnsData[MultiSection.Side].Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y
                    })
                    Items["MultiSection"].Instance:SetAttribute('DragBlock', true)
                Items["MultiSection"].Instance:SetAttribute('MultiSlot', true)

                    Items["Sections"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = Items["MultiSection"].Instance,
                        BackgroundTransparency = 1,
                        Active = true,
                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                        CanvasSize = UDim2.new(0, 0, 0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        ScrollBarThickness = 0,
                        ClipsDescendants = false,
                        Size = UDim2.new(1, 0, 0, 20),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Sections"].Instance,
                        PaddingLeft = UDim.new(0, 7),
                        PaddingRight = UDim.new(0, 7)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Sections"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 3),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["Inline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["MultiSection"].Instance,
                        Size = UDim2.new(1, 0, 0, 35),
                        Position = UDim2.new(0, 0, 0, 23),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Inline"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Inline"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["Content"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Inline"].Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 4, 0, 7),
                        Size = UDim2.new(1, -8, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.Y
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["Inline"].Instance,
                        PaddingBottom = UDim.new(0, 6)
                    })
                end

                function MultiSection:Add(Name)
                    local NewSection = {
                        Active = false,
                        Items = { },
                        Debounce = false,
                        Torn = false,
                        FromNetic = false,
                    }

                    local NewItems = { } do
                        NewItems["Inactive"] = Library:Create("TextButton", {
                            Name = "\0",
                            FontFace = Library.Font,
                            TextSize = Library.FontSize,
                            Parent = Items["Sections"].Instance,
                            TextColor3 = Color3.fromRGB(0, 0, 0),
                            Text = "",
                            AutoButtonColor = false,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.new(0, 0, 1, 0),
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            BackgroundColor3 = Library.Theme["Inline"]
                        }):AddToTheme({BackgroundColor3 = 'Inline'})

                        Library:Create("UIPadding", {
                            Name = "\0",
                            Parent = NewItems["Inactive"].Instance,
                            PaddingRight = UDim.new(0, 7),
                            PaddingLeft = UDim.new(0, 7)
                        })

                        NewItems["Text"] = Library:Create("TextLabel", {
                            Name = "\0",
                            FontFace = Library.BoldFont,
                            TextSize = Library.FontSize,
                            Parent = NewItems["Inactive"].Instance,
                            Active = false,
                            TextColor3 = Library.Theme["Inactive Text"],
                            Text = Name,
                            AutomaticSize = Enum.AutomaticSize.X,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Size = UDim2.new(0, 0, 0, 15),
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0, 0, 0.5, 1),
                            BorderSizePixel = 0,
                            ZIndex = 2
                        }):AddToTheme({TextColor3 = 'Inactive Text'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = NewItems["Text"].Instance
                        })

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = NewItems["Inactive"].Instance,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            LineJoinMode = Enum.LineJoinMode.Miter,
                            Color = Library.Theme["Outline 1"]
                        }):AddToTheme({Color = 'Outline 1'})

                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = NewItems["Inactive"].Instance,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            LineJoinMode = Enum.LineJoinMode.Miter,
                            Color = Library.Theme["Outline 3"],
                            BorderOffset = UDim.new(0, 1)
                        }):AddToTheme({Color = 'Outline 3'})

                        NewItems["Hide"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = NewItems["Inactive"].Instance,
                            Visible = false,
                            AnchorPoint = Vector2.new(0, 1),
                            Position = UDim2.new(0, -7, 1, 4),
                            Size = UDim2.new(1, 14, 0, 4),
                            ZIndex = 2,
                            BorderSizePixel = 0,
                            BackgroundColor3 = Library.Theme["Inline"]
                        }):AddToTheme({BackgroundColor3 = 'Inline'})

                        Library:Create("Frame", {
                            Name = "\0",
                            Parent = NewItems["Hide"].Instance,
                            Size = UDim2.new(0, 1, 0, 3),
                            Position = UDim2.new(1, 0, 0, 0),
                            ZIndex = 2,
                            BorderSizePixel = 0,
                            BackgroundColor3 = Library.Theme["Outline 1"]
                        }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                        Library:Create("Frame", {
                            Name = "\0",
                            Parent = NewItems["Hide"].Instance,
                            AnchorPoint = Vector2.new(1, 0),
                            Size = UDim2.new(0, 1, 0, 3),
                            ZIndex = 2,
                            BorderSizePixel = 0,
                            BackgroundColor3 = Library.Theme["Outline 1"]
                        }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                        NewItems["Hide2"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = NewItems["Inactive"].Instance,
                            AnchorPoint = Vector2.new(0, 1),
                            Position = UDim2.new(0, -7, 1, 1),
                            Size = UDim2.new(1, 14, 0, 1),
                            ZIndex = 4,
                            BorderSizePixel = 0,
                            BackgroundColor3 = Library.Theme["Inline"]
                        }):AddToTheme({BackgroundColor3 = 'Inline'})

                        NewItems["Content"] = Library:Create("ScrollingFrame", {
                            Name = "\0",
                            Parent = Library.UnusedHolder.Instance,
                            BackgroundTransparency = 1,
                            Active = true,
                            ClipsDescendants = true,
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            CanvasSize = UDim2.new(0, 0, 0, 0),
                            ScrollingDirection = Enum.ScrollingDirection.Y,
                            ScrollBarThickness = 2,
                            ScrollBarImageColor3 = Library.Theme["Inactive Text"],
                            Size = UDim2.new(1, 0, 0, 0),
                            BorderSizePixel = 0
                        }):AddToTheme({ScrollBarImageColor3 = 'Inactive Text'})

                        Library:Create("UIListLayout", {
                            Name = "\0",
                            Parent = NewItems["Content"].Instance,
                            Padding = UDim.new(0, 4),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        })

                        Library:Create("UIPadding", {
                            Name = "\0",
                            Parent = NewItems["Content"].Instance,
                            PaddingRight = UDim.new(0, 3),
                            PaddingBottom = UDim.new(0, 2)
                        })

                        NewSection.Items = NewItems
                    end

                    MultiSection.Items = Items

                    local content_clamp_window = MultiSection.Window.Items["Content"].Instance;

                    local content_clamp_sync = function()
                        local window_height = content_clamp_window.AbsoluteSize.Y;
                        local max_height = math.clamp(window_height - 60, 120, 640);
                        local canvas_height = NewItems["Content"].Instance.AbsoluteCanvasSize.Y + 10;
                        NewItems["Content"].Instance.Size = UDim2.new(1, 0, 0, math.round(math.clamp(canvas_height, 20, max_height)));
                    end;

                    content_clamp_sync();
                    Library:Connect(NewItems["Content"].Instance:GetPropertyChangedSignal('AbsoluteCanvasSize'), content_clamp_sync);
                    Library:Connect(content_clamp_window:GetPropertyChangedSignal('AbsoluteSize'), content_clamp_sync);

                    function NewSection:Turn()
                        local Old = MultiSection.Current

                        if Old == NewSection then
                            return
                        end

                        -- an aborted Turn could leave Debounce wedged forever, blocking all further switches
                        if NewSection.Debounce or (Old and Old.Debounce) then
                            NewSection.Debounce = false
                            if Old then
                                Old.Debounce = false
                            end
                        end

                        NewSection.Debounce = true

                        if Old then
                            Old.Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                            Old.Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})

                            Old.Items["Hide2"]:Tween({BackgroundTransparency = 0})
                            Old.Items["Hide"].Instance.Visible = false

                            Old.Items["Inactive"].Instance.Size = UDim2.new(0, 0, 0, 21)
                            Old.Items["Text"].Instance.Position = UDim2.new(0, 0, 0.5, 0)

                            Old.Items["Content"].Instance.Visible = false
                            pcall(function()
                                Old.Items["Content"].Instance.Parent = Library.UnusedHolder.Instance
                            end)
                        end

                        NewItems["Content"].Instance.Parent = Items["Content"].Instance
                        NewItems["Content"].Instance.Visible = true

                        -- evict any ghost tab content stuck in the shared host so only the active tab renders
                        for _, Ghost in Items["Content"].Instance:GetChildren() do
                            if Ghost ~= NewItems["Content"].Instance and Ghost:IsA("ScrollingFrame") then
                                Ghost.Visible = false
                                pcall(function()
                                    Ghost.Parent = Library.UnusedHolder.Instance
                                end)
                            end
                        end

                        content_clamp_sync()
                        NewSection.Debounce = false

                        NewItems["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                        NewItems["Text"]:Tween({TextColor3 = Library.Theme.Text})

                        NewItems["Hide2"]:Tween({BackgroundTransparency = 1})
                        NewItems["Hide"].Instance.Visible = true

                        NewItems["Inactive"].Instance.Size = UDim2.new(0, 0, 0, 20)
                        NewItems["Text"].Instance.Position = UDim2.new(0, 0, 0.5, 1)

                        MultiSection.Current = NewSection
                    end

                    local TearOff = function()
                        if #MultiSection.Sections <= 1 then
                            return nil
                        end

                        if NewSection.Torn then
                            return nil
                        end

                        NewSection.Torn = true

                        local TabContent = NewItems['Content'].Instance
                        local TabName = NewItems['Text'].Instance.Text
                        local MovedChildren = { }

                        for _, Child in TabContent:GetChildren() do
                            if not Child:IsA('UIListLayout') and not Child:IsA('UIPadding') then
                                table.insert(MovedChildren, Child)
                            end
                        end

                        for Index, Tab in MultiSection.Sections do
                            if Tab == NewSection then
                                table.remove(MultiSection.Sections, Index)
                                break
                            end
                        end

                        if MultiSection.Current == NewSection then
                            MultiSection.Current = nil

                            for _, Tab in MultiSection.Sections do
                                Tab.Debounce = false
                                Tab:Turn()
                                break
                            end
                        end

                        local Float = Self:Section({Name = TabName, Side = MultiSection.Side})

                        for _, Child in MovedChildren do
                            Child.Parent = Float.Items['Content'].Instance
                        end

                        NewItems['Inactive'].Instance:Destroy()
                        TabContent:Destroy()

                        Float:MakeDraggable()

                        return Float
                    end

                    NewSection.TearOff = TearOff

                    local TearDownPos = nil

                    NewItems["Inactive"]:Connect("InputBegan", function(Input)
                        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end

                        if NewSection.FromNetic then
                            return
                        end

                        NewSection:Turn()
                        TearDownPos = Vector2.new(Input.Position.X, Input.Position.Y)
                    end)

                    Library:Connect(UserInputService.InputChanged, function(Input)
                        if not TearDownPos then
                            return
                        end

                        if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end

                        if (Vector2.new(Input.Position.X, Input.Position.Y) - TearDownPos).Magnitude > 8 then
                            TearDownPos = nil

                            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
                                TearOff()
                            end
                        end
                    end)

                    Library:Connect(UserInputService.InputEnded, function(Input)
                        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                            TearDownPos = nil
                        end
                    end)

                    if #MultiSection.Sections == 0 then
                        NewSection:Turn()
                    end

                    table.insert(MultiSection.Sections, NewSection)
                    return setmetatable(NewSection, Library)
                end

                return setmetatable(MultiSection, Library)
            end

            Library.NeticSection = function(Self, Params)
                Params = Params or { }

                local Place = Params.Place or Params.place or Params.Group or Params.group
                local Side = Params.Side or Params.side or 1
                local Registry = Self.Groupboxes or { }
                Self.Groupboxes = Registry

                if not Place then
                    return Self:Section(Params)
                end

                local Key = tostring(Side) .. ':' .. tostring(Place)
                local Existing = Registry[Key]

                if not Existing then
                    local Section = Self:Section(Params)
                    Section:MakeDraggable()
                    Registry[Key] = {
                        ['section'] = Section;
                        ['side'] = Side;
                    }
                    return Section
                end

                if Existing.multi then
                    local NewTab = Existing.multi:Add(Params.Name or Params.name or 'Groupbox')
                    Library:WireMultiDrag(Existing.multi)
                    return NewTab
                end

                local First = Existing.section
                local Multi = Self:MultiSection({Side = Side})
                local FirstTab = Multi:Add(First.Name)

                for _, Child in First.Items['Content'].Instance:GetChildren() do
                    Child.Parent = FirstTab.Items['Content'].Instance
                end

                First.Items['Section'].Instance:Destroy()

                First.MakeDraggable = function()
                    Library.MakeDraggable(Multi.Items['MultiSection'], FirstTab.Items['Inactive'], false, {
                        Multi.Page.ColumnsData[1].Instance,
                        Multi.Page.ColumnsData[2].Instance
                    })
                end

                local SecondTab = Multi:Add(Params.Name or Params.name or 'Groupbox')
                SecondTab.MakeDraggable = function()
                    Library.MakeDraggable(Multi.Items['MultiSection'], SecondTab.Items['Inactive'], false, {
                        Multi.Page.ColumnsData[1].Instance,
                        Multi.Page.ColumnsData[2].Instance
                    })
                end
                Existing.section = nil
                Existing.multi = Multi
                return SecondTab
            end

            Library.Toggle = function(Self, Params)
                Params = Params or { }

                local Toggle = {
                    Name = Params.Name or Params.name or "Toggle",
                    Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                    Default = Params.Default or Params.default or false,
                    Callback = Params.Callback or Params.callback or function() end,

                    Window = Self.Window,
                    Page = Self.Page,
                    Section = Self,

                    Value = false,
                    Items = { },
                    SettingsItem = nil,
                }

                local Parent

                if Params.Parent then
                    Parent = Params.Parent
                else
                    Parent = Toggle.Section.Items["Content"]
                end

                local Items = { } do
                    Items["Toggle"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Parent.Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 12),
                        BorderSizePixel = 0
                    })

                    Items["Indicator"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Toggle"].Instance,
                        Position = UDim2.new(0, 2, 0, 2),
                        Size = UDim2.new(0, 8, 0, 8),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Content"]
                    }):AddToTheme({BackgroundColor3 = 'Content'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Indicator"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Indicator"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["Inline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Indicator"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({BackgroundColor3 = 'Accent'})

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Toggle"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Toggle.Name,
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 18, 0, -1),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["SubElements"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Toggle"].Instance,
                        AnchorPoint = Vector2.new(1, 0),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(1, -1, 0, 0),
                        Size = UDim2.new(0, 0, 1, 0),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["SubElements"].Instance,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        Padding = UDim.new(0, 6),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["Toggle"]:OnHover(function()
                        Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
                    end, function()
                        Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme["Content"]})
                    end)

                    Toggle.Items = Items
                end

                function Toggle:Set(Bool, Instant)
                    Toggle.Value = Bool

                    Library.LockedResting[Items["Inline"].Instance] = true
                    Items["Inline"].Instance:SetAttribute("RestingBackgroundTransparency", Bool and 0 or 1)

                    if Instant then
                        Items["Inline"].Instance.BackgroundTransparency = Bool and 0 or 1
                        Items["Inline"].Instance.Size = Bool and UDim2.new(1, 0, 1, 0) or UDim2.new(0, 0, 0, 0)
                        Items["Text"]:ChangeItemTheme(Bool and {TextColor3 = "Text"} or {TextColor3 = "Inactive Text"})
                        Items["Text"].Instance.TextColor3 = Bool and Library.Theme.Text or Library.Theme["Inactive Text"]
                    elseif Bool then
                        Items["Inline"]:Tween({BackgroundTransparency = 0, Size = UDim2.new(1, 0, 1, 0)})
                        Items["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                        Items["Text"]:Tween({TextColor3 = Library.Theme.Text})
                    else
                        Items["Inline"]:Tween({BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 0)})
                        Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                    end

                    if Toggle.SettingsItem then
                        Toggle.SettingsItem:SetOpen(Bool)
                    end

                    Flags[Toggle.Flag] = Bool

                    if not Instant then
                        Library:SafeCall(Toggle.Callback, Bool)
                    end
                end

                function Toggle:SetVisibility(Bool)
                    Items["Toggle"].Instance.Visible = Bool
                end

                function Toggle:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function Toggle:Colorpicker(Data)
                    Data = Data or { }

                    local Colorpicker = {
                        Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Toggle.Name),
                        Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                        Callback = Data.Callback or Data.callback or function() end,
                        Alpha = Data.Alpha or Data.alpha or 0,

                        Window = Toggle.Window,
                        Page = Toggle.Page,
                        Section = Toggle.Section,
                    }

                    local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                        Parent = Items["SubElements"],
                        Page = Colorpicker.Page,
                        Section = Colorpicker.Section,
                        Flag = Colorpicker.Flag,
                        Default = Colorpicker.Default,
                        Callback = Colorpicker.Callback,
                        Alpha = Colorpicker.Alpha
                    })

                    return NewColorpicker
                end

                function Toggle:Keybind(Data)
                    Data = Data or { }

                    local Keybind = {
                        Name = Data.Name or Data.name or Toggle.Name,
                        Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Toggle.Name),
                        Default = Data.Default or Data.default or Enum.KeyCode.E,
                        Callback = Data.Callback or Data.callback or function() end,
                        Mode = Data.Mode or Data.mode or "Toggle",
                        Press = nil,

                        Window = Toggle.Window,
                        Page = Toggle.Page,
                        Section = Toggle.Section,
                    }

                    local NewKeybind, KeybindItems = Library:CreateKeybind({
                        Parent = Items["SubElements"],
                        Name = Keybind.Name,
                        Page = Keybind.Page,
                        Section = Keybind.Section,
                        Toggle = Toggle,
                        Flag = Keybind.Flag,
                        Default = Keybind.Default,
                        Mode = Keybind.Mode,
                        Callback = Keybind.Callback
                    })

                    return NewKeybind
                end

                function Toggle:Settings()
                    local Settings = {
                        IsOpen = false,
                        Items = { }
                    }

                    Items["Toggle"].Instance.AutomaticSize = Enum.AutomaticSize.Y

                    local SettingsItems = { } do
                        SettingsItems["Content"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = Items["Toggle"].Instance,
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0, 19, 0, 19),
                            Size = UDim2.new(1, -19, 0, 0),
                            Visible = false,
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.Y
                        })

                        Library:Create("UIListLayout", {
                            Name = "\0",
                            Parent = SettingsItems["Content"].Instance,
                            Padding = UDim.new(0, 4),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        })

                        Library:Create("UIPadding", {
                            Name = "\0",
                            Parent = SettingsItems["Content"].Instance,
                            PaddingBottom = UDim.new(0, 6)
                        })

                        SettingsItems["Connect"] = Library:Create("Frame", {
                            Name = "\0",
                            Parent = Items["Toggle"].Instance,
                            Position = UDim2.new(0, 5, 0, 12),
                            Size = UDim2.new(0, 2, 0, 0),
                            BorderSizePixel = 0,
                            BackgroundColor3 = Library.Theme["Outline 2"]
                        }):AddToTheme({BackgroundColor3 = 'Outline 2'})

                        Settings.Items = SettingsItems
                    end

                    function Settings:SetOpen(Bool)
                        if Bool then
                            SettingsItems["Content"].Instance.Visible = true
                            SettingsItems["Connect"]:Tween({Size = UDim2.new(0, 2, 0, SettingsItems["Content"].Instance.AbsoluteSize.Y + 1)})
                        else
                            SettingsItems["Content"].Instance.Visible = false
                            SettingsItems["Connect"]:Tween({Size = UDim2.new(0, 2, 0, 0)})
                        end
                    end

                    Toggle.SettingsItem = Settings
                    return setmetatable(Settings, Library)
                end

                Items["Toggle"]:Connect("MouseButton1Down", function()
                    Toggle:Set(not Toggle.Value)
                end)

                Toggle:Set(Toggle.Default)

                SetFlags[Toggle.Flag] = function(Value, _, Instant)
                    Toggle:Set(Value, Instant)
                end

                return setmetatable(Toggle, Library)
            end

            Library.Button = function(Self, Params)
                Params = Params or { }

                local Button = {
                    Name = Params.Name or Params.name or "Button",
                    Callback = Params.Callback or Params.callback or function() end,

                    Window = Self.Window,
                    Page = Self.Page,
                    Section = Self,
                    Items = { }
                }

                local Parent

                if Params.Parent then
                    Parent = Params.Parent
                else
                    Parent = Button.Section.Items["Content"]
                end

                local Items = { } do
                    Items["Button"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Parent.Instance,
                        Size = UDim2.new(1, 0, 0, 18),
                        Active = true,
                        Selectable = true,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Items["RealButton"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Button"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        AutoButtonColor = false,
                        Position = UDim2.new(0, 2, 0, 0),
                        Size = UDim2.new(1, -4, 0, 18),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Content"]
                    }):AddToTheme({BackgroundColor3 = 'Content'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["RealButton"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["RealButton"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["RealButton"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Button.Name,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0.5, 0, 0.5, -1),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["RealButton"]:OnHover(function()
                        Items["RealButton"].Instance.BackgroundColor3 = Library.Theme["Hovered Element"]
                    end, function()
                        Items["RealButton"].Instance.BackgroundColor3 = Library.Theme.Content
                    end)

                    Button.Items = Items
                end

                function Button:Press()
                    Items["RealButton"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                    Items["RealButton"].Instance.BackgroundColor3 = Library.Theme.Accent

                    task.delay(0.1, function()
                        Items["RealButton"]:ChangeItemTheme({BackgroundColor3 = "Content"})
                        Items["RealButton"].Instance.BackgroundColor3 = Library.Theme.Content
                    end)

                    Library:SafeCall(Button.Callback)
                end

                function Button:SetVisibility(Bool)
                    Items["Button"].Instance.Visible = Bool
                end

                function Button:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                Items["RealButton"]:Connect("MouseButton1Down", function()
                    Button:Press()
                end)

                return setmetatable(Button, Library)
            end

            Library.Slider = function(Self, Params)
                Params = Params or { }

                local Slider = {
                    Name = Params.Name or Params.name or "Slider",
                    Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                    Default = Params.Default or Params.default or 0,
                    Min = Params.Min or Params.min or 0,
                    Max = Params.Max or Params.max or 100,
                    Callback = Params.Callback or Params.callback or function() end,
                    Decimals = Params.Decimals or Params.decimals or 0,
                    Suffix = Params.Suffix or Params.suffix or "",

                    Window = Self.Window,
                    Page = Self.Page,
                    Section = Self,

                    Value = 0,
                    Sliding = false,
                    Items = { }
                }

                local Parent

                if Params.Parent then
                    Parent = Params.Parent
                else
                    Parent = Slider.Section.Items["Content"]
                end

                local Items = { } do
                    Items["Slider"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Parent.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, IsMobile and 34 or 26),
                        BorderSizePixel = 0
                    })

                    Items["RealSlider"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Slider"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, 2, 1, 0),
                        Size = UDim2.new(1, -4, 0, IsMobile and 14 or 5),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Content"]
                    }):AddToTheme({BackgroundColor3 = 'Content'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["RealSlider"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["RealSlider"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Items["Accent"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["RealSlider"].Instance,
                        Size = UDim2.new(0.5, 0, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({BackgroundColor3 = 'Accent'})

                    Items["Value"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Slider"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = "1871ft",
                        AnchorPoint = Vector2.new(1, 0),
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(1, -2, 0, 6),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Value"].Instance
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Slider"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Slider.Name,
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 1, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["RealSlider"]:OnHover(function()
                        Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
                    end, function()
                        Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme["Content"]})
                    end)

                    Slider.Items = Items
                end

                function Slider:Set(Value)
                    Slider.Value = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Decimals)

                    Items["Accent"]:Tween({Size = UDim2.new((Slider.Value - Slider.Min) / (Slider.Max - Slider.Min), 0, 1, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    Items["Value"].Instance.Text = string.format("%s%s", Slider.Value, Slider.Suffix)

                    Flags[Slider.Flag] = Slider.Value
                    Library:SafeCall(Slider.Callback, Slider.Value)
                end

                function Slider:SetVisibility(Bool)
                    Items["Slider"].Instance.Visible = Bool
                end

                function Slider:GetSize(Input)
                    local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / Items["RealSlider"].Instance.AbsoluteSize.X
                    local Value = ((Slider.Max - Slider.Min) * SizeX) + Slider.Min

                    return Value
                end

                function Slider:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                local InputChanged

                local function StartSlide(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        if Slider.SlideInput == Input then
                            return
                        end

                        Slider.SlideInput = Input
                        Slider.Sliding = true

                        Library:SetDragLock(true)

                        if IsMobile and Input.UserInputType == Enum.UserInputType.Touch then
                            Slider.SlideStartX = Input.Position.X
                            Slider.SlideStartValue = Slider.Value
                        else
                            Slider:Set(Slider:GetSize(Input))
                        end

                        if InputChanged then
                            return
                        end

                        InputChanged = Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                Library:SetDragLock(false)

                                Slider.SlideInput = nil
                                Slider.Sliding = false

                                InputChanged:Disconnect()
                                InputChanged = nil
                            end
                        end)
                    end
                end

                Items["RealSlider"]:Connect("InputBegan", StartSlide)

                if IsMobile then
                    Items["Slider"]:Connect("InputBegan", StartSlide)
                end

                Library:Connect(UserInputService.InputChanged, LPH_NO_VIRTUALIZE(function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                        if Slider.Sliding then
                            local Value

                            if IsMobile and Input.UserInputType == Enum.UserInputType.Touch then
                                local Delta = Input.Position.X - (Slider.SlideStartX or Input.Position.X)
                                local TrackWidth = math.max(Items["RealSlider"].Instance.AbsoluteSize.X, 1)

                                Value = (Slider.SlideStartValue or Slider.Value) + (Slider.Max - Slider.Min) * Delta / TrackWidth
                            else
                                Value = Slider:GetSize(Input)
                            end

                            Slider:Set(Value)
                        end
                    end
                end))

                Slider:Set(Slider.Default)

                SetFlags[Slider.Flag] = function(Value)
                    Slider:Set(Value)
                end

                return setmetatable(Slider, Library)
            end

            Library.Dropdown = function(Self, Params)
                Params = Params or { }

                local Dropdown = {
                    Name = Params.Name or Params.name or "Dropdown",
                    OptionItems = Params.Items or Params.items or { },
                    Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                    Default = Params.Default or Params.default or "",
                    Callback = Params.Callback or Params.callback or function() end,
                    Multi = Params.Multi or Params.multi or false,
                    MaxSize = Params.MaxSize or Params.max_size or 200,

                    Window = Self.Window,
                    Page = Self.Page,
                    Section = Self,

                    Value = { },
                    Options = { },
                    Count = 0,
                    IsOpen = false,
                    Items = { }
                }

                local RowHeight = 12
                local RowGap = 5
                local HolderPadding = 6

                local Parent

                if Params.Parent then
                    Parent = Params.Parent
                else
                    Parent = Dropdown.Section.Items["Content"]
                end

                local Items = { } do
                    Items["Dropdown"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Parent.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 35),
                        BorderSizePixel = 0
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Dropdown"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Dropdown.Name,
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 1, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["RealDropdown"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Dropdown"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, 2, 1, 0),
                        Size = UDim2.new(1, -4, 0, 18),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["RealDropdown"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["RealDropdown"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["Value"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["RealDropdown"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = "...",
                        AnchorPoint = Vector2.new(0, 0.5),
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 6, 0.5, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Value"].Instance
                    })

                    Items["OptionHolder"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Library.UnusedHolder.Instance,
                        Visible = false,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Size = UDim2.new(0, 0, 0, 0),
                        Position = UDim2.new(0, 979, 0, 167),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["OptionHolder"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["OptionHolder"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Items["OptionHolder"].Instance,
                        PaddingTop = UDim.new(0, HolderPadding),
                        PaddingBottom = UDim.new(0, HolderPadding),
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Items["OptionScroll"] = Library:Create("ScrollingFrame", {
                        Name = "\0",
                        Parent = Items["OptionHolder"].Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        Active = true,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        CanvasSize = UDim2.new(0, 0, 0, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        ScrollBarThickness = 2,
                        ScrollBarImageColor3 = Library.Theme["Inactive Text"],
                        ScrollBarImageTransparency = 0.35,
                        VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                        ClipsDescendants = true
                    }):AddToTheme({ScrollBarImageColor3 = 'Inactive Text'})

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["OptionScroll"].Instance,
                        Padding = UDim.new(0, RowGap),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["RealDropdown"]:OnHover(function()
                        Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
                    end, function()
                        Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme["Content"]})
                    end)

                    Dropdown.Items = Items
                end

                Dropdown.Holder = Items["OptionHolder"]

                function Dropdown:Set(Value)
                    if Dropdown.Multi then
                        if type(Value) ~= "table" then
                            return
                        end

                        Dropdown.Value = Value

                        for Index, OptionData in Dropdown.Options do
                            if not table.find(Value, OptionData.Name) then
                                OptionData.IsSelected = false
                                OptionData:ToggleState("Inactive")
                            end
                        end

                        for Index, Value in Value do
                            local OptionData = Dropdown.Options[Value]

                            if OptionData then
                                OptionData.IsSelected = true
                                OptionData:ToggleState("Active")
                            end
                        end

                        Flags[Dropdown.Flag] = Value
                        Items["Value"].Instance.Text = table.concat(Value, ", ")
                    else
                        if not Dropdown.Options[Value] then
                            return
                        end

                        local OptionData = Dropdown.Options[Value]

                        Dropdown.Value = Value

                        for Index, Value in Dropdown.Options do
                            if Value ~= OptionData then
                                Value.IsSelected = false
                                Value:ToggleState("Inactive")
                            else
                                Value.IsSelected = true
                                Value:ToggleState("Active")
                            end
                        end

                        Flags[Dropdown.Flag] = Value
                        Items["Value"].Instance.Text = Value
                    end

                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end

                function Dropdown:Add(Value)
                    local OptionButton = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["OptionScroll"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Value,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, RowHeight),
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = OptionButton.Instance
                    })

                    local Marker = Library:Create("Frame", {
                        Name = "\0",
                        Parent = OptionButton.Instance,
                        Size = UDim2.new(0, 2, 0, 9),
                        Position = UDim2.new(1, -5, 0.5, 0),
                        AnchorPoint = Vector2.new(1, 0.5),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Outline 1"]
                    }):AddToTheme({BackgroundColor3 = 'Outline 1'})

                    local OptionData = {
                        Button = OptionButton,
                        Text = OptionButton,
                        Marker = Marker,
                        Name = Value,
                        IsSelected = false
                    }

                    OptionButton:OnHover(function()
                        if OptionData.IsSelected then return end
                        OptionButton:Tween({TextColor3 = Library.Theme.Text})
                    end, function()
                        if OptionData.IsSelected then return end
                        OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                    end)

                    function OptionData:ToggleState(Value)
                        if Value == "Active" then
                            OptionData.Text:ChangeItemTheme({TextColor3 = "Accent"})
                            OptionData.Text:Tween({TextColor3 = Library.Theme.Accent})
                            OptionData.Marker:ChangeItemTheme({BackgroundColor3 = "Accent"})
                            OptionData.Marker:Tween({BackgroundColor3 = Library.Theme.Accent})
                        else
                            OptionData.Text:ChangeItemTheme({TextColor3 = "Inactive Text"})
                            OptionData.Text:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                            OptionData.Marker:ChangeItemTheme({BackgroundColor3 = "Outline 1"})
                            OptionData.Marker:Tween({BackgroundColor3 = Library.Theme["Outline 1"]})
                        end
                    end

                    function OptionData:Set()
                        OptionData.IsSelected = not OptionData.IsSelected

                        if Dropdown.Multi then
                            local Index = table.find(Dropdown.Value, OptionData.Name)

                            if Index then
                                table.remove(Dropdown.Value, Index)
                            else
                                table.insert(Dropdown.Value, OptionData.Name)
                            end

                            OptionData:ToggleState(Index and "Inactive" or "Active")

                            Flags[Dropdown.Flag] = Dropdown.Value

                            local TextFormat = #Dropdown.Value > 0 and table.concat(Dropdown.Value, ", ") or "..."
                            Items["Value"].Instance.Text = TextFormat
                        else
                            if OptionData.IsSelected then
                                Dropdown.Value = OptionData.Name
                                Flags[Dropdown.Flag] = OptionData.Name

                                OptionData.IsSelected = true
                                OptionData:ToggleState("Active")

                                for Index, Value in Dropdown.Options do
                                    if Value ~= OptionData then
                                        Value.IsSelected = false
                                        Value:ToggleState("Inactive")
                                    end
                                end

                                Items["Value"].Instance.Text = OptionData.Name
                            else
                                Dropdown.Value = { }
                                Flags[Dropdown.Flag] = nil

                                OptionData.IsSelected = false
                                OptionData:ToggleState("Inactive")

                                Items["Value"].Instance.Text = "..."
                            end
                        end

                        Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                    end

                    OptionData.Button:Connect("Activated", function()
                        if Dropdown.IsOpen then
                            OptionData:Set()
                        end
                    end)

                    Dropdown.Options[OptionData.Name] = OptionData
                    Dropdown.Count = Dropdown.Count + 1
                    return OptionData
                end

                function Dropdown:Remove(Option)
                    if Dropdown.Options[Option] then
                        Dropdown.Options[Option].Button.Instance:Destroy()
                        Dropdown.Options[Option] = nil
                        Dropdown.Count = Dropdown.Count - 1
                    end
                end

                function Dropdown:Refresh(List)
                    for Index, Value in Dropdown.Options do
                        Dropdown:Remove(Value.Name)
                    end

                    for Index, Value in List do
                        Dropdown:Add(Value)
                    end
                end

                function Dropdown:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function Dropdown:SetVisibility(Bool)
                    Items["Dropdown"].Instance.Visible = Bool
                end

                local OptionHolder = Items["OptionHolder"].Instance
                local RealDropdown = Items["RealDropdown"].Instance
                local IsSettings = Dropdown.Section and Dropdown.Section.IsSettings

                local function IsInside(Object, Input)
                    local Position = Input.Position
                    local Origin, Size = Object.AbsolutePosition, Object.AbsoluteSize

                    return Position.X >= Origin.X and Position.X <= Origin.X + Size.X
                        and Position.Y >= Origin.Y and Position.Y <= Origin.Y + Size.Y
                end

                local function PositionHolder()
                    local Origin, Size = RealDropdown.AbsolutePosition, RealDropdown.AbsoluteSize
                    local Content = Dropdown.Count * RowHeight + math.max(Dropdown.Count - 1, 0) * RowGap + HolderPadding * 2

                    OptionHolder.Size = UDim2.fromOffset(Size.X + 0.5, math.min(Content, Dropdown.MaxSize))
                    return Origin.X, Origin.Y + Size.Y + 10
                end

                local AnimationVersion = 0
                local AnimationTweens = {}
                local AnimationConnection

                local function CancelAnimation()
                    AnimationVersion += 1

                    if AnimationConnection then
                        AnimationConnection:Disconnect()
                        AnimationConnection = nil
                    end

                    for _, Tween in AnimationTweens do
                        Tween:Cancel()
                    end

                    table.clear(AnimationTweens)
                end

                local function AnimateHolder(Open)
                    CancelAnimation()
                    local Version = AnimationVersion
                    local Animate = Library.Animation.Time > 0
                    local WasVisible = OptionHolder.Visible
                    local X, Y = PositionHolder()

                    if Open and not WasVisible then
                        OptionHolder.Position = UDim2.fromOffset(X, Y - 10)
                    end

                    OptionHolder.Visible = true
                    local Descendants = OptionHolder:GetDescendants()
                    table.insert(Descendants, OptionHolder)

                    for _, Child in Descendants do
                        local Properties = {}

                        for _, Property in Library:GetTweenProperty(Child) do
                            local RestingKey = "Resting" .. Property
                            local Resting = Child:GetAttribute(RestingKey)

                            if Resting == nil then
                                Resting = Child[Property]
                                Child:SetAttribute(RestingKey, Resting)
                            end

                            if Open and not WasVisible then
                                Child[Property] = 1
                            end

                            Properties[Property] = Open and Resting or 1
                        end

                        if next(Properties) then
                            if Animate then
                                table.insert(AnimationTweens, Library:Tween(Properties, nil, Child))
                            else
                                for Property, Value in Properties do
                                    Child[Property] = Value
                                end
                            end
                        end
                    end

                    local function Finish()
                        if AnimationVersion ~= Version or Dropdown.IsOpen ~= Open then
                            return
                        end

                        if AnimationConnection then
                            AnimationConnection:Disconnect()
                            AnimationConnection = nil
                        end

                        table.clear(AnimationTweens)

                        if not Open then
                            OptionHolder.Visible = false
                            OptionHolder.Parent = Library.UnusedHolder.Instance
                        end
                    end

                    local Position = UDim2.fromOffset(X, Open and Y or Y - 20)

                    if Animate then
                        local Tween = Items["OptionHolder"]:Tween({Position = Position})
                        table.insert(AnimationTweens, Tween)
                        AnimationConnection = Tween.Completed:Connect(function(State)
                            if State == Enum.PlaybackState.Completed then
                                Finish()
                            end
                        end)
                    else
                        OptionHolder.Position = Position
                        Finish()
                    end
                end

                function Dropdown:SetOpen(Bool)
                    Bool = Bool == true

                    if Dropdown.IsOpen == Bool then
                        return
                    end

                    Dropdown.IsOpen = Bool

                    if not Bool then
                        Library.OpenFrames[Dropdown] = nil
                        AnimateHolder(false)
                        return
                    end

                    for Index, Value in Library.OpenFrames do
                        if Value ~= Dropdown and Value ~= IsSettings and not Params.Parent then
                            Value:SetOpen(false)
                        end
                    end

                    OptionHolder.Parent = Library.Holder.Instance
                    local Descendants = OptionHolder:GetDescendants()
                    table.insert(Descendants, OptionHolder)
                    local ZIndex = Library.ZIndexOrder.OptionHolder + (Params.Parent and 3 or 0)

                    for Index, Value in Descendants do
                        if not Value.ClassName:find("UI") then
                            Value.ZIndex = ZIndex
                        end
                    end

                    Library.OpenFrames[Dropdown] = Dropdown
                    AnimateHolder(true)
                end

                Library:Connect(OptionHolder.Destroying, CancelAnimation)

                Items["RealDropdown"]:Connect("Activated", function()
                    Dropdown:SetOpen(not Dropdown.IsOpen)
                end)

                Library:Connect(UserInputService.InputBegan, function(Input)
                    if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                        return
                    end

                    if not Dropdown.IsOpen or IsInside(RealDropdown, Input) or IsInside(OptionHolder, Input) then
                        return
                    end

                    Dropdown:SetOpen(false)
                end)

                local function RefreshHolder()
                    if Dropdown.IsOpen then
                        AnimateHolder(true)
                    end
                end

                Library:Connect(RealDropdown:GetPropertyChangedSignal("AbsolutePosition"), RefreshHolder)
                Library:Connect(RealDropdown:GetPropertyChangedSignal("AbsoluteSize"), RefreshHolder)
                Library:Connect(Library.Holder.Instance:GetPropertyChangedSignal("AbsoluteSize"), RefreshHolder)

                for Index, Value in Dropdown.OptionItems do
                    Dropdown:Add(Value)
                end

                Dropdown:Set(Dropdown.Default)

                SetFlags[Dropdown.Flag] = function(Value)
                    Dropdown:Set(Value)
                end

                return setmetatable(Dropdown, Library)
            end

            Library.Label = function(Self, Params)
                Params = Params or { }

                local Label = {
                    Name = Params.Name or Params.name or "Label",

                    Window = Self.Window,
                    Page = Self.Page,
                    Section = Self,

                    Items = { }
                }

                local Parent

                if Params.Parent then
                    Parent = Params.Parent
                else
                    Parent = Label.Section.Items["Content"]
                end

                local Items = { } do
                    Items["Label"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Parent.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 12),
                        BorderSizePixel = 0
                    })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Label"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Label.Name,
                        Size = UDim2.new(0, 0, 0, 12),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 1, 0, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Text"].Instance
                    })

                    Items["SubElements"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Label"].Instance,
                        AnchorPoint = Vector2.new(1, 0),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(1, 0, 0, 0),
                        Size = UDim2.new(0, 0, 1, 0),
                        BorderSizePixel = 0
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["SubElements"].Instance,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        Padding = UDim.new(0, 6),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Label.Items = Items
                end

                function Label:SetVisibility(Bool)
                    Items["Label"].Instance.Visible = Bool
                end

                function Label:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function Label:Colorpicker(Data)
                    Data = Data or { }

                    local Colorpicker = {
                        Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                        Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                        Callback = Data.Callback or Data.callback or function() end,
                        Alpha = Data.Alpha or Data.alpha or 0,

                        Window = Label.Window,
                        Page = Label.Page,
                        Section = Label.Section,
                    }

                    local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                        Parent = Items["SubElements"],
                        Page = Colorpicker.Page,
                        Section = Colorpicker.Section,
                        Flag = Colorpicker.Flag,
                        Default = Colorpicker.Default,
                        Callback = Colorpicker.Callback,
                        Alpha = Colorpicker.Alpha
                    })

                    return NewColorpicker
                end

                function Label:Keybind(Data)
                    Data = Data or { }

                    local Keybind = {
                        Name = Data.Name or Data.name or Label.Name,
                        Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                        Default = Data.Default or Data.default or Enum.KeyCode.E,
                        Callback = Data.Callback or Data.callback or function() end,
                        Mode = Data.Mode or Data.mode or "Toggle",

                        Window = Label.Window,
                        Page = Label.Page,
                        Section = Label.Section,
                    }

                    local NewKeybind, KeybindItems = Library:CreateKeybind({
                        Parent = Items["SubElements"],
                        Name = Keybind.Name,
                        Page = Keybind.Page,
                        Section = Keybind.Section,
                        Flag = Keybind.Flag,
                        Default = Keybind.Default,
                        Mode = Keybind.Mode,
                        Callback = Keybind.Callback
                    })

                    return NewKeybind
                end

                Label:SetText(Label.Name)

                return setmetatable(Label, Library)
            end

            Library.Textbox = function(Self, Params)
                Params = Params or { }

                local Textbox = {
                    Name = Params.Name or Params.name or "Textbox",
                    Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                    Default = Params.Default or Params.default or "",
                    Callback = Params.Callback or Params.callback or function() end,
                    Finished = Params.Finished or Params.finished or false,
                    Placeholder = Params.Placeholder or Params.placeholder or "",
                    Numeric = Params.Numeric or Params.numeric or false,

                    Window = Self.Window,
                    Page = Self.Page,
                    Section = Self,
                    Value = "",

                    Items = { },
                }

                local Parent

                if Params.Parent then
                    Parent = Params.Parent
                else
                    Parent = Textbox.Section.Items["Content"]
                end

                local Items = { } do
                    Items["Textbox"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Parent.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 20),
                        BorderSizePixel = 0
                    })

                    Items["Background"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Textbox"].Instance,
                        ClipsDescendants = true,
                        AnchorPoint = Vector2.new(0, 1),
                        Size = UDim2.new(1, -4, 0, 18),
                        Position = UDim2.new(0, 2, 1, 0),
                        Selectable = true,
                        Active = true,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Background"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 1"]
                    }):AddToTheme({Color = 'Outline 1'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Background"].Instance,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        LineJoinMode = Enum.LineJoinMode.Miter,
                        Color = Library.Theme["Outline 3"],
                        BorderOffset = UDim.new(0, 1)
                    }):AddToTheme({Color = 'Outline 3'})

                    Items["Input"] = Library:Create("TextBox", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Background"].Instance,
                        Active = false,
                        Selectable = false,
                        AnchorPoint = Vector2.new(0, 0.5),
                        PlaceholderColor3 = Library.Theme["Inactive Text"],
                        PlaceholderText = Textbox.Placeholder,
                        Size = UDim2.new(1, -12, 0, 12),
                        TextColor3 = Library.Theme["Text"],
                        Text = "",
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 6, 0.5, 0),
                        CursorPosition = -1,
                        ClearTextOnFocus = false,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text', PlaceholderColor3 = 'Inactive Text'})

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Input"].Instance
                    })

                    Textbox.Items = Items
                end

                function Textbox:SetVisibility(Bool)
                    Items["Textbox"].Instance.Visible = Bool
                end

                function Textbox:SetText(Text)
                    Items["Text"].Instance.Text = tostring(Text)
                end

                function Textbox:Set(Value)
                    if Textbox.Numeric then
                        if (not tonumber(Value)) and string.len(tostring(Value)) > 0 then
                            Value = Textbox.Value
                        end
                    end

                    Textbox.Value = Value
                    Items["Input"].Instance.Text = Value
                    Flags[Textbox.Flag] = Value

                    Library:SafeCall(Textbox.Callback, Value)
                end

                if Textbox.Finished then
                    Items["Input"]:Connect("FocusLost", function(PressedEnterQuestionMark)
                        if PressedEnterQuestionMark then
                            Textbox:Set(Items["Input"].Instance.Text)
                        end
                    end)
                else
                    Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                        Textbox:Set(Items["Input"].Instance.Text)
                    end)
                end

                Textbox:Set(Textbox.Default)

                SetFlags[Textbox.Flag] = function(Value)
                    Textbox:Set(Value)
                end

                return setmetatable(Textbox, Library)
            end

            Library.InitWindow = function(Self)
                local SettingsPage = Self:Page({Name = "settings"}) do
                    local ConfigsSection = SettingsPage:Section({Name = "configs", Side = 2}) do
                        local ConfigsDropdown = ConfigsSection:Dropdown({
                            Name = "configs",
                            Flag = "configs_dropdown",
                            Items = { },
                            Multi = false,
                            Callback = function(Value)
                                ConfigSelected = Value
                            end
                        })

                        ConfigsSection:Textbox({
                            Flag = "config_name",
                            Placeholder = "",
                            Callback = function(Value)
                                ConfigName = Value
                            end
                        })

                        ConfigsSection:Button({
                            Name = "create",
                            Callback = function()
                                if ConfigName then
                                    if ConfigName == "" then
                                        return
                                    end

                                    writefile(ConfigsFolder .. ConfigName .. ".json", Library:GetConfig())
                                    Library:GetConfigsList(ConfigsDropdown)

                                    Library:Notification{Name = "created config succesfully", Time = 3}
                                end
                            end
                        })

                        ConfigsSection:Button({
                            Name = "delete",
                            Callback = function()
                                if ConfigSelected then
                                    if isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                                        delfile(ConfigsFolder .. ConfigSelected .. ".json")
                                        Library:GetConfigsList(ConfigsDropdown)

                                        Library:Notification{Name = "deleted config succesfully", Time = 3}
                                    end
                                end
                            end
                        })

                        ConfigsSection:Button({
                            Name = "load",
                            Callback = function()
                                if ConfigSelected then
                                    if isfile(ConfigsFolder.. ConfigSelected .. ".json") then
                                        local ConfigContent = readfile(ConfigsFolder.. ConfigSelected .. ".json")
                                        local Success, Error = Library:LoadConfig(ConfigContent)

                                        if Success then
                                            Library:Notification{Name = "loaded config succesfully", Time = 3}
                                        else
                                            Library:Notification{Name = "failed to load config: ".. Error, Time = 3}
                                        end
                                    end
                                end
                            end
                        })

                        ConfigsSection:Button({
                            Name = "save",
                            Callback = function()
                                if ConfigSelected then
                                    if isfile(ConfigsFolder.. ConfigSelected .. ".json") then
                                        local Success, Error = pcall(function()
                                            writefile(ConfigsFolder .. ConfigSelected .. ".json", Library:GetConfig())
                                        end)

                                        if Success then
                                            Library:Notification{Name = "saved config succesfully", Time = 3}
                                        else
                                            Library:Notification{Name = "failed to save config: ".. Error, Time = 3}
                                        end
                                    end
                                end
                            end
                        })

                        ConfigsSection:Button({
                            Name = "refresh",
                            Callback = function()
                                Library:GetConfigsList(ConfigsDropdown)
                            end
                        })

                        Library:GetConfigsList(ConfigsDropdown)
                    end

                    local ThemingSection = SettingsPage:Section({Name = "theming", Side = 1}) do
                        for Index, Value in Library.Theme do
                            ThemingSection:Label({Name = Index}):Colorpicker({
                                Name = Index,
                                Flag = Index,
                                Default = Value,
                                Callback = function(Value)
                                    Library.Theme[Index] = Value
                                    Library:ChangeTheme(Index, Value)
                                end
                            })
                        end

                        ThemingSection:Slider({
                            Name = "glow intensity",
                            Min = 0,
                            Max = 100,
                            Default = 100,
                            Decimals = 1,
                            Suffix = "%",
                            Callback = function(Value)
                                if Library.MainWindow then
                                    Library.MainWindow.DesiredGlow = Value / 100
                                    Library.MainWindow:SetGlow(Value / 100)
                                end
                            end
                        })
                    end

                    local OtherSection = SettingsPage:Section({Name = "other", Side = 2}) do
                        OtherSection:Button({
                            Name = "unload",
                            Callback = function()
                                Library:Exit()
                            end
                        })

                        OtherSection:Toggle({
                            Name = "glow",
                            Flag = "glow_enabled",
                            Default = true,
                            Callback = function(Value)
                                if not Library.MainWindow then
                                    return
                                end

                                if Value then
                                    Library.MainWindow:SetGlow(Library.MainWindow.DesiredGlow or 1)
                                else
                                    Library.MainWindow.DesiredGlow = Library.MainWindow.GlowLevel
                                    Library.MainWindow:SetGlow(0)
                                end
                            end
                        })

                        OtherSection:Label({Name = "ui bind"}):Keybind({Flag = "uibind", Mode = "Toggle", Default = Enum.KeyCode.RightShift, Callback = function(Value)
                            Library.MenuKeybind = Flags["uibind"].Key
                        end})

                        OtherSection:Dropdown({
                            Name = "animation style",
                            Items = {"Linear", "Quad", "Quart", "Back", "Bounce", "Circular", "Cubic", "Elastic", "Exponential", "Sine", "Quint"},
                            Default = "Cubic",
                            Callback = function(Value)
                                Library.Animation.Style = Value
                            end
                        })

                        OtherSection:Dropdown({
                            Name = "animation direction",
                            Items = {"In", "Out", "InOut"},
                            Default = "Out",
                            Callback = function(Value)
                                Library.Animation.Direction = Value
                            end
                        })

                        OtherSection:Slider({
                            Name = "animation time",
                            Min = 0,
                            Max = 1,
                            Default = 0.25,
                            Decimals = 0.01,
                            Suffix = "s",
                            Callback = function(Value)
                                Library.Animation.Time = Value
                            end
                        })
                    end
                end
            end
        end
    end
end 

getgenv().Library = Library
return Library
end)()

local Library = getgenv().Library or __Library


if type(Library) ~= 'table' then
	error('rivals adapter: Library.lua must be loaded before the adapter', 0)
end

do
	local OriginalWindow = Library.Window
	local OriginalPage = Library.Page
	local OriginalSection = Library.Section
	local OriginalSubPage = Library.SubPage
	local OriginalMultiSection = Library.MultiSection
	local OriginalToggle = Library.Toggle
	local OriginalSlider = Library.Slider
	local OriginalDropdown = Library.Dropdown
	local OriginalButton = Library.Button
	local OriginalLabel = Library.Label
	local OriginalWatermark = Library.Watermark
	local OriginalKeybindList = Library.KeybindList
	local OriginalExit = Library.Exit
	local OriginalLoadConfig = Library.LoadConfig

	Library.OnUnload = Library.OnUnload or {}
	Library.Unloaded = false
	Library.Open = true

	Library.Options = Library.Options or {}
	Library.Toggles = Library.Toggles or {}
	Library.Alpha = Library.Alpha or {}
	Library.Instances = Library.Instances or {}
	Library.Strokes = Library.Strokes or {}
	Library.Scale = Library.Scale or 1

	Library.MenuKey = Library.MenuKey or Enum.KeyCode.RightShift
	Library.MenuKeybind = Library.MenuKeybind or tostring(Library.MenuKey)

	getgenv().font_indexes = {"ProggyClean", "Tahoma", "Verdana", "SmallestPixel", "ProggyTiny", "Minecraftia", "Tahoma Bold"};

	local font_files = {
		["ProggyClean"] = "ProggyClean.ttf",
		["Tahoma"] = "fs-tahoma-8px.ttf",
		["Verdana"] = "Verdana-Font.ttf",
		["SmallestPixel"] = "smallest_pixel-7.ttf",
		["ProggyTiny"] = "ProggyTiny.ttf",
		["Minecraftia"] = "Minecraftia-Regular.ttf",
		["Tahoma Bold"] = "tahoma_bold.ttf",
	};

	getgenv().fonts = setmetatable({}, {
		__index = function(_, k)
			return Library.Font
		end
	});
	local fonts = getgenv().fonts;

	pcall(makefolder, "eteritum");
	pcall(makefolder, "eteritum/rivals");
	pcall(makefolder, "eteritum/rivals/fonts");

	task.spawn(function()
		for name, suffix in font_files do
			local ttf_path = "eteritum/rivals/fonts/" .. suffix;
			local font_path = "eteritum/rivals/fonts/" .. name .. ".font";

			if not isfile(ttf_path) then
				local okFont, font_data = pcall(game.HttpGet, game, "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/" .. suffix);
				if okFont and type(font_data) == "string" and #font_data > 0 then
					writefile(ttf_path, font_data);
				else
					continue;
				end;
			end;

			local data = {
				name = name,
				faces = {{
					name = "Normal",
					weight = 400,
					style = "Normal",
					assetId = getcustomasset(ttf_path),
				}},
			};

			writefile(font_path, game:GetService("HttpService"):JSONEncode(data));

			fonts[name] = Font.new(getcustomasset(font_path), Enum.FontWeight.Regular, Enum.FontStyle.Normal);
		end;
	end);

	local function ConfigPath(Name)
		return Library.Directory .. Library.Folders.Configs .. '/' .. tostring(Name) .. '.json'
	end

	local function Normalize(Params)
		if type(Params) == 'string' then
			Params = { Name = Params }
		end

		Params = Params or {}

		local Side = Params.Side or Params.side or 1

		if Side == 'Left' or Side == 'left' then
			Side = 1
		elseif Side == 'Right' or Side == 'right' then
			Side = 2
		end

		Params.Side = Side
		Params.Size = nil
		Params.Static = nil

		return Params
	end

	Library.Window = function(Self, Params)
		Params = Params or {}
		Params.Rank = Params.Rank or Params.Subtitle

		local Window = OriginalWindow(Self, Params)

		Window.Tabs = {}
		Library.MainWindow = Window

		function Window:Tab(Name)
			local Page = OriginalPage(Window, { Name = Name })

			table.insert(Window.Tabs, Page)

			return Page
		end

		function Window:Select(Name)
			for _, Page in Window.Tabs do
				if Page.Name == Name then
					return Page:Turn()
				end
			end
		end

		return Window
	end

	Library.Page = function(Self, Params)
		if type(Params) == 'string' then
			return Library.Group(Self, Params)
		end

		return OriginalPage(Self, Normalize(Params))
	end

	local function SectionBase(Self)
		if type(Self) ~= 'table' or Self.ColumnsData then
			return Self
		end

		local Items = Self.Items
		local Left = Items and Items['LeftColumn']
		local Right = Items and (Items['RightColumn'] or Items['LeftColumn'])

		if not (Left and Right) then
			return Self
		end

		return {
			ColumnsData = { [1] = Left, [2] = Right },
			MultiSections = {},
			Window = Self.Window,
			Page = Self
		}
	end

	Library.Section = function(Self, Params)
		Params = Normalize(Params)

		local Section = OriginalSection(SectionBase(Self), Params)
		Section.Side = Params.Side

		local RealPage = Section.Page
		local PageProxy = setmetatable({}, {

			__call = function(_, First, Second)
				local Name = type(Second) == 'string' and Second or First

				if type(Name) ~= 'string' then
					Name = tostring(Name)
				end

				return Library.Group(Section, Name)
			end,

			__index = function(_, Key)
				return RealPage[Key]
			end,

			__newindex = function(_, Key, Value)
				RealPage[Key] = Value
			end
		})

		Section.Page = PageProxy

		if Params.Name == nil then
			local Card = Section.Items and Section.Items['Section']

			if Card and Card.Instance then
				Card.Instance.Size = UDim2.new(1, 0, 0, 0)
				Card.Instance.Visible = false
			end
		end

		return Section
	end

	Library.SubPage = function(Self, Params)
		return OriginalSubPage(Self, Normalize(Params))
	end

	local function Up(Object)
		local Next = Object.Page

		if type(Next) ~= 'table' then
			Next = Object.Window
		end

		if type(Next) ~= 'table' then
			return nil
		end

		return Next
	end

	local function ColumnsOwner(Object)
		local Current = Object

		for _ = 1, 4 do
			if type(Current) ~= 'table' then
				break
			end

			if Current.ColumnsData then
				return Current
			end

			Current = Up(Current)
		end

		return Object
	end

	Library.Group = function(Self, Name)
		local Base = SectionBase(ColumnsOwner(Self))
		local Side = Self.Side or Base.Side or 1

		Base._Multi = Base._Multi or {}

		if not Base._Multi[Side] then
			Base._Multi[Side] = OriginalMultiSection(Base, { Side = Side })
		end

		local Tab = Base._Multi[Side]:Add(Name)

		Tab.Name = Name
		Tab.Page = rawget(Tab, 'Page') or Base
		Tab.Window = rawget(Tab, 'Window') or Base.Window
		Tab.Side = Side
		Tab.TabButton = Tab.Items and Tab.Items['Inactive'] and Tab.Items['Inactive'].Instance

		return Tab
	end

	Library.Select = function(Self)
		if Self.Turn then
			return Self:Turn()
		end
	end

	Library.SetTitle = function(Self, Title)
		Self.Title = tostring(Title)

		local Items = Self.Items

		if type(Items) ~= 'table' then
			return
		end

		for _, Key in { 'Text', 'Title' } do
			local Item = Items[Key]

			if type(Item) == 'table' and Item.Instance then
				Item.Instance.Text = Self.Title
			end
		end
	end

	local OriginalCreate = Library.Create

	local function AsInstance(Value)
		if type(Value) == 'table' then
			local Instance = rawget(Value, 'Instance')

			if Instance then
				return Instance
			end
		end

		return Value
	end

	local ForwardMeta = {
		__index = function(Self, Key)
			local Member = Library[Key]

			if Member ~= nil then
				return Member
			end

			local Instance = rawget(Self, 'Instance')

			return Instance and Instance[Key] or nil
		end,

		__newindex = function(Self, Key, Value)
			local Instance = rawget(Self, 'Instance')

			if Instance and Library[Key] == nil then
				local Success = pcall(function()
					Instance[Key] = AsInstance(Value)
				end)

				if Success then
					return
				end
			end

			rawset(Self, Key, Value)
		end
	}

	Library.Destroy = function(Self)
		local Instance = Self.Instance or Self

		if typeof(Instance) == 'Instance' then
			return Instance:Destroy()
		end
	end

	Library.Create = function(Self, Class, Properties)
		Properties = Properties or {}

		for Index, Property in Properties do
			if type(Property) == 'table' then
				Properties[Index] = AsInstance(Property)
			end
		end

		return setmetatable(OriginalCreate(Self, Class, Properties), ForwardMeta)
	end

	local OriginalFade = Library.Fade

	Library.Fade = function(Self, Property, Visibility, IsRawItem)
		local Object = Self.Instance or IsRawItem

		if Object and not Visibility and not Library.LockedResting[Object] then
			local Current = Object[Property]

			if typeof(Current) == 'number' and Current < 1 then
				Object:SetAttribute('Resting' .. Property, Current)
			end
		end

		return OriginalFade(Self, Property, Visibility, IsRawItem)
	end

	Library.Toggle = function(Self, Params)
		if type(Params) ~= 'table' then
			if Self.SetVisibility then
				return Self:SetVisibility(Params)
			end

			return
		end

		return OriginalToggle(Self, Params)
	end

	Library.Slider = function(Self, Params)
		Params = Params or {}
		Params.Decimals = Params.Decimals or Params.Increment

		return OriginalSlider(Self, Params)
	end

	Library.Button = function(Self, Params)
		Params = Params or {}

		local Sub = Params.Sub
		Params.Sub = nil

		local Button = OriginalButton(Self, Params)

		if Sub then
			OriginalButton(Self, { Name = Sub.Name, Callback = Sub.Callback })
		end

		return Button
	end

	Library.Label = function(Self, Params)
		if type(Params) == 'string' then
			Params = { Name = Params }
		end

		Params = Params or {}

		local Keybind = Params.Keybind
		local Colorpicker = Params.Colorpicker

		Params.Keybind = nil
		Params.Colorpicker = nil

		local Label = OriginalLabel(Self, Params)

		if Colorpicker then
			Label:Colorpicker(Colorpicker)
		end

		if Keybind then
			local Flag = Keybind.Flag or Params.Name

			Label:Keybind({
				Name = Params.Name,
				Flag = Flag,
				Default = Keybind.Default,
				Mode = Keybind.Mode,

				Callback = function()
					if Keybind.Changed then
						local Entry = Library.Flags[Flag]

						Keybind.Changed(Entry and Entry.Key or nil)
					end
				end
			})
		end

		return Label
	end

	Library.Dropdown = function(Self, Params)
		Params = Params or {}
		Params.Items = Params.Items or {}

		return OriginalDropdown(Self, Params)
	end

	Library.SetItems = function(Self, List)
		if Self.Refresh then
			return Self:Refresh(List or {})
		end
	end

	Library.List = function(Self, Params)
		Params = Params or {}

		return OriginalDropdown(Self, {
			Name = Params.Name or 'list',
			Flag = Params.Flag or ('list_' .. tostring(Params.Name)),
			Items = Params.Items or {},
			Multi = false
		})
	end

	Library.CosmeticPanel = function(Self, ItemLibrary, CosmeticLibrary, Changer)
		local UserInputService = game:GetService('UserInputService')
		local Columns = Self.ColumnsData
		local Items = Self.Items
		local WeaponItems = type(ItemLibrary) == 'table' and (ItemLibrary.Items or ItemLibrary) or {}
		local WeaponViewModels = type(ItemLibrary) == 'table' and ItemLibrary.ViewModels or {}
		local CosmeticItems = type(CosmeticLibrary) == 'table' and CosmeticLibrary.Cosmetics or {}
		local CosmeticImages = {}
		local NoneIcon

		pcall(function()
			local Constants = require(game:GetService('ReplicatedStorage').Modules.CONSTANTS)

			if type(Constants) == 'table' and type(Constants.COSMETIC_IMAGES) == 'table' then
				CosmeticImages = Constants.COSMETIC_IMAGES
			end
		end)

		local function GetNoneIcon()
			if NoneIcon then
				return NoneIcon
			end

			local Image = CosmeticImages.NONE_COSMETIC

			if type(Image) == 'string' and Image ~= '' then
				NoneIcon = { Image = Image }
				return NoneIcon
			end

			pcall(function()
				local Player = game:GetService('Players').LocalPlayer
				local Templates = Player.PlayerScripts:FindFirstChild('UserInterface')

				if not Templates then
					return
				end

				for _, Slot in Templates:QueryDescendants('#CosmeticSlotEmpty, #CosmeticSlot') do
					for _, Artwork in Slot:QueryDescendants('ImageLabel#Empty, ImageLabel#None, ImageLabel#Icon, ImageButton#Empty, ImageButton#None') do
						if Artwork.Image ~= '' then
							NoneIcon = {
								Image = Artwork.Image,
								ImageRectOffset = Artwork.ImageRectOffset,
								ImageRectSize = Artwork.ImageRectSize
							}
							return
						end
					end
				end
			end)

			return NoneIcon
		end

		if not (Columns and Columns[1] and Columns[2] and Items and Items['Page']) then
			return
		end

		local LeftColumn = Columns[1].Instance
		local RightColumn = Columns[2].Instance
		local MainFrame = Self.Window.Items['MainFrame'].Instance
		local PageLayout = Items['Page'].Instance:FindFirstChildOfClass('UIListLayout')
		local CurrentSize = MainFrame.Size
		local MinimumSize = Vector2.new(650, 455)

		Self.Window.FastVisibility = true
		Library.MinimumWindowSize = MinimumSize

		MainFrame.Size = UDim2.fromOffset(
			math.max(CurrentSize.X.Offset, MinimumSize.X),
			math.max(CurrentSize.Y.Offset, MinimumSize.Y)
		)

		if PageLayout then
			PageLayout.HorizontalFlex = Enum.UIFlexAlignment.None
		end

		LeftColumn.Size = UDim2.new(0.46, -2, 1, 0)
		RightColumn.Size = UDim2.new(0.54, -2, 1, 0)

		local function Create(Class, Properties, ThemeProperties)
			local Object = Library:Create(Class, Properties)

			if ThemeProperties then
				Object:AddToTheme(ThemeProperties)
			end

			return Object
		end

		local function Outline(Parent, ThemeKey)
			return Create('UIStroke', {
				Name = '\0',
				Parent = Parent,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Color = Library.Theme[ThemeKey]
			}, { Color = ThemeKey })
		end

		local function ControlOutline(Parent, ThemeKey)
			Create('UIStroke', {
				Name = '\0',
				Parent = Parent,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				LineJoinMode = Enum.LineJoinMode.Miter,
				BorderOffset = UDim.new(0, 1),
				Color = Library.Theme['Outline 3']
			}, { Color = 'Outline 3' })

			return Outline(Parent, ThemeKey or 'Outline 1')
		end

		local function Label(Parent, Text, Properties, ThemeKey)
			local Data = {
				Name = '\0',
				Parent = Parent,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = Library.Font,
				TextSize = Library.FontSize,
				TextColor3 = Library.Theme[ThemeKey or 'Text'],
				Text = Text
			}

			for Key, Value in Properties or {} do
				Data[Key] = Value
			end

			local Object = Create('TextLabel', Data, { TextColor3 = ThemeKey or 'Text' })
			Library:Create('UIStroke', { Name = '\0', Parent = Object })

			return Object
		end

		local function Line(Parent, Size, Position, Rotation, ThemeKey, ZIndex)
			return Create('Frame', {
				Name = '\0',
				Parent = Parent,
				Size = Size,
				Position = Position,
				Rotation = Rotation or 0,
				BorderSizePixel = 0,
				ZIndex = ZIndex or 4,
				BackgroundColor3 = Library.Theme[ThemeKey or 'Inactive Text']
			}, { BackgroundColor3 = ThemeKey or 'Inactive Text' })
		end

		local function SearchIcon(Parent)
			local Circle = Library:Create('Frame', {
				Name = '\0',
				Parent = Parent,
				Position = UDim2.new(0, 6, 0.5, -5),
				Size = UDim2.fromOffset(7, 7),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 4
			})

			Library:Create('UICorner', { Name = '\0', Parent = Circle, CornerRadius = UDim.new(1, 0) })
			Create('UIStroke', {
				Name = '\0',
				Parent = Circle,
				Thickness = 1,
				Color = Library.Theme['Inactive Text']
			}, { Color = 'Inactive Text' })
			Line(Parent, UDim2.fromOffset(1, 4), UDim2.new(0, 14, 0.5, 1), -45, 'Inactive Text', 4)
		end

		local function Icon(Parent, Kind, Position, Size, ZIndex, ThemeKey)
			local Root = Library:Create('Frame', {
				Name = '\0',
				Parent = Parent,
				Position = Position,
				Size = UDim2.fromOffset(Size, Size),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = ZIndex or 5
			})

			local Color = ThemeKey or 'Inactive Text'
			local Layer = ZIndex or 5

			if Kind == 'Add' then
				Line(Root, UDim2.new(1, -4, 0, 1), UDim2.fromOffset(2, math.floor(Size / 2)), 0, Color, Layer)
				Line(Root, UDim2.new(0, 1, 1, -4), UDim2.fromOffset(math.floor(Size / 2), 2), 0, Color, Layer)
			elseif Kind == 'Check' then
				Line(Root, UDim2.new(0.42, 0, 0, 1), UDim2.new(0.05, 0, 0.56, 0), 45, Color, Layer)
				Line(Root, UDim2.new(0.68, 0, 0, 1), UDim2.new(0.3, 0, 0.48, 0), -45, Color, Layer)
			elseif Kind == 'Grid' then
				local Cell = math.floor((Size - 2) / 2)

				for _, Offset in { Vector2.new(0, 0), Vector2.new(Cell + 2, 0), Vector2.new(0, Cell + 2), Vector2.new(Cell + 2, Cell + 2) } do
					Line(Root, UDim2.fromOffset(Cell, 1), UDim2.fromOffset(Offset.X, Offset.Y), 0, Color, Layer)
					Line(Root, UDim2.fromOffset(Cell, 1), UDim2.fromOffset(Offset.X, Offset.Y + Cell - 1), 0, Color, Layer)
					Line(Root, UDim2.fromOffset(1, Cell - 2), UDim2.fromOffset(Offset.X, Offset.Y + 1), 0, Color, Layer)
					Line(Root, UDim2.fromOffset(1, Cell - 2), UDim2.fromOffset(Offset.X + Cell - 1, Offset.Y + 1), 0, Color, Layer)
				end
			elseif Kind == 'List' then
				for Row = 0, 2 do
					local Y = 2 + Row * 4

					Line(Root, UDim2.fromOffset(1, 1), UDim2.fromOffset(1, Y), 0, Color, Layer)
					Line(Root, UDim2.new(1, -4, 0, 1), UDim2.fromOffset(4, Y), 0, Color, Layer)
				end
			elseif Kind == 'Shuffle' then
				local Image = CosmeticImages.RANDOM_COSMETIC

				if type(Image) ~= 'string' or Image == '' then
					return Root
				end

				Create('ImageLabel', {
					Name = '\0',
					Parent = Root,
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = Image,
					ImageColor3 = Library.Theme[Color],
					ScaleType = Enum.ScaleType.Fit,
					ZIndex = Layer
				}, { ImageColor3 = Color })
			elseif Kind == 'None' then
				local Artwork = GetNoneIcon()

				if Artwork then
					Create('ImageLabel', {
						Name = '\0',
						Parent = Root,
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Image = Artwork.Image,
						ImageRectOffset = Artwork.ImageRectOffset or Vector2.zero,
						ImageRectSize = Artwork.ImageRectSize or Vector2.zero,
						ImageColor3 = Library.Theme[Color],
						ScaleType = Enum.ScaleType.Fit,
						ZIndex = Layer
					}, { ImageColor3 = Color })
					return Root
				end

				local Ring = Library:Create('Frame', {
					Name = '\0',
					Parent = Root,
					Position = UDim2.fromOffset(3, 3),
					Size = UDim2.new(1, -6, 1, -6),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ZIndex = Layer
				})

				Library:Create('UICorner', {
					Name = '\0',
					Parent = Ring,
					CornerRadius = UDim.new(1, 0)
				})
				Create('UIStroke', {
					Name = '\0',
					Parent = Ring,
					Thickness = 1,
					Color = Library.Theme[Color]
				}, { Color = Color })
				Line(Root, UDim2.new(1, -5, 0, 1), UDim2.fromOffset(3, math.floor(Size / 2)), -45, Color, Layer + 1)
			elseif Kind == 'Empty' then
				local Picture = Library:Create('Frame', {
					Name = '\0',
					Parent = Root,
					Position = UDim2.fromOffset(2, 3),
					Size = UDim2.new(1, -4, 1, -6),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ZIndex = Layer
				})

				Outline(Picture, Color)
				Line(Root, UDim2.new(0.46, 0, 0, 1), UDim2.new(0.1, 0, 0.72, 0), -38, Color, Layer)
				Line(Root, UDim2.new(0.42, 0, 0, 1), UDim2.new(0.39, 0, 0.57, 0), 35, Color, Layer)
			end

			return Root
		end

		local function Panel(Name, Side)
			local Section = Self:Section({ Side = Side, Name = Name })
			local Object = Section.Items['Section']

			Object.Instance.AutomaticSize = Enum.AutomaticSize.None
			Object.Instance.Size = UDim2.new(1, 0, 1, -12)
			Object.Instance.ClipsDescendants = true
			Section.Items['Content'].Instance.Visible = false

			return Object
		end

		local function Divider(Parent, Position)
			return Create('Frame', {
				Name = '\0',
				Parent = Parent,
				Position = Position,
				Size = UDim2.new(1, 0, 0, 1),
				BorderSizePixel = 0,
				BackgroundColor3 = Library.Theme['Outline 2']
			}, { BackgroundColor3 = 'Outline 2' })
		end

		local function SearchBox(Parent, Position, Size, Placeholder)
			local Background = Create('Frame', {
				Name = '\0',
				Parent = Parent,
				Position = Position,
				Size = Size,
				BorderSizePixel = 0,
				BackgroundColor3 = Library.Theme['Inline']
			}, { BackgroundColor3 = 'Inline' })

			ControlOutline(Background)
			SearchIcon(Background)

			local Input = Create('TextBox', {
				Name = '\0',
				Parent = Background,
				Position = UDim2.fromOffset(23, 0),
				Size = UDim2.new(1, -27, 1, 0),
				ClearTextOnFocus = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = Library.Font,
				TextSize = Library.FontSize,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Library.Theme['Text'],
				PlaceholderColor3 = Library.Theme['Inactive Text'],
				PlaceholderText = Placeholder,
				Text = ''
			}, { TextColor3 = 'Text', PlaceholderColor3 = 'Inactive Text' })

			Library:Create('UIStroke', { Name = '\0', Parent = Input })

			return Input
		end

		local function SetTheme(Object, Property, ThemeKey)
			Object:ChangeItemTheme({ [Property] = ThemeKey })
			Object.Instance[Property] = Library.Theme[ThemeKey]
		end

		local function ViewButton(Parent, Position, Kind)
			local Object = Create('TextButton', {
				Name = '\0',
				Parent = Parent,
				Position = Position,
				Size = UDim2.fromOffset(20, 20),
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				BackgroundColor3 = Library.Theme['Content'],
				BorderSizePixel = 0,
				Text = '',
				ZIndex = 4
			}, { BackgroundColor3 = 'Content' })

			Icon(Object, Kind, UDim2.fromOffset(4, 4), 12, 5)
			return Object, Outline(Object, 'Outline 1')
		end

		local LeftPanel = Panel('Weapons', 1)
		local RightPanel = Panel('Cosmetics', 2)

		local WeaponCount = Label(LeftPanel, '0', {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -7, 0, 15),
			Size = UDim2.fromOffset(24, 16),
			BackgroundTransparency = 0,
			BackgroundColor3 = Library.Theme['Inline'],
			TextXAlignment = Enum.TextXAlignment.Center
		}, 'Inactive Text')

		WeaponCount:AddToTheme({ BackgroundColor3 = 'Inline', TextColor3 = 'Inactive Text' })
		Outline(WeaponCount, 'Outline 2')
		Divider(LeftPanel, UDim2.fromOffset(0, 30))

		local WeaponSearch = SearchBox(LeftPanel, UDim2.fromOffset(7, 36), UDim2.new(1, -14, 0, 22), 'Filter weapons')
		Divider(LeftPanel, UDim2.fromOffset(0, 64))
		local WeaponArea = Create('ScrollingFrame', {
			Name = '\0',
			Parent = LeftPanel,
			Position = UDim2.fromOffset(0, 65),
			Size = UDim2.new(1, 0, 1, -65),
			Active = true,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0),
			ScrollBarThickness = 2,
			ScrollBarImageTransparency = 0.35,
			VerticalScrollBarInset = Enum.ScrollBarInset.Always,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ClipsDescendants = true,
			ScrollBarImageColor3 = Library.Theme['Inactive Text'],
			BackgroundTransparency = 1,
			BorderSizePixel = 0
		}, { ScrollBarImageColor3 = 'Inactive Text' })

		Library:Create('UIPadding', {
			Parent = WeaponArea,
			PaddingLeft = UDim.new(0, 7),
			PaddingRight = UDim.new(0, 7),
			PaddingTop = UDim.new(0, 7),
			PaddingBottom = UDim.new(0, 7)
		})
		Library:Create('UIListLayout', {
			Parent = WeaponArea,
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder
		})

		local WeaponEmpty = Label(LeftPanel, 'No weapons found', {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 8),
			Size = UDim2.new(1, -16, 0, 20),
			FontFace = Library.BoldFont,
			TextXAlignment = Enum.TextXAlignment.Center,
			Visible = false
		}, 'Inactive Text')
		local CategoryHolder = Create('Frame', {
			Name = '\0',
			Parent = RightPanel,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -6, 0, 4),
			Size = UDim2.fromOffset(220, 22),
			BorderSizePixel = 0,
			BackgroundColor3 = Library.Theme['Inline']
		}, { BackgroundColor3 = 'Inline' })

		Outline(CategoryHolder, 'Outline 2')
		Divider(RightPanel, UDim2.fromOffset(0, 30))

		local CosmeticSearch = SearchBox(RightPanel, UDim2.fromOffset(7, 36), UDim2.new(1, -119, 0, 22), 'Filter cosmetics')
		local ItemCount = Label(RightPanel, '0 items', {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -60, 0, 36),
			Size = UDim2.fromOffset(48, 22),
			TextSize = Library.FontSize,
			TextXAlignment = Enum.TextXAlignment.Right
		}, 'Inactive Text')

		local GridButton, GridOutline = ViewButton(RightPanel, UDim2.new(1, -52, 0, 37), 'Grid')
		local ListButton, ListOutline = ViewButton(RightPanel, UDim2.new(1, -28, 0, 37), 'List')
		Divider(RightPanel, UDim2.fromOffset(0, 64))

		local CardArea = Library:Create('Frame', {
			Name = '\0',
			Parent = RightPanel,
			Position = UDim2.fromOffset(8, 70),
			Size = UDim2.new(1, -16, 1, -130),
			ClipsDescendants = true,
			BackgroundTransparency = 1,
			BorderSizePixel = 0
		})

		local Cards = Create('ScrollingFrame', {
			Name = '\0',
			Parent = CardArea,
			Size = UDim2.new(1, 0, 1, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			ScrollBarThickness = 2,
			VerticalScrollBarInset = Enum.ScrollBarInset.Always,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ClipsDescendants = true,
			ScrollBarImageColor3 = Library.Theme['Inactive Text'],
			BackgroundTransparency = 1,
			BorderSizePixel = 0
		}, { ScrollBarImageColor3 = 'Inactive Text' })

		Library:Create('UIPadding', {
			Parent = Cards,
			PaddingTop = UDim.new(0, 2),
			PaddingBottom = UDim.new(0, 2),
			PaddingLeft = UDim.new(0, 2),
			PaddingRight = UDim.new(0, 4)
		})

		local GridLayout = Library:Create('UIGridLayout', {
			Name = '\0',
			Parent = Cards,
			CellPadding = UDim2.fromOffset(6, 6),
			CellSize = UDim2.new(0.5, -3, 0, 74),
			FillDirectionMaxCells = 2,
			SortOrder = Enum.SortOrder.LayoutOrder
		})

		local Empty = Library:Create('Frame', {
			Name = '\0',
			Parent = CardArea,
			Size = UDim2.new(1, 0, 1, 0),
			Visible = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0
		})

		Icon(Empty, 'Empty', UDim2.new(0.5, -14, 0.5, -40), 28, 5)
		Label(Empty, 'No matching cosmetics', {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 2),
			Size = UDim2.new(1, -10, 0, 18),
			FontFace = Library.BoldFont,
			TextXAlignment = Enum.TextXAlignment.Center
		}, 'Inactive Text')
		Label(Empty, 'Try another search.', {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 19),
			Size = UDim2.new(1, -10, 0, 14),
			TextSize = Library.FontSize,
			TextXAlignment = Enum.TextXAlignment.Center
		}, 'Inactive Text')

		local Footer = Create('Frame', {
			Name = '\0',
			Parent = RightPanel,
			Position = UDim2.new(0, 0, 1, -52),
			Size = UDim2.new(1, 0, 0, 52),
			BackgroundTransparency = 1,
			BorderSizePixel = 0
		})
		Divider(Footer, UDim2.fromOffset(0, 0))

		local RandomizeSelection = { 'Skin', 'Wrap', 'Charm', 'Finisher' }
		local RandomDropdownParent = Create('Frame', {
			Name = '\0',
			Parent = Footer,
			Position = UDim2.fromOffset(8, 8),
			Size = UDim2.new(1, -184, 0, 35),
			BackgroundTransparency = 1,
			BorderSizePixel = 0
		})
		local RandomizeDropdown
		RandomizeDropdown = Self:Dropdown({
			Name = 'Randomize',
			Flag = 'cosmetic_randomize_all_types',
			Items = table.clone(RandomizeSelection),
			Multi = true,
			Default = table.clone(RandomizeSelection),
			Parent = RandomDropdownParent,
			Callback = function(State)
				local Weapon = type(State) == 'table' and table.find(State, 'Weapon')
				if Weapon then table.remove(State, Weapon) end
				RandomizeSelection = type(State) == 'table' and table.clone(State) or {}
				if RandomizeDropdown then RandomizeDropdown.Items['Value'].Instance.Text = table.concat(RandomizeSelection, ', ') end
			end
		})
		local RandomizeValue = RandomizeDropdown.Items['Value'].Instance
		RandomizeValue.AutomaticSize = Enum.AutomaticSize.None
		RandomizeValue.Size = UDim2.new(1, -12, 0, 12)
		RandomizeValue.TextXAlignment = Enum.TextXAlignment.Left
		RandomizeValue.TextTruncate = Enum.TextTruncate.AtEnd

		local SelectedWeapon
		local Category = 'Skin'
		local InvertWrapToggle = Self:Toggle({
			Name = 'Invert Wrap',
			Flag = 'cosmetic_invert_wrap',
			Default = Changer and Changer.InvertWrap == true or false,
			Parent = Footer,
			Callback = function(State)
				if Changer and Changer.SetWrapInverted then
					Changer:SetWrapInverted(State, SelectedWeapon)
				end
			end
		})
		InvertWrapToggle.Items['Toggle'].Instance.Position = UDim2.fromOffset(8, 50)
		InvertWrapToggle.Items['Toggle'].Instance.Size = UDim2.fromOffset(120, 12)
		InvertWrapToggle:SetVisibility(false)
		local ViewMode = 'Grid'
		local Selected = Changer and Changer.Selections or { Skin = {}, Wrap = {}, Charm = {}, Finisher = {} }
		local CategoryButtons = {}
		local CardObjects = {}
		local WeaponRows = {}
		local Weapons = {}
		local SeenWeapons = {}
		local Cosmetics = { Skin = {}, Wrap = {}, Charm = {}, Finisher = {} }
		local Render
		local ApplyFilter
		local RefreshWeapons
		local QueuePreviewRefresh
		local SyncCustomWrapEntries
		local OpenCustomWrapModal
		local CloseCustomWrapModal

		local function GetImage(Data)
			if type(Data) ~= 'table' then
				return nil
			end

			return Data.ImageHighResolution or Data.Image or Data.Icon or Data.Thumbnail
		end

		local function AddWeapon(Name, Data)
			if type(Name) ~= 'string' or Name == '' or Name == 'MISSING_WEAPON' then
				return
			end

			local Existing = SeenWeapons[Name]

			if Existing then
				Existing.Image = Existing.Image or GetImage(Data)
				return
			end

			local Weapon = { Name = Name, Image = GetImage(Data) }
			SeenWeapons[Name] = Weapon
			table.insert(Weapons, Weapon)
		end

		local function AddWeaponSource(Source)
			if type(Source) ~= 'table' then
				return
			end

			for Key, Data in Source do
				local Name = type(Data) == 'table' and Data.Name or type(Key) == 'string' and Key or nil

				if not CosmeticItems[Name] then
					AddWeapon(Name, Data)
				end
			end
		end

		local function GetCosmeticType(Data)
			local Kind = type(Data) == 'table' and (Data.Type or Data.CosmeticType or Data.Slot)
			return type(Kind) == 'string' and string.lower(Kind) or ''
		end

		local function GetCosmeticImage(Name, Data)
			return CosmeticImages[Name] or GetImage(Data)
		end

		local function GetWeaponImage(Weapon)
			local SkinName = Changer and Changer:GetSelection(Weapon.Name, 'Skin') or Selected.Skin[Weapon.Name]
			local Data = SkinName and CosmeticItems[SkinName]

			if GetCosmeticType(Data) == 'skin' and (Data.ItemName or Data.Item or Data.Weapon) == Weapon.Name then
				local Image = GetCosmeticImage(SkinName, Data)

				if type(Image) ~= 'string' or Image == '' then
					Image = GetImage(WeaponViewModels[SkinName])
				end

				if type(Image) == 'string' and Image ~= '' then
					return Image
				end
			end

			return type(Weapon.Image) == 'string' and Weapon.Image or ''
		end

		local CosmeticViewportFrame
		local PreviewHost

		local function MirrorWrapPreview(Viewport)
			if not PreviewHost then
				PreviewHost = Instance.new('ScreenGui')
				PreviewHost.Name = '\0'
				PreviewHost.ResetOnSpawn = false
				PreviewHost.Parent = game:GetService('Players').LocalPlayer.PlayerGui
			end

			local SourceFrame = Viewport.Frame
			local Frame = SourceFrame:Clone()
			local Matches = { [SourceFrame] = Frame }
			local Connections = {}

			local function MirrorObject(Source, Target)
				Matches[Source] = Target
				table.insert(Connections, Source.Changed:Connect(function(Property)
					local PreviousIdentity = getthreadidentity()
					setthreadidentity(8)

					pcall(function()
						if Property == 'Parent' then
							Target.Parent = Matches[Source.Parent]
						else
							local Value = Source[Property]

							Target[Property] = typeof(Value) == 'Instance' and (Matches[Value] or Value) or Value
						end
					end)

					setthreadidentity(PreviousIdentity)
				end))
				table.insert(Connections, Source.Destroying:Connect(function()
					Matches[Source] = nil
					local PreviousIdentity = getthreadidentity()
					setthreadidentity(8)
					pcall(Target.Destroy, Target)
					setthreadidentity(PreviousIdentity)
				end))

				local SourceChildren = Source:GetChildren()
				local TargetChildren = Target:GetChildren()

				for Index, Child in SourceChildren do
					MirrorObject(Child, TargetChildren[Index])
				end
			end

			local SourceChildren = SourceFrame:GetChildren()
			local TargetChildren = Frame:GetChildren()

			for Index, Child in SourceChildren do
				MirrorObject(Child, TargetChildren[Index])
			end

			table.insert(Connections, SourceFrame.DescendantAdded:Connect(function(Source)
				if Matches[Source] or not Matches[Source.Parent] then
					return
				end

				local PreviousIdentity = getthreadidentity()
				setthreadidentity(8)
				pcall(function()
					local Target = Source:Clone()
					Target.Parent = Matches[Source.Parent]
					MirrorObject(Source, Target)
				end)
				setthreadidentity(PreviousIdentity)
			end))

			Viewport.Frame = Frame
			Viewport.Destroy = function()
				for _, Connection in Connections do
					Connection:Disconnect()
				end
				table.clear(Connections)
				table.clear(Matches)

				local PreviousIdentity = getthreadidentity()
				setthreadidentity(8)
				pcall(SourceFrame.Destroy, SourceFrame)
				setthreadidentity(8)
				pcall(Frame.Destroy, Frame)
				setthreadidentity(PreviousIdentity)
			end

			SourceFrame.AnchorPoint = Vector2.zero
			SourceFrame.Position = UDim2.fromOffset(-10000, -10000)
			SourceFrame.Size = UDim2.fromOffset(1, 1)
			SourceFrame.Parent = PreviewHost
		end

		local function GetCosmeticViewportFrame()
			if CosmeticViewportFrame then
				return CosmeticViewportFrame
			end

			pcall(function()
				CosmeticViewportFrame = require(game:GetService('Players').LocalPlayer.PlayerScripts.Modules.CosmeticViewportFrame)
			end)

			return CosmeticViewportFrame
		end

		local function BuildViewportPreviewAtIdentity(Kind, Name, Parent)
			local ViewportClass = GetCosmeticViewportFrame()

			if not ViewportClass or (Kind ~= 'wrap' and Kind ~= 'charm') or type(Name) ~= 'string' then
				return nil
			end

			local Success, Viewport = pcall(ViewportClass.new, Name, false)
			setthreadidentity(8)

			if not Success or not Viewport or not Viewport.Frame then
				return nil
			end

			local Configured = pcall(function()
				if Kind == 'wrap' then
					MirrorWrapPreview(Viewport)
				end

				setthreadidentity(8)
				local Frame = Viewport.Frame
				Frame.AnchorPoint = Vector2.zero
				Frame.Position = UDim2.new()
				Frame.Size = UDim2.fromScale(1, 1)
				Frame.BackgroundTransparency = 1
				Frame.ZIndex = Parent.ZIndex
				Frame.Active = false
				Frame.Parent = Parent
			end)

			setthreadidentity(8)
			if not Configured then
				pcall(Viewport.Destroy, Viewport)
				setthreadidentity(8)
				return nil
			end

			return Viewport
		end

		local function BuildViewportPreview(Kind, Name, Parent)
			local PreviousIdentity = getthreadidentity()
			setthreadidentity(8)
			local Success, Viewport = pcall(BuildViewportPreviewAtIdentity, Kind, Name, Parent)
			setthreadidentity(PreviousIdentity)
			return Success and Viewport or nil
		end

		for Name, Data in CosmeticItems do
			if type(Name) == 'string' and type(Data) == 'table' then
				local Kind = GetCosmeticType(Data)

				if Name == 'MISSING_WRAP' or (Data.Hidden and Kind ~= 'wrap' and Kind ~= 'finisher') then
					continue
				end

				local Entry = {
					Id = Name,
					Name = type(Data.DisplayName) == 'string' and Data.DisplayName or Name,
					Image = GetCosmeticImage(Name, Data),
					CustomWrap = Data.CustomWrap == true,
					CustomCharm = Data.CustomCharm == true,
					CustomSkin = Data.CustomSkin == true
				}

				if Kind == 'skin' then
					if Entry.CustomSkin then
						continue
					end

					local WeaponName = Data.ItemName or Data.Item or Data.Weapon

					if type(WeaponName) == 'string' and WeaponName ~= '' then
						local Options = Cosmetics.Skin[WeaponName]

						if not Options then
							Options = {}
							Cosmetics.Skin[WeaponName] = Options
						end

						table.insert(Options, Entry)
						AddWeapon(WeaponName, WeaponItems[WeaponName] or WeaponViewModels[WeaponName])
					end
				elseif Kind == 'wrap' then
					if not Entry.CustomWrap then
						Entry.PreviewKind = 'wrap'
						table.insert(Cosmetics.Wrap, Entry)
					end
				elseif Kind == 'charm' and not string.match(Name, '^Season %d+') then
					if not Entry.CustomCharm then
						Entry.PreviewKind = 'charm'
						table.insert(Cosmetics.Charm, Entry)
					end
				elseif Kind == 'finisher' then
					table.insert(Cosmetics.Finisher, Entry)
				end
			end
		end

		AddWeaponSource(WeaponItems)

		table.sort(Weapons, function(Left, Right)
			return Left.Name < Right.Name
		end)

		for _, Options in Cosmetics.Skin do
			table.sort(Options, function(Left, Right)
				return Left.Name < Right.Name
			end)
		end

		for _, CategoryName in { 'Wrap', 'Charm', 'Finisher' } do
			table.sort(Cosmetics[CategoryName], function(Left, Right)
				return Left.Name < Right.Name
			end)
		end

		SyncCustomWrapEntries = function()
			for _, Options in Cosmetics.Skin do
				for Index = #Options, 1, -1 do
					if Options[Index].CustomSkin then
						table.remove(Options, Index)
					end
				end
			end

			for Index = #Cosmetics.Wrap, 1, -1 do
				if Cosmetics.Wrap[Index].CustomWrap then
					table.remove(Cosmetics.Wrap, Index)
				end
			end

			for Index = #Cosmetics.Charm, 1, -1 do
				if Cosmetics.Charm[Index].CustomCharm then
					table.remove(Cosmetics.Charm, Index)
				end
			end

			table.sort(Cosmetics.Wrap, function(Left, Right)
				return Left.Name < Right.Name
			end)
			table.sort(Cosmetics.Charm, function(Left, Right)
				return Left.Name < Right.Name
			end)
		end

		SyncCustomWrapEntries()

		local CustomWrapOverlay = Create('Frame', {
			Name = '\0',
			Parent = MainFrame,
			Size = UDim2.fromScale(1, 1),
			Visible = false,
			Active = true,
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.25,
			ZIndex = 40
		})
		local CustomWrapDialog = Create('Frame', {
			Name = '\0',
			Parent = CustomWrapOverlay,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(470, 320),
			Active = true,
			BorderSizePixel = 0,
			BackgroundColor3 = Library.Theme['Background'],
			ZIndex = 41
		}, { BackgroundColor3 = 'Background' })

		ControlOutline(CustomWrapDialog, 'Outline 1')
		local CustomWrapDropdownParent = Create('Frame', {
			Name = '\0',
			Parent = CustomWrapDialog,
			Position = UDim2.fromOffset(9, 9),
			Size = UDim2.new(1, -18, 0, 18),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 42
		})
		local CustomSkinAssetInput = Create('TextBox', {
			Name = '\0',
			Parent = CustomWrapDropdownParent,
			Size = UDim2.fromScale(1, 1),
			Visible = false,
			ClearTextOnFocus = false,
			BorderSizePixel = 0,
			BackgroundColor3 = Library.Theme['Inline'],
			FontFace = Library.Font,
			TextSize = Library.FontSize,
			Text = '',
			PlaceholderText = 'Asset ID...',
			PlaceholderColor3 = Library.Theme['Inactive Text'],
			TextColor3 = Library.Theme['Text'],
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 43
		}, { BackgroundColor3 = 'Inline', PlaceholderColor3 = 'Inactive Text', TextColor3 = 'Text' })

		ControlOutline(CustomSkinAssetInput, 'Outline 1')
		Library:Create('UIPadding', {
			Parent = CustomSkinAssetInput,
			PaddingLeft = UDim.new(0, 6),
			PaddingRight = UDim.new(0, 6)
		})
		local CustomWrapImages = Create('ScrollingFrame', {
			Name = '\0',
			Parent = CustomWrapDialog,
			Position = UDim2.fromOffset(9, 36),
			Size = UDim2.fromOffset(174, 233),
			Active = true,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = Library.Theme['Inactive Text'],
			ScrollBarImageTransparency = 0.35,
			VerticalScrollBarInset = Enum.ScrollBarInset.Always,
			BackgroundColor3 = Library.Theme['Content'],
			BorderSizePixel = 0,
			ZIndex = 42
		}, { BackgroundColor3 = 'Content', ScrollBarImageColor3 = 'Inactive Text' })

		ControlOutline(CustomWrapImages, 'Outline 2')
		Library:Create('UIPadding', {
			Parent = CustomWrapImages,
			PaddingTop = UDim.new(0, 5),
			PaddingBottom = UDim.new(0, 5),
			PaddingLeft = UDim.new(0, 5),
			PaddingRight = UDim.new(0, 5)
		})
		Library:Create('UIGridLayout', {
			Parent = CustomWrapImages,
			CellPadding = UDim2.fromOffset(5, 5),
			CellSize = UDim2.fromOffset(76, 76),
			FillDirectionMaxCells = 2,
			SortOrder = Enum.SortOrder.LayoutOrder
		})

		local CustomWrapPreviewPanel = Create('Frame', {
			Name = '\0',
			Parent = CustomWrapDialog,
			Position = UDim2.fromOffset(192, 36),
			Size = UDim2.new(1, -201, 0, 233),
			ClipsDescendants = true,
			BackgroundColor3 = Library.Theme['Content'],
			BorderSizePixel = 0,
			ZIndex = 42
		}, { BackgroundColor3 = 'Content' })

		ControlOutline(CustomWrapPreviewPanel, 'Outline 2')
		local CustomWrapPreviewImage = Create('ImageLabel', {
			Name = '\0',
			Parent = CustomWrapPreviewPanel,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(0.9, 0.9),
			Visible = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 43
		})
		local function CustomWrapButton(Text, X, Width)
			local Button = Create('TextButton', {
				Name = '\0',
				Parent = CustomWrapDialog,
				Position = UDim2.new(1, X, 1, -38),
				Size = UDim2.fromOffset(Width, 24),
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = Library.Theme['Inline'],
				FontFace = Library.Font,
				TextSize = Library.FontSize,
				Text = Text,
				TextColor3 = Library.Theme['Text'],
				ZIndex = 43
			}, { BackgroundColor3 = 'Inline', TextColor3 = 'Text' })

			ControlOutline(Button, 'Outline 1')
			Button:OnHover(function()
				Button:Tween({ BackgroundColor3 = Library.Theme['Hovered Element'] })
			end, function()
				Button:Tween({ BackgroundColor3 = Library.Theme['Inline'] })
			end)
			return Button
		end

		local CustomWrapClose = CustomWrapButton('Close', -144, 64)
		local CustomWrapApply = CustomWrapButton('Apply', -73, 64)
		local CustomWrapDropdownSelection = {}
		local CustomWrapByLabel = {}
		local CustomWrapLabelById = {}
		local CustomWrapTileRoots = {}
		local CustomPickerCategory = 'Wrap'
		local FocusedCustomWrap
		local CustomWrapViewport
		local RefreshCustomWrapTiles
		local CustomWrapDropdown = Self:Dropdown({
			Name = '',
			Flag = 'cosmetic_custom_wrap_picker',
			Items = {},
			Multi = true,
			Default = {},
			MaxSize = 120,
			Parent = CustomWrapDropdownParent,
			Callback = function(State)
				CustomWrapDropdownSelection = type(State) == 'table' and table.clone(State) or {}

				if RefreshCustomWrapTiles then
					RefreshCustomWrapTiles()
				end
			end
		})

		local CustomWrapDropdownValue = CustomWrapDropdown.Items['Value'].Instance
		local CustomWrapDropdownRoot = CustomWrapDropdown.Items['Dropdown'].Instance
		local CustomWrapDropdownInput = CustomWrapDropdown.Items['RealDropdown'].Instance
		CustomWrapDropdown.Items['Text'].Instance.Visible = false
		CustomWrapDropdownRoot.Size = UDim2.new(1, 0, 0, 18)
		CustomWrapDropdownInput.AnchorPoint = Vector2.zero
		CustomWrapDropdownInput.Position = UDim2.fromOffset(0, 0)
		CustomWrapDropdownInput.Size = UDim2.fromScale(1, 1)
		CustomWrapDropdownValue.AutomaticSize = Enum.AutomaticSize.None
		CustomWrapDropdownValue.Size = UDim2.new(1, -12, 0, 12)
		CustomWrapDropdownValue.TextXAlignment = Enum.TextXAlignment.Left
		CustomWrapDropdownValue.TextTruncate = Enum.TextTruncate.AtEnd

		local function RaiseDropdown()
			local DropdownRoot = CustomWrapDropdown.Items['Dropdown'].Instance
			DropdownRoot.ZIndex = 43

			for _, Object in DropdownRoot:GetDescendants() do
				if Object:IsA('GuiObject') then
					Object.ZIndex = 44
				end
			end

			local Holder = CustomWrapDropdown.Items['OptionHolder'].Instance
			Holder.ZIndex = 80

			for _, Object in Holder:GetDescendants() do
				if Object:IsA('GuiObject') then
					Object.ZIndex = 81
				end
			end
		end

		local SetCustomWrapDropdownOpen = CustomWrapDropdown.SetOpen

		function CustomWrapDropdown:SetOpen(State)
			local Result = SetCustomWrapDropdownOpen(self, State)

			if State then
				RaiseDropdown()
				task.defer(function()
					if self.IsOpen then
						RaiseDropdown()
					end
				end)
			end

			return Result
		end

		local function DestroyCustomWrapViewport()
			if CustomWrapViewport then
				pcall(CustomWrapViewport.Destroy, CustomWrapViewport)
				CustomWrapViewport = nil
			end
		end

		local function SetCustomWrapPreview(Entry)
			DestroyCustomWrapViewport()
			CustomWrapPreviewImage.Instance.Visible = false
			local PreviewId = Entry and Entry.Id
				or CustomPickerCategory == 'Skin' and SelectedWeapon
				or Changer and (CustomPickerCategory == 'Charm' and Changer.EmptyCharmPreviewId or Changer.EmptyWrapPreviewId)

			if not PreviewId then
				return
			end

			if Entry then
				CustomWrapPreviewImage.Instance.Image = Entry.Asset
				CustomWrapPreviewImage.Instance.Visible = true
			end

			local Viewport = BuildViewportPreview(string.lower(CustomPickerCategory), PreviewId, CustomWrapPreviewPanel.Instance)

			if Viewport then
				CustomWrapViewport = Viewport
				Viewport.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
				Viewport.Frame.Position = UDim2.fromScale(0.5, 0.5)
				Viewport.Frame.Size = UDim2.fromScale(CustomPickerCategory == 'Charm' and 0.62 or 0.78, CustomPickerCategory == 'Charm' and 0.62 or 0.78)
				CustomWrapPreviewImage.Instance.Visible = false
			end
		end

		RefreshCustomWrapTiles = function()
			for _, Root in CustomWrapTileRoots do
				Root.Instance:Destroy()
			end

			table.clear(CustomWrapTileRoots)
			local SelectedEntries = {}
			local FocusStillSelected = false

			for Order, Name in CustomWrapDropdownSelection do
				local Entry = CustomWrapByLabel[Name]

				if Entry then
					table.insert(SelectedEntries, { Order = Order, Entry = Entry })

					if FocusedCustomWrap and FocusedCustomWrap.Id == Entry.Id then
						FocusedCustomWrap = Entry
						FocusStillSelected = true
					end
				end
			end

			if not FocusStillSelected then
				FocusedCustomWrap = nil
			end

			for _, SelectedEntry in SelectedEntries do
				local Order = SelectedEntry.Order
				local Entry = SelectedEntry.Entry
				local Active = FocusedCustomWrap and FocusedCustomWrap.Id == Entry.Id
				local Root = Create('TextButton', {
					Name = '\0',
					Parent = CustomWrapImages,
					LayoutOrder = Order,
					AutoButtonColor = false,
					BorderSizePixel = 0,
					Text = '',
					BackgroundColor3 = Library.Theme[Active and 'Hovered Element' or 'Inline'],
					ZIndex = 43
				}, { BackgroundColor3 = Active and 'Hovered Element' or 'Inline' })

				ControlOutline(Root, Active and 'Accent' or 'Outline 1')
				Create('ImageLabel', {
					Name = '\0',
					Parent = Root,
					Position = UDim2.fromOffset(4, 4),
					Size = UDim2.new(1, -8, 1, -24),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = Entry.Asset,
					ScaleType = Enum.ScaleType.Fit,
					ZIndex = 44
				})
				Label(Root, Entry.Name, {
					Position = UDim2.new(0, 4, 1, -19),
					Size = UDim2.new(1, -8, 0, 15),
					TextSize = Library.FontSize,
					TextXAlignment = Enum.TextXAlignment.Center,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 44
				})

				Root:Connect('Activated', function()
					FocusedCustomWrap = Entry
					RefreshCustomWrapTiles()
				end)
				table.insert(CustomWrapTileRoots, Root)
			end

			SetCustomWrapPreview(FocusedCustomWrap)
		end

		local function RefreshCustomWrapOptions()
			table.clear(CustomWrapByLabel)
			table.clear(CustomWrapLabelById)
			local Names = {}
			local UsedNames = {}

			local Entries = CustomPickerCategory == 'Skin' and Changer:GetCustomSkins(SelectedWeapon)
				or CustomPickerCategory == 'Charm' and Changer:GetCustomCharms()
				or Changer:GetCustomWraps()

			for _, Entry in Entries do
				local Name = Entry.Name

				if UsedNames[Name] then
					Name = Entry.Path:match('([^/\\]+)$') or Entry.Name
				end

				local BaseName = Name
				local Suffix = 2

				while UsedNames[Name] do
					Name = BaseName .. ' (' .. Suffix .. ')'
					Suffix += 1
				end

				UsedNames[Name] = true
				CustomWrapByLabel[Name] = Entry
				CustomWrapLabelById[Entry.Id] = Name
				table.insert(Names, Name)
			end

			table.sort(Names)
			CustomWrapDropdown:Refresh(Names)
			RaiseDropdown()
			return Names
		end

		local function LoadCustomSkinAsset()
			if CustomPickerCategory ~= 'Skin' or not SelectedWeapon or not Changer or not Changer.RegisterCustomSkin then
				return
			end

			local Entry = Changer:RegisterCustomSkin(SelectedWeapon, CustomSkinAssetInput.Instance.Text)

			if not Entry then
				return
			end

			SyncCustomWrapEntries()
			RefreshCustomWrapOptions()
			local Name = CustomWrapLabelById[Entry.Id]

			if Name then
				CustomWrapDropdown:Set({ Name })
			end

			return Entry
		end

		CloseCustomWrapModal = function()
			if CustomWrapDropdown.IsOpen then
				CustomWrapDropdown:SetOpen(false)
			end

			CustomWrapOverlay.Instance.Visible = false
			DestroyCustomWrapViewport()
		end

		OpenCustomWrapModal = function(PickerCategory)
			if not Changer then
				return
			end

			CustomPickerCategory = PickerCategory == 'Skin' and 'Skin' or PickerCategory == 'Charm' and 'Charm' or 'Wrap'
			local IsSkin = CustomPickerCategory == 'Skin'
			CustomSkinAssetInput.Instance.Visible = IsSkin
			CustomWrapDropdownRoot.Visible = not IsSkin

			if RandomizeDropdown.IsOpen then
				RandomizeDropdown:SetOpen(false)
			end

			local PreviousFocusId = FocusedCustomWrap and FocusedCustomWrap.Id
			local Reload = CustomPickerCategory == 'Charm' and Changer.ReloadCustomCharms or Changer.ReloadCustomWraps
			local Loaded = IsSkin or Reload and Reload(Changer)

			if not Loaded then
				return
			end

			SyncCustomWrapEntries()
			pcall(Changer.Refresh, Changer)

			if Render then
				Render()
			end

			RefreshCustomWrapOptions()
			local Defaults = {}
			local Current = SelectedWeapon and Changer:GetSelection(SelectedWeapon, CustomPickerCategory)
			local DefaultName = Current and CustomWrapLabelById[Current]
				or PreviousFocusId and CustomWrapLabelById[PreviousFocusId]
			local CurrentSkin = IsSkin and Current and Changer.CustomSkinById and Changer.CustomSkinById[Current]
			CustomSkinAssetInput.Instance.Text = CurrentSkin and CurrentSkin.AssetId or ''

			if DefaultName then
				Defaults[1] = DefaultName
			end

			CustomWrapOverlay.Instance.Visible = true
			CustomWrapDropdown:Set(Defaults)
			RaiseDropdown()
		end

		CustomWrapOverlay:Connect('InputBegan', function(Input)
			if (Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch)
				and not CustomWrapDialog:IsMouseOverFrame() then
				CloseCustomWrapModal()
			end
		end)
		CustomWrapClose:Connect('Activated', CloseCustomWrapModal)
		CustomWrapApply:Connect('Activated', function()
			if CustomPickerCategory == 'Skin' then
				LoadCustomSkinAsset()
			end

			if not FocusedCustomWrap or not SelectedWeapon or not Changer then
				return
			end

			local Success = Changer:Apply(SelectedWeapon, CustomPickerCategory, FocusedCustomWrap.Id)

			if Success and Render then
				Render()
			end
		end)
		CustomSkinAssetInput:Connect('FocusLost', function(EnterPressed)
			if EnterPressed and CustomPickerCategory == 'Skin' then
				LoadCustomSkinAsset()
			end
		end)
		Library:Connect(UserInputService.InputBegan, function(Input)
			if Input.KeyCode == Enum.KeyCode.Escape and CustomWrapOverlay.Instance.Visible then
				CloseCustomWrapModal()
			end
		end)

		for _, Weapon in Weapons do
			if Cosmetics.Skin[Weapon.Name] and #Cosmetics.Skin[Weapon.Name] > 0 then
				SelectedWeapon = Weapon.Name
				break
			end
		end

		SelectedWeapon = SelectedWeapon or (Weapons[1] and Weapons[1].Name)

		local function CreateWeaponRow(Weapon, Order)
			local Row = Create('TextButton', {
				Name = '\0',
				Parent = WeaponArea,
				LayoutOrder = Order,
				Size = UDim2.new(1, 0, 0, 42),
				AutoButtonColor = false,
				BorderSizePixel = 0,
				Text = '',
				BackgroundColor3 = Library.Theme['Inline']
			}, { BackgroundColor3 = 'Inline' })
			local RowOutline = ControlOutline(Row, 'Outline 1')

			local WeaponImage = Create('ImageLabel', {
				Name = '\0',
				Parent = Row,
				Position = UDim2.fromOffset(8, 4),
				Size = UDim2.fromOffset(50, 34),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = GetWeaponImage(Weapon),
				ImageColor3 = Color3.new(1, 1, 1),
				ScaleType = Enum.ScaleType.Crop
			})

			local NameLabel = Label(Row, Weapon.Name, {
				Position = UDim2.fromOffset(68, 0),
				Size = UDim2.new(1, -76, 1, 0),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd
			}, 'Inactive Text')
			local Entry = {
				Root = Row,
				Outline = RowOutline,
				Label = NameLabel,
				Image = WeaponImage,
				Weapon = Weapon,
				Name = Weapon.Name
			}

			table.insert(WeaponRows, Entry)
			Row:Connect('MouseButton1Down', function()
				SelectedWeapon = Weapon.Name
				CosmeticSearch.Instance.Text = ''
				RefreshWeapons()
				Render()
			end)
			Row:Connect('MouseEnter', function()
				if SelectedWeapon ~= Weapon.Name then
					SetTheme(Row, 'BackgroundColor3', 'Hovered Element')
					SetTheme(RowOutline, 'Color', 'Outline 1')
				end
			end)
			Row:Connect('MouseLeave', function()
				if SelectedWeapon ~= Weapon.Name then
					SetTheme(Row, 'BackgroundColor3', 'Inline')
					SetTheme(RowOutline, 'Color', 'Outline 1')
				end
			end)
		end

		RefreshWeapons = function()
			local Query = string.lower(WeaponSearch.Instance.Text:match('^%s*(.-)%s*$'))
			local VisibleCount = 0

			for _, Entry in WeaponRows do
				local Visible = Query == '' or string.find(string.lower(Entry.Name), Query, 1, true) ~= nil
				local Active = Entry.Name == SelectedWeapon
				local Image = GetWeaponImage(Entry.Weapon)

				Entry.Image.Instance.Image = Image
				Entry.Image.Instance.Visible = Image ~= ''
				Entry.Root.Instance.Visible = Visible
				SetTheme(Entry.Root, 'BackgroundColor3', Active and 'Hovered Element' or 'Inline')
				SetTheme(Entry.Outline, 'Color', 'Outline 1')
				SetTheme(Entry.Label, 'TextColor3', Active and 'Text' or 'Inactive Text')
				Entry.Label.Instance.FontFace = Active and Library.BoldFont or Library.Font
				VisibleCount += Visible and 1 or 0
			end

			WeaponCount.Instance.Text = tostring(VisibleCount)
			WeaponEmpty.Instance.Visible = VisibleCount == 0
		end

		for Order, Weapon in Weapons do
			CreateWeaponRow(Weapon, Order)
		end

		local function RefreshCategories()
			for Name, Entry in CategoryButtons do
				local Active = Name == Category

				SetTheme(Entry.Button, 'TextColor3', Active and 'Text' or 'Inactive Text')
				Entry.Underline.Instance.Visible = Active
			end

			local IsWrap = Category == 'Wrap'
			InvertWrapToggle:SetVisibility(IsWrap)
			Footer.Instance.Position = UDim2.new(0, 0, 1, IsWrap and -70 or -52)
			Footer.Instance.Size = UDim2.new(1, 0, 0, IsWrap and 70 or 52)
			CardArea.Instance.Size = UDim2.new(1, -16, 1, IsWrap and -148 or -130)
		end

		local CategoryNames = { 'Skin', 'Wrap', 'Charm', 'Finisher' }

		for Index, Name in CategoryNames do
			local CategoryName = Name
			local CategoryButton = Create('TextButton', {
				Name = '\0',
				Parent = CategoryHolder,
				Position = UDim2.new((Index - 1) / #CategoryNames, 0, 0, 0),
				Size = UDim2.new(1 / #CategoryNames, 0, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				AutoButtonColor = false,
				FontFace = Library.Font,
				TextSize = Library.FontSize,
				TextColor3 = Library.Theme['Inactive Text'],
				Text = CategoryName,
				ZIndex = 4
			}, { TextColor3 = 'Inactive Text' })
			Library:Create('UIStroke', { Name = '\0', Parent = CategoryButton })
			local Underline = Line(CategoryButton, UDim2.new(1, -16, 0, 1), UDim2.new(0, 8, 1, -2), 0, 'Accent', 5)
			Underline.Instance.Visible = false
			CategoryButtons[CategoryName] = { Button = CategoryButton, Underline = Underline }

			CategoryButton:Connect('MouseButton1Down', function()
				if Category == CategoryName then
					return
				end

				Category = CategoryName
				CosmeticSearch.Instance.Text = ''
				RefreshCategories()
				Render()
			end)
		end

		local function Card(Id, Name, IconKind, Image, PreviewKind, OnActivated)
			local CosmeticType = Category
			local Selection = Selected[Category]
			local Active = (Selection[SelectedWeapon] or 'none') == Id
			local Root = Create('TextButton', {
				Name = '\0',
				ClipsDescendants = true,
				Parent = Cards,
				LayoutOrder = #CardObjects + 1,
				Text = '',
				AutoButtonColor = false,
				BorderSizePixel = 0,
				BackgroundColor3 = Library.Theme[Active and 'Hovered Element' or 'Content']
			}, { BackgroundColor3 = Active and 'Hovered Element' or 'Content' })

			ControlOutline(Root, Active and 'Accent' or 'Outline 1')
			local IsImage = type(Image) == 'string' and Image ~= ''
			local Visual = Library:Create('Frame', {
				Name = '\0',
				Parent = Root,
				Position = UDim2.new(0, 6, 0, 3),
				Size = UDim2.new(1, -12, 0, 46),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClipsDescendants = true,
				ZIndex = 5
			})
			local Placeholder

			if IsImage then
				Placeholder = Create('ImageLabel', {
					Name = '\0',
					Parent = Visual,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = CosmeticType == 'Skin' and UDim2.fromScale(1.2, 1.2) or UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = Image,
					ImageColor3 = Color3.new(1, 1, 1),
					ScaleType = Enum.ScaleType.Fit,
					ZIndex = 5
				})
			else
				Placeholder = Icon(
					Visual,
					IconKind or 'Empty',
					UDim2.new(0.5, -12, 0.5, -12),
					24,
					5,
					'Inactive Text'
				)
			end

			local CardDivider = Divider(Root, UDim2.new(0, 8, 1, -25))
			CardDivider.Instance.Size = UDim2.new(1, -16, 0, 1)
			local CardLabel = Label(Root, Name, {
				Position = UDim2.new(0, 8, 1, -22),
				Size = UDim2.new(1, -16, 0, 20),
				FontFace = Library.BoldFont,
				TextSize = Library.FontSize,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 5
			})

			local Entry = {
				Root = Root,
				Visual = Visual,
				Placeholder = Placeholder,
				Divider = CardDivider,
				Label = CardLabel,
				Name = Name,
				PreviewKind = PreviewKind,
				PreviewName = Id,
				Connections = {}
			}
			table.insert(CardObjects, Entry)

			table.insert(Entry.Connections, Root.Instance.Activated:Connect(function()
				if OnActivated then
					OnActivated()
					return
				end

				if not SelectedWeapon then
					return
				end

				if not Changer then
					return
				end

				local Success = Changer:Apply(SelectedWeapon, CosmeticType, Id)

				if not Success then
					return
				end

				Render()
			end))

			if not Active then
				table.insert(Entry.Connections, Root.Instance.MouseEnter:Connect(function()
					SetTheme(Root, 'BackgroundColor3', 'Hovered Element')
				end))
				table.insert(Entry.Connections, Root.Instance.MouseLeave:Connect(function()
					SetTheme(Root, 'BackgroundColor3', 'Content')
				end))
			end

		end

		local CardsParent = Cards.Instance.Parent
		local WindowOpen = Self.Window.IsOpen ~= false
		local PageVisible = Items['Page'].Instance.Visible
		local PreviewRefreshQueued = false
		local PreviewRetryQueued = false
		local PreviewDestructionQueued = false
		local PendingPreviewDestruction = {}
		local VisibleCardEntries = {}
		local ActivePreviewEntries = {}
		local CardBuildVersion = 0

		local function QueuePreviewDestruction(Preview)
			table.insert(PendingPreviewDestruction, Preview)

			if PreviewDestructionQueued then
				return
			end

			PreviewDestructionQueued = true
			task.defer(function()
				PreviewDestructionQueued = false
				local Previews = PendingPreviewDestruction
				PendingPreviewDestruction = {}
				local PreviousIdentity = getthreadidentity()
				setthreadidentity(8)

				for _, PendingPreview in Previews do
					pcall(PendingPreview.Destroy, PendingPreview)
				end

				setthreadidentity(PreviousIdentity)
			end)
		end

		local function DestroyCardPreview(Entry)
			if not Entry.Preview then
				return
			end

			local Preview = Entry.Preview
			Entry.Preview = nil
			ActivePreviewEntries[Entry] = nil
			Entry.Placeholder.Instance.Visible = true

			local PreviousIdentity = getthreadidentity()
			setthreadidentity(8)
			pcall(function()
				Preview.Frame.Parent = nil
			end)
			setthreadidentity(PreviousIdentity)
			QueuePreviewDestruction(Preview)
		end

		local function ReleaseAllPreviews()
			CardBuildVersion += 1
			local Entries = {}

			for Entry in ActivePreviewEntries do
				table.insert(Entries, Entry)
			end

			for _, Entry in Entries do
				DestroyCardPreview(Entry)
			end
		end

		local function RefreshVisiblePreviews()
			if not WindowOpen or not PageVisible or Cards.Instance.Parent ~= CardsParent then
				return
			end

			local BuildVersion = CardBuildVersion
			local TopY = Cards.Instance.AbsolutePosition.Y
			local BottomY = TopY + Cards.Instance.AbsoluteSize.Y
			local Built = 0
			local NeedsAnotherPass = false
			local NeedsRetry = false
			local Wanted = {}

			for _, Entry in VisibleCardEntries do
				if BuildVersion ~= CardBuildVersion then
					return
				end

				local Root = Entry.Root.Instance
				local CardTop = Root.AbsolutePosition.Y
				local Visible = Root.Parent == Cards.Instance and Root.Visible
					and CardTop + Root.AbsoluteSize.Y > TopY and CardTop < BottomY

				if Visible and Entry.PreviewKind then
					Wanted[Entry] = true

					if not Entry.Preview and not Entry.PreviewLoading then
						if Entry.PreviewRetryAt and os.clock() < Entry.PreviewRetryAt then
							NeedsRetry = true
							continue
						end

						if Built < 3 then
							Entry.PreviewLoading = true
							local Preview = BuildViewportPreview(
								Entry.PreviewKind,
								Entry.PreviewName,
								Entry.Visual.Instance
							)
							Entry.PreviewLoading = false

							if BuildVersion ~= CardBuildVersion then
								if Preview then
									QueuePreviewDestruction(Preview)
								end
								QueuePreviewRefresh()
								return
							end

							Entry.Preview = Preview
							ActivePreviewEntries[Entry] = Preview and true or nil
							Entry.PreviewRetryAt = not Preview and os.clock() + 1 or nil
							Entry.Placeholder.Instance.Visible = Preview == nil
							NeedsRetry = NeedsRetry or Preview == nil
							Built += 1
						else
							NeedsAnotherPass = true
						end
					end
				elseif not Entry.Preview then
					Entry.PreviewRetryAt = nil
				end
			end

			local StaleEntries = {}

			for Entry in ActivePreviewEntries do
				if not Wanted[Entry] then
					table.insert(StaleEntries, Entry)
				end
			end

			for _, Entry in StaleEntries do
				DestroyCardPreview(Entry)
			end

			if NeedsAnotherPass then
				task.defer(QueuePreviewRefresh)
			end

			if NeedsRetry and not PreviewRetryQueued then
				PreviewRetryQueued = true
				task.delay(1, function()
					PreviewRetryQueued = false
					QueuePreviewRefresh()
				end)
			end
		end

		QueuePreviewRefresh = function()
			if PreviewRefreshQueued or not WindowOpen or not PageVisible then
				return
			end

			PreviewRefreshQueued = true
			task.defer(function()
				PreviewRefreshQueued = false
				local PreviousIdentity = getthreadidentity()
				setthreadidentity(8)
				local Success, Message = pcall(RefreshVisiblePreviews)
				setthreadidentity(PreviousIdentity)

				if not Success then
					error(Message, 0)
				end
			end)
		end

		local function UpdateView()
			local Grid = ViewMode == 'Grid'

			GridLayout.Instance.CellSize = Grid and UDim2.new(0.5, -3, 0, 74) or UDim2.new(1, 0, 0, 44)
			GridLayout.Instance.FillDirectionMaxCells = Grid and 2 or 1

			for _, Entry in CardObjects do
				Entry.Visual.Instance.Position = Grid and UDim2.new(0, 6, 0, 3) or UDim2.new(0, 5, 0.5, -20)
				Entry.Visual.Instance.Size = Grid and UDim2.new(1, -12, 0, 46) or UDim2.fromOffset(58, 40)
				Entry.Divider.Instance.Visible = Grid
				Entry.Label.Instance.Position = Grid and UDim2.new(0, 8, 1, -22)
					or UDim2.new(0, 72, 0, 0)
				Entry.Label.Instance.Size = Grid and UDim2.new(1, -16, 0, 20)
					or UDim2.new(1, -78, 1, 0)
				Entry.Label.Instance.TextXAlignment = Grid and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
			end

			GridButton.Instance.BackgroundTransparency = Grid and 0 or 1
			GridOutline.Instance.Transparency = Grid and 0 or 1
			ListButton.Instance.BackgroundTransparency = Grid and 1 or 0
			ListOutline.Instance.Transparency = Grid and 1 or 0
			QueuePreviewRefresh()
		end

		ApplyFilter = function()
			CardBuildVersion += 1
			local Query = string.lower(CosmeticSearch.Instance.Text:match('^%s*(.-)%s*$'))
			local VisibleCount = 0
			table.clear(VisibleCardEntries)

			for _, Entry in CardObjects do
				local Visible = Query == '' or string.find(string.lower(Entry.Name), Query, 1, true) ~= nil

				Entry.Root.Instance.Visible = Visible

				if Visible then
					table.insert(VisibleCardEntries, Entry)
				end

				VisibleCount += Visible and 1 or 0
			end

			Empty.Instance.Visible = VisibleCount == 0
			ItemCount.Instance.Text = VisibleCount .. (VisibleCount == 1 and ' item' or ' items')
			QueuePreviewRefresh()
		end

		Render = function()
			RefreshWeapons()
			CardBuildVersion += 1
			for _, Entry in CardObjects do
				for _, Connection in Entry.Connections do
					Connection:Disconnect()
				end

				DestroyCardPreview(Entry)
				Entry.Root.Instance:Destroy()
			end

			table.clear(CardObjects)
			Card('none', 'None', 'None')
			Card('random', 'Random', 'Shuffle')

			if Category == 'Skin' then
				Card('__ETERITUM_CUSTOM_SKIN_ADD__', 'Custom Skin', 'Add', nil, nil, function()
					if OpenCustomWrapModal then
						OpenCustomWrapModal('Skin')
					end
				end)
			elseif Category == 'Wrap' then
				Card('__ETERITUM_CUSTOM_WRAP_ADD__', 'Custom Wrap', 'Add', nil, nil, function()
					if OpenCustomWrapModal then
						OpenCustomWrapModal('Wrap')
					end
				end)
			elseif Category == 'Charm' then
				Card('__ETERITUM_CUSTOM_CHARM_ADD__', 'Custom Charm', 'Add', nil, nil, function()
					if OpenCustomWrapModal then
						OpenCustomWrapModal('Charm')
					end
				end)
			end

			if SelectedWeapon then
				local Options = Category == 'Skin' and Cosmetics.Skin[SelectedWeapon] or Cosmetics[Category]

				for _, Entry in Options or {} do
					Card(Entry.Id, Entry.Name, 'Empty', Entry.Image, Entry.PreviewKind)
				end
			end

			UpdateView()
			ApplyFilter()
		end

		GridButton:Connect('MouseButton1Down', function()
			ViewMode = 'Grid'
			UpdateView()
		end)
		ListButton:Connect('MouseButton1Down', function()
			ViewMode = 'List'
			UpdateView()
		end)
		local ResetButton = Self:Button({
			Name = 'Reset',
			Parent = Footer,
			Callback = function()
				if not Changer then
					return
				end

				Changer:Reset()
				Render()
			end
		})
		ResetButton.Items['Button'].Instance.Position = UDim2.new(1, -60, 0, 25)
		ResetButton.Items['Button'].Instance.Size = UDim2.fromOffset(52, 18)

		local RandomizeButton = Self:Button({
			Name = 'Randomize All',
			Parent = Footer,
			Callback = function()
				if not Changer then
					return
				end

				local WeaponNames = {}

				for _, Weapon in Weapons do
					table.insert(WeaponNames, Weapon.Name)
				end

				Changer:RandomizeAll(WeaponNames, RandomizeSelection)
				Render()
			end
		})
		RandomizeButton.Items['Button'].Instance.Position = UDim2.new(1, -170, 0, 25)
		RandomizeButton.Items['Button'].Instance.Size = UDim2.fromOffset(104, 18)

		Library:Connect(CosmeticSearch.Instance:GetPropertyChangedSignal('Text'), ApplyFilter)
		Library:Connect(WeaponSearch.Instance:GetPropertyChangedSignal('Text'), RefreshWeapons)
		Library:Connect(Cards.Instance:GetPropertyChangedSignal('CanvasPosition'), QueuePreviewRefresh)
		Library:Connect(Cards.Instance:GetPropertyChangedSignal('AbsoluteSize'), QueuePreviewRefresh)
		Library:Connect(Items['Page'].Instance:GetPropertyChangedSignal('Visible'), function()
			PageVisible = Items['Page'].Instance.Visible

			if PageVisible and WindowOpen then
				Library.DraggingSection = false
				Library.DragLockCount = 0

				if Library.DragLock then
					Library.DragLock.Visible = false
				end

				QueuePreviewRefresh()
			else
				if CloseCustomWrapModal then
					CloseCustomWrapModal()
				end

				if RandomizeDropdown.IsOpen then
					RandomizeDropdown:SetOpen(false)
				end

				ReleaseAllPreviews()
			end
		end)

		table.insert(Self.Window.VisibilityCallbacks, function(Open)
			WindowOpen = Open

			if not Open then
				if CloseCustomWrapModal then
					CloseCustomWrapModal()
				end

				if RandomizeDropdown.IsOpen then
					RandomizeDropdown:SetOpen(false)
				end

				ReleaseAllPreviews()
				return
			end

			if PageVisible then
				QueuePreviewRefresh()
			end
		end)

		table.insert(Library.OnUnload, function()
			WindowOpen = false
			PageVisible = false

			if CloseCustomWrapModal then
				CloseCustomWrapModal()
			end

			ReleaseAllPreviews()
			local PreviousIdentity = getthreadidentity()
			setthreadidentity(8)
			pcall(Cards.Instance.Destroy, Cards.Instance)
			if PreviewHost then
				pcall(PreviewHost.Destroy, PreviewHost)
				PreviewHost = nil
			end
			setthreadidentity(PreviousIdentity)
		end)

		if Changer then
			Changer.OnChanged = Render
		end

		RefreshCategories()
		RefreshWeapons()
		Render()

		return {
			Render = Render
		}
	end

	local function AddVisibilityToggle(Object)
		if type(Object) == 'table' and rawget(Object, 'Toggle') == nil then
			Object.Toggle = function(Self, State)
				return Self:SetVisibility(State and true or false)
			end
		end

		return Object
	end

	Library.Watermark = function(Self, Params)
		if type(Params) ~= 'table' then
			Params = { Name = tostring(Params) }
		end

		local Watermark = OriginalWatermark(Self, Params)
		Watermark.Fields = Watermark.Fields or {}

		return AddVisibilityToggle(Watermark)
	end

	Library.KeybindList = function(Self, Params)
		if type(Params) ~= 'table' then
			Params = Params and { Name = tostring(Params) } or {}
		end

		return AddVisibilityToggle(OriginalKeybindList(Self, Params))
	end

	Library.Notify = function(Self, Message, Duration)
		return Self:Notification({ Name = tostring(Message), Time = Duration or 3 })
	end

	Library.Toast = Library.Notify

	if type(Library.ToastAnchorList) ~= 'function' then
		Library.ToastAnchorList = function()
			return { 'Top', 'Center', 'Bottom' }
		end

		Library.SetToastAnchor = function() end
	end

	local function AutoloadPath()
		return Library.Directory .. '/autoload.txt'
	end

	Library.GetAutoload = function(Self)
		local Path = AutoloadPath()

		if isfile(Path) then
			local Name = readfile(Path)

			if Name and Name ~= '' then
				return Name
			end
		end

		return nil
	end

	Library.SetAutoload = function(Self, Name)
		writefile(AutoloadPath(), tostring(Name))

		return Name
	end

	Library.ClearAutoload = function(Self)
		if isfile(AutoloadPath()) then
			delfile(AutoloadPath())
		end
	end

	Library.LoadAutoload = function(Self)
		local Name = Self:GetAutoload()

		if not Name then
			return nil
		end

		local Success = Self:LoadConfig(Name)

		if not Success then
			return nil
		end

		return Name
	end

	Library.ListConfigs = function(Self)
		local Result = {}
		local Folder = Self.Directory .. Self.Folders.Configs

		if isfolder(Folder) then
			for _, File in listfiles(Folder) do
				local Name = File:match('([^/\\]+)%.json$')

				if Name then
					table.insert(Result, Name)
				end
			end
		end

		return Result
	end

	Library.SaveConfig = function(Self, Name)
		writefile(ConfigPath(Name), Self:GetConfig())

		Library.ActiveConfigName = Name
	end

	Library.DeleteConfig = function(Self, Name)
		if isfile(ConfigPath(Name)) then
			delfile(ConfigPath(Name))
		end
	end

	local ResyncToggleVisuals = function()
		task.spawn(function()
			for Wait = 1, 5 do
				task.wait(0.1)

				for Index, Value in Library.Flags do
					if type(Value) == 'boolean' then
						local SetFunction = Library.SetFlags[Index]

						if SetFunction then
							pcall(SetFunction, Value)
						end
					end
				end
			end
		end)
	end

	local NetLayoutColumns = function()
		local pages = {}
		local seen = {}

		for _, label in game.CoreGui:GetDescendants() do
			if label:IsA('TextLabel') and not label:IsA('TextButton') and type(label.Text) == 'string' and #label.Text > 0 then
				local card = label.Parent

				if typeof(card) == 'Instance' and card:GetAttribute('DragBlock') and card:IsA('Frame') then
					local column = card.Parent

					if typeof(column) == 'Instance' and column:IsA('ScrollingFrame') then
						local page = column.Parent

						if typeof(page) == 'Instance' and page:IsA('Frame') and not seen[page] then
							local columns = {}
							local remaining = 0

							for _, child in page:GetChildren() do
								if child:IsA('ScrollingFrame') then
									remaining = remaining + 1
									columns[#columns + 1] = child
								end
							end

							if remaining == 2 then
								seen[page] = {columns[1], columns[2]}
								pages[#pages + 1] = page
							end
						end
					end
				end
			end
		end

		return seen, pages
	end

	local LayoutKeyForPage = function(Page)
		local Window = Library.MainWindow

		if not Window then
			return nil
		end

		for _, Tab in Window.Tabs do
			local Columns = Tab.ColumnsData
			local First = Columns and Columns[1] and Columns[1].Instance

			if typeof(First) == 'Instance' and First.Parent == Page then
				return Tab.Name
			end
		end

		return nil
	end

	local ApplyNeticLayout = function(Layout)
		local seen = NetLayoutColumns()

		for Page, Columns in seen do
			local PageKey = LayoutKeyForPage(Page)
			local PageLayout = Layout[PageKey]

			if type(PageLayout) ~= 'table' then
				continue
			end

			local wanted = {}

			for Side, Slots in PageLayout do
				if type(Slots) ~= 'table' then
					continue
				end

				local ColumnInstance = Columns[tonumber(Side)]

				if typeof(ColumnInstance) ~= 'Instance' then
					continue
				end

				for HeaderText, SlotData in Slots do
					if type(SlotData) == 'number' then
						wanted[HeaderText] = {ColumnInstance, SlotData}
					elseif type(SlotData) == 'table' then
						wanted[HeaderText] = {ColumnInstance, SlotData[1] or SlotData.order or 0}
					end
				end
			end

			for HeaderText, Move in wanted do
				for _, Card in Page:GetDescendants() do
					if Card:GetAttribute('DragBlock') and Card:IsA('Frame') and Card.Parent and Card.Parent:IsA('ScrollingFrame') then
						local Label = nil

						for _, L in Card:GetDescendants() do
							if L:IsA('TextLabel') and L.Text ~= '' and not L.Text:find('eteritum', 1, true) then
								Label = L
								break
							end
						end

						if Label and Label.Text == HeaderText then
							if Card.Parent ~= Move[1] then
								Card.Parent = Move[1]
							end
							Card.LayoutOrder = Move[2]
						end
					end
				end
			end
		end
	end

	Library.SaveNeticLayout = function(Self)
		local seen, _ = NetLayoutColumns()
		local Layout = {}

		for Page, Columns in seen do
			local PageKey = LayoutKeyForPage(Page)
			local PageLayout = {}

			for Side, Column in Columns do
				for _, Card in Column:GetChildren() do
					if Card:GetAttribute('DragBlock') and Card:IsA('Frame') then
						local Header = nil

						for _, L in Card:GetDescendants() do
							if L:IsA('TextLabel') and L.Text ~= '' and not L.Text:find('eteritum', 1, true) then
								Header = L.Text
								break
							end
						end

						if Header then
							local SideKey = tostring(Side)
							PageLayout[SideKey] = PageLayout[SideKey] or {}
							PageLayout[SideKey][Header] = Card.LayoutOrder
						end
					end
				end
			end

			if next(PageLayout) then
				Layout[PageKey] = PageLayout
			end
		end

		return Layout
	end


	Library.LoadConfig = function(Self, Name)
		local ConfigString

		if type(Name) == 'string' and not Name:match('^%s*{') then
			if not isfile(ConfigPath(Name)) then
				return false, 'config missing'
			end

			ConfigString = readfile(ConfigPath(Name))
		else
			ConfigString = Name
		end

		local OkJson = pcall(function()
			local Decoded = HttpService:JSONDecode(ConfigString)

			if type(Decoded) == 'table' and type(Decoded['__netic_layout']) == 'table' then
				task.spawn(ApplyNeticLayout, Decoded['__netic_layout'])
			end
		end)

		local Results = table.pack(OriginalLoadConfig(Self, ConfigString))

		ResyncToggleVisuals()

		task.spawn(function()
			local Ok, Decoded = pcall(function()
				return HttpService:JSONDecode(ConfigString)
			end)

			if not Ok or type(Decoded) ~= 'table' then
				return
			end

			for Index, Value in Decoded do
				if type(Value) == 'boolean' then
					local SetFunction = Library.SetFlags[Index]

					if SetFunction then
						pcall(SetFunction, Value, nil, true)
					end
				end
			end

			if type(Decoded['__netic_layout']) == 'table' then
				ApplyNeticLayout(Decoded['__netic_layout'])
			end
		end)

		if type(Name) == 'string' and not Name:match('^%s*{') then
			Library.ActiveConfigName = Name
		end

		return table.unpack(Results, 1, Results.n)
	end

	local ThemeAliases = {
		Frame = 'Background',
		Section = 'Content',
		FirstContrast = 'Outline 1',
		SecondContrast = 'Outline 3',
		Outline = 'Outline 1',
		Inline = 'Inline',
		Border = 'Outline 2',
		Text = 'Text',
		TextOutline = 'TextOutline',
		Accent = 'Accent',
		Glow = 'Glow'
	}

	for Old, New in ThemeAliases do
		if Library.Theme[Old] == nil and Library.Theme[New] ~= nil then
			Library.Theme[Old] = Library.Theme[New]
		end
	end

	Library.SetBackground = function()
		return false, 'custom background is not part of Library.lua'
	end

	Library.ToggleBackground = function() end
	Library.SetUITransparency = function() end
	Library.SetBackgroundFade = function() end
	Library.SaveTheme = function() end

	Library.Update = function(Self)
		for Old, New in ThemeAliases do
			local Color = Self.Theme[Old]

			if typeof(Color) == 'Color3' then
				Self:ChangeTheme(New, Color)
			end
		end
	end

	Library.LoadTheme = function()
		return false
	end

	Library.Unload = function(Self)
		return Self:Exit()
	end

	Library.Exit = function(Self)
		Self.Unloaded = true

		for _, Callback in Self.OnUnload or {} do
			pcall(Callback)
		end

		return OriginalExit(Self)
	end

	task.spawn(function()
		while task.wait(0.2) do
			if not getgenv().Library then
				break
			end

			local Main = Library.MainWindow

			Library.Open = Main and Main.IsOpen and true or false
		end
	end)
end



-- Prevent the anti-tamper failure path from hard-locking the client.
function crash()
    return
end

local connect; connect = game:service('RunService').Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
    if not getfenv().isfunctionhooked then
        game:service'Players'.LocalPlayer:Kick("isfunctionhooked doesnt exist u jew")
        task.wait(0.60)
        setclipboard("no")
        connect:Disconnect()
        crash()
    end
    if isfunctionhooked(buffer.fromstring) then
        game:service'Players'.LocalPlayer:Kick("nice try")
        task.wait(0.60)
        setclipboard("no")
        connect:Disconnect()
        crash()
    elseif isfunctionhooked(game:service'SerializationService'.DeserializeInstancesAsync) then
        game:service'Players'.LocalPlayer:Kick("nice try")
        task.wait(0.60)

if not LPH_OBFUSCATED then
	LPH_ATTRIBUTES = function() end

	VM = function() end
end


local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local FighterController = require(LocalPlayer.PlayerScripts.Controllers.FighterController)
local Utility = require(ReplicatedStorage.Modules.Utility)
local EnumLibrary = require(ReplicatedStorage.Modules.EnumLibrary)

getgenv().eteritum = {
	ragebot = {
		enabled = false,
		slot = 1,
		anti_knife = false,
		swap_on_empty = false,
		priority_weapon = 'primary',
		attack_mode = 'gun',
		swap_when = 'ammo reserve',
		auto_crouch = false,
		method = 'V2',
		void_spam = false,
		void_spam_hide = 0.20,
		void_spam_attack = 0.40,
		void_spam_settle = 0
	},
}
local Config = getgenv().eteritum

local RageReplicated = cloneref(game:GetService('ReplicatedStorage'))
local DuelController = require(LocalPlayer.PlayerScripts.Controllers.DuelController)

local UseItem = RageReplicated:FindFirstChild('UseItem', true)
local UpdateState = RageReplicated:FindFirstChild('UpdateState', true)
local UpdateCameraRotation = RageReplicated.Remotes.Replication.Fighter.UpdateCameraRotation

local utf = utf8.char

if getgenv().DesyncController then
	pcall(function() getgenv().DesyncController:Stop() end)
end

if getgenv().RagebotController then
	pcall(function() getgenv().RagebotController:Stop() end)
end

if getgenv().ViewAngleController then
	pcall(function() getgenv().ViewAngleController:Unload() end)
end

local DesyncController = {}
getgenv().DesyncController = DesyncController

do
	function DesyncController:init()
		self.active = false
		self.main = nil
		self.fallback = nil
		self.server_pos = nil
		self.client_pos = nil
		self.client_velocity = nil
		self.ref_client_pos = nil
		self.ref_root_part = nil
		self.velocity_spoof = false
	end

	function DesyncController:Start()
		if self.active then
			return
		end

		self.active = true

		local function NativeDesync()
			LPH_ATTRIBUTES(VM(NONE))
			local rootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

			if not rootPart then
				return
			end

			if self.ref_root_part ~= rootPart then
				self.client_pos = nil
				self.client_velocity = nil
				self.ref_root_part = rootPart
			end
			-- Keep the real snapshot until the render fallback has restored it.
			if not self.client_pos then
				self.ref_client_pos = rootPart.CFrame
			end

			local desyncCFrame = self.server_pos

			if not desyncCFrame then
				return
			end

			self.client_pos = self.client_pos or self.ref_client_pos

			if self.velocity_spoof and UserInputService:IsKeyDown(Enum.KeyCode.E) then
				if not self.client_velocity then
					self.client_velocity = rootPart.AssemblyLinearVelocity
				end

				rootPart.Velocity = Vector3.new(math.random(-1000, 1000), -9e9, math.random(-1000, 1000))
			end

			rootPart.CFrame = desyncCFrame
		end

		self.main = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
			NativeDesync()
		end))

		local function NativeFallback()
			LPH_ATTRIBUTES(VM(NONE))
			local rootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

			if not rootPart then
				return
			end

			local clientCFrame = self.client_pos

			if not clientCFrame or self.ref_root_part ~= rootPart then
				self:SetClient(nil)
				self.client_velocity = nil
				return
			end

			rootPart.CFrame = clientCFrame

			if self.client_velocity then
				rootPart.AssemblyLinearVelocity = self.client_velocity
				self.client_velocity = nil
			end

			self:SetClient(nil)
		end

		self.fallback = RunService:BindToRenderStep('desync_fallback', 101, LPH_NO_VIRTUALIZE(function()
			NativeFallback()
		end))
	end

	function DesyncController:Stop()
		if not self.active then
			return
		end

		self.active = false

		self:SetServer(nil)
		self:SetGlue(nil)

		local rootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
		if rootPart and self.ref_root_part == rootPart then
			if self.client_pos then rootPart.CFrame = self.client_pos end
			if self.client_velocity then rootPart.AssemblyLinearVelocity = self.client_velocity end
		end
		self:SetClient(nil)
		self.client_velocity = nil
		self.ref_client_pos = nil
		self.ref_root_part = nil

		pcall(function()
			RunService:UnbindFromRenderStep('desync_fallback')
			self.main:Disconnect()
		end)

		self.main = nil
		self.fallback = nil
	end

	function DesyncController:SetServer(cf)
		self.server_pos = cf
	end

	function DesyncController:SetClient(cf)
		self.client_pos = cf
	end

	function DesyncController:SetGlue(target)
		local rootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

		if not rootPart then
			return
		end

		task.spawn(function()
			setthreadidentity(8)

			pcall(function()
				if InstanceHandle then
					if target then
						sethiddenproperty(rootPart, 'PhysicsRepRootRef', InstanceHandle.new(target))
					else
						sethiddenproperty(rootPart, 'PhysicsRepRootRef', nil)
					end
				else
					sethiddenproperty(rootPart, 'PhysicsRepRootPart', target or workspace.Terrain)
				end
			end)
		end)
	end

	function DesyncController:SetVelocity(state)
		self.velocity_spoof = state
	end

	DesyncController:init()
end

local ViewAngleController = {}
getgenv().ViewAngleController = ViewAngleController

do
	function ViewAngleController:init()
		self.ref = Utility.EncodeCameraRotation
		self.angles = nil

		local oldEncode

		local function NativeEncode(controller, ...)
			LPH_ATTRIBUTES(VM(NONE))
			local trace = debug.traceback()

			if string.match(trace, 'CameraReplicationLoop') then
				if self.angles then
					return oldEncode(controller, self.angles)
				end
			end

			return oldEncode(controller, ...)
		end

		oldEncode = hookfunction(self.ref, function(controller, ...)
			return NativeEncode(controller, ...)
		end)

		self.encode_rot = oldEncode
	end

	function ViewAngleController:SetViewAngles(pitch, yaw)
		if not pitch then
			self.angles = nil

			return
		end

		self.angles = Vector2.new(math.rad(pitch), math.rad(yaw))

		pcall(function()
			UpdateCameraRotation:FireServer(self.encode_rot(Utility, self.angles), nil)
		end)
	end

	function ViewAngleController:Unload()
		pcall(restorefunction, self.ref)
	end

	ViewAngleController:init()
end

table.insert(Library.OnUnload, function()
	ViewAngleController:Unload()
end)

local RagebotController = {}

getgenv().RagebotController = RagebotController
do 
    local POSITION_SETTLE_DELAY = 0.05
    local CONSTANTS = require(ReplicatedStorage.Modules.CONSTANTS)
    local unitDirections = {}
    for x = -1, 1, 0.1 do
        for y = -1, 1, 0.1 do
            for z = -1, 1, 0.1 do
                if x ~= 0 or y ~= 0 or z ~= 0 then
                    table.insert(unitDirections, Vector3.new(x, y, z).Unit)
                end
            end
        end
    end

    function RagebotController:init() 
        self.active = false 
        self.main = nil 

        self.method = 'Glue Inside'
        self.auto_crouching = false
        self.last_melee = tick()
        self.last_hit = tick()
        self.attack_cache = {}
        self.arrived_target = nil
        self.arrived_at = 0
        self.last_physics_update = 0
        self.last_shot_update = 0

        self.state = 'None'
        self.is_being_attacked = false 
        self.timer = tick()

        self.void_spam_phase = 'hide'
        self.void_spam_phase_end = 0

        self.reload_anims = {
            'EmptyReload', 'EmptyReloadStart', 
            'EmptyReloadSegment', 'EmptyReloadFinish', 
            'Reload'
        }

        local debounce = false 
        localfighter.HealthChanged:Connect(function()
            if debounce then return end 
            debounce = true 
            task.delay((math.random(1,10)/10)+0.5, function() debounce = false end)
            self.timer = tick() + 0.5
        end) 
    end 

    function RagebotController:ComputeMapPositions(matchData)
        local map = matchData.Map
        local model = map and map.Model
        if not model then return end

        local spawns = model:FindFirstChild('Spawns')
        local barriersFolder = model:FindFirstChild('Barriers')
        if not spawns or not barriersFolder then return end

        local origin = Vector3.zero
        local spawnCount = 0
        for _, spawnPart in next, spawns:GetDescendants() do
            if spawnPart:IsA('BasePart') then
                spawnCount += 1
                origin += spawnPart.Position
            end
        end
        if spawnCount > 0 then
            origin /= spawnCount
        elseif DesyncController.client_pos then
            origin = DesyncController.client_pos.Position
        else
            return
        end

        local barriers = barriersFolder:GetChildren()
        if #barriers == 0 then return end

        local candidatePositions = {}
        for _, direction in next, unitDirections do
            local activeBarriers = table.clone(barriers)
            local raycastParameters = RaycastParams.new()
            raycastParameters.FilterDescendantsInstances = activeBarriers
            raycastParameters.FilterType = Enum.RaycastFilterType.Include
            raycastParameters.BruteForceAllSlow = true
            local scaledDirection = direction * 500
            local currentHit = workspace:Raycast(origin, scaledDirection, raycastParameters)
            while true do
                raycastParameters.FilterDescendantsInstances = activeBarriers
                local castOrigin = currentHit and currentHit.Position or origin + scaledDirection
                local nextHit = workspace:Raycast(castOrigin, origin - castOrigin, raycastParameters)
                if nextHit then
                    currentHit = nextHit
                    table.remove(activeBarriers, table.find(activeBarriers, currentHit.Instance))
                else
                    if currentHit then
                        table.insert(candidatePositions, currentHit.Position - direction * 10)
                    end
                    break
                end
            end
        end
        return candidatePositions, origin
    end

    function RagebotController:ResolveCurrentAttack()
        local duel = DuelController:GetDuel(LocalPlayer)
        if not duel then return end

        local attackRecord = self.attack_cache[duel]
        if not attackRecord then
            local mapPositions = self:ComputeMapPositions(duel)
            if not mapPositions or #mapPositions == 0 then return end
            attackRecord = { mapPositions, #mapPositions }
            self.attack_cache[duel] = attackRecord
        end
        return CFrame.new(attackRecord[1][math.random(1, attackRecord[2])])
    end

    function RagebotController:GetVoidCFrame()
        if not CONSTANTS.IS_PRIVATE_SERVER and game.PlaceId == 17625359962 then
            local resolved = self:ResolveCurrentAttack()
            if resolved then return resolved end
        end
        -- A failed map resolver must still hide us instead of exposing the client position.
        return CFrame.new(
            math.random(-10000000, -100000),
            math.random(5000, 10000),
            math.random(-10000000, -100000)
        )
    end

    function RagebotController:GetSettleTime()
        if type(Config.ragebot.void_spam_settle) == 'number' and Config.ragebot.void_spam_settle > 0 then
            return Config.ragebot.void_spam_settle
        end
        local ping = 0
        pcall(function()
            ping = LocalPlayer:GetNetworkPing()
        end)
        if type(ping) ~= 'number' or ping <= 0 then
            pcall(function()
                local stats = game:GetService('Stats')
                local dataPing = stats.Network.ServerStatsItem['Data Ping']:GetValue()
                if type(dataPing) == 'number' and dataPing > 0 then
                    ping = dataPing / 1000
                end
            end)
        end
        if type(ping) ~= 'number' or ping <= 0 then
            ping = 0.08
        end
        return math.clamp(ping * 0.5 + POSITION_SETTLE_DELAY, POSITION_SETTLE_DELAY, 0.35)
    end

    function RagebotController:MarkVoid()
        self.arrived_target = nil
        self.fireCooldown = nil
    end

    function RagebotController:MarkAtTarget(targetPart, currentTime)
        if self.arrived_target ~= targetPart then
            self.arrived_target = targetPart
            self.arrived_at = currentTime
        end
    end


    function RagebotController:ApplyAutoCrouch()
        local shouldCrouch = self.active and Config.ragebot.auto_crouch == true
            and localfighter ~= nil and localfighter:IsActive() == true
        if shouldCrouch or self.auto_crouching then
            UpdateState:FireServer(EnumLibrary:ToEnum('IsCrouching'), shouldCrouch, nil)
        end
        self.auto_crouching = shouldCrouch
    end

    function RagebotController:VoidPhysics(cframe)
        self.last_physics_update = tick() + POSITION_SETTLE_DELAY
        self:MarkVoid()
        DesyncController:SetGlue(nil)
        DesyncController:SetServer(cframe or self:GetVoidCFrame())
        ViewAngleController:SetViewAngles(nil)
    end
function RagebotController:AdvanceVoidSpam()
    if not Config.ragebot.void_spam then return false end
    local now = tick()
    if self.void_spam_phase_end == 0 then
        self.void_spam_phase = 'hide'
        self.void_spam_phase_end = now + math.clamp(Config.ragebot.void_spam_hide, 0.05, 1)
        return true
    end
    if now >= self.void_spam_phase_end then
        if self.void_spam_phase == 'attack' then
            self.void_spam_phase = 'hide'
            self.void_spam_phase_end = now + math.clamp(Config.ragebot.void_spam_hide, 0.05, 1)
            self:MarkVoid()
        else
            self.void_spam_phase = 'attack'
            local settleTime = self:GetSettleTime()
            self.void_spam_phase_end = now + settleTime + math.clamp(Config.ragebot.void_spam_attack, 0.05, 1)
            self.arrived_at = now - settleTime
        end
    end
    return self.void_spam_phase == 'hide'
end

function RagebotController:CanFire(currentTime, deltaTime)
    if not self.arrived_target then return false end
    if currentTime - self.arrived_at < self:GetSettleTime() then return false end
    if currentTime < self.last_physics_update then return false end
    if Config.ragebot.void_spam then
        if self.void_spam_phase ~= 'attack' then return false end
        local buffer = (deltaTime or 0.016)
        if currentTime + buffer >= self.void_spam_phase_end then return false end
    end
    return true
end

    function RagebotController:IsMissingEntityOrInvincible(fighter)
        local entity = fighter.Entity
        if not entity or entity._invincibility_visual then
            return true
        end
        return
    end

    function RagebotController:IsAbove(fighter)
        local item = fighter and fighter.EquippedItem
        if item then
            local success, result = pcall(function()
                if item.Name == 'Riot Shield' then
                    local pitch = math.deg(fighter:GetCameraRotation().X)
                    if 22 < pitch and pitch < 91 then
                        return false
                    end
                    return true
                end
                for i,v in next, fighter.Items do
                    if v.Name == 'Riot Shield' then
                        local pitch = math.deg(fighter:GetCameraRotation().X)
                        if 315 < pitch and pitch < 360 or 0 < pitch and pitch < 91 then
                            return true
                        end
                        return false
                    end
                end
                return nil
            end)

            if success and result ~= nil then
                return result
            end
        end

        return nil
    end

    function RagebotController:GetTarget() 
        local duel = DuelController:GetDuel(LocalPlayer)
        if not duel then return nil end 

        if not localfighter then return nil end 

        if self.target_cache then
            local cachedFighter = self.target_cache.fighter
            local cachedEntity = self.target_cache.entity
            if cachedFighter and cachedFighter:IsActive() and (not cachedFighter.GetHealth or cachedFighter:GetHealth() > 0)
                and cachedEntity and cachedEntity.RootPart and not self:IsMissingEntityOrInvincible(cachedFighter) then
                return self.target_cache
            end
            self.target_cache = nil
        end

        local myTeam = localfighter:Get('TeamID')
        local myEnv = LocalPlayer:GetAttribute('EnvironmentID')
        local origin = self.client_pos and self.client_pos.Position or Camera.CFrame.Position 
        if not origin then return nil end 

        local target, closestDist = nil, math.huge 
        for _, dueler in next, duel.Duelers do 
            if dueler.IsLocalPlayer or dueler._destroyed or dueler._is_ally then continue end 

            local fighter = dueler.ClientFighter 
            if not fighter or not fighter:IsActive() then continue end 
            if fighter.GetHealth and fighter:GetHealth() <= 0 then continue end

            local enemyTeam = fighter:Get('TeamID')
            if myTeam and enemyTeam and enemyTeam == myTeam then continue end

            local enemyPlayer = dueler.Player or fighter.Player
            local enemyEnv = enemyPlayer and enemyPlayer:GetAttribute('EnvironmentID')
            if myEnv and enemyEnv and myEnv ~= enemyEnv then continue end 

            if self:IsMissingEntityOrInvincible(fighter) then continue end

            local entity = fighter.Entity 
            local root = entity and entity.RootPart 
            if not root then continue end 

            local dist = (origin - root.Position).Magnitude 
            if dist > closestDist then continue end 
            
            closestDist = dist 
            target = {
                ['fighter'] = fighter, 
                ['entity'] = entity,
                ['dueler'] = dueler
            }
        end 

        self.target_cache = target
        return target
    end 

    function RagebotController:FireGun(targetRoot, isAbove, targetHitbox, equippedItem) 
        local currentTime = tick()
        if self.fireCooldown and currentTime < self.fireCooldown then return end
        if not self:CanFire(currentTime) then return end
        if currentTime < self.last_physics_update or currentTime < self.last_shot_update then return end
        self.last_shot_update = currentTime + 1 / 120

        local cameraData

        if Config.ragebot.method == 'V1' then
            local headPos = targetHitbox.Position
            local serverCF = DesyncController.server_pos
            if not serverCF then return end
            local serverPos = serverCF.Position
            local cameraCF = CFrame.new(serverPos, headPos)
            local muzzleCF = cameraCF * CFrame.new(0, 0, -0.1)
            local toHead = (headPos - serverPos)
            local dist = toHead.Magnitude
            if dist < 0.001 then dist = 1 end
            local rayDir = toHead / dist
            local localDir = targetHitbox.CFrame:VectorToObjectSpace(rayDir)
            local hs = targetHitbox.Size * 0.5
            local hitLocal = Vector3.new(
                math.clamp(-localDir.X * hs.X * 0.5, -hs.X, hs.X),
                math.clamp(-localDir.Y * hs.Y * 0.5, -hs.Y, hs.Y),
                math.clamp(-localDir.Z * hs.Z * 0.5, -hs.Z, hs.Z)
            )
            cameraData = {
                [utf8.char(0)] = Utility:EncodeCFrame(cameraCF),
                [utf8.char(1)] = Utility:EncodeCFrame(muzzleCF),
                [utf8.char(2)] = targetHitbox,
                [utf8.char(3)] = Utility:EncodeCFrame(CFrame.new(hitLocal)),
            }
        else
            local _, oy, oz = targetRoot.CFrame:ToOrientation()
            local pitch = isAbove and -math.pi / 2 or math.pi / 2
            cameraData = {
                [utf8.char(0)] = {
                    [utf8.char(0)] = -9e37,
                    [utf8.char(1)] = 0,
                    [utf8.char(2)] = 0,
                    [utf8.char(3)] = pitch,
                    [utf8.char(4)] = oy,
                    [utf8.char(5)] = oz
                },
                [utf8.char(1)] = {
                    [utf8.char(0)] = 0,
                    [utf8.char(1)] = isAbove and -90000000 or 90000000,
                    [utf8.char(2)] = 0,
                    [utf8.char(3)] = pitch,
                    [utf8.char(4)] = oy,
                    [utf8.char(5)] = oz
                },
                [utf8.char(2)] = targetHitbox,
                [utf8.char(3)] = {
                    [utf8.char(0)] = 0,
                    [utf8.char(1)] = 1,
                    [utf8.char(2)] = 0,
                    [utf8.char(3)] = 0,
                    [utf8.char(4)] = 0,
                    [utf8.char(5)] = 0
                }
            }
        end

        UseItem.FireServer(UseItem, equippedItem:Get('ObjectID'), EnumLibrary:ToEnum('StartShooting'), {
            [utf8.char(1)] = cameraData,
            [utf8.char(2)] = true
        }, nil)
    end 

    function RagebotController:FireMelee(targetRoot, isAbove, targetHitbox, equippedItem, isHeavy) 
        local currentTime = tick()
        if isHeavy then 
            if not self.melee_delay then 
                self.melee_delay = currentTime + 0.7
            end 
        end 

        local ox, oy, oz = targetRoot.CFrame:ToOrientation()
        local pitch = isAbove and -math.pi / 2 or math.pi / 2

        if isHeavy then 
            ViewAngleController:SetViewAngles(math.deg(ox), math.deg(oy))
        else 
            ViewAngleController:SetViewAngles(math.deg(0), math.deg(-90))
        end 

        if isHeavy and self.melee_delay then 
            if self.melee_delay > currentTime then 
                --Status.Text = 'attacking melee (teleporting)'
                return 
            end 
        end 
        if not self:CanFire(currentTime) then return end

        local origin = {
            [utf8.char(0)] = -9e37,
            [utf8.char(1)] = 0,
            [utf8.char(2)] = 0,
            [utf8.char(3)] = pitch,
            [utf8.char(4)] = math.pi,
            [utf8.char(5)] = math.pi
        }

        local dir = {
            [utf8.char(0)] = 0,
            [utf8.char(1)] = isAbove and -90000000 or 90000000,
            [utf8.char(2)] = 0,
            [utf8.char(3)] = pitch,
            [utf8.char(4)] = math.pi,
            [utf8.char(5)] = math.pi 
        }

        local cameraData = {
            [utf8.char(0)] = origin,
            [utf8.char(1)] = dir,
            [utf8.char(2)] = targetHitbox,
            [utf8.char(3)] = {
                [utf8.char(0)] = 0,
                [utf8.char(1)] = 1,
                [utf8.char(2)] = 0,
                [utf8.char(3)] = 0,
                [utf8.char(4)] = 0,
                [utf8.char(5)] = 0
            }
        }
        
        if self.melee_delay then 
            self.melee_delay = nil 
            self.last_melee = tick() + 0.15
        elseif self.last_melee < tick() then 
            self.last_melee = tick() + 0.15
        end 

        local meleeEnum = isHeavy and EnumLibrary:ToEnum('StartAiming') or EnumLibrary:ToEnum('StartShooting')
        --Status.Text = 'attacking melee (final)'
        for i = 1, 5 do 
                    UseItem.FireServer(UseItem, equippedItem:Get('ObjectID'), meleeEnum, {
            [utf8.char(1)] = cameraData,
            [utf8.char(2)] = isHeavy and EnumLibrary:ToEnum('HeavyAttack1') or nil
        }, nil)
        end 
    end

	function RagebotController:GetAmmo(item)
		if not item or not item.Data then
			return 0, 0
		end

		return item.Data.Ammo or 0, item.Data.AmmoReserve or 0
	end

	function RagebotController:IsEmpty(item)
		local Ammo, Reserve = self:GetAmmo(item)

		if Config.ragebot.swap_when == 'ammo' then
			return Ammo <= 0
		end

		return Ammo <= 0 and Reserve == 0
	end

	function RagebotController:ResolveSlot(fighter)
		--LPH_ATTRIBUTES(VM(NONE))

		local Settings = Config.ragebot
		local Items = fighter.Items

		if Settings.attack_mode == 'melee' then
			return 3, false
		end

		local First = Settings.priority_weapon == 'secondary' and 2 or 1
		local Second = First == 1 and 2 or 1
		if not Items then return nil, true end
		if not Items[First] then
			First, Second = Second, First
		end
		if not Items[First] then return nil, true end

		if not Settings.swap_on_empty then
			return First, false
		end

		local ReloadSlot
		for _, Slot in next, { First, Second } do
			local Item = Items[Slot]
			if Item then
				if not self:IsEmpty(Item) then return Slot, false end
				local _, Reserve = self:GetAmmo(Item)
				if not ReloadSlot and Reserve ~= 0 then ReloadSlot = Slot end
			end
		end

		return ReloadSlot or First, true
	end
function RagebotController:Start()
    if self.active then return end 

    self.active = true
    self:MarkVoid()
    self.void_spam_phase = 'hide'
    self.void_spam_phase_end = 0
        self.fireCooldown = nil
        self.last_physics_update = tick() + POSITION_SETTLE_DELAY
        if Config.ragebot.void_spam then
            DesyncController:SetServer(CFrame.new(2^27, 2^27, 2^27))
        end

        self.main = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function(deltaTime) 
            self:ApplyAutoCrouch()

            if not localfighter or not localfighter:IsActive() then 
                self:MarkVoid()
                DesyncController:SetServer(nil)
                DesyncController:SetGlue(nil)
                ViewAngleController:SetViewAngles(nil)
                return 
            end 

            local equippedItem = localfighter.EquippedItem 
            if not equippedItem then 
                self:VoidPhysics()
                self.fireCooldown = nil 
                return 
            end 

            local target = self:GetTarget()
            if not target then 
                self:VoidPhysics()
                self.fireCooldown = nil 
                return 
            end 

            local Slot = equippedItem.Data.ItemIndex
            local Wanted, AllDry = self:ResolveSlot(localfighter)
            if Slot ~= Wanted then
                if localfighter.Items and localfighter.Items[Wanted] then
                    task.spawn(localfighter.EquipItem, localfighter, Wanted)
                end
                self.fireCooldown = nil
                self:VoidPhysics()
                return
            end

            local Ammo, Reserve = self:GetAmmo(equippedItem)
            if AllDry or (equippedItem.Info.Type == 'Gun' and Ammo <= 0) then
                if Reserve ~= 0 and not self:IsReloading(localfighter) then
                    task.spawn(function()
                        local Current = getthreadidentity()
                        setthreadidentity(2)
                        pcall(function()
                            local Results = { equippedItem:StartReloading() }
                            table.remove(Results, 1)
                            local Action = table.remove(Results, 1)
                            if not Action then return end
                            local Arguments = {}
                            for Index, Value in next, Results do
                                Arguments[utf8.char(Index)] = Value
                            end
                            UseItem:FireServer(equippedItem:Get('ObjectID'), EnumLibrary:ToEnum(Action), Arguments, nil)
                        end)
                        setthreadidentity(Current)
                    end)
                end
                self.fireCooldown = nil
                self:VoidPhysics()
                return
            end

            local duel = DuelController:GetDuel(LocalPlayer)
            local status = duel and duel:Get('Status')
            if not duel or status ~= 'RoundStarted' then 
                self:VoidPhysics()
                self.fireCooldown = nil 
                return 
            end 

            local targetHitboxes = target.entity._hitboxes 
            local shouldAvoid = false 

            if self:IsReloading(nil) then 
                shouldAvoid = true 
            end 

            if self:IsMissingEntityOrInvincible(target.fighter) then 
                shouldAvoid = true 
            end 

            if tick() < self.timer then 
                shouldAvoid = true 
            end 
            
            local targetRoot = target.entity.RootPart
            local localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            if not targetRoot or not localRoot then 
                self:VoidPhysics()
                return 
            end 

            if shouldAvoid then 
                self.fireCooldown = nil 
                self:VoidPhysics()
                return
            end 

            local isAbove = self:IsAbove(target.fighter) ~= false
            local offset = isAbove and Vector3.new(0, -0.7, 0.05) or Vector3.new(0, -3.85, 0.05)
            local serverPos
            
            local targetHitbox = targetHitboxes and targetHitboxes[2]
            if not targetHitbox then
                self:VoidPhysics()
                return
            end
            
            if equippedItem.Info.Type ~= 'Melee' then 
                if self:AdvanceVoidSpam() then
                    self:VoidPhysics(CFrame.new(2^27, 2^27, 2^27))
                    return
                end

                local currentTime = tick()

                if Config.ragebot.method == 'V1' then
                    serverPos = CFrame.new(targetHitbox.Position + Vector3.new(0, 4, 0)) * CFrame.Angles(math.rad(-90), 0, 0)
                    self:MarkAtTarget(targetHitbox, currentTime)
                    DesyncController:SetServer(serverPos)
                else
                    if isAbove then
                        serverPos = targetHitbox.CFrame + offset
                    else
                        serverPos = CFrame.new(targetHitbox.Position + offset, targetHitbox.Position)
                    end

                    DesyncController:SetGlue(targetHitbox)
                    self:MarkAtTarget(targetHitbox, currentTime)
                    DesyncController:SetServer(serverPos)
                end

                if not self.fireCooldown then 
                    self.fireCooldown = currentTime + 0.2
                end 
                if currentTime < self.fireCooldown then return end

                if not self:CanFire(currentTime, deltaTime) then return end

                ViewAngleController:SetViewAngles(0, math.deg(90))
                self:FireGun(targetRoot, isAbove, targetHitbox, equippedItem, deltaTime)
            elseif equippedItem.Name == 'Knife' then 
                local model = target.entity.Model
                local targetHitbox = model and model:FindFirstChild('PhysicalHitboxHead')
                if not targetHitbox then
                    self:VoidPhysics()
                    return
                end

                if isAbove then
                    serverPos = targetHitbox.CFrame + offset
                else
                    serverPos = CFrame.new(targetHitbox.Position + offset, targetHitbox.Position)
                end

                serverPos = CFrame.new((serverPos * CFrame.new(0, 0, 3)).Position, targetHitbox.Position)
                if self.last_melee > tick() then 
                    self:VoidPhysics(CFrame.new(2^27, 2^27, 2^27))
                    return 
                end 
                DesyncController:SetGlue(targetHitbox)
                self:MarkAtTarget(targetHitbox, tick())
                DesyncController:SetServer(serverPos)
                self:FireMelee(targetRoot, isAbove, targetHitbox, equippedItem, true)
            else 
                if isAbove then
                    serverPos = targetHitbox.CFrame + offset
                else
                    serverPos = CFrame.new(targetHitbox.Position + offset, targetHitbox.Position)
                end
                if tick() - self.last_melee < 0.15 then 
                    self:VoidPhysics(CFrame.new(math.random(-100000, -10000), 5, math.random(10000, 50000)))
                    return 
                end 
                DesyncController:SetGlue(targetHitbox)
                self:MarkAtTarget(targetHitbox, tick())
                DesyncController:SetServer(serverPos)

                self:FireMelee(targetRoot, isAbove, targetHitbox, equippedItem, false)
            end 
        end))
    end  

function RagebotController:Stop()
    if not self.active then return end 
    self.active = false 
    self:ApplyAutoCrouch()
    self:MarkVoid()
    self.void_spam_phase = 'hide'
    self.void_spam_phase_end = 0
    self.arrived_target = nil
    self.arrived_at = 0
    self.last_physics_update = 0
    self.last_shot_update = 0
        self.fireCooldown = nil
        self.melee_delay = nil
        DesyncController:SetServer(nil)
        DesyncController:SetGlue(nil)
        ViewAngleController:SetViewAngles(nil)

        pcall(function()
            self.main:Disconnect() 
        end) 

        self.main = nil 
    end 
    
    function RagebotController:IsReloading(fighter)
        fighter = fighter or FighterController.LocalFighter 

        local item = fighter.EquippedItem 
        if not item then return false end 

        local viewmodel = item.ViewModel 
        if not viewmodel then return false end 

        for _, animName in next, self.reload_anims do 
            if viewmodel:IsAnimationPlaying(animName) then 
                return true 
            end 
        end 

        return false 
    end 

    RagebotController:init()
end 

table.insert(Library.OnUnload, function()
	RagebotController:Stop()
	DesyncController:Stop()
end)

local Window = Library:Window({ Name = 'eteritum', Subtitle = 'developer' })
Window:SetGlow(1)
local Ragebot = Window:Tab('Ragebot')

do -- Ragebot
	local RageSection = Ragebot:Section({ Side = 'Left', Name = 'Ragebot' })

	local RageHeld = false

	local function Apply(State)
		Config.ragebot.enabled = State

		if State then
			DesyncController:Start()
			RagebotController:Start()
		else
			RagebotController:Stop()
			DesyncController:Stop()
		end
	end

	local EnableToggle = RageSection:Toggle({
		Name = 'enable',
		Flag = 'ragebot_enabled',
		Default = false,
		Callback = function(State)
			RageHeld = State

			Apply(State)
		end
	})

	EnableToggle:Keybind({
		Name = 'ragebot',
		Flag = 'ragebot_keybind',
		Mode = 'Toggle',
		Callback = function(State)
			Apply(RageHeld and State or false)
		end
	})

	RageSection:Dropdown({
		Name = 'attack mode',
		Flag = 'attack_mode_rage',
		Items = { 'gun', 'melee' },
		Multi = false,
		Default = 'gun',
		Callback = function(State)
			Config.ragebot.attack_mode = State
		end
	})

	RageSection:Dropdown({
		Name = 'ragebot method',
		Flag = 'ragebot_method',
		Items = { 'V1', 'V2' },
		Multi = false,
		Default = 'V2',
		Callback = function(State)
			Config.ragebot.method = State
		end
	})

	RageSection:Toggle({
		Name = 'void spam',
		Flag = 'ragebot_void_spam',
		Default = false,
		Callback = function(State)
			Config.ragebot.void_spam = State
			if State and RagebotController and RagebotController.active then
				RagebotController:MarkVoid()
				RagebotController.void_spam_phase = 'hide'
				RagebotController.void_spam_phase_end = tick() + math.clamp(Config.ragebot.void_spam_hide, 0.05, 1)
				RagebotController:VoidPhysics(CFrame.new(2^27, 2^27, 2^27))
			end
		end
	})

	RageSection:Slider({
		Name = 'void hide time',
		Flag = 'ragebot_void_hide',
		Min = 0.05,
		Max = 1,
		Default = 0.20,
		Increment = 0.01,
		Suffix = 's',
		Callback = function(v)
			Config.ragebot.void_spam_hide = v
		end
	})

	RageSection:Slider({
		Name = 'void attack time',
		Flag = 'ragebot_void_attack',
		Min = 0.05,
		Max = 1,
		Default = 0.40,
		Increment = 0.01,
		Suffix = 's',
		Callback = function(v)
			Config.ragebot.void_spam_attack = v
		end
	})

	RageSection:Slider({
		Name = 'void settle time',
		Flag = 'ragebot_void_settle',
		Min = 0,
		Max = 0.5,
		Default = 0,
		Increment = 0.01,
		Suffix = 's',
		Callback = function(v)
			Config.ragebot.void_spam_settle = v
		end
	})

	RageSection:Dropdown({
		Name = 'priority weapon',
		Flag = 'priority_weapon_rage',
		Items = { 'primary', 'secondary' },
		Multi = false,
		Default = 'primary',
		Callback = function(State)
			Config.ragebot.priority_weapon = State
			Config.ragebot.slot = State == 'secondary' and 2 or 1
		end
	})

	RageSection:Toggle({
		Name = 'swap weapon on empty',
		Flag = 'swap_weapon_on_empty_enable',
		Default = false,
		Callback = function(State)
			Config.ragebot.swap_on_empty = State
		end
	})

	RageSection:Dropdown({
		Name = 'swap when',
		Flag = 'swap_when_rage',
		Items = { 'ammo', 'ammo reserve' },
		Multi = false,
		Default = 'ammo reserve',
		Callback = function(State)
			Config.ragebot.swap_when = State
		end
	})

	RageSection:Toggle({
		Name = 'auto crouch',
		Flag = 'auto_crouch_yea',
		Default = false,
		Callback = function(State)
			Config.ragebot.auto_crouch = State
			RagebotController:ApplyAutoCrouch()
		end
	})

	RageSection:Toggle({
		Name = 'anti knife',
		Flag = 'ragebot_anti_knife',
		Default = false,
		Callback = function(State)
			Config.ragebot.anti_knife = State
		end
	})
end

for _, Object in next, Window.Tabs do
	if Object.Name == 'Ragebot' then
		Object:Select()
	end
end

local Autoloaded = Library:LoadAutoload()

if Autoloaded then
	Library:Notify('Autoloaded config ' .. Autoloaded, 4)
else
	Library:Notify('eteritum loaded', 4)
end
end
end
