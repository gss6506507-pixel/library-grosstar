# library-grosstar

Biblioteca Lua de UI para Roblox, baseada na UI fornecida e organizada para reutilização. O pacote separa a implementação da biblioteca do código de exemplo e inclui uma fachada pública chamada `Grosstar`.

## Estrutura

- `src/Grosstar.lua`: biblioteca principal.
- `examples/basic.lua`: exemplo completo de janela, controles e catálogo de ícones.

## Uso

Carregue a biblioteca e use o retorno como `Grosstar`:

```lua
local Grosstar = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/gss6506507-pixel/library-grosstar/main/src/Grosstar.lua"
))()

local window = Grosstar:CreateWindow({
    Id = "MinhaJanela",
    Title = "Minha UI",
    Accent = "Grosstar",
    Subtitle = "Exemplo"
})
```

A biblioteca também publica `getgenv().Grosstar` e `getgenv().__GROSSTAR_LIBRARY` para manter compatibilidade com o padrão anterior.

## Ícones

O catálogo usa os nomes do BuilderIcons/Roblox. A fachada oferece nomes comuns em `Grosstar.Icons`:

```lua
local Icons = Grosstar.Icons

local tab = window:AddSideTab({
    Name = "Config",
    Group = "Geral",
    Icon = Icons.Settings
})
```

Também é possível usar diretamente nomes do catálogo, como `"home"`, `"eye"`, `"crosshairs"`, `"shield-check"`, `"location-pin"`, `"shopping-basket"` e `"sun"`.

## Observações

O exemplo usa callbacks vazios para demonstrar apenas a camada visual. A biblioteca mantém as funções de configuração, unload, abas, grupos, toggles, sliders, keybinds e botões da UI original.

