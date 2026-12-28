-- Grosstar: exemplo de uso da biblioteca e do catálogo de ícones.
-- O arquivo da library deve ser carregado antes deste exemplo.

local Grosstar = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/SEU_USUARIO/library-grosstar/main/src/Grosstar.lua"
))()

assert(Grosstar, "Grosstar não foi carregada")

local Icons = Grosstar.Icons
local function noop()
end

local window = Grosstar:CreateWindow({
    Id = "GrosstarExample",
    Title = "Grosstar",
    Accent = "Library",
    Subtitle = "Exemplo de UI reutilizável",
    Width = 720,
    Height = 500,
    ToggleButtonSize = 56,
    ToggleButtonImage = "rbxassetid://120694317945692"
})

window:SetUser({
    Role = "Library Example"
})

local main = window:AddSideTab({
    Name = "Principal",
    Group = "Geral",
    Icon = Icons.Home
})

local controls = main:AddTopTab({
    Name = "Controles",
    Icon = Icons.Settings
})

local group = controls:AddColumn():AddGroupBox("Demonstração")
group:AddLabel("Grosstar carregada com sucesso")
group:AddToggle({
    Text = "Ativar recurso",
    Default = false,
    Callback = noop
})
group:AddSlider({
    Text = "Intensidade",
    Min = 0,
    Max = 100,
    Default = 50,
    Callback = noop
})
group:AddButton({
    Text = "Testar ação",
    Callback = noop
})

local icons = window:AddSideTab({
    Name = "Ícones",
    Group = "Catálogo",
    Icon = Icons.Search
})

local iconTab = icons:AddTopTab({
    Name = "Roblox Icons",
    Icon = Icons.Star or "star"
})

local iconGroup = iconTab:AddColumn():AddGroupBox("Ícones disponíveis")
iconGroup:AddLabel("Home: " .. Icons.Home)
iconGroup:AddLabel("Usuário: " .. Icons.User)
iconGroup:AddLabel("Configurações: " .. Icons.Settings)
iconGroup:AddLabel("Busca: " .. Icons.Search)
iconGroup:AddLabel("Alvo: " .. Icons.Target)
iconGroup:AddLabel("Localização: " .. Icons.Location)
iconGroup:AddLabel("Escudo: " .. Icons.Shield)

window:SetVisible(true)
