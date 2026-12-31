--[=[
    Grosstar - Example
    Teste: RightShift fecha/abre o menu.
]=]

local Source = game:HttpGet(\n    "https://raw.githubusercontent.com/gss6506507-pixel/library-grosstar/main/src/Grosstar.lua?v=20261231"\n)\n\nSource = Source:gsub("^\\239\\187\\191", "")\n\nlocal Loader, CompileError = loadstring(Source)\nassert(Loader, "Grosstar não compilou: " .. tostring(CompileError))\n\nlocal Library = Loader()

assert(Library, "Grosstar não foi carregada")

local Icons = Library.Icons

local Window = Library:CreateWindow({
    Id = "GrosstarExample",
    Title = "Grosstar Example",
    Accent = "Library",
    Subtitle = "Exemplo de UI reutilizável",
    Width = 720,
    Height = 500,
    ToggleButtonSize = 56,
    ToggleButtonImage = "rbxassetid://120694317945692",
})

Window:SetUser({
    Role = "Library Example",
})

-- AddSideTab cria uma seção lateral.
-- AddTopTab funciona como a subtab do exemplo original.
local Main = Window:AddSideTab({
    Name = "Main",
    Group = "Geral",
    Icon = Icons.Home,
})

local Combat = Main:AddTopTab({
    Name = "Combat",
    Icon = Icons.Target,
})

local General = Main:AddTopTab({
    Name = "General",
    Icon = Icons.Settings,
})

local CombatGroup = Combat:AddColumn():AddGroupBox("Combat")

local KillAura = CombatGroup:AddToggle({
    Text = "Kill Aura",
    Flag = "KillAura",
    Default = false,
    Callback = function(value)
        Window:Notify({
            Title = "Kill Aura",
            Content = value and "Ativada" or "Desativada",
            Duration = 2,
        })
    end,
})

local Enabled = CombatGroup:AddToggle({
    Text = "Enabled",
    Flag = "Enabled",
    Default = false,
    Callback = function(value)
        Window:Notify({
            Title = "Enabled",
            Content = value and "Toggle ativado" or "Toggle desativado",
            Duration = 2,
        })
    end,
})

local Speed = CombatGroup:AddSlider({
    Text = "Speed",
    Flag = "Speed",
    Min = 1,
    Max = 100,
    Default = 25,
    Callback = function(value)
        print("Speed:", value)
    end,
})

local GeneralGroup = General:AddColumn():AddGroupBox("General")

local Mode = GeneralGroup:AddDropdown({
    Text = "Mode",
    Flag = "Mode",
    Options = { "Normal", "Fast", "Silent" },
    Default = "Normal",
})

local Message = GeneralGroup:AddTextbox({
    Text = "Message",
    Flag = "Message",
    Default = "Grosstar funcionando",
    Placeholder = "Digite uma mensagem",
    Callback = function(text)
        if text ~= "" then
            Window:Notify({
                Title = "Message",
                Content = text,
                Duration = 3,
            })
        end
    end,
})

local IconsTab = Window:AddSideTab({
    Name = "Icons",
    Group = "Catálogo",
    Icon = Icons.Search,
})

local IconExamples = IconsTab:AddTopTab({
    Name = "Roblox Icons",
    Icon = Icons.Star,
})

local IconGroup = IconExamples:AddColumn():AddGroupBox("Biblioteca de ícones")
IconGroup:AddLabel("Home: " .. Icons.Home)
IconGroup:AddLabel("Target: " .. Icons.Target)
IconGroup:AddLabel("Settings: " .. Icons.Settings)
IconGroup:AddLabel("Search: " .. Icons.Search)
IconGroup:AddLabel("Eye: " .. Icons.Eye)
IconGroup:AddLabel("Shield: " .. Icons.Shield)
IconGroup:AddLabel("Location: " .. Icons.Location)
IconGroup:AddLabel("Shopping: " .. Icons.Shopping)
IconGroup:AddLabel("Sun: " .. Icons.Sun)
IconGroup:AddLabel("Star: " .. Icons.Star)

-- A implementação atual usa RightShift como tecla padrão de alternância.
-- Window:AutoLoad("default") e Window:SetAutoLoad("default")
-- não fazem parte da API pública atual da Grosstar.

Window:SetVisible(true)

Window:Notify({
    Title = "Grosstar",
    Content = "Pressione RightShift para abrir ou fechar o menu.",
    Duration = 5,
})
