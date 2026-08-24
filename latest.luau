local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

local Window = Fluent:CreateWindow({
    Title = "Anti RCC",
    SubTitle = "",
    TabWidth = 160,
    Size = UDim2.fromOffset(600, 480),
    Acrylic = false, 
    Theme = "Amethyst",
    MinimizeKey = Enum.KeyCode.LeftControl 
})

local Tabs = {
    Player = Window:AddTab({ Title = "Player", Icon = "" }),
    ServerExploits = Window:AddTab({ Title = "Server Exploits", Icon = "" }),
    Misc = Window:AddTab({ Title = "Miscellaneous", Icon = "" }),
    Settings = Window:AddTab({ Title = "UI Settings", Icon = "settings" })
}
local Player = game.Players.LocalPlayer

local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:FindFirstChild("Humanoid")
local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

local function EasyLabel(tab, msg)
    tab:AddParagraph({
        Title = msg,
        Content = ""
    })
end
local function EasyNotify(content, dur)
Fluent:Notify({
    Title = "Anti RCC",
    Content = content,
    Duration = dur or 3
})
end
local FunctionHelper = {}
table.insert(FunctionHelper, EasyLabel)
table.insert(FunctionHelper, EasyNotify)

FunctionHelper[1](Tabs.Player, "These are just basic Humanoid Properties, just small cheats tbh.")
local WalkSpeedTextBar = Tabs.Player:AddInput("Walkspeed", {
        Title = "Walk Speed",
        Default = "16",
        Placeholder = "16",
        Numeric = true, 
        Finished = true, 
        Callback = function(Value)
            Humanoid.WalkSpeed = Value   
        end
    })


    local JumpPowerTextBar = Tabs.Player:AddInput("JumpPower", {
        Title = "Jump Power",
        Default = "50",
        Placeholder = "50",
        Numeric = true, 
        Finished = true, 
        Callback = function(Value)
            Humanoid.WalkSpeed = Value   
        end
    })
Tabs.Player:AddToggle("InfiniteJumpToggle", {
    Title = "Infinite Jump",
    Default = false,
    Callback = function(Value)
        _G.InfiniteJumpEnabled = Value
    end
})

-- Listen for Jump Requests globally
local UserInputService = game:GetService("UserInputService")
UserInputService.JumpRequest:Connect(function()
    if _G.InfiniteJumpEnabled then
        if Humanoid then
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)
FunctionHelper[1](Tabs.ServerExploits, "These exploits are some powerful that can do more than just client things. W")
    Tabs.ServerExploits:AddButton({
        Title = "God Mode",
        Description = "become invicible probably lol",
        Callback = function()
    local Cam = workspace.CurrentCamera
	local Pos, Char = Cam.CFrame, Character
	local Human = Char and Char.FindFirstChildWhichIsA(Char, "Humanoid")
	local nHuman = Human.Clone(Human)
	nHuman.Parent, Player.Character = Char, nil
	nHuman.SetStateEnabled(nHuman, 15, false)
	nHuman.SetStateEnabled(nHuman, 1, false)
	nHuman.SetStateEnabled(nHuman, 0, false)
	nHuman.BreakJointsOnDeath, Human = true, Human.Destroy(Human)
	Player.Character, Cam.CameraSubject, Cam.CFrame = Char, nHuman, wait() and Pos
	nHuman.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	local Script = Char.FindFirstChild(Char, "Animate")
	if Script then
		Script.Disabled = true
		wait()
		Script.Disabled = false
	end
	nHuman.Health = nHuman.MaxHealth
        end
    })
FunctionHelper[1](Tabs.Misc, "Just miscellaneous functions.")
local ExecuteOnRejoin = false

Tabs.Misc:AddButton({
    Title = "Rejoin",
    Description = "Rejoin server",
    Callback = function()
        if ExecuteOnRejoin then
            local queueFunction = (syn and syn.queue_on_teleport) or queue_on_teleport
            if queueFunction then
                queueFunction([[
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/your-username/your-repo/main/init.lua"))()
                ]])
            end
        end

        game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
    end
})

Tabs.Player:AddToggle("ExecuteOnRejoin", {
    Title = "Execute Script On Rejoin",
    Default = false,
    Callback = function(Value)
        ExecuteOnRejoin = Value
    end
})
SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)

SaveManager:IgnoreThemeSettings()

SaveManager:SetIgnoreIndexes({})

InterfaceManager:SetFolder("FluentScriptHub")
SaveManager:SetFolder("FluentScriptHub/exploits")

InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
Window:SelectTab(1)
Fluent:Notify({
    Title = "Fluent",
    Content = "Loading",
    Duration = 8
})

SaveManager:LoadAutoloadConfig()
