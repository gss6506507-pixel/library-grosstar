local Instance_ = Instance
local instanceNew = Instance_ and Instance_.new
local genv = getgenv and getgenv() or _G
local __GROSSHUB_UI_V2_LIBRARY = genv.__GROSSHUB_UI_V2_LIBRARY

if __GROSSHUB_UI_V2_LIBRARY and type(__GROSSHUB_UI_V2_LIBRARY.Unload) == "function" then
	pcall(function()
		__GROSSHUB_UI_V2_LIBRARY:Unload()
	end)
end

getfenv().LPH_NO_VIRTUALIZE = getfenv().LPH_NO_VIRTUALIZE or function(p1)
	return p1
end
cloneref = cloneref or function(p2)
	return p2
end
gethui = gethui or get_hidden_gui
getcustomasset = getcustomasset or getsynasset
getgenv = getgenv or getfenv
;(function()
	if game:GetService("RunService"):IsStudio() then
		local N = game:GetService("ReplicatedFirst"):FindFirstChild("PRI_WORKSPACE") or instanceNew("Folder", game:GetService("ReplicatedFirst"))

		N.Name = "PRI\0." .. tostring(string.char(math.random(50, 120))) .. tostring(string.char(math.random(50, 120))) .. tostring(string.char(math.random(50, 120))) .. tostring(string.char(math.random(50, 120))) .. tostring(string.char(math.random(50, 120))) .. tostring(string.char(math.random(50, 120)))

		local function Q(n)
			return (string.find(n, "/", 1, true) and string.split(n, "/")) or (string.find(n, "\\", 1, true) and string.split(n, "\\")) or { n }
		end
		local function h(n)
			local r = Q(n)
			local n = N

			for X, X in next, r do
				n = n[X]
			end

			return n
		end

		getgenv().readfile = function(n)
			local r = h(n)

			return r.Value
		end
		getgenv().isfile = function(n)
			local r, X = pcall(function()
				return h(n)
			end)

			if r and not X:IsA("Folder") then
				return true
			end

			return false
		end
		getgenv().isfolder = function(n)
			local r, X = pcall(function()
				return h(n)
			end)

			if r and X:IsA("Folder") then
				return true
			end

			return false
		end
		getgenv().writefile = function(O, n)
			local r = Q(O)
			local O = N

			for X, X in next, r do
				local r = O:FindFirstChild(X)

				if not r then
					local K = instanceNew("StringValue", O)

					K.Name = tostring(X)
					K.Value = n
				else
					if r:IsA("StringValue") and tostring(r) == X then
						r.Name = tostring(X)
						r.Value = n
					end

					O = r
				end
			end
		end
		getgenv().listfiles = function(O)
			local n = h(O)
			local h = {}

			for r, r in next, n:GetChildren() do
				if r:IsA("StringValue") then
					table.insert(h, O .. "/" .. tostring(r))
				end
			end

			return h
		end
		getgenv().makefolder = function(h)
			local O = Q(h)
			local h = N

			for _, _ in next, O do
				local O = h:FindFirstChild(_)

				if not O then
					local n = instanceNew("Folder", h)

					n.Name = tostring(_)
				else
					h = O
				end
			end
		end
		getgenv().delfile = function(h)
			local e = Q(h)
			local h = N

			for N, N in next, e do
				local e = h:FindFirstChild(N)

				if e and e:IsA("StringValue") then
					e:Destroy()
				else
					h = e
				end
			end
		end
	end
end)()
writefile = writefile or getgenv().writefile
makefolder = makefolder or getgenv().makefolder
readfile = readfile or getgenv().readfile
delfolder = delfolder or getgenv().delfolder
delfile = delfile or getgenv().delfile
listfiles = listfiles or getgenv().listfiles
isfolder = isfolder or getgenv().isfolder
isfile = isfile or getgenv().isfile

local function v38(p3)
	local ok, result = pcall(Font.new, "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", p3, Enum.FontStyle.Normal)

	if ok and result then
		return result
	end

	return Font.new("rbxasset://fonts/families/GothamSSm.json", p3, Enum.FontStyle.Normal)
end

local grossHubUIV2 = {
	Name = "Grosstar",
	Version = "1.0.0",
	BuiltInRegular = v38(Enum.FontWeight.Regular),
	BuiltInBold = v38(Enum.FontWeight.Bold),
	GlobalSignals = {},
	UnloadEnabled = true,
	Windows = {},
	ConfigNamespace = "GrossHub/configs/v2",
	__Unloaded = false
}

grossHubUIV2.ConfigSupported = type(writefile) == "function" and type(readfile) == "function" and type(listfiles) == "function" and type(makefolder) == "function" and type(isfolder) == "function" and type(isfile) == "function"
grossHubUIV2.EnsureFolder = function(p4, p5)
	if not grossHubUIV2.ConfigSupported then
		return false
	end

	local s1 = ""

	for _, part in ipairs(string.split(tostring(p5), "/")) do
		if part ~= "" then
			s1 = s1 == "" and part or s1 .. "/" .. part

			if not isfolder(s1) then
				makefolder(s1)
			end
		end
	end

	return true
end

local cloneref_ = cloneref or function(p6)
	return p6
end
local v46 = cloneref_(game:GetService("TweenService"))
local v47 = cloneref_(game:GetService("UserInputService"))
local v48 = cloneref_(game:GetService("TextService"))
local v49 = cloneref_(game:GetService("RunService"))
local v50 = cloneref_(game:GetService("Players"))
local v51 = cloneref_(game:GetService("HttpService"))
local LocalPlayer = v50.LocalPlayer

local function v53()
	for _, v in next, {
		gethui,
		get_hidden_gui
	}, nil do
		if type(v) == "function" then
			local ok, result = pcall(v)

			if ok and result then
				return result
			end
		end
	end

	local CoreGui = game:FindFirstChild("CoreGui")

	return CoreGui and cloneref_(CoreGui) or LocalPlayer:WaitForChild("PlayerGui")
end

local v59 = v53()
local mouse = LocalPlayer:GetMouse()
local v61 = cloneref_(workspace.CurrentCamera)
local protect_gui_ = protect_gui or protectgui or syn and syn.protect_gui or function(p7)
	return p7
end
local ScreenGui = instanceNew("ScreenGui")
local tweenInfo = TweenInfo.new(0.1)
local tweenInfo2 = TweenInfo.new(0.175)

TweenInfo.new(0.05)

local tweenInfo3 = TweenInfo.new(0.5, Enum.EasingStyle.Quint)

grossHubUIV2.UserProfile = v50:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
grossHubUIV2.RandomString = function()
	return string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4)) .. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
end
protect_gui_(ScreenGui)

local GrossHubUIV2 = v59:FindFirstChild("GrossHubUIV2")

if GrossHubUIV2 then
	GrossHubUIV2:Destroy()
end

ScreenGui.Name = "Grosstar"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = v59
grossHubUIV2.Scales = {
	Small = UDim2.fromOffset(560, 430),
	Mobile = UDim2.fromOffset(640, 385),
	Default = UDim2.fromOffset(720, 500),
	Large = UDim2.fromOffset(800, 600)
}
grossHubUIV2.IconColor = Color3.fromRGB(255, 255, 255)
grossHubUIV2.ScreenGui = ScreenGui
grossHubUIV2.Flags = {}
grossHubUIV2.AccentColor = Color3.fromRGB(78, 127, 252)
grossHubUIV2.MainColor = Color3.fromRGB(8, 8, 13)
grossHubUIV2.RegisiteryColor = {}
grossHubUIV2.NameRegisitry = {}
grossHubUIV2.IsMosueOverOtherFrame = false
grossHubUIV2.SetMemberStatusLabel = function(p8, p9, p10)
	local text = tostring(p10 or "Never")

	p9.RichText = false
	p9.Text = text

	local GrossMemberNeon = p9:FindFirstChild("GrossMemberNeon")
	local GrossMemberNeonGlow = p9:FindFirstChild("GrossMemberNeonGlow")

	if text ~= "Gross Membro" then
		if GrossMemberNeon then
			GrossMemberNeon:Destroy()
		end

		if GrossMemberNeonGlow then
			GrossMemberNeonGlow:Destroy()
		end

		return
	end

	if GrossMemberNeon and GrossMemberNeonGlow then
		GrossMemberNeonGlow.Text = text

		return
	end

	local UIGradient = instanceNew("UIGradient")

	UIGradient.Name = "GrossMemberNeon"

	local colorSequenceKeypointNew = ColorSequenceKeypoint.new

	UIGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(75, 245, 255)),
		ColorSequenceKeypoint.new(0.35, Color3.fromRGB(40, 145, 255)),
		ColorSequenceKeypoint.new(0.68, Color3.fromRGB(195, 95, 255)),
		colorSequenceKeypointNew(1, Color3.fromRGB(75, 245, 255))
	})
	UIGradient.Offset = Vector2.new(-1, 0)
	UIGradient.Parent = p9

	local TextLabel = instanceNew("TextLabel")

	TextLabel.Name = "GrossMemberNeonGlow"
	TextLabel.Parent = p9
	TextLabel.BackgroundTransparency = 1
	TextLabel.BorderSizePixel = 0
	TextLabel.Position = UDim2.fromOffset(0, 0)
	TextLabel.Size = UDim2.fromScale(1, 1)
	TextLabel.ZIndex = math.max(1, p9.ZIndex - 1)
	TextLabel.FontFace = p9.FontFace
	TextLabel.Text = text
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.TextSize = p9.TextSize
	TextLabel.TextTransparency = 0.72
	TextLabel.TextStrokeTransparency = 1
	TextLabel.TextXAlignment = p9.TextXAlignment
	TextLabel.TextYAlignment = p9.TextYAlignment
	TextLabel.TextTruncate = p9.TextTruncate
	TextLabel.TextWrapped = p9.TextWrapped

	local clone = UIGradient:Clone()

	clone.Name = "GlowGradient"
	clone.Parent = TextLabel

	local tweenInfo4 = TweenInfo.new(1.75, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true)
	local tween = v46:Create(UIGradient, tweenInfo4, {
		Offset = Vector2.new(1, 0)
	})
	local tween2 = v46:Create(clone, tweenInfo4, {
		Offset = Vector2.new(1, 0)
	})
	local tween3 = v46:Create(TextLabel, TweenInfo.new(1.05, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
		TextTransparency = 0.48
	})

	tween:Play()
	tween2:Play()
	tween3:Play()
	grossHubUIV2:AddSignal(p9.Destroying:Connect(function()
		pcall(function()
			tween:Cancel()
		end)
		pcall(function()
			tween2:Cancel()
		end)
		pcall(function()
			tween3:Cancel()
		end)
	end))
end
grossHubUIV2.ApplyVersionNeon = function(p11, p12)
	local UIGradient = instanceNew("UIGradient")

	UIGradient.Name = "GrossVersionNeon"

	local colorSequenceKeypointNew = ColorSequenceKeypoint.new

	UIGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 105, 255)),
		ColorSequenceKeypoint.new(0.24, Color3.fromRGB(55, 255, 238)),
		ColorSequenceKeypoint.new(0.52, Color3.fromRGB(205, 255, 255)),
		ColorSequenceKeypoint.new(0.78, Color3.fromRGB(0, 205, 255)),
		colorSequenceKeypointNew(1, Color3.fromRGB(35, 105, 255))
	})
	UIGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.22),
		NumberSequenceKeypoint.new(0.3, 0),
		NumberSequenceKeypoint.new(0.62, 0.1),
		NumberSequenceKeypoint.new(1, 0.22)
	})
	UIGradient.Rotation = -180
	UIGradient.Parent = p12

	local tween = v46:Create(UIGradient, TweenInfo.new(6.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), {
		Rotation = 180
	})

	tween:Play()
	grossHubUIV2:AddSignal(p12.Destroying:Connect(function()
		pcall(function()
			tween:Cancel()
		end)
	end))
end
grossHubUIV2.GlobalLogo = "rbxassetid://120358385035996"
grossHubUIV2.ImageColorMapping = "rbxassetid://4155801252"

if getcustomasset and writefile and makefolder and isfolder and isfile then
	if not isfolder("GrossHubV2Assets") then
		makefolder("GrossHubV2Assets")
	end

	pcall(function()
		if not isfile("GrossHubV2Assets/logo.png") then
			local response = game:HttpGet(string.format("https://raw.githubusercontent.com/4lpaca-pin/NeverLose/2308c101331855d7ca09fecc1a1db814d489aaf4/assets/%s", "logo.png"))

			writefile("GrossHubV2Assets/logo.png", response)
			task.wait()
		end

		if isfile("GrossHubV2Assets/logo.png") then
			grossHubUIV2.GlobalLogo = getcustomasset("GrossHubV2Assets/logo.png")
		end
	end)
	pcall(function()
		if not isfile("GrossHubV2Assets/saturation_value_gradient.png") then
			local response = game:HttpGet(string.format("https://raw.githubusercontent.com/4lpaca-pin/NeverLose/2308c101331855d7ca09fecc1a1db814d489aaf4/assets/%s", "saturation_value_gradient.png"))

			writefile("GrossHubV2Assets/saturation_value_gradient.png", response)
			task.wait()
		end

		if isfile("GrossHubV2Assets/saturation_value_gradient.png") then
			grossHubUIV2.ImageColorMapping = getcustomasset("GrossHubV2Assets/saturation_value_gradient.png")
		end
	end)
end

local function v85(p13)
	local request = syn and syn.request or http and http.request or genv.http_request or genv.request or fluxus and fluxus.request

	if type(request) == "function" then
		local ok, result = pcall(request, {
			Url = p13,
			Method = "GET",
			Headers = {
				["User-Agent"] = "Mozilla/5.0"
			}
		})

		if ok and type(result) == "table" then
			local StatusCode = result.StatusCode or result.status_code or 200
			local Body = result.Body or result.body

			if type(Body) == "string" and Body ~= "" and StatusCode >= 200 and StatusCode < 400 then
				return Body
			end
		end
	end

	local ok, result = pcall(function()
		return game:HttpGet(p13)
	end)

	if ok and type(result) == "string" and result ~= "" then
		return result
	end

	return nil
end

grossHubUIV2.ResolveImage = function(p14, p15, p16, p17)
	if type(p15) == "string" then
		if p15 ~= "" then
			if not string.match(p15, "^https?://") then
				return p15
			end

			if type(getcustomasset) ~= "function" or type(writefile) ~= "function" or type(isfile) ~= "function" or type(makefolder) ~= "function" or type(isfolder) ~= "function" then
				return p17 or ""
			end

			local v93 = "GrossHubV2Assets" .. "/" .. tostring(p16 or "image.png")
			local ok, result = pcall(function()
				if not isfolder("GrossHubV2Assets") then
					makefolder("GrossHubV2Assets")
				end

				local v96 = false

				if isfile(v93) and type(readfile) == "function" then
					local ok, result = pcall(readfile, v93)

					v96 = ok and type(result) == "string" and #result > 0
				end

				if not v96 then
					local v99 = v85(p15)

					if not v99 then
						return p17 or ""
					end

					writefile(v93, v99)
				end

				return getcustomasset(v93)
			end)

			return ok and result or p17 or ""
		end
	end

	return p17 or ""
end
grossHubUIV2.GrossHubWordmark = grossHubUIV2:ResolveImage("https://i.imgur.com/EjDZsNs.png", "grosshub-wordmark-ejdzsns.png", "")
grossHubUIV2.GrossHubIcon = grossHubUIV2:ResolveImage("https://i.imgur.com/s8JjKpb.png", "grosshub-icon-s8jjkpb.png", grossHubUIV2.GlobalLogo)
grossHubUIV2.GrossHubCloseIcon = grossHubUIV2:ResolveImage("rbxassetid://82404346839314", "grosshub-close-82404346839314.png", "")
grossHubUIV2.ESPPreviewAvatar = grossHubUIV2:ResolveImage("https://tr.rbxcdn.com/30DAY-Avatar-A1F92E1796A78BF86A136E342AB7B3B1-Png/352/352/Avatar/Webp/noFilter", "esp-preview-avatar.webp", "")
grossHubUIV2.AddSignal = function(p18, p19)
	if grossHubUIV2.UnloadEnabled then
		table.insert(grossHubUIV2.GlobalSignals, p19)
	end

	return p19
end
grossHubUIV2.AddQuery = function(p20, p21, p22)
	table.insert(grossHubUIV2.NameRegisitry, {
		Root = p21,
		Idx = p22
	})
end

local t1 = {
	new = function(p23)
		local t2 = {}
		local v101 = (#p23 + 3782) % 111 + 1

		string.gsub(p23, ".", function(h)
			table.insert(t2, tostring(h:byte() + v101))
		end)

		local v102 = table.concat(t2, "?")

		table.clear(t2)

		return "{" .. tostring(v101 + 72667) .. "}?" .. v102
	end,
	reverse = function(p24)
		local v103 = string.split(p24, "?")
		local v104 = v103[1]:gsub("{", ""):gsub("}", "")
		local t3 = {}
		local v106 = tonumber(v104) - 72667

		for k, v in next, v103, nil do
			if k > 1 then
				table.insert(t3, string.char(tonumber(v) - v106))
			end
		end

		local v109 = table.concat(t3)

		table.clear(t3)

		return v109
	end
}
local s2 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

grossHubUIV2.Base64Encode = function(h)
	return ((h:gsub(".", function(O)
		local _, Q = "", O:byte()

		for O = 8, 1, -1.0 do
			_ = _ .. (Q % 2 ^ O - Q % 2 ^ (O - 1) > 0 and "1" or "0")
		end

		return _
	end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(O)
		if (#O < 6) then
			return ""
		end

		local _ = 0

		for Q = 1, 6 do
			_ = _ + (O:sub(Q, Q) == "1" and 2 ^ (6 - Q) or 0)
		end

		return s2:sub(_ + 1, _ + 1)
	end) .. ({ "", "==", "=" })[#h % 3 + 1])
end
grossHubUIV2.Base64Decode = function(h)
	h = string.gsub(h, "[^" .. s2 .. "=]", "")

	return (h:gsub(".", function(h)
		if (h == "=") then
			return ""
		end

		local O, Q = "", (s2:find(h) - 1)

		for h = 6, 1, -1.0 do
			O = O .. (Q % 2 ^ h - Q % 2 ^ (h - 1) > 0 and "1" or "0")
		end

		return O
	end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(h)
		if (#h ~= 8) then
			return ""
		end

		local O = 0

		for _ = 1, 8 do
			O = O + (h:sub(_, _) == "1" and 2 ^ (8 - _) or 0)
		end

		return string.char(O)
	end))
end
grossHubUIV2.LoadIcon = function()
	grossHubUIV2.RobloxIcon = { ["3d-cube-arrow-left"] = "3d-cube-arrow-left", ["amazon"] = "amazon", ["arm-left"] = "arm-left", ["arm-right"] = "arm-right", ["arrow-curl-to-left"] = "arrow-curl-to-left", ["arrow-curl-to-right"] = "arrow-curl-to-right", ["arrow-down-to-line"] = "arrow-down-to-line", ["arrow-large-down"] = "arrow-large-down", ["arrow-large-left"] = "arrow-large-left", ["arrow-large-right"] = "arrow-large-right", ["arrow-large-up"] = "arrow-large-up", ["arrow-right-from-portrait-rectangle"] = "arrow-right-from-portrait-rectangle", ["arrow-right-to-portrait-rectangle"] = "arrow-right-to-portrait-rectangle", ["arrow-rotate-down-dashed"] = "arrow-rotate-down-dashed", ["arrow-rotate-right"] = "arrow-rotate-right", ["arrow-rotate-right-dashed"] = "arrow-rotate-right-dashed", ["arrow-small-down"] = "arrow-small-down", ["arrow-small-left"] = "arrow-small-left", ["arrow-small-right"] = "arrow-small-right", ["arrow-small-up"] = "arrow-small-up", ["arrow-spin-clockwise"] = "arrow-spin-clockwise", ["arrow-spin-clockwise-10"] = "arrow-spin-clockwise-10", ["arrow-spin-clockwise-15"] = "arrow-spin-clockwise-15", ["arrow-spin-clockwise-30"] = "arrow-spin-clockwise-30", ["arrow-spin-counter-clockwise-10"] = "arrow-spin-counter-clockwise-10", ["arrow-spin-counter-clockwise-15"] = "arrow-spin-counter-clockwise-15", ["arrow-spin-counter-clockwise-30"] = "arrow-spin-counter-clockwise-30", ["arrow-thick-to-left"] = "arrow-thick-to-left", ["arrow-thick-to-right"] = "arrow-thick-to-right", ["arrow-up-from-landscape-rectangle"] = "arrow-up-from-landscape-rectangle", ["arrow-up-right-from-square"] = "arrow-up-right-from-square", ["arrow-wide-short-down"] = "arrow-wide-short-down", ["arrow-wide-short-left"] = "arrow-wide-short-left", ["arrow-wide-short-right"] = "arrow-wide-short-right", ["arrow-wide-short-up"] = "arrow-wide-short-up", ["arrows-small-directional"] = "arrows-small-directional", ["audio-wave-dotted-line"] = "audio-wave-dotted-line", ["backpack"] = "backpack", ["beard"] = "beard", ["bell"] = "bell", ["bell-clock"] = "bell-clock", ["bell-plus"] = "bell-plus", ["bell-slash"] = "bell-slash", ["belt"] = "belt", ["binoculars"] = "binoculars", ["book-closed"] = "book-closed", ["bookmark"] = "bookmark", ["bow-tie"] = "bow-tie", ["building-store"] = "building-store", ["bullet-flying"] = "bullet-flying", ["butterfly-wings"] = "butterfly-wings", ["calendar"] = "calendar", ["calendar-plus"] = "calendar-plus", ["calendar-star"] = "calendar-star", ["camera-small"] = "camera-small", ["caret-small-down"] = "caret-small-down", ["caret-small-left"] = "caret-small-left", ["caret-small-right"] = "caret-small-right", ["caret-small-up"] = "caret-small-up", ["chain-link"] = "chain-link", ["chart-four-vertical-bars"] = "chart-four-vertical-bars", ["chart-line"] = "chart-line", ["chart-pie"] = "chart-pie", ["chart-scatter-plot"] = "chart-scatter-plot", ["chart-three-vertical-bars"] = "chart-three-vertical-bars", ["check"] = "check", ["check-large"] = "check-large", ["check-small"] = "check-small", ["chevron-large-down"] = "chevron-large-down", ["chevron-large-down-to-line"] = "chevron-large-down-to-line", ["chevron-large-left"] = "chevron-large-left", ["chevron-large-left-to-line"] = "chevron-large-left-to-line", ["chevron-large-right"] = "chevron-large-right", ["chevron-large-right-to-line"] = "chevron-large-right-to-line", ["chevron-large-up"] = "chevron-large-up", ["chevron-large-up-to-line"] = "chevron-large-up-to-line", ["chevron-small-down"] = "chevron-small-down", ["chevron-small-down-to-line"] = "chevron-small-down-to-line", ["chevron-small-left"] = "chevron-small-left", ["chevron-small-left-to-line"] = "chevron-small-left-to-line", ["chevron-small-right"] = "chevron-small-right", ["chevron-small-right-to-line"] = "chevron-small-right-to-line", ["chevron-small-up"] = "chevron-small-up", ["chevron-small-up-to-line"] = "chevron-small-up-to-line", ["circle-check"] = "circle-check", ["circle-i"] = "circle-i", ["circle-minus"] = "circle-minus", ["circle-person"] = "circle-person", ["circle-person-three-horizontal-bars-wrapping-right"] = "circle-person-three-horizontal-bars-wrapping-right", ["circle-play"] = "circle-play", ["circle-plus"] = "circle-plus", ["circle-question"] = "circle-question", ["circle-slash"] = "circle-slash", ["circle-star"] = "circle-star", ["circle-three-dots-horizontal"] = "circle-three-dots-horizontal", ["circle-three-dots-vertical"] = "circle-three-dots-vertical", ["circle-x"] = "circle-x", ["clock"] = "clock", ["clock-dashed"] = "clock-dashed", ["clock-spin-reverse"] = "clock-spin-reverse", ["clock-spin-reverse-dashed"] = "clock-spin-reverse-dashed", ["clothes-hanger"] = "clothes-hanger", ["cloud"] = "cloud", ["cloud-arrow-down"] = "cloud-arrow-down", ["code"] = "code", ["compact-makeup-brush"] = "compact-makeup-brush", ["compass"] = "compass", ["controller-with-cog"] = "controller-with-cog", ["crop"] = "crop", ["crosshairs"] = "crosshairs", ["crosshairs-slash"] = "crosshairs-slash", ["cube-vertexes"] = "cube-vertexes", ["curved-rectangle-megaphone"] = "curved-rectangle-megaphone", ["diagonal-line-pattern"] = "diagonal-line-pattern", ["diagonal-line-pattern-sticker"] = "diagonal-line-pattern-sticker", ["diamond-simplified"] = "diamond-simplified", ["discord"] = "discord", ["disguise-nose-glasses"] = "disguise-nose-glasses", ["document-circle-slash"] = "document-circle-slash", ["document-list-heart"] = "document-list-heart", ["door-open-arrow-to-bottom-right"] = "door-open-arrow-to-bottom-right", ["dress"] = "dress", ["dual-arrows-horizontal"] = "dual-arrows-horizontal", ["dual-arrows-to-corners"] = "dual-arrows-to-corners", ["dual-arrows-vertical"] = "dual-arrows-vertical", ["envelope"] = "envelope", ["eraser"] = "eraser", ["eye"] = "eye", ["eye-slash"] = "eye-slash", ["eye-with-eyeliner"] = "eye-with-eyeliner", ["eyebrows"] = "eyebrows", ["eyelashes"] = "eyelashes", ["face-winking"] = "face-winking", ["facebook"] = "facebook", ["file-box"] = "file-box", ["fingerprint"] = "fingerprint", ["flag"] = "flag", ["flame"] = "flame", ["folder"] = "folder", ["fountain-pen-nib"] = "fountain-pen-nib", ["four-bars-horizontal-center-aligned"] = "four-bars-horizontal-center-aligned", ["four-bars-horizontal-chevron-left"] = "four-bars-horizontal-chevron-left", ["four-bars-horizontal-chevron-right"] = "four-bars-horizontal-chevron-right", ["four-bars-horizontal-justified-aligned"] = "four-bars-horizontal-justified-aligned", ["four-bars-horizontal-left-aligned"] = "four-bars-horizontal-left-aligned", ["four-bars-horizontal-right-aligned"] = "four-bars-horizontal-right-aligned", ["frame-bubble-slash"] = "frame-bubble-slash", ["frame-bubble-soundwave"] = "frame-bubble-soundwave", ["frame-camera"] = "frame-camera", ["frame-camera-center"] = "frame-camera-center", ["frame-collapsed"] = "frame-collapsed", ["frame-corners"] = "frame-corners", ["frame-expanded"] = "frame-expanded", ["frame-face"] = "frame-face", ["frame-person-torso"] = "frame-person-torso", ["frame-record"] = "frame-record", ["frame-single-bar-horizontal"] = "frame-single-bar-horizontal", ["frame-soundwave"] = "frame-soundwave", ["frame-video-camera"] = "frame-video-camera", ["gear"] = "gear", ["generic-dpad"] = "generic-dpad", ["gift-box"] = "gift-box", ["gift-card"] = "gift-card", ["glasses"] = "glasses", ["globe-detailed"] = "globe-detailed", ["globe-simplified"] = "globe-simplified", ["globe-simplipfied-speech-bubble"] = "globe-simplipfied-speech-bubble", ["grid"] = "grid", ["guilded"] = "guilded", ["hack-week"] = "hack-week", ["hammer-code"] = "hammer-code", ["hand-curved-arrow-left"] = "hand-curved-arrow-left", ["hand-dual-arrows"] = "hand-dual-arrows", ["hand-ellipse"] = "hand-ellipse", ["hand-half-ellipse"] = "hand-half-ellipse", ["hand-two-arrows-horizontal"] = "hand-two-arrows-horizontal", ["hashtag"] = "hashtag", ["hat-fedora"] = "hat-fedora", ["hat-toque"] = "hat-toque", ["head-blank"] = "head-blank", ["head-blush"] = "head-blush", ["head-female"] = "head-female", ["head-freckles"] = "head-freckles", ["head-lips"] = "head-lips", ["head-male"] = "head-male", ["headphones"] = "headphones", ["headphones-arrow-up"] = "headphones-arrow-up", ["headphones-arrow-up-lock"] = "headphones-arrow-up-lock", ["headphones-slash"] = "headphones-slash", ["headphones-x"] = "headphones-x", ["headphones-x-lock"] = "headphones-x-lock", ["heart"] = "heart", ["house"] = "house", ["image"] = "image", ["image-stacked"] = "image-stacked", ["instagram"] = "instagram", ["jacket"] = "jacket", ["key"] = "key", ["key-alt"] = "key-alt", ["key-apostrophe"] = "key-apostrophe", ["key-arrow-down"] = "key-arrow-down", ["key-arrow-right"] = "key-arrow-right", ["key-arrow-up"] = "key-arrow-up", ["key-asterisk"] = "key-asterisk", ["key-backspace"] = "key-backspace", ["key-caps-lock"] = "key-caps-lock", ["key-caret"] = "key-caret", ["key-comma"] = "key-comma", ["key-command"] = "key-command", ["key-control"] = "key-control", ["key-grave-accent"] = "key-grave-accent", ["key-period"] = "key-period", ["key-return"] = "key-return", ["key-shift"] = "key-shift", ["key-space"] = "key-space", ["key-tab"] = "key-tab", ["language-characters"] = "language-characters", ["leg-left"] = "leg-left", ["leg-right"] = "leg-right", ["lightning-bolt"] = "lightning-bolt", ["linkedin"] = "linkedin", ["lips"] = "lips", ["lipstick"] = "lipstick", ["list-bulleted"] = "list-bulleted", ["location-pin"] = "location-pin", ["location-pin-map"] = "location-pin-map", ["lock-closed"] = "lock-closed", ["lollipop"] = "lollipop", ["magnifying-glass"] = "magnifying-glass", ["magnifying-glass-minus"] = "magnifying-glass-minus", ["magnifying-glass-plus"] = "magnifying-glass-plus", ["mascara"] = "mascara", ["megaphone"] = "megaphone", ["memory-card"] = "memory-card", ["messenger"] = "messenger", ["microphone"] = "microphone", ["microphone-slash"] = "microphone-slash", ["microphone-text-box"] = "microphone-text-box", ["microphone-triangle-exclamation"] = "microphone-triangle-exclamation", ["minus"] = "minus", ["minus-small"] = "minus-small", ["mirror-standing"] = "mirror-standing", ["moments"] = "moments", ["moon"] = "moon", ["mouse-button-left"] = "mouse-button-left", ["mouse-button-right"] = "mouse-button-right", ["mouse-scrollwheel"] = "mouse-scrollwheel", ["music-note"] = "music-note", ["nebula"] = "nebula", ["necklace"] = "necklace", ["nine-dots-grid"] = "nine-dots-grid", ["ninja"] = "ninja", ["nose"] = "nose", ["page"] = "page", ["paint-brush"] = "paint-brush", ["paint-bucket"] = "paint-bucket", ["pants"] = "pants", ["pants-2d-text"] = "pants-2d-text", ["paper-airplane"] = "paper-airplane", ["parrot"] = "parrot", ["pause-large"] = "pause-large", ["pause-small"] = "pause-small", ["pencil"] = "pencil", ["pencil-square"] = "pencil-square", ["person"] = "person", ["person-arrow-from-bottom-right"] = "person-arrow-from-bottom-right", ["person-check"] = "person-check", ["person-circle-slash"] = "person-circle-slash", ["person-climbing"] = "person-climbing", ["person-clock"] = "person-clock", ["person-falling"] = "person-falling", ["person-graduate"] = "person-graduate", ["person-jumping"] = "person-jumping", ["person-magnifying-glass"] = "person-magnifying-glass", ["person-photo-camera"] = "person-photo-camera", ["person-play"] = "person-play", ["person-play-clock"] = "person-play-clock", ["person-plus"] = "person-plus", ["person-racing"] = "person-racing", ["person-running"] = "person-running", ["person-standing"] = "person-standing", ["person-standing-arrow-reverse"] = "person-standing-arrow-reverse", ["person-standing-dual-arrows-vertical"] = "person-standing-dual-arrows-vertical", ["person-standing-gear"] = "person-standing-gear", ["person-swimming"] = "person-swimming", ["person-teleport"] = "person-teleport", ["person-trash-can"] = "person-trash-can", ["person-walking"] = "person-walking", ["person-with-smaller-person"] = "person-with-smaller-person", ["phone"] = "phone", ["phone-down"] = "phone-down", ["phone-plus"] = "phone-plus", ["phone-volume"] = "phone-volume", ["phone-x"] = "phone-x", ["photo-camera"] = "photo-camera", ["photo-camera-face"] = "photo-camera-face", ["photo-camera-slash"] = "photo-camera-slash", ["picture-in-picture"] = "picture-in-picture", ["pig"] = "pig", ["pin"] = "pin", ["pin-slash"] = "pin-slash", ["play-large"] = "play-large", ["play-small"] = "play-small", ["plus-large"] = "plus-large", ["plus-small"] = "plus-small", ["premium"] = "premium", ["ps-circle"] = "ps-circle", ["ps-dpad-down"] = "ps-dpad-down", ["ps-dpad-left"] = "ps-dpad-left", ["ps-dpad-right"] = "ps-dpad-right", ["ps-dpad-up"] = "ps-dpad-up", ["ps-l1"] = "ps-l1", ["ps-l2"] = "ps-l2", ["ps-l3"] = "ps-l3", ["ps-r1"] = "ps-r1", ["ps-r2"] = "ps-r2", ["ps-r3"] = "ps-r3", ["ps-square"] = "ps-square", ["ps-stick-left"] = "ps-stick-left", ["ps-stick-right"] = "ps-stick-right", ["ps-triagle"] = "ps-triagle", ["ps-x"] = "ps-x", ["ps4-options"] = "ps4-options", ["ps4-share"] = "ps4-share", ["ps4-touchpad"] = "ps4-touchpad", ["ps5-options"] = "ps5-options", ["ps5-share"] = "ps5-share", ["ps5-touchpad"] = "ps5-touchpad", ["pumpkin"] = "pumpkin", ["purse"] = "purse", ["rectangle-list"] = "rectangle-list", ["rectangle-numbers-counting"] = "rectangle-numbers-counting", ["rectangle-person-with-three-horizontal-lines"] = "rectangle-person-with-three-horizontal-lines", ["robux"] = "robux", ["rosette-seven-point"] = "rosette-seven-point", ["rosette-ten-point"] = "rosette-ten-point", ["seven-point-rosette"] = "seven-point-rosette", ["shield-check"] = "shield-check", ["shield-lock"] = "shield-lock", ["shirt"] = "shirt", ["shirt-2d-text"] = "shirt-2d-text", ["shirt-pants"] = "shirt-pants", ["shoe-left"] = "shoe-left", ["shoe-right"] = "shoe-right", ["shopping-basket"] = "shopping-basket", ["shopping-basket-check"] = "shopping-basket-check", ["shopping-cart"] = "shopping-cart", ["shorts"] = "shorts", ["sidebar"] = "sidebar", ["signal-exclamation"] = "signal-exclamation", ["six-dots-two-column-grid"] = "six-dots-two-column-grid", ["skip-end-large"] = "skip-end-large", ["skip-end-small"] = "skip-end-small", ["skip-next-large"] = "skip-next-large", ["skip-next-small"] = "skip-next-small", ["skip-previous-large"] = "skip-previous-large", ["skip-previous-small"] = "skip-previous-small", ["skip-start-large"] = "skip-start-large", ["skip-start-small"] = "skip-start-small", ["smartphone-portrait"] = "smartphone-portrait", ["speaker"] = "speaker", ["speaker-slash"] = "speaker-slash", ["speaker-triangle-exclamation"] = "speaker-triangle-exclamation", ["speaker-x"] = "speaker-x", ["speech-bubble-align-center"] = "speech-bubble-align-center", ["speech-bubble-align-left"] = "speech-bubble-align-left", ["speech-bubble-exclamation"] = "speech-bubble-exclamation", ["speech-bubble-round"] = "speech-bubble-round", ["square-bone"] = "square-bone", ["square-books"] = "square-books", ["square-check"] = "square-check", ["square-code"] = "square-code", ["square-dashed-person-standing"] = "square-dashed-person-standing", ["square-dual-arrows-horizontal"] = "square-dual-arrows-horizontal", ["square-dual-arrows-to-corner"] = "square-dual-arrows-to-corner", ["square-face-sound"] = "square-face-sound", ["square-face-waving-hand"] = "square-face-waving-hand", ["square-face-winking"] = "square-face-winking", ["square-minus"] = "square-minus", ["square-person"] = "square-person", ["squares-grid-plus"] = "squares-grid-plus", ["squares-grid-qr"] = "squares-grid-qr", ["stacked-squares-arrow-down-left"] = "stacked-squares-arrow-down-left", ["stacked-squares-arrow-up-right"] = "stacked-squares-arrow-up-right", ["stacked-squares-plus"] = "stacked-squares-plus", ["star"] = "star", ["stop-large"] = "stop-large", ["stop-small"] = "stop-small", ["studio"] = "studio", ["sun"] = "sun", ["sweater"] = "sweater", ["sword"] = "sword", ["tag-sparkle"] = "tag-sparkle", ["teletype"] = "teletype", ["tencent-qq"] = "tencent-qq", ["text-b-bold"] = "text-b-bold", ["text-box-microphone"] = "text-box-microphone", ["text-h-subscript-1"] = "text-h-subscript-1", ["text-h-subscript-2"] = "text-h-subscript-2", ["text-h-subscript-3"] = "text-h-subscript-3", ["text-i-italic"] = "text-i-italic", ["text-s-strikethrough"] = "text-s-strikethrough", ["text-u-underline"] = "text-u-underline", ["text-uppercase-a-lowercase-a"] = "text-uppercase-a-lowercase-a", ["text-x-subscript-2"] = "text-x-subscript-2", ["text-x-superscript-2"] = "text-x-superscript-2", ["three-bars-horizontal"] = "three-bars-horizontal", ["three-bars-horizontal-chevron-left"] = "three-bars-horizontal-chevron-left", ["three-bars-horizontal-narrowing"] = "three-bars-horizontal-narrowing", ["three-bars-horizontal-triangles-vertical"] = "three-bars-horizontal-triangles-vertical", ["three-bars-vertical-triangles-horizontal"] = "three-bars-vertical-triangles-horizontal", ["three-chevrons-enlarging-down"] = "three-chevrons-enlarging-down", ["three-chevrons-enlarging-up"] = "three-chevrons-enlarging-up", ["three-dots-horizontal"] = "three-dots-horizontal", ["three-dots-vertical"] = "three-dots-vertical", ["three-horizontal-bars-wrapping-right"] = "three-horizontal-bars-wrapping-right", ["three-people"] = "three-people", ["three-ring-note"] = "three-ring-note", ["three-sliders-horizontal"] = "three-sliders-horizontal", ["three-stacked-squares-tilted"] = "three-stacked-squares-tilted", ["thumb-down"] = "thumb-down", ["thumb-up"] = "thumb-up", ["tik-tok"] = "tik-tok", ["tilt"] = "tilt", ["torso"] = "torso", ["trash-can"] = "trash-can", ["triangle-exclamation"] = "triangle-exclamation", ["trophy"] = "trophy", ["tshirt"] = "tshirt", ["tshirt-2d-text"] = "tshirt-2d-text", ["tshirt-dual-arrows"] = "tshirt-dual-arrows", ["twitch"] = "twitch", ["twitter"] = "twitter", ["two-arrows-down-and-up"] = "two-arrows-down-and-up", ["two-arrows-from-center"] = "two-arrows-from-center", ["two-arrows-left-right"] = "two-arrows-left-right", ["two-arrows-loop-clockwise"] = "two-arrows-loop-clockwise", ["two-arrows-loop-clockwise-1"] = "two-arrows-loop-clockwise-1", ["two-arrows-loop-clockwise-infinity"] = "two-arrows-loop-clockwise-infinity", ["two-arrows-spin-clockwise"] = "two-arrows-spin-clockwise", ["two-arrows-spin-clockwise-plus"] = "two-arrows-spin-clockwise-plus", ["two-arrows-switch-right"] = "two-arrows-switch-right", ["two-arrows-to-center"] = "two-arrows-to-center", ["two-folders"] = "two-folders", ["two-location-pins-connecting-arrow"] = "two-location-pins-connecting-arrow", ["two-makeup-brushes"] = "two-makeup-brushes", ["two-people"] = "two-people", ["two-people-speech-bubble"] = "two-people-speech-bubble", ["two-stacked-squares"] = "two-stacked-squares", ["two-switches-horizontal"] = "two-switches-horizontal", ["verified-backplate"] = "verified-backplate", ["verified-check"] = "verified-check", ["verified-mono"] = "verified-mono", ["video-camera"] = "video-camera", ["video-camera-arrow-to-bottom-left"] = "video-camera-arrow-to-bottom-left", ["video-camera-arrow-to-top-right"] = "video-camera-arrow-to-top-right", ["video-camera-slash"] = "video-camera-slash", ["video-camera-triangle-exclamation"] = "video-camera-triangle-exclamation", ["video-camera-x"] = "video-camera-x", ["wallet"] = "wallet", ["we-chat"] = "we-chat", ["whatsapp"] = "whatsapp", ["x"] = "x", ["x-small"] = "x-small", ["xbox-a"] = "xbox-a", ["xbox-a-pressed"] = "xbox-a-pressed", ["xbox-a-unpressed"] = "xbox-a-unpressed", ["xbox-b"] = "xbox-b", ["xbox-dpad"] = "xbox-dpad", ["xbox-dpad-down"] = "xbox-dpad-down", ["xbox-dpad-left"] = "xbox-dpad-left", ["xbox-dpad-right"] = "xbox-dpad-right", ["xbox-dpad-up"] = "xbox-dpad-up", ["xbox-lb"] = "xbox-lb", ["xbox-lt"] = "xbox-lt", ["xbox-menu"] = "xbox-menu", ["xbox-rb"] = "xbox-rb", ["xbox-rt"] = "xbox-rt", ["xbox-stick-left"] = "xbox-stick-left", ["xbox-stick-left-directional"] = "xbox-stick-left-directional", ["xbox-stick-left-horizontal"] = "xbox-stick-left-horizontal", ["xbox-stick-left-vertical"] = "xbox-stick-left-vertical", ["xbox-stick-right"] = "xbox-stick-right", ["xbox-stick-right-directional"] = "xbox-stick-right-directional", ["xbox-stick-right-horizontal"] = "xbox-stick-right-horizontal", ["xbox-stick-right-vertical"] = "xbox-stick-right-vertical", ["xbox-view"] = "xbox-view", ["xbox-x"] = "xbox-x", ["xbox-y"] = "xbox-y", ["xr-headset"] = "xr-headset", ["youtube"] = "youtube" }
end
grossHubUIV2.IsMouseOverFrame = function(h, h)
	if not h then
		return
	end

	if grossHubUIV2.Global3DRenderMode then
		if h.GuiState == Enum.GuiState.Hover or h.GuiState == Enum.GuiState.Press then
			return true
		end

		return false
	end

	local O, _ = h.AbsolutePosition, h.AbsoluteSize

	if mouse.X >= O.X and mouse.X <= O.X + _.X and mouse.Y >= O.Y and mouse.Y <= O.Y + _.Y then
		return true
	end
end
grossHubUIV2.CreateSignal = function(N, N)
	local O = instanceNew("BindableEvent")
	local h = { Value = N, __event = O }

	function h:GetValue()
		return h.Value
	end
	function h:SetValue(N)
		h.Value = N

		return O:Fire(N)
	end
	function h:Connect(N)
		local _ = O.Event:Connect(N)

		grossHubUIV2:AddSignal(_)

		return _
	end

	return h
end
grossHubUIV2.SetIconMode = function(N, N, _)
	local Q = string.lower(string.sub(_, -5.0)) == "-bold"

	if Q then
		N.Text = _:sub(1, -6.0)
		N.FontFace = grossHubUIV2.BuiltInBold
	else
		N.Text = _
		N.FontFace = grossHubUIV2.BuiltInRegular
	end
end
grossHubUIV2.GetIconFont = function(p25, p26)
	if string.lower(string.sub(p26, -5)) == "-bold" then
		return grossHubUIV2.BuiltInBold
	end

	return grossHubUIV2.BuiltInRegular
end
grossHubUIV2.MoreThanHalfY = function(p27, p28)
	return grossHubUIV2.ScreenGui.AbsoluteSize.Y / 2 < p28
end
grossHubUIV2.IsStudio = v49:IsStudio()
grossHubUIV2.IsMobile = v47.TouchEnabled
grossHubUIV2.CreateInput = function(h, h, _)
	local Q = instanceNew("ImageButton", h)

	Q.ZIndex = h.ZIndex + 10
	Q.Size = UDim2.fromScale(1, 1)
	Q.BackgroundTransparency = 1
	Q.ImageTransparency = 1
	Q.Image = "rbxasset://textuers/translateIcon.png"

	if _ then
		local h = Q.MouseButton1Click:Connect(_)

		return Q, h
	end

	return Q
end
grossHubUIV2.PlayAnimate = function(h, _, Q)
	local n = v46:Create(h, _ or TweenInfo.new(0.25), Q)

	n:Play()

	return n
end
grossHubUIV2.Drag = function(h, X, b)
	local K = false
	local S = nil
	local B = nil
	local E = TweenInfo.new(b)

	local function _(b)
		local R = b.Position - S
		local b = UDim2.new(B.X.Scale, B.X.Offset + R.X, B.Y.Scale, B.Y.Offset + R.Y)

		if grossHubUIV2.Global3DRenderMode then
			grossHubUIV2.PlayAnimate(X, E, { Position = UDim2.fromScale(0.5, 0.5) })
		else
			grossHubUIV2.PlayAnimate(X, E, { Position = b })
		end
	end

	grossHubUIV2:AddSignal(h.InputBegan:Connect(function(h)
		if (h.UserInputType == Enum.UserInputType.MouseButton1 or h.UserInputType == Enum.UserInputType.Touch) then
			K = true
			S = h.Position
			B = X.Position

			local O

			O = h.Changed:Connect(function()
				if h.UserInputState == Enum.UserInputState.End then
					K = false
					O:Disconnect()
				end
			end)
		end
	end))
	grossHubUIV2:AddSignal(v47.InputChanged:Connect(function(h)
		if h.UserInputType == Enum.UserInputType.MouseMovement or h.UserInputType == Enum.UserInputType.Touch then
			if K then
				_(h)
			end
		end
	end))
end
grossHubUIV2.Rounding = function(h, O)
	local _ = 10 ^ (O or 0)

	return math.floor(h * _ + 0.5) / _
end
grossHubUIV2.ProcessParams = function(h, h, _)
	h = h or {}

	local Q = h or {}

	for n, L in next, _ do
		Q[n] = h[n] or L
	end

	table.clear(_)

	return Q
end
grossHubUIV2.EnabledBlur = true
grossHubUIV2.BlurModuleParent = workspace.CurrentCamera
grossHubUIV2.GetCalculatePosition = function(h,e,O,_)local Q=e;local e=_;local n=O-h;local h=(Q.x*n.x)+(Q.y*n.y)+(Q.z*n.z);local n=(Q.x*e.x)+(Q.y*e.y)+(Q.z*e.z);local e=-h/n;return O+(e*_);end
grossHubUIV2.CreateBlurModule = function(h, h, q)
	if not grossHubUIV2.EnabledBlur then
		return grossHubUIV2:AddSignal(instanceNew("BindableEvent").Event:Connect(function()
			return "nl"
		end))
	end

	local j = instanceNew("Part", grossHubUIV2.BlurModuleParent)
	local c = instanceNew("DepthOfFieldEffect", cloneref_(game:GetService("Lighting")))
	local b = instanceNew("BlockMesh")

	b.Parent = j
	j.Material = Enum.Material.Glass
	j.Transparency = 1
	j.Reflectance = 1
	j.CastShadow = false
	j.Anchored = true
	j.CanCollide = false
	j.CanQuery = false
	j.CollisionGroup = grossHubUIV2.RandomString()
	j.Size = Vector3.new(1, 1, 1) * 0.01
	j.Color = Color3.fromRGB(0, 0, 0)
	c.Enabled = true
	c.FarIntensity = 0
	c.FocusDistance = 0
	c.InFocusRadius = 1000
	c.NearIntensity = 1
	c.Name = grossHubUIV2.RandomString()
	j.Name = grossHubUIV2.RandomString()

	local n

	local function S()
		local B = q:GetValue()

		if B and not grossHubUIV2.Global3DRenderMode then
			grossHubUIV2.PlayAnimate(c, TweenInfo.new(0.1), { NearIntensity = 1 })
			grossHubUIV2.PlayAnimate(j, TweenInfo.new(0.1), { Transparency = 0.97, Size = Vector3.new(1, 1, 1) * 0.01 })
			j.Parent = grossHubUIV2.BlurModuleParent
		else
			grossHubUIV2.PlayAnimate(c, TweenInfo.new(0.1), { NearIntensity = 0 })
			grossHubUIV2.PlayAnimate(j, TweenInfo.new(0.1), { Size = Vector3.zero, Transparency = 1.5 })
			j.Parent = nil

			return false
		end

		if B then
			local O = h.AbsolutePosition
			local Q = O + h.AbsoluteSize
			local L = v61.ScreenPointToRay(v61, O.X, O.Y, 1)
			local O = v61.ScreenPointToRay(v61, Q.X, Q.Y, 1)
			local Q = v61.CFrame.Position + v61.CFrame.LookVector * (0.05 - v61.NearPlaneZ)
			local B = v61.CFrame.LookVector
			local R = grossHubUIV2.GetCalculatePosition(Q, B, L.Origin, L.Direction)
			local L = grossHubUIV2.GetCalculatePosition(Q, B, O.Origin, O.Direction)

			R = v61.CFrame:PointToObjectSpace(R)
			L = v61.CFrame:PointToObjectSpace(L)

			local O = L - R
			local Q = (R + L) / 2

			b.Offset = Q
			b.Scale = O / 0.0101
			j.CFrame = v61.CFrame
		end
	end

	local O = grossHubUIV2:AddSignal(v61:GetPropertyChangedSignal("CFrame"):Connect(S))
	local Q = grossHubUIV2:AddSignal(v47.InputChanged:Connect(function(L)
		if L.UserInputType == Enum.UserInputType.MouseButton1 or L.UserInputType == Enum.UserInputType.MouseMovement or L.UserInputType == Enum.UserInputType.Touch then
			pcall(S)
		end
	end))
	local e = task.spawn(function()
		while true do
			task.wait(0.1)
			pcall(S)
		end
	end)

	n = function()
		O:Disconnect()
		Q:Disconnect()
		task.cancel(e)
		j:Destroy()
		c:Destroy()
	end
	h.Destroying:Connect(n)

	return O
end

do
	local function callback()
	end

	grossHubUIV2.RollingEffect = function(p29, p30)
		local UIGradient = instanceNew("UIGradient")

		UIGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.4),
			NumberSequenceKeypoint.new(1, 0)
		})
		UIGradient.Parent = p30

		return UIGradient
	end

	local function createShadow(p31, p32, p33)
		local UIStroke = instanceNew("UIStroke")
		local UIStroke2 = instanceNew("UIStroke")
		local UIStroke3 = instanceNew("UIStroke")
		local UIStroke4 = instanceNew("UIStroke")

		UIStroke.Thickness = 6
		UIStroke.Transparency = 1
		UIStroke.Parent = p32
		UIStroke2.Thickness = 5
		UIStroke2.Transparency = 1
		UIStroke2.Parent = p32
		UIStroke3.Thickness = 4
		UIStroke3.Transparency = 1
		UIStroke3.Parent = p32
		UIStroke4.Thickness = 3
		UIStroke4.Transparency = 1
		UIStroke4.Parent = p32

		local thread
		local v176
		local v177
		local v178
		local v179

		if p33 then
			v176 = grossHubUIV2:RollingEffect(UIStroke)
			v177 = grossHubUIV2:RollingEffect(UIStroke2)
			v178 = grossHubUIV2:RollingEffect(UIStroke3)
			v179 = grossHubUIV2:RollingEffect(UIStroke4)
		end

		local t4 = {
			Render = function(h, h)
				if thread then
					task.cancel(thread)
					thread = nil
				end

				if h then
					grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.900 })
					grossHubUIV2.PlayAnimate(UIStroke2, tweenInfo2, { Transparency = 0.900 })
					grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 0.900 })
					grossHubUIV2.PlayAnimate(UIStroke4, tweenInfo2, { Transparency = 0.900 })

					if p33 then
						thread = task.spawn(function()
							while true do
								task.wait(0.025)
								grossHubUIV2.PlayAnimate(v176, tweenInfo2, { Rotation = v176.Rotation + 20 })
								grossHubUIV2.PlayAnimate(v177, tweenInfo2, { Rotation = v177.Rotation + 20 })
								grossHubUIV2.PlayAnimate(v178, tweenInfo2, { Rotation = v178.Rotation + 20 })
								grossHubUIV2.PlayAnimate(v179, tweenInfo2, { Rotation = v179.Rotation + 20 })
							end
						end)
					end
				else
					grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
					grossHubUIV2.PlayAnimate(UIStroke2, tweenInfo2, { Transparency = 1 })
					grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 1 })
					grossHubUIV2.PlayAnimate(UIStroke4, tweenInfo2, { Transparency = 1 })
				end
			end
		}

		return t4
	end

	grossHubUIV2.CreateShadow = createShadow
	grossHubUIV2.CreateOptionWindow = function(p34, p35, p36)
		local v180 = p36 or 9
		local winbdow = {
			Signal = grossHubUIV2:CreateSignal(false)
		}
		local Frame = instanceNew("Frame")
		local UICorner = instanceNew("UICorner")
		local UIListLayout = instanceNew("UIListLayout")
		local UIStroke = instanceNew("UIStroke")
		local v186 = grossHubUIV2:CreateShadow(Frame)

		Frame.Name = grossHubUIV2.RandomString()
		Frame.Parent = grossHubUIV2.ScreenGui
		Frame.AnchorPoint = Vector2.new(0, 0)
		Frame.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
		Frame.BackgroundTransparency = 0.035
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.ClipsDescendants = true
		Frame.Position = UDim2.new(255, 255, 255, 255)
		Frame.Size = UDim2.new(0, 220, 0, 75)
		Frame.ZIndex = v180 + 9
		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = Frame
		UIListLayout.Parent = Frame
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIStroke.Transparency = 0.65
		UIStroke.Color = Color3.fromRGB(45, 48, 58)
		UIStroke.Parent = Frame
		grossHubUIV2:AddSignal(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { Size = UDim2.new(0, 220, 0, UIListLayout.AbsoluteContentSize.Y - 1) })
		end))
		grossHubUIV2:AddSignal(Frame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
			if Frame.BackgroundTransparency > 0.9 then
				Frame.Visible = false
				UIListLayout.Parent = nil
				Frame.Parent = nil
			else
				Frame.Visible = true
				UIListLayout.Parent = Frame

				if grossHubUIV2.Global3DRenderMode then
					Frame.Parent = grossHubUIV2.GlobalSurfaceGui
				else
					Frame.Parent = grossHubUIV2.ScreenGui
				end
			end
		end))

		local thread

		local function v188()
			if grossHubUIV2:MoreThanHalfY(p35.AbsolutePosition.Y + 65) then
				Frame.AnchorPoint = Vector2.new(0, 1)
			else
				Frame.AnchorPoint = Vector2.new(0, 0)
			end

			Frame.Position = UDim2.fromOffset(p35.AbsolutePosition.X + 18, p35.AbsolutePosition.Y + 65)
		end

		winbdow.SetRender = function(h)
			if thread then
				task.cancel(thread)
				thread = nil
			end

			if h then
				v188()
				grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0.035 })
				grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
				v186:Render(true)

				if grossHubUIV2.Global3DRenderMode then
					Frame.Parent = grossHubUIV2.GlobalSurfaceGui
				else
					Frame.Parent = grossHubUIV2.ScreenGui
				end

				thread = task.spawn(function()
					while true do
						task.wait()
						v188()
					end
				end)
			else
				grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
				grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
				v186:Render(false)
			end
		end
		winbdow.SetRender(false)
		winbdow.Signal:Connect(winbdow.SetRender)

		local v189 = grossHubUIV2:RegisiterItem(Frame, winbdow.Signal)

		v189.Winbdow = winbdow
		v189.Root = Frame
		v189.Signal = winbdow.Signal

		return v189
	end
	grossHubUIV2.CreateColorPicker = function(p37, p38)
		local ZIndex = p38.ZIndex
		local Frame = instanceNew("Frame")
		local UICorner = instanceNew("UICorner")
		local UIStroke = instanceNew("UIStroke")
		local ImageLabel = instanceNew("ImageLabel")
		local UICorner2 = instanceNew("UICorner")
		local Frame2 = instanceNew("Frame")
		local UICorner3 = instanceNew("UICorner")
		local UIStroke2 = instanceNew("UIStroke")
		local Frame3 = instanceNew("Frame")
		local UIGradient = instanceNew("UIGradient")
		local UICorner4 = instanceNew("UICorner")
		local Frame4 = instanceNew("Frame")
		local UIStroke3 = instanceNew("UIStroke")
		local UICorner5 = instanceNew("UICorner")
		local TextLabel = instanceNew("TextLabel")
		local UICorner6 = instanceNew("UICorner")
		local v208 = grossHubUIV2:CreateShadow(Frame)

		Frame.Name = grossHubUIV2.RandomString()
		Frame.Parent = grossHubUIV2.ScreenGui
		Frame.AnchorPoint = Vector2.new(0, 0)
		Frame.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
		Frame.BackgroundTransparency = 0.035
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.ClipsDescendants = true
		Frame.Position = UDim2.new(255, 0, 255, 20)
		Frame.Size = UDim2.new(0, 200, 0, 240)
		Frame.ZIndex = ZIndex + 125
		grossHubUIV2:AddSignal(Frame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
			if Frame.BackgroundTransparency > 0.9 then
				Frame.Visible = false
				Frame.Parent = nil
			else
				Frame.Visible = true

				if grossHubUIV2.Global3DRenderMode then
					Frame.Parent = grossHubUIV2.GlobalSurfaceGui
				else
					Frame.Parent = grossHubUIV2.ScreenGui
				end
			end
		end))
		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = Frame
		UIStroke.Transparency = 0.65
		UIStroke.Color = Color3.fromRGB(45, 48, 58)
		UIStroke.Parent = Frame
		ImageLabel.Name = grossHubUIV2.RandomString()
		ImageLabel.Parent = Frame
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 4)
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BorderSizePixel = 0
		ImageLabel.Position = UDim2.new(0.5, 0, 0, 5)
		ImageLabel.Size = UDim2.new(0, 185, 0, 185)
		ImageLabel.ZIndex = ZIndex + 126
		ImageLabel.Image = grossHubUIV2.ImageColorMapping
		UICorner2.CornerRadius = UDim.new(0, 5)
		UICorner2.Parent = ImageLabel
		Frame2.Name = grossHubUIV2.RandomString()
		Frame2.Parent = ImageLabel
		Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame2.BackgroundTransparency = 1
		Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame2.BorderSizePixel = 0
		Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame2.Size = UDim2.new(0, 10, 0, 10)
		Frame2.ZIndex = ZIndex + 127
		UICorner3.CornerRadius = UDim.new(1, 0)
		UICorner3.Parent = Frame2
		UIStroke2.Color = Color3.fromRGB(255, 255, 255)
		UIStroke2.Parent = Frame2
		Frame3.Name = grossHubUIV2.RandomString()
		Frame3.Parent = Frame
		Frame3.AnchorPoint = Vector2.new(0.5, 0)
		Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame3.BorderSizePixel = 0
		Frame3.Position = UDim2.new(0.5, 0, 0, 200)
		Frame3.Size = UDim2.new(1, -15, 0, 10)
		Frame3.ZIndex = ZIndex + 126

		local colorSequenceKeypointNew = ColorSequenceKeypoint.new

		UIGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
			ColorSequenceKeypoint.new(0.1, Color3.fromRGB(255, 153, 0)),
			ColorSequenceKeypoint.new(0.2, Color3.fromRGB(203, 255, 0)),
			ColorSequenceKeypoint.new(0.3, Color3.fromRGB(50, 255, 0)),
			ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 255, 102)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
			ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 101, 255)),
			ColorSequenceKeypoint.new(0.7, Color3.fromRGB(50, 0, 255)),
			ColorSequenceKeypoint.new(0.8, Color3.fromRGB(204, 0, 255)),
			ColorSequenceKeypoint.new(0.9, Color3.fromRGB(255, 0, 153)),
			colorSequenceKeypointNew(1, Color3.fromRGB(255, 0, 0))
		})
		UIGradient.Parent = Frame3
		UICorner4.CornerRadius = UDim.new(0, 3)
		UICorner4.Parent = Frame3
		Frame4.Name = grossHubUIV2.RandomString()
		Frame4.Parent = Frame3
		Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame4.BackgroundTransparency = 1
		Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame4.BorderSizePixel = 0
		Frame4.Position = UDim2.new(0, 0, 0.5, 0)
		Frame4.Size = UDim2.new(0, 5, 1, 0)
		Frame4.ZIndex = ZIndex + 126
		UIStroke3.Thickness = 2
		UIStroke3.Color = Color3.fromRGB(255, 255, 255)
		UIStroke3.Parent = Frame4
		UICorner5.CornerRadius = UDim.new(0, 3)
		UICorner5.Parent = Frame4
		TextLabel.Name = grossHubUIV2.RandomString()
		TextLabel.Parent = Frame
		TextLabel.BackgroundColor3 = Color3.fromRGB(26, 28, 36)
		TextLabel.BackgroundTransparency = 0.75
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0
		TextLabel.Position = UDim2.new(0, 10, 0, 217)
		TextLabel.Size = UDim2.new(1, -20, 0, 15)
		TextLabel.ZIndex = ZIndex + 127
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.Text = "#FFFFFF"
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.TextSize = 12
		TextLabel.TextTransparency = 0.4
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		UICorner6.CornerRadius = UDim.new(0, 4)
		UICorner6.Parent = TextLabel

		local t5 = {
			SetRender = function(N)
				if N then
					Frame.Position = UDim2.new(0, p38.AbsolutePosition.X + 20, 0, p38.AbsolutePosition.Y + 75)
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0.035 })
					grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
					grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { BackgroundTransparency = 0, ImageTransparency = 0 })
					grossHubUIV2.PlayAnimate(UIStroke2, tweenInfo2, { Transparency = 0 })
					grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 0 })
					grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 0 })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { BackgroundTransparency = 0.750, TextTransparency = 0.400 })
					v208:Render(true)
				else
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
					grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
					grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { BackgroundTransparency = 1, ImageTransparency = 1 })
					grossHubUIV2.PlayAnimate(UIStroke2, tweenInfo2, { Transparency = 1 })
					grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 1 })
					grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 1 })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { BackgroundTransparency = 1, TextTransparency = 1 })
					v208:Render(false)
				end
			end
		}

		t5.SetRender(false)
		t5.Root = Frame
		t5.H = 1
		t5.S = 1
		t5.V = 1
		t5.Callback = callback
		t5.Update = function()
			local color3 = Color3.fromHSV(t5.H, t5.S, t5.V)

			grossHubUIV2.PlayAnimate(Frame2, tweenInfo, {
				Position = UDim2.fromScale(t5.S, 1 - t5.V)
			})
			grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo, {
				BackgroundColor3 = Color3.fromHSV(t5.H, 1, 1)
			})
			grossHubUIV2.PlayAnimate(Frame4, tweenInfo, {
				Position = UDim2.fromScale(t5.H, 0.5)
			})
			TextLabel.Text = "#" .. color3:ToHex()
			t5.Callback(color3)
		end
		t5.SetValue = function(p39, p40)
			if typeof(p40) == "string" then
				p40 = Color3.fromHex(p40)
			end

			local v211, v212, v213 = p40:ToHSV()

			t5.H = v211
			t5.S = v212
			t5.V = v213
			t5:Update()
		end
		t5.IsHold = false
		grossHubUIV2:AddSignal(Frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				t5.IsHold = true
			end
		end))
		grossHubUIV2:AddSignal(Frame.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				t5.IsHold = false
			end
		end))
		grossHubUIV2:AddSignal(Frame3.InputBegan:Connect(function(h)
			if h.UserInputType == Enum.UserInputType.MouseButton1 or h.UserInputType == Enum.UserInputType.Touch then
				t5.IsHold = true

				while (v47:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or t5.IsHold) do
					task.wait()

					local h = Frame3.AbsolutePosition.X
					local e = h + Frame3.AbsoluteSize.X
					local O = math.clamp(mouse.X, h, e)
					local _ = ((O - h) / (e - h))

					t5.H = _
					t5:Update()
				end
			end
		end))
		grossHubUIV2:AddSignal(ImageLabel.InputBegan:Connect(function(h)
			if h.UserInputType == Enum.UserInputType.MouseButton1 or h.UserInputType == Enum.UserInputType.Touch then
				t5.IsHold = true

				while (v47:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or t5.IsHold) do
					task.wait()

					local h = ImageLabel.AbsolutePosition.X
					local O = h + ImageLabel.AbsoluteSize.X
					local L, r = math.clamp(mouse.X, h, O), ImageLabel.AbsolutePosition.Y
					local X = r + ImageLabel.AbsoluteSize.Y
					local e = math.clamp(mouse.Y, r, X)

					t5.S = (L - h) / (O - h)
					t5.V = (1 - ((e - r) / (X - r)))
					t5:Update()
				end
			end
		end))

		return t5
	end
	grossHubUIV2.KeyEnum = {
		One = "1",
		Two = "2",
		Three = "3",
		Four = "4",
		Five = "5",
		Six = "6",
		Seven = "7",
		Eight = "8",
		Nine = "9",
		Zero = "0",
		Minus = "-",
		Plus = "+",
		BackSlash = "\\",
		Slash = "/",
		Period = ".",
		Semicolon = ";",
		Colon = ":",
		LeftControl = "LCtrl",
		RightControl = "RCtrl",
		LeftShift = "LShift",
		RightShift = "RShift",
		Return = "Enter",
		LeftBracket = "[",
		RightBracket = "]",
		Quote = "'",
		Comma = ",",
		Equals = "=",
		LeftSuper = "Super",
		RightSuper = "Super",
		LeftAlt = "LAlt",
		RightAlt = "RAlt",
		Escape = "Esc"
	}
	grossHubUIV2.EnumReverse = {}

	for k, v in next, grossHubUIV2.KeyEnum, nil do
		grossHubUIV2.EnumReverse[v] = k
	end

	grossHubUIV2.KeyCodeToStr = function(p41, p42)
		if typeof(p42) == "string" then
			if grossHubUIV2.KeyEnum[p42] then
				return grossHubUIV2.KeyEnum[p42]
			end

			return p42
		end

		return grossHubUIV2.KeyEnum[p42.Name] or p42.Name
	end
	grossHubUIV2.StrToKeyCode = function(p43, p44)
		if grossHubUIV2.EnumReverse[p44] then
			return Enum.KeyCode[grossHubUIV2.EnumReverse[p44]]
		end

		return Enum.KeyCode[p44]
	end
	grossHubUIV2.RegisiterHandler = function(p45, p46, p47)
		local ZIndex = p46.ZIndex

		return {
			AddToggle = function(p48, p49)
				local v227 = grossHubUIV2:ProcessParams(p49, {
					Default = false,
					Flag = nil,
					Callback = callback
				})
				local Frame = instanceNew("Frame")
				local UICorner = instanceNew("UICorner")
				local Frame2 = instanceNew("Frame")
				local UICorner2 = instanceNew("UICorner")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p46
				Frame.BackgroundColor3 = Color3.fromRGB(10, 13, 21)
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.ClipsDescendants = true
				Frame.Size = UDim2.new(0, 30, 0, 18)
				Frame.ZIndex = ZIndex + 13
				Frame.LayoutOrder = -(#p46:GetChildren() + 5)
				UICorner.CornerRadius = UDim.new(1, 0)
				UICorner.Parent = Frame
				Frame2.Name = grossHubUIV2.RandomString()
				Frame2.Parent = Frame
				Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
				Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame2.BackgroundTransparency = 0.5
				Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame2.BorderSizePixel = 0
				Frame2.Position = UDim2.new(0.300000012, 0, 0.5, 0)
				Frame2.Size = UDim2.new(0, 16, 0, 16)
				Frame2.ZIndex = ZIndex + 14
				UICorner2.CornerRadius = UDim.new(1, 0)
				UICorner2.Parent = Frame2

				local t6 = {
					Root = Frame,
					SetUI = function(h)
						if h then
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0, BackgroundColor3 = grossHubUIV2.AccentColor })
							grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0, Position = UDim2.new(0.7, 0, 0.5, 0) })
						else
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0, BackgroundColor3 = Color3.fromRGB(10, 13, 21) })
							grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.500, Position = UDim2.new(0.300000012, 0, 0.5, 0) })
						end
					end
				}

				t6.SetVisible = function(h)
					if h then
						t6.SetUI(v227.Default)
					else
						grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1, BackgroundColor3 = Color3.fromRGB(10, 13, 21) })
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 1, Position = UDim2.new(0.300000012, 0, 0.5, 0) })
					end
				end
				t6.SetUI(v227.Default)
				t6.SetVisible(p47:GetValue())
				grossHubUIV2:CreateInput(Frame, function()
					v227.Default = not v227.Default
					t6.SetUI(v227.Default)
					v227.Callback(v227.Default)
				end)
				t6.Signal = p47:Connect(t6.SetVisible)
				t6.GetValue = function()
					return v227.Default
				end
				t6.SetValue = function(p50, p51)
					v227.Default = p51

					if p47:GetValue() then
						t6.SetUI(v227.Default)
					end

					v227.Callback(v227.Default)
				end

				if v227.Flag then
					grossHubUIV2.Flags[v227.Flag] = t6
				end

				return t6
			end,
			AddSlider = function(p52, p53)
				local v233 = grossHubUIV2:ProcessParams(p53, {
					Default = 50,
					Min = 0,
					Max = 10,
					Type = "",
					Rounding = 0,
					Nums = {},
					Flag = nil,
					Size = 125,
					Callback = callback
				})
				local t7 = {
					GetSize = function()
						return (v233.Default - v233.Min) / (v233.Max - v233.Min)
					end,
					MaximumSize = v48:GetTextSize(string.rep("0", v233.Rounding + #tostring(v233.Max) + 1) .. tostring(v233.Type), 10, Enum.Font.GothamMedium, Vector2.new(math.huge, math.huge)).X
				}

				if v233.Nums then
					local maximumSize = 0

					for _, v in next, v233.Nums, nil do
						local textSize = v48:GetTextSize(string.rep("m", string.len(tostring(v))), 10, Enum.Font.GothamMedium, Vector2.new(math.huge, math.huge))

						if maximumSize < textSize.X then
							maximumSize = textSize.X
						end
					end

					if t7.MaximumSize < maximumSize then
						t7.MaximumSize = maximumSize
					end
				end

				local Frame = instanceNew("Frame")
				local UICorner = instanceNew("UICorner")
				local Frame2 = instanceNew("Frame")
				local UICorner2 = instanceNew("UICorner")
				local UIStroke = instanceNew("UIStroke")
				local TextBox = instanceNew("TextBox")
				local Frame3 = instanceNew("Frame")
				local Frame4 = instanceNew("Frame")
				local UICorner3 = instanceNew("UICorner")
				local Frame5 = instanceNew("Frame")
				local UICorner4 = instanceNew("UICorner")
				local Frame6 = instanceNew("Frame")
				local UICorner5 = instanceNew("UICorner")
				local n1 = 2

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p46
				Frame.BackgroundColor3 = Color3.fromRGB(26, 28, 36)
				Frame.BackgroundTransparency = 1
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.ClipsDescendants = false
				Frame.Size = UDim2.new(0, v233.Size, 0, 18)
				Frame.ZIndex = ZIndex + 13
				Frame.LayoutOrder = -(#p46:GetChildren() + 5)
				UICorner.CornerRadius = UDim.new(0, 4)
				UICorner.Parent = Frame
				Frame2.Name = grossHubUIV2.RandomString()
				Frame2.Parent = Frame
				Frame2.AnchorPoint = Vector2.new(1, 0)
				Frame2.BackgroundColor3 = Color3.fromRGB(26, 28, 36)
				Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame2.BorderSizePixel = 0
				Frame2.ClipsDescendants = true
				Frame2.Position = UDim2.new(1, 0, 0, 0)
				Frame2.Size = UDim2.new(0, t7.MaximumSize + 2, 0, 18)
				Frame2.ZIndex = ZIndex + 13
				UICorner2.CornerRadius = UDim.new(0, 4)
				UICorner2.Parent = Frame2
				UIStroke.Transparency = 0.65
				UIStroke.Color = Color3.fromRGB(45, 48, 58)
				UIStroke.Parent = Frame2
				TextBox.Name = grossHubUIV2.RandomString()
				TextBox.Parent = Frame2
				TextBox.AnchorPoint = Vector2.new(0.5, 0.5)
				TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.BackgroundTransparency = 1
				TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextBox.BorderSizePixel = 0
				TextBox.Position = UDim2.new(0.5, 0, 0.5, 0)
				TextBox.Size = UDim2.new(1, 0, 1, 0)
				TextBox.ZIndex = ZIndex + 14
				TextBox.Font = Enum.Font.GothamMedium
				TextBox.Text = tostring(v233.Default) .. tostring(v233.Type)
				TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.TextSize = 10
				TextBox.ClearTextOnFocus = false
				TextBox.TextTransparency = 0.35
				Frame3.Name = grossHubUIV2.RandomString()
				Frame3.Parent = Frame
				Frame3.AnchorPoint = Vector2.new(0, 0.5)
				Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame3.BackgroundTransparency = 1
				Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame3.BorderSizePixel = 0
				Frame3.Position = UDim2.new(0, 0, 0.5, 0)
				Frame3.Size = UDim2.new(1, -(t7.MaximumSize + 11), 0, 18)
				Frame3.ZIndex = ZIndex + 13
				Frame4.Name = grossHubUIV2.RandomString()
				Frame4.Parent = Frame3
				Frame4.AnchorPoint = Vector2.new(0, 0.5)
				Frame4.BackgroundColor3 = Color3.fromRGB(30, 29, 36)
				Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame4.BorderSizePixel = 0
				Frame4.Position = UDim2.new(0, 0, 0.5, 0)
				Frame4.Size = UDim2.new(1, 0, 0, 5)
				Frame4.ZIndex = ZIndex + 13
				UICorner3.CornerRadius = UDim.new(1, 0)
				UICorner3.Parent = Frame4
				Frame5.Name = grossHubUIV2.RandomString()
				Frame5.Parent = Frame4
				Frame5.BackgroundColor3 = grossHubUIV2.AccentColor
				Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame5.BorderSizePixel = 0
				Frame5.Size = UDim2.new(t7.GetSize(), 0, 1, 0)
				Frame5.ZIndex = ZIndex + 14
				UICorner4.CornerRadius = UDim.new(1, 0)
				UICorner4.Parent = Frame5
				Frame6.Parent = Frame5
				Frame6.AnchorPoint = Vector2.new(1, 0.5)
				Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame6.BorderSizePixel = 0
				Frame6.Position = UDim2.new(1, 5, 0.5, 0)
				Frame6.Size = UDim2.new(0, 10, 0, 10)
				Frame6.ZIndex = ZIndex + 15
				UICorner5.CornerRadius = UDim.new(1, 0)
				UICorner5.Parent = Frame6

				local function v253()
					if v233.Nums[v233.Default] then
						TextBox.Text = v233.Nums[v233.Default]
					else
						TextBox.Text = tostring(v233.Default) .. tostring(v233.Type)
					end
				end

				TextBox.FocusLost:Connect(function()
					local N = grossHubUIV2:ParseInput(TextBox.Text, true)

					if N then
						local r = math.clamp(N, v233.Min, v233.Max)
						local N = grossHubUIV2.Rounding(r, v233.Rounding)

						if N then
							v233.Default = N
							v46:Create(Frame5, tweenInfo, { Size = UDim2.new(t7.GetSize(), 0, 1, 0) }):Play()
							v253()
							v233.Callback(v233.Default)
						else
							v253()
						end
					else
						v253()
					end
				end)
				t7.SetRender = function(h)
					if h then
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 0, Size = UDim2.new(0, t7.MaximumSize + n1, 0, 18) })
						grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
						grossHubUIV2.PlayAnimate(TextBox, tweenInfo2, { TextTransparency = 0.350 })
						grossHubUIV2.PlayAnimate(Frame4, tweenInfo2, { BackgroundTransparency = 0 })
						grossHubUIV2.PlayAnimate(Frame5, tweenInfo2, { BackgroundTransparency = 0, Size = UDim2.new(t7.GetSize(), 0, 1, 0) })
						grossHubUIV2.PlayAnimate(Frame6, tweenInfo2, { BackgroundTransparency = 0 })
					else
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
						grossHubUIV2.PlayAnimate(TextBox, tweenInfo2, { TextTransparency = 1 })
						grossHubUIV2.PlayAnimate(Frame4, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(Frame5, tweenInfo2, { BackgroundTransparency = 1, Size = UDim2.new(0, 0, 1, 0) })
						grossHubUIV2.PlayAnimate(Frame6, tweenInfo2, { BackgroundTransparency = 1 })
					end
				end
				t7.SetRender(p47:GetValue())
				t7.Signal = p47:Connect(t7.SetRender)

				local function v257(p54)
					local v258 = math.clamp((p54.Position.X - Frame3.AbsolutePosition.X) / Frame3.AbsoluteSize.X, 0, 1)
					local v259 = grossHubUIV2.Rounding((v233.Max - v233.Min) * v258 + v233.Min, v233.Rounding)

					UDim2.fromScale(v258, 1)
					v233.Default = v259
					v46:Create(Frame5, tweenInfo, {
						Size = UDim2.new(t7.GetSize(), 0, 1, 0)
					}):Play()
					v253()
					v233.Callback(v259)
				end

				local u260 = false

				Frame3.InputBegan:Connect(function(N)
					if N.UserInputType == Enum.UserInputType.MouseButton1 or N.UserInputType == Enum.UserInputType.Touch then
						u260 = true
						v257(N)
					end
				end)
				Frame3.InputEnded:Connect(function(h)
					if h.UserInputType == Enum.UserInputType.MouseButton1 or h.UserInputType == Enum.UserInputType.Touch then
						if v47.TouchEnabled then
							if not grossHubUIV2:IsMouseOverFrame(Frame3) then
								u260 = false
							end
						else
							u260 = false
						end
					end
				end)
				v47.InputChanged:Connect(function(h)
					if u260 then
						if (h.UserInputType == Enum.UserInputType.MouseMovement or h.UserInputType == Enum.UserInputType.Touch) then
							if v47.TouchEnabled then
								if not grossHubUIV2:IsMouseOverFrame(Frame3) then
									u260 = false
								else
									v257(h)
								end
							else
								v257(h)
							end
						end
					end
				end)
				t7.GetValue = function()
					return v233.Default
				end
				t7.SetValue = function(p55, p56)
					v233.Default = p56

					if p47:GetValue() then
						grossHubUIV2.PlayAnimate(Frame5, tweenInfo2, {
							BackgroundTransparency = 0,
							Size = UDim2.new(t7.GetSize(), 0, 1, 0)
						})
					end

					v253()
					v233.Callback(v233.Default)
				end

				if v233.Flag then
					grossHubUIV2.Flags[v233.Flag] = t7
				end

				return t7
			end,
			AddOption = function(p57, p58)
				local Frame = instanceNew("Frame")
				local TextLabel = instanceNew("TextLabel")
				local UICorner = instanceNew("UICorner")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p46
				Frame.BackgroundColor3 = Color3.fromRGB(39, 40, 49)
				Frame.BackgroundTransparency = 1
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.ClipsDescendants = true
				Frame.Size = UDim2.new(0, 20, 0, 18)
				Frame.ZIndex = ZIndex + 13
				Frame.LayoutOrder = -(#p46:GetChildren() + 5)
				TextLabel.Name = grossHubUIV2.RandomString()
				TextLabel.Parent = Frame
				TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
				TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.BackgroundTransparency = 1
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
				TextLabel.Size = UDim2.new(1, 0, 1, 0)
				TextLabel.ZIndex = ZIndex + 14
				TextLabel.FontFace = grossHubUIV2.BuiltInBold
				TextLabel.Text = p58 == 1 and "gear" or p58 == 2 and "chevron-large-right" or "three-dots-horizontal"
				TextLabel.TextColor3 = Color3.fromRGB(223, 223, 223)
				TextLabel.TextSize = 16
				TextLabel.TextTransparency = 0.4
				TextLabel.TextWrapped = true
				UICorner.CornerRadius = UDim.new(0, 4)
				UICorner.Parent = Frame

				local v264 = grossHubUIV2:CreateOptionWindow(Frame, ZIndex + 13)
				local connection

				v264.SetRender = function(h)
					if h then
						grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.400 })
					else
						grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
					end
				end
				v264.SetRender(p47:GetValue())
				p47:Connect(v264.SetRender)

				local v266 = grossHubUIV2:CreateInput(Frame, function()
					if connection then
						connection:Disconnect()
						connection = nil
					end

					v264.Signal:SetValue(true)
					connection = v47.InputBegan:Connect(function(N)
						if N.UserInputType == Enum.UserInputType.MouseButton1 or N.UserInputType == Enum.UserInputType.Touch then
							if not grossHubUIV2:IsMouseOverFrame(v264.Root) and not grossHubUIV2:IsMouseOverFrame(Frame) then
								if connection then
									connection:Disconnect()
									connection = nil
								end

								v264.Signal:SetValue(false)
							end
						end
					end)
				end)

				grossHubUIV2:AddSignal(v266.MouseEnter:Connect(function()
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0.5 })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.25 })
				end))
				grossHubUIV2:AddSignal(v266.MouseLeave:Connect(function()
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1.000 })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.400 })
				end))

				return v264
			end,
			AddColorPicker = function(p59, p60)
				local v267 = grossHubUIV2:ProcessParams(p60, {
					Default = Color3.fromRGB(255, 255, 255),
					Callback = callback
				})

				if typeof(v267.Default) == "string" then
					v267.Default = Color3.fromHex(v267.Default:gsub("#", ""))
				end

				local Frame = instanceNew("Frame")
				local UICorner = instanceNew("UICorner")
				local UIStroke = instanceNew("UIStroke")
				local ImageLabel = instanceNew("ImageLabel")
				local UICorner2 = instanceNew("UICorner")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p46
				Frame.BackgroundColor3 = v267.Default
				Frame.BackgroundTransparency = 0
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.ClipsDescendants = true
				Frame.Size = UDim2.new(0, 18, 0, 18)
				Frame.ZIndex = ZIndex + 13
				Frame.LayoutOrder = -(#p46:GetChildren() + 5)
				UICorner.CornerRadius = UDim.new(0, 4)
				UICorner.Parent = Frame
				UIStroke.Transparency = 0.65
				UIStroke.Color = Color3.fromRGB(45, 48, 58)
				UIStroke.Parent = Frame
				ImageLabel.Parent = Frame
				ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel.BorderSizePixel = 0
				ImageLabel.Size = UDim2.new(1, 0, 1, 0)
				ImageLabel.ZIndex = ZIndex + 11
				ImageLabel.Image = "rbxasset://textures/meshPartFallback.png"
				ImageLabel.ImageTransparency = 0.9
				ImageLabel.BackgroundTransparency = 1
				ImageLabel.ScaleType = Enum.ScaleType.Crop
				UICorner2.CornerRadius = UDim.new(0, 4)
				UICorner2.Parent = ImageLabel

				local v274 = grossHubUIV2:CreateColorPicker(Frame)

				v274:SetValue(v267.Default)
				v274.Callback = function(p61)
					Frame.BackgroundColor3 = p61
					v267.Default = p61
					v267.Callback(v267.Default)
				end

				local connection

				grossHubUIV2:CreateInput(Frame, function()
					if connection then
						connection:Disconnect()
						connection = nil
					end

					v274.SetRender(true)
					connection = v47.InputBegan:Connect(function(h)
						if h.UserInputType == Enum.UserInputType.MouseButton1 or h.UserInputType == Enum.UserInputType.Touch then
							if not grossHubUIV2:IsMouseOverFrame(Frame) and not grossHubUIV2:IsMouseOverFrame(v274.Root) then
								if connection then
									connection:Disconnect()
									connection = nil
								end

								v274.SetRender(false)
							end
						end
					end)
				end)

				local t8 = {
					SetRender = function(h)
						if h then
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
							grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { ImageTransparency = 0.9 })
						else
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
							grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { ImageTransparency = 1 })
						end
					end
				}

				t8.SetRender(p47:GetValue())
				p47:Connect(t8.SetRender)
				t8.GetValue = function()
					return v267.Default
				end
				t8.SetValue = function(p62, p63)
					v267.Default = p63
					v274:SetValue(v267.Default)
				end

				if v267.Flag then
					grossHubUIV2.Flags[v267.Flag] = t8
				end

				return t8
			end,
			AddKeybind = function(p64, p65)
				local v276 = grossHubUIV2:ProcessParams(p65, {
					Default = nil,
					Blacklist = {},
					Callback = callback,
					Flag = nil
				})
				local Frame = instanceNew("Frame")
				local UICorner = instanceNew("UICorner")
				local UIStroke = instanceNew("UIStroke")
				local TextLabel = instanceNew("TextLabel")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p46
				Frame.BackgroundColor3 = Color3.fromRGB(26, 28, 36)
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.ClipsDescendants = true
				Frame.Size = UDim2.new(0, 45, 0, 18)
				Frame.ZIndex = ZIndex + 13
				Frame.LayoutOrder = -(#p46:GetChildren() + 5)
				UICorner.CornerRadius = UDim.new(0, 4)
				UICorner.Parent = Frame
				UIStroke.Transparency = 0.65
				UIStroke.Color = Color3.fromRGB(45, 48, 58)
				UIStroke.Parent = Frame
				TextLabel.Name = grossHubUIV2.RandomString()
				TextLabel.Parent = Frame
				TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
				TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.BackgroundTransparency = 1
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.ClipsDescendants = true
				TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
				TextLabel.Size = UDim2.new(1, 0, 1, 0)
				TextLabel.ZIndex = ZIndex + 14
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.Text = grossHubUIV2:KeyCodeToStr(v276.Default or "None")
				TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.TextSize = 10
				TextLabel.TextTransparency = 0.5

				local t9 = {
					SetRender = function(h)
						if h then
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
							grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.500 })
						else
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
							grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
						end
					end,
					Update = function()
						grossHubUIV2.PlayAnimate(Frame, tweenInfo2, {
							Size = UDim2.new(0, v48:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(math.huge, math.huge)).X + 7, 0, 18)
						})
					end
				}

				local function v282(N)
					return v276.Blacklist and (v276.Blacklist[N] or table.find(v276.Blacklist, N))
				end

				t9:Update()
				t9.SetRender(p47:GetValue())
				p47:Connect(t9.SetRender)

				local u283 = false

				grossHubUIV2:CreateInput(Frame, function()
					if u283 then
						return
					end

					u283 = true
					TextLabel.Text = "..."
					t9:Update()

					local KeyCode

					while not KeyCode do
						local result = v47.InputBegan:Wait()

						if result.KeyCode ~= Enum.KeyCode.Unknown and not v282(result.KeyCode) and not v282(result.KeyCode.Name) then
							KeyCode = result.KeyCode
						elseif result.UserInputType == Enum.UserInputType.MouseButton1 and not v282(Enum.UserInputType.MouseButton1) and not v282("M1B") then
							KeyCode = "M1B"
						elseif result.UserInputType == Enum.UserInputType.MouseButton2 and not v282(Enum.UserInputType.MouseButton2) and not v282("M2B") then
							KeyCode = "M2B"
						end
					end

					u283 = false

					local default = typeof(KeyCode) == "string" and KeyCode

					default = default or KeyCode.Name
					v276.Default = default
					TextLabel.Text = grossHubUIV2:KeyCodeToStr(default)
					t9:Update()
					v276.Callback(default)
				end)
				t9.GetValue = function()
					return v276.Default
				end
				t9.SetValue = function(p66, p67)
					v276.Default = p67
					TextLabel.Text = grossHubUIV2:KeyCodeToStr(p67)
					t9:Update()
					v276.Callback(v276.Default)
				end

				if v276.Flag then
					grossHubUIV2.Flags[v276.Flag] = t9
				end

				return t9
			end,
			AddTextInput = function(p68, p69)
				local v287 = grossHubUIV2:ProcessParams(p69, {
					Default = "",
					Placeholder = "Placeholder",
					Callback = print,
					Flag = nil,
					Size = 100,
					Numeric = false
				})
				local Frame = instanceNew("Frame")
				local UICorner = instanceNew("UICorner")
				local UIStroke = instanceNew("UIStroke")
				local TextBox = instanceNew("TextBox")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p46
				Frame.BackgroundColor3 = Color3.fromRGB(26, 28, 36)
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.ClipsDescendants = true
				Frame.Size = UDim2.new(0, v287.Size, 0, 18)
				Frame.ZIndex = ZIndex + 13
				Frame.LayoutOrder = -(#p46:GetChildren() + 5)
				UICorner.CornerRadius = UDim.new(0, 4)
				UICorner.Parent = Frame
				UIStroke.Transparency = 0.65
				UIStroke.Color = Color3.fromRGB(45, 48, 58)
				UIStroke.Parent = Frame
				TextBox.Parent = Frame
				TextBox.AnchorPoint = Vector2.new(0, 0.5)
				TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.BackgroundTransparency = 1
				TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextBox.BorderSizePixel = 0
				TextBox.Position = UDim2.new(0, 5, 0.5, 0)
				TextBox.Size = UDim2.new(1, -5, 0, 17)
				TextBox.ZIndex = ZIndex + 14
				TextBox.ClearTextOnFocus = false
				TextBox.Font = Enum.Font.GothamMedium
				TextBox.PlaceholderText = v287.Placeholder
				TextBox.Text = tostring(v287.Default)
				TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.TextSize = 11
				TextBox.TextTransparency = 0.35
				TextBox.TextXAlignment = Enum.TextXAlignment.Left

				local t10 = {
					SetRender = function(h)
						if h then
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
							grossHubUIV2.PlayAnimate(TextBox, tweenInfo2, { TextTransparency = 0.350 })
						else
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
							grossHubUIV2.PlayAnimate(TextBox, tweenInfo2, { TextTransparency = 1 })
						end
					end
				}

				grossHubUIV2:AddSignal(TextBox:GetPropertyChangedSignal("Text"):Connect(function()
					local h = grossHubUIV2:ParseInput(TextBox.Text, v287.Numeric)

					if v287.Numeric then
						TextBox.Text = string.gsub(TextBox.Text, "[^0-9.]", "")
					end

					if h then
						v287.Default = h
						v287.Callback(h)
					end
				end))
				t10.SetRender(p47:GetValue())
				p47:Connect(t10.SetRender)

				local function getValue()
					return v287.Default
				end

				t10.GetValue = getValue
				t10.SetValue = function(p70, p71)
					v287.Default = p71
					TextBox.Text = tostring(p71)
					v287.Callback(v287.Default)
				end

				if v287.Flag then
					grossHubUIV2.Flags[v287.Flag] = t10
				end

				return t10
			end,
			AddDropdown = function(p72, p73)
				local v295 = grossHubUIV2:ProcessParams(p73, {
					Default = nil,
					Values = {},
					Multi = false,
					Callback = callback,
					AutoUpdate = false,
					Flag = nil,
					Size = 100
				})

				v295.Default = grossHubUIV2.ProcessDropdown(v295.Default)

				local Frame = instanceNew("Frame")
				local TextLabel = instanceNew("TextLabel")
				local UICorner = instanceNew("UICorner")
				local UIStroke = instanceNew("UIStroke")
				local TextLabel2 = instanceNew("TextLabel")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p46
				Frame.BackgroundColor3 = Color3.fromRGB(26, 28, 36)
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.ClipsDescendants = true
				Frame.Size = UDim2.new(0, v295.Size, 0, 18)
				Frame.ZIndex = ZIndex + 13
				Frame.LayoutOrder = -(#p46:GetChildren() + 5)
				TextLabel.Name = grossHubUIV2.RandomString()
				TextLabel.Parent = Frame
				TextLabel.AnchorPoint = Vector2.new(1, 0.5)
				TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.BackgroundTransparency = 1
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.Position = UDim2.new(1, -2, 0.5, 0)
				TextLabel.Size = UDim2.new(0, 18, 0, 18)
				TextLabel.ZIndex = ZIndex + 14
				TextLabel.FontFace = grossHubUIV2.BuiltInBold
				TextLabel.Text = "chevron-small-down"
				TextLabel.TextColor3 = Color3.fromRGB(223, 223, 223)
				TextLabel.TextSize = 16
				TextLabel.TextTransparency = 0.25
				TextLabel.TextWrapped = true
				UICorner.CornerRadius = UDim.new(0, 4)
				UICorner.Parent = Frame
				UIStroke.Transparency = 0.65
				UIStroke.Color = Color3.fromRGB(45, 48, 58)
				UIStroke.Parent = Frame
				TextLabel2.Name = grossHubUIV2.RandomString()
				TextLabel2.Parent = Frame
				TextLabel2.AnchorPoint = Vector2.new(0, 0.5)
				TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel2.BorderSizePixel = 0
				TextLabel2.ClipsDescendants = true
				TextLabel2.Position = UDim2.new(0, 5, 0.5, 0)
				TextLabel2.Size = UDim2.new(1, -25, 0, 15)
				TextLabel2.ZIndex = ZIndex + 14
				TextLabel2.Font = Enum.Font.GothamMedium
				TextLabel2.Text = grossHubUIV2.ParseDropdown(v295.Default)
				TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel2.TextSize = 12
				TextLabel2.TextTransparency = 0.5
				TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

				local UIGradient = instanceNew("UIGradient")

				UIGradient.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.85, 0.23),
					NumberSequenceKeypoint.new(1, 1)
				})
				UIGradient.Parent = TextLabel2
				grossHubUIV2:AddSignal(Frame.MouseEnter:Connect(function()
					grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.200 })
				end))
				grossHubUIV2:AddSignal(Frame.MouseLeave:Connect(function()
					grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.5 })
				end))

				local t11 = {
					OpenSignal = grossHubUIV2:CreateSignal(false),
					Signals = {},
					Refuse = {},
					SetRender = function(h)
						if h then
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0 })
							grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.250 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
							grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.5 })
						else
							grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
							grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
							grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
							grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 1 })
						end
					end
				}

				t11.SetRender(p47:GetValue())
				p47:Connect(t11.SetRender)
				t11.ExtentSize = 0

				local Frame2 = instanceNew("Frame")
				local UICorner2 = instanceNew("UICorner")
				local UIStroke2 = instanceNew("UIStroke")
				local ScrollingFrame = instanceNew("ScrollingFrame")
				local UIListLayout = instanceNew("UIListLayout")
				local v308 = grossHubUIV2:CreateShadow(Frame2)

				Frame2.Name = grossHubUIV2.RandomString()
				Frame2.Parent = grossHubUIV2.ScreenGui
				Frame2.AnchorPoint = Vector2.new(0.5, 0)
				Frame2.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
				Frame2.BackgroundTransparency = 0.5
				Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame2.BorderSizePixel = 0
				Frame2.ClipsDescendants = true
				Frame2.Position = UDim2.new(255, 255, 255, 255)
				Frame2.Size = UDim2.new(0, 125, 0, 50)
				Frame2.ZIndex = ZIndex + 125
				t11.BlockRoot = Frame2
				grossHubUIV2:AddSignal(Frame2:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
					if Frame2.BackgroundTransparency > 0.9 then
						Frame2.Visible = false
						Frame2.Parent = nil
					else
						Frame2.Visible = true

						if grossHubUIV2.Global3DRenderMode then
							Frame2.Parent = grossHubUIV2.GlobalSurfaceGui
						else
							Frame2.Parent = grossHubUIV2.ScreenGui
						end
					end
				end))
				UICorner2.CornerRadius = UDim.new(0, 10)
				UICorner2.Parent = Frame2
				UIStroke2.Transparency = 0.65
				UIStroke2.Color = Color3.fromRGB(45, 48, 58)
				UIStroke2.Parent = Frame2
				ScrollingFrame.Name = grossHubUIV2.RandomString()
				ScrollingFrame.Parent = Frame2
				ScrollingFrame.Active = true
				ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
				ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ScrollingFrame.BackgroundTransparency = 1
				ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ScrollingFrame.BorderSizePixel = 0
				ScrollingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
				ScrollingFrame.Size = UDim2.new(1, -5, 1, -5)
				ScrollingFrame.ZIndex = ZIndex + 127
				ScrollingFrame.ScrollBarThickness = 0
				t11.RootItem = ScrollingFrame
				UIListLayout.Parent = ScrollingFrame
				UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
				UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				grossHubUIV2:AddSignal(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					ScrollingFrame.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y)
					grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { Size = UDim2.new(0, (Frame.AbsoluteSize.X + 5) + t11.ExtentSize, 0, math.min(UIListLayout.AbsoluteContentSize.Y + 5, 250)) })
				end))

				local function v309()
					if grossHubUIV2:MoreThanHalfY(Frame.AbsolutePosition.Y + 85) then
						Frame2.AnchorPoint = Vector2.new(0.5, 1)
					else
						Frame2.AnchorPoint = Vector2.new(0.5, 0)
					end

					Frame2.Position = UDim2.fromOffset(Frame.AbsolutePosition.X + (Frame2.AbsoluteSize.X / 2), Frame.AbsolutePosition.Y + 85)
				end

				t11.SetFrameRender = function(h)
					t11.OpenSignal:SetValue(h)

					if h then
						v308:Render(true)
						Frame2.Size = UDim2.new(0, (Frame.AbsoluteSize.X + 5) + t11.ExtentSize, 0, math.min(UIListLayout.AbsoluteContentSize.Y + 5, 250))
						v309()
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 0.035 })

						if v295.AutoUpdate then
							t11:Generate()
						end
					else
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 1 })
						v308:Render(false)
					end
				end
				t11.SetFrameRender(false)

				local connection

				grossHubUIV2:CreateInput(Frame, function()
					if connection then
						connection:Disconnect()
						connection = nil
					end

					t11.SetFrameRender(true)
					grossHubUIV2.IsMosueOverOtherFrame = true
					connection = v47.InputBegan:Connect(function(N)
						if N.UserInputType == Enum.UserInputType.MouseButton1 or N.UserInputType == Enum.UserInputType.Touch then
							if not grossHubUIV2:IsMouseOverFrame(t11.BlockRoot) and not grossHubUIV2:IsMouseOverFrame(Frame) then
								if connection then
									connection:Disconnect()
									connection = nil
								end

								grossHubUIV2.IsMosueOverOtherFrame = false
								t11.SetFrameRender(false)
							end
						end
					end)
				end)
				t11.IsMatch = function(h)
					if typeof(v295.Default) == "table" then
						if v295.Default[h] or table.find(v295.Default, h) then
							return true
						end
					end

					if v295.Default == h then
						return true
					end
				end
				t11.Generate = function()
					local next_ = next
					local children, v313 = t11.RootItem:GetChildren()

					for _, v in next_, children, v313 do
						if v:IsA("Frame") then
							v:Destroy()
						end
					end

					for _, v in next, t11.Signals, nil do
						v:Disconnect()
					end

					table.clear(t11.Signals)
					table.clear(t11.Refuse)

					local u318

					for _, v in next, v295.Values, nil do
						local Frame3 = instanceNew("Frame")
						local TextLabel3 = instanceNew("TextLabel")
						local UICorner3 = instanceNew("UICorner")

						Frame3.Name = grossHubUIV2.RandomString()
						Frame3.Parent = t11.RootItem
						Frame3.BackgroundColor3 = Color3.fromRGB(29, 31, 38)
						Frame3.BackgroundTransparency = 1
						Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
						Frame3.BorderSizePixel = 0
						Frame3.Size = UDim2.new(1, 0, 0, 25)
						Frame3.ZIndex = ZIndex + 1258
						TextLabel3.Name = grossHubUIV2.RandomString()
						TextLabel3.Parent = Frame3
						TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel3.BackgroundTransparency = 1
						TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel3.BorderSizePixel = 0
						TextLabel3.Position = UDim2.new(0, 15, 0, 4)
						TextLabel3.Size = UDim2.new(0, 1, 0, 15)
						TextLabel3.ZIndex = ZIndex + 1258
						TextLabel3.Font = Enum.Font.GothamMedium
						TextLabel3.Text = tostring(v)
						TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel3.TextSize = 13
						TextLabel3.TextTransparency = 0.2
						TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
						UICorner3.CornerRadius = UDim.new(0, 10)
						UICorner3.Parent = Frame3
						t11.ExtentSize = math.max(t11.ExtentSize, v48:GetTextSize(TextLabel3.Text, TextLabel3.TextSize, TextLabel3.Font, Vector2.new(math.huge, math.huge)).X)

						local v324
						local v325

						if v295.Multi then
							local TextLabel4 = instanceNew("TextLabel")

							TextLabel4.Parent = Frame3
							TextLabel4.AnchorPoint = Vector2.new(0, 0.5)
							TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel4.BackgroundTransparency = 1
							TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
							TextLabel4.BorderSizePixel = 0
							TextLabel4.Position = UDim2.new(0, 5, 0.5, 0)
							TextLabel4.Size = UDim2.new(0, 20, 0, 20)
							TextLabel4.ZIndex = ZIndex + 1259
							TextLabel4.FontFace = grossHubUIV2.BuiltInBold
							TextLabel4.Text = "check"
							TextLabel4.TextColor3 = Color3.fromRGB(223, 223, 223)
							TextLabel4.TextSize = 18
							TextLabel4.TextTransparency = 1
							TextLabel4.TextWrapped = true
							v324 = TextLabel4
							v325 = function()
								if t11.IsMatch(v) then
									grossHubUIV2.PlayAnimate(TextLabel3, tweenInfo3, { TextTransparency = 0.200, Position = UDim2.new(0, 30, 0, 4) })
									grossHubUIV2.PlayAnimate(TextLabel4, vs, { TextTransparency = 0.250 })
									u318 = TextLabel3
								else
									grossHubUIV2.PlayAnimate(TextLabel4, tweenInfo2, { TextTransparency = 1 })
									grossHubUIV2.PlayAnimate(TextLabel3, tweenInfo3, { TextTransparency = 0.5, Position = UDim2.new(0, 15, 0, 4) })
								end
							end
						else
							v325 = function()
								if t11.IsMatch(v) then
									grossHubUIV2.PlayAnimate(TextLabel3, tweenInfo2, { TextTransparency = 0.200 })
									u318 = TextLabel3
								else
									grossHubUIV2.PlayAnimate(TextLabel3, tweenInfo2, { TextTransparency = 0.5 })
								end
							end
						end

						v325()
						table.insert(t11.Refuse, v325)
						table.insert(t11.Signals, Frame3.MouseEnter:Connect(function()
							grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 0.1 })
						end))
						table.insert(t11.Signals, Frame3.MouseLeave:Connect(function()
							grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 1 })
						end))
						table.insert(t11.Signals, t11.OpenSignal:Connect(function(h)
							if h then
								v325()
							else
								grossHubUIV2.PlayAnimate(TextLabel3, tweenInfo2, { TextTransparency = 1 })

								if v324 then
									grossHubUIV2.PlayAnimate(v324, tweenInfo2, { TextTransparency = 1 })
								end
							end
						end))

						if v295.Multi then
							local _, v328 = grossHubUIV2:CreateInput(Frame3, function()
								v295.Default[v] = not v295.Default[v]
								v325()
								TextLabel2.Text = grossHubUIV2.ParseDropdown(v295.Default)
								v295.Callback(v295.Default)
							end)

							table.insert(t11.Signals, v328)
						else
							local _, v330 = grossHubUIV2:CreateInput(Frame3, function()
								v295.Default = v

								for h, h in next, t11.Refuse do
									task.spawn(h)
								end

								TextLabel2.Text = grossHubUIV2.ParseDropdown(v295.Default)
								v295.Callback(v295.Default)
							end)

							table.insert(t11.Signals, v330)
						end
					end
				end
				t11:Generate()
				t11.GetValue = function()
					return v295.Default
				end
				t11.SetValue = function(p74, p75)
					v295.Default = p75
					TextLabel2.Text = grossHubUIV2.ParseDropdown(v295.Default)

					for _, v in next, t11.Refuse, nil do
						task.spawn(v)
					end

					v295.Callback(v295.Default)
				end
				t11.SetValues = function(p76, p77)
					v295.Values = p77

					if not v295.AutoUpdate then
						t11:Generate()
					end
				end

				if v295.Flag then
					grossHubUIV2.Flags[v295.Flag] = t11
				end

				return t11
			end
		}
	end
	grossHubUIV2.ProcessDropdown = function(h)
		if typeof(h) == "table" then
			local _ = {}

			for Q, n in next, h do
				if typeof(n) == "boolean" and typeof(Q) ~= "number" then
					_[Q] = n
				else
					_[n] = true
				end
			end

			return _
		else
			return h
		end
	end
	grossHubUIV2.ParseDropdown = function(h)
		if not h then
			return "Select"
		end

		local r

		if typeof(h) == "table" then
			if #h > 0 then
				local L = {}

				for X, X in next, h do
					table.insert(L, tostring(X))
				end

				r = table.concat(L, " , ")
				table.clear(L)
			else
				local L = {}

				for X, b in next, h do
					if b == true then
						table.insert(L, tostring(X))
					end
				end

				r = table.concat(L, " , ")
				table.clear(L)

				if not r:byte() then
					r = "Select"
				end
			end
		else
			r = tostring(h or "Select")
		end

		return r
	end
	grossHubUIV2.ParseInput = function(p78, p79, p80)
		if not p79 then
			if p80 then
			end

			return ""
		end

		if not p80 then
			return p79
		end

		local v345 = string.gsub(tostring(p79), "[^0-9.%-]", "")

		if tonumber(v345) then
			return tonumber(v345)
		end

		return nil
	end
	grossHubUIV2.CreateToolTips = function(p81, p82, p83, p84)
		local Frame = instanceNew("Frame")
		local UICorner = instanceNew("UICorner")
		local UIStroke = instanceNew("UIStroke")
		local TextLabel = instanceNew("TextLabel")
		local TextLabel2 = instanceNew("TextLabel")
		local v351 = grossHubUIV2:CreateShadow(Frame)

		Frame.Name = grossHubUIV2.RandomString()
		Frame.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
		Frame.BackgroundTransparency = 0.075
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.ClipsDescendants = true
		Frame.Position = UDim2.new(255, 255, 255, 255)
		Frame.Size = UDim2.new(0, 0, 0, 0)
		Frame.ZIndex = 130
		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = Frame
		UIStroke.Transparency = 0.65
		UIStroke.Color = Color3.fromRGB(45, 48, 58)
		UIStroke.Parent = Frame
		TextLabel.Name = grossHubUIV2.RandomString()
		TextLabel.Parent = Frame
		TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundTransparency = 1
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0
		TextLabel.Position = UDim2.new(0, 15, 0, 5)
		TextLabel.Size = UDim2.new(0, 1, 0, 20)
		TextLabel.ZIndex = 132
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.Text = p83
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.TextSize = 15
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.Name = grossHubUIV2.RandomString()
		TextLabel2.Parent = Frame
		TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel2.BorderSizePixel = 0
		TextLabel2.Position = UDim2.new(0, 15, 0, 30)
		TextLabel2.Size = UDim2.new(0, 1, 0, 15)
		TextLabel2.ZIndex = 132
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.Text = p84
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.TextSize = 12
		TextLabel2.TextTransparency = 0.65
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.TextYAlignment = Enum.TextYAlignment.Top

		local t12 = {
			Update = function()
				local h = v48:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(Infinity, Infinity))
				local Q = v48:GetTextSize(TextLabel2.Text, TextLabel2.TextSize, TextLabel2.Font, Vector2.new(Infinity, Infinity))
				local _ = math.max(h.X, Q.X) + 65
				local O = h.Y + Q.Y + 30

				grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { Size = UDim2.new(0, _, 0, O) })
			end
		}

		grossHubUIV2:AddSignal(Frame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
			if Frame.BackgroundTransparency > 0.9 then
				Frame.Visible = false
				Frame.Parent = nil
			else
				Frame.Visible = true

				if grossHubUIV2.Global3DRenderMode then
					Frame.Parent = grossHubUIV2.GlobalSurfaceGui
				else
					Frame.Parent = grossHubUIV2.ScreenGui
				end
			end
		end))
		t12.SetRender = function(h)
			if h then
				Frame.Position = UDim2.fromOffset(p82.AbsolutePosition.X + p82.AbsoluteSize.X, p82.AbsolutePosition.Y + (p82.AbsoluteSize.Y + 25))
				grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0.075 })
				grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
				grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0 })
				grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.650 })
				t12.Update()
				v351:Render(true)
			else
				grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
				grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
				grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
				grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 1 })
				v351:Render(false)
			end
		end
		t12.SetRender(false)
		t12.Update()

		local thread

		grossHubUIV2:AddSignal(p82.MouseEnter:Connect(function()
			if thread then
				task.cancel(thread)
				thread = nil
			end

			thread = task.delay(1, t12.SetRender, true)
		end))
		grossHubUIV2:AddSignal(p82.MouseLeave:Connect(function()
			if thread then
				task.cancel(thread)
				thread = nil
			end

			t12.SetRender(false)
			t12.Update()
		end))

		return t12
	end
	grossHubUIV2.RegisiterItem = function(p85, p86, p87)
		local ZIndex = p86.ZIndex

		return {
			AddLabel = function(p88, p89, p90)
				local Frame = instanceNew("Frame")
				local TextLabel = instanceNew("TextLabel")
				local Frame2 = instanceNew("Frame")
				local Frame3 = instanceNew("Frame")
				local UIListLayout = instanceNew("UIListLayout")
				local UICorner = instanceNew("UICorner")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p86
				Frame.BackgroundColor3 = Color3.fromRGB(25, 27, 33)
				Frame.BackgroundTransparency = 1
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.Size = UDim2.new(1, 0, 0, 30)
				Frame.ZIndex = ZIndex + 8
				grossHubUIV2:AddQuery(Frame, p89)
				TextLabel.Name = grossHubUIV2.RandomString()
				TextLabel.Parent = Frame
				TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.BackgroundTransparency = 1
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.Position = UDim2.new(0, 11, 0, 6)
				TextLabel.Size = UDim2.new(0, 1, 0, 15)
				TextLabel.ZIndex = ZIndex + 9
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.Text = p89
				TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.TextSize = 13
				TextLabel.TextTransparency = 0.35
				TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				Frame2.Name = grossHubUIV2.RandomString()
				Frame2.Parent = Frame
				Frame2.AnchorPoint = Vector2.new(0.5, 1)
				Frame2.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
				Frame2.BackgroundTransparency = 0.65
				Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame2.BorderSizePixel = 0
				Frame2.Position = UDim2.new(0.5, 0, 1, 0)
				Frame2.Size = UDim2.new(1, -20, 0, 1)
				Frame2.ZIndex = ZIndex + 11
				Frame3.Name = grossHubUIV2.RandomString()
				Frame3.Parent = Frame
				Frame3.AnchorPoint = Vector2.new(1, 0)
				Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame3.BackgroundTransparency = 1
				Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame3.BorderSizePixel = 0
				Frame3.Position = UDim2.new(1, -11, 0, 2)
				Frame3.Size = UDim2.new(1, -20, 0, 25)
				Frame3.ZIndex = ZIndex + 12
				UIListLayout.Parent = Frame3
				UIListLayout.FillDirection = Enum.FillDirection.Horizontal
				UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
				UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
				UIListLayout.Padding = UDim.new(0, 5)
				UICorner.CornerRadius = UDim.new(0, 10)
				UICorner.Parent = Frame

				local u365

				local function v366()
					if p90 or not Frame.Parent then
						return
					end

					local h = Frame.AbsoluteSize.X

					if h <= 1 then
						return
					end

					local n = v48:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(Infinity, 15)).X
					local L = UIListLayout.AbsoluteContentSize.X
					local O = L > 0 and (n + L + 27 > h)

					if u365 ~= O then
						u365 = O

						if O then
							Frame.Size = UDim2.new(1, 0, 0, 52)
							TextLabel.Position = UDim2.new(0, 11, 0, 5)
							Frame3.Position = UDim2.new(1, -11.0, 0, 24)
							Frame3.Size = UDim2.new(1, -22.0, 0, 25)
						else
							Frame.Size = UDim2.new(1, 0, 0, 30)
							TextLabel.Position = UDim2.new(0, 11, 0, 6)
							Frame3.Position = UDim2.new(1, -11.0, 0, 2)
							Frame3.Size = UDim2.new(1, -20.0, 0, 25)
						end
					end

					if O then
						TextLabel.Size = UDim2.new(1, -22.0, 0, 15)
					else
						TextLabel.Size = UDim2.fromOffset(math.max(8, h - L - 27), 15)
					end
				end

				grossHubUIV2:AddSignal(Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(v366))
				grossHubUIV2:AddSignal(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v366))
				task.defer(v366)

				local function v371()
					local N = v48:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(Infinity, Infinity))

					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { Size = UDim2.new(1, 0, 0, N.Y + 13) })
					TextLabel.Size = UDim2.new(1, -35.0, 1, 0)
					TextLabel.TextYAlignment = Enum.TextYAlignment.Top
				end

				if p90 then
					v371()
				end

				local v373 = grossHubUIV2:RegisiterHandler(Frame3, p87)

				v373.Root = Frame
				v373.SetRender = function(h)
					if h then
						grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.35 })
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 0.650 })
					else
						grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 1 })
					end
				end
				v373.SetVisible = function(p91, p92)
					Frame.Visible = p92
				end
				grossHubUIV2:AddSignal(Frame.MouseEnter:Connect(function()
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0.35 })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.25 })
				end))
				grossHubUIV2:AddSignal(Frame.MouseLeave:Connect(function()
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.35 })
				end))
				v373.SetText = function(p93, p94)
					local Text = TextLabel.Text

					TextLabel.Text = p94

					if p90 and Text ~= p94 then
						v371()
					end
				end
				v373.ToolTip = function(p95, p96)
					v373.ToolTip = grossHubUIV2:CreateToolTips(Frame, p89, p96)

					return v373
				end
				v373.SetRender(p87:GetValue())
				p87:Connect(v373.SetRender)

				return v373
			end,
			AddButton = function(p97, p98)
				local v375 = grossHubUIV2:ProcessParams(p98, {
					Icon = "chevron-large-left",
					Name = "Button",
					Callback = callback,
					ToolTip = nil
				})
				local Frame = instanceNew("Frame")
				local TextLabel = instanceNew("TextLabel")
				local Frame2 = instanceNew("Frame")
				local UICorner = instanceNew("UICorner")
				local TextLabel2 = instanceNew("TextLabel")

				grossHubUIV2:AddQuery(Frame, v375.Name)
				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p86
				Frame.BackgroundColor3 = Color3.fromRGB(25, 27, 33)
				Frame.BackgroundTransparency = 1
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.Size = UDim2.new(1, 0, 0, 30)
				Frame.ZIndex = ZIndex + 8
				TextLabel.Name = grossHubUIV2.RandomString()
				TextLabel.Parent = Frame
				TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.BackgroundTransparency = 1
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.Position = UDim2.new(0, 35, 0, 6)
				TextLabel.Size = UDim2.new(0, 1, 0, 15)
				TextLabel.ZIndex = ZIndex + 9
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.Text = v375.Name
				TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.TextSize = 13
				TextLabel.TextTransparency = 0.2
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				Frame2.Name = grossHubUIV2.RandomString()
				Frame2.Parent = Frame
				Frame2.AnchorPoint = Vector2.new(0.5, 1)
				Frame2.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
				Frame2.BackgroundTransparency = 0.65
				Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame2.BorderSizePixel = 0
				Frame2.Position = UDim2.new(0.5, 0, 1, 0)
				Frame2.Size = UDim2.new(1, -20, 0, 1)
				Frame2.ZIndex = ZIndex + 11
				UICorner.CornerRadius = UDim.new(0, 10)
				UICorner.Parent = Frame
				TextLabel2.Name = grossHubUIV2.RandomString()
				TextLabel2.Parent = Frame
				TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel2.BorderSizePixel = 0
				TextLabel2.Position = UDim2.new(0, 11, 0, 5)
				TextLabel2.Size = UDim2.new(0, 18, 0, 18)
				TextLabel2.ZIndex = ZIndex + 9
				TextLabel2.FontFace = grossHubUIV2.BuiltInBold
				TextLabel2.Text = v375.Icon
				TextLabel2.TextColor3 = Color3.fromRGB(223, 223, 223)
				TextLabel2.TextSize = 16
				TextLabel2.TextTransparency = 0.25
				TextLabel2.TextWrapped = true

				local t13 = {
					SetText = function(p99, p100)
						TextLabel.Text = p100
					end,
					SetIcon = function(p101, p102)
						TextLabel2.Text = p102
					end
				}
				local v382 = grossHubUIV2:CreateInput(Frame, function()
					v375.Callback()
				end)

				grossHubUIV2:AddSignal(v382.MouseEnter:Connect(function()
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 0.35 })
				end))
				grossHubUIV2:AddSignal(v382.MouseLeave:Connect(function()
					grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
				end))
				t13.SetRender = function(h)
					if h then
						grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.200 })
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 0.650 })
						grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.250 })
					else
						grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
						grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 1 })
					end
				end

				if v375.ToolTip then
					t13.ToolTip = grossHubUIV2:CreateToolTips(Frame, v375.Name, v375.ToolTip)
				end

				t13.SetRender(p87:GetValue())
				p87:Connect(t13.SetRender)
				t13.Root = Frame
				t13.Label = TextLabel
				t13.Icon = TextLabel2

				return t13
			end,
			AddUserFrame = function(p103, p104, p105, p106)
				local Frame = instanceNew("Frame")
				local TextLabel = instanceNew("TextLabel")
				local Frame2 = instanceNew("Frame")
				local UICorner = instanceNew("UICorner")
				local ImageLabel = instanceNew("ImageLabel")
				local UICorner2 = instanceNew("UICorner")
				local TextLabel2 = instanceNew("TextLabel")

				Frame.Name = grossHubUIV2.RandomString()
				Frame.Parent = p86
				Frame.BackgroundColor3 = Color3.fromRGB(25, 27, 33)
				Frame.BackgroundTransparency = 1
				Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame.BorderSizePixel = 0
				Frame.Size = UDim2.new(1, 0, 0, 60)
				Frame.ZIndex = ZIndex + 8
				TextLabel.Name = grossHubUIV2.RandomString()
				TextLabel.Parent = Frame
				TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.BackgroundTransparency = 1
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.Position = UDim2.new(0, 65, 0, 10)
				TextLabel.Size = UDim2.new(1, -35, 0, 15)
				TextLabel.ZIndex = ZIndex + 9
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.Text = p104 or "User"
				TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.TextSize = 13
				TextLabel.TextTransparency = 0.2
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				Frame2.Name = grossHubUIV2.RandomString()
				Frame2.Parent = Frame
				Frame2.AnchorPoint = Vector2.new(0.5, 1)
				Frame2.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
				Frame2.BackgroundTransparency = 0.65
				Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame2.BorderSizePixel = 0
				Frame2.Position = UDim2.new(0.5, 0, 1, 0)
				Frame2.Size = UDim2.new(1, -20, 0, 1)
				Frame2.ZIndex = ZIndex + 11
				UICorner.CornerRadius = UDim.new(0, 10)
				UICorner.Parent = Frame
				ImageLabel.Name = grossHubUIV2.RandomString()
				ImageLabel.Parent = Frame
				ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel.BackgroundTransparency = 1
				ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel.BorderSizePixel = 0
				ImageLabel.Position = UDim2.new(0, 10, 0, 5)
				ImageLabel.Size = UDim2.new(0, 45, 0, 45)
				ImageLabel.ZIndex = ZIndex + 9
				ImageLabel.Image = p105 or "rbxasset://textures/ui/clb_robux_20@3x.png"
				UICorner2.CornerRadius = UDim.new(1, 0)
				UICorner2.Parent = ImageLabel
				TextLabel2.Name = grossHubUIV2.RandomString()
				TextLabel2.Parent = Frame
				TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel2.BorderSizePixel = 0
				TextLabel2.Position = UDim2.new(0, 65, 0, 25)
				TextLabel2.Size = UDim2.new(1, -35, 0, 15)
				TextLabel2.ZIndex = ZIndex + 9
				TextLabel2.Font = Enum.Font.GothamMedium
				TextLabel2.Text = tostring(p106 or "Never")
				TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel2.TextSize = 13
				TextLabel2.TextTransparency = 0.2
				TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
				grossHubUIV2:SetMemberStatusLabel(TextLabel2, p106)

				local t14 = {
					SetRender = function(h)
						if h then
							grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.200 })
							grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 0.650 })
							grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { ImageTransparency = 0 })
							grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.200 })
						else
							grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
							grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 1 })
							grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { ImageTransparency = 1 })
							grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 1 })
						end
					end
				}

				t14.SetRender(p87:GetValue())
				p87:Connect(t14.SetRender)
				t14.SetUsername = function(p107, p108)
					TextLabel.Text = p108 or "User"
				end
				t14.SetProfile = function(p109, p110)
					ImageLabel.Image = p110 or "rbxasset://textures/ui/clb_robux_20@3x.png"
				end
				t14.SetExpires = function(p111, p112)
					grossHubUIV2:SetMemberStatusLabel(TextLabel2, p112)
				end

				return t14
			end
		}
	end
end

grossHubUIV2.CreateWindow = function(p113, p114)
	local v391 = grossHubUIV2:ProcessParams(p114, {
		Logo = grossHubUIV2.GrossHubIcon,
		TitleImage = grossHubUIV2.GrossHubWordmark,
		Name = "Gross Hub",
		Content = "Ui Library V2",
		Size = UDim2.new(0, 640, 0, 480),
		ConfigFolder = grossHubUIV2.ConfigNamespace,
		Enable3DRenderer = false,
		Keybind = "Insert",
		Responsive = true
	})
	local t15 = {
		Logo = grossHubUIV2:ResolveImage(v391.Logo, "window-icon.png", grossHubUIV2.GrossHubIcon),
		TitleImage = grossHubUIV2:ResolveImage(v391.TitleImage, "window-wordmark.png", grossHubUIV2.GrossHubWordmark),
		Name = v391.Name,
		Content = v391.Content,
		Size = v391.Size,
		BaseSize = v391.Size,
		ConfigFolder = v391.ConfigFolder,
		Signal = grossHubUIV2:CreateSignal(true),
		Tabs = {},
		CurrentTab = 1,
		Keybind = v391.Keybind,
		Responsive = v391.Responsive ~= false,
		Enable3DRenderer = v391.Enable3DRenderer
	}

	grossHubUIV2.GlobalLogo = t15.Logo

	local v393 = grossHubUIV2:CreateLogger()

	if grossHubUIV2.ConfigSupported and not isfolder(t15.ConfigFolder) then
		grossHubUIV2:EnsureFolder(t15.ConfigFolder)
	end

	local Frame = instanceNew("Frame")
	local UICorner = instanceNew("UICorner")
	local Frame2 = instanceNew("Frame")
	local Frame3 = instanceNew("Frame")
	local ImageLabel = instanceNew("ImageLabel")
	local UICorner2 = instanceNew("UICorner")
	local TextLabel = instanceNew("TextLabel")
	local ImageLabel2 = instanceNew("ImageLabel")
	local TextLabel2 = instanceNew("TextLabel")
	local TextLabel3 = instanceNew("TextLabel")
	local Frame4 = instanceNew("Frame")
	local ScrollingFrame = instanceNew("ScrollingFrame")
	local UIListLayout = instanceNew("UIListLayout")
	local Frame5 = instanceNew("Frame")
	local ImageLabel3 = instanceNew("ImageLabel")
	local UICorner3 = instanceNew("UICorner")
	local TextLabel4 = instanceNew("TextLabel")
	local TextLabel5 = instanceNew("TextLabel")
	local Frame6 = instanceNew("Frame")
	local TextLabel6 = instanceNew("TextLabel")
	local Frame7 = instanceNew("Frame")
	local UIStroke = instanceNew("UIStroke")
	local UICorner4 = instanceNew("UICorner")
	local Frame8 = instanceNew("Frame")
	local Frame9 = instanceNew("Frame")
	local Frame10 = instanceNew("Frame")
	local UIStroke2 = instanceNew("UIStroke")
	local UICorner5 = instanceNew("UICorner")
	local TextLabel7 = instanceNew("TextLabel")
	local Frame11 = instanceNew("Frame")
	local TextLabel8 = instanceNew("TextLabel")
	local TextLabel9 = instanceNew("TextLabel")
	local Frame12 = instanceNew("Frame")
	local TextLabel10 = instanceNew("TextLabel")
	local TextBox = instanceNew("TextBox")
	local Frame13 = instanceNew("Frame")

	Frame.Name = grossHubUIV2.RandomString()
	Frame.Parent = grossHubUIV2.ScreenGui
	Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame.BackgroundColor3 = Color3.fromRGB(8, 8, 13)
	Frame.BackgroundTransparency = 0.055
	Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.ClipsDescendants = true
	Frame.Position = UDim2.new(255, 0, 255, 0)
	Frame.Size = t15.Size
	Frame.Active = true

	if not grossHubUIV2.EnabledBlur then
		Frame.BackgroundTransparency = 0.0255
	end

	local function v430()
		if t15.__3DRender then
			if Frame.BackgroundTransparency > 0.9 then
				Frame.Visible = false
				Frame.Parent = nil
			else
				Frame.Visible = true
				grossHubUIV2.PlayAnimate(Frame, tweenInfo3, { Position = UDim2.fromScale(0.5, 0.5) })
				Frame.Parent = t15.SurfaceGui
			end
		else
			if Frame.BackgroundTransparency > 0.9 then
				Frame.Visible = false
				Frame.Parent = nil
			else
				Frame.Visible = true
				Frame.Parent = grossHubUIV2.ScreenGui
			end
		end
	end

	grossHubUIV2:AddSignal(Frame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(v430))
	t15.SetRender = function(h, h)
		if h then
			grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = (grossHubUIV2.EnabledBlur and 0.055) or 0.0255, Size = t15.Size })
			grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { ImageTransparency = 0 })
			grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0 })
			grossHubUIV2.PlayAnimate(ImageLabel2, tweenInfo2, { ImageTransparency = 0 })
			grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.650 })
			grossHubUIV2.PlayAnimate(TextLabel3, tweenInfo2, { TextTransparency = 0.050 })
			grossHubUIV2.PlayAnimate(Frame4, tweenInfo2, { BackgroundTransparency = 0.650 })
			grossHubUIV2.PlayAnimate(ImageLabel3, tweenInfo2, { ImageTransparency = 0 })
			grossHubUIV2.PlayAnimate(TextLabel4, tweenInfo2, { TextTransparency = 0 })
			grossHubUIV2.PlayAnimate(TextLabel5, tweenInfo2, { TextTransparency = 0.120 })
			grossHubUIV2.PlayAnimate(Frame6, tweenInfo2, { BackgroundTransparency = 0.650 })
			grossHubUIV2.PlayAnimate(TextLabel6, tweenInfo2, { TextTransparency = 0.5 })
			grossHubUIV2.PlayAnimate(Frame7, tweenInfo2, { BackgroundTransparency = 0.600 })
			grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
			grossHubUIV2.PlayAnimate(Frame9, tweenInfo2, { BackgroundTransparency = 0.650 })
			grossHubUIV2.PlayAnimate(Frame10, tweenInfo2, { BackgroundTransparency = 0.750 })
			grossHubUIV2.PlayAnimate(UIStroke2, tweenInfo2, { Transparency = 0.650 })
			grossHubUIV2.PlayAnimate(TextLabel7, tweenInfo2, { TextTransparency = 0.250 })
			grossHubUIV2.PlayAnimate(Frame11, tweenInfo2, { BackgroundTransparency = 0.650 })
			grossHubUIV2.PlayAnimate(TextLabel8, tweenInfo2, { TextTransparency = 0.350 })
			grossHubUIV2.PlayAnimate(TextLabel9, tweenInfo2, { TextTransparency = 0.250 })
			grossHubUIV2.PlayAnimate(TextLabel10, tweenInfo2, { TextTransparency = 0.250 })
			grossHubUIV2.PlayAnimate(TextBox, tweenInfo2, { TextTransparency = 0.350 })
			t15.Shadow:Render(true)
		else
			grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { BackgroundTransparency = 1, Size = t15.Size + UDim2.fromOffset(-15.0, -15.0) })
			grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { ImageTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(ImageLabel2, tweenInfo2, { ImageTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel3, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(Frame4, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(ImageLabel3, tweenInfo2, { ImageTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel4, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel5, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(Frame6, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel6, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(Frame7, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
			grossHubUIV2.PlayAnimate(Frame9, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(Frame10, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(UIStroke2, tweenInfo2, { Transparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel7, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(Frame11, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel8, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel9, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel10, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextBox, tweenInfo2, { TextTransparency = 1 })
			t15.Shadow:Render(false)
		end
	end
	t15.Shadow = grossHubUIV2:CreateShadow(Frame)
	t15.Shadow:Render(false)
	task.delay(0.25, function()
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		t15:SetRender(t15.Signal:GetValue())
		grossHubUIV2:AddSignal(t15.Signal:Connect(function(...)
			t15:SetRender(...)
		end))
	end)

	if grossHubUIV2.EnabledBlur then
		grossHubUIV2:CreateBlurModule(Frame, t15.Signal)
	end

	local Frame14 = instanceNew("Frame")

	Frame14.Parent = Frame
	Frame14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame14.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame14.BorderSizePixel = 0
	Frame14.Size = UDim2.new(1, 0, 0, 50)
	Frame14.ZIndex = 7
	Frame14.BackgroundTransparency = 1
	grossHubUIV2.Drag(Frame14, Frame, 0.15)
	UICorner.Parent = Frame
	Frame2.Name = grossHubUIV2.RandomString()
	Frame2.Parent = Frame
	Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame2.BackgroundTransparency = 1
	Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame2.BorderSizePixel = 0
	Frame2.Size = UDim2.new(0, 175, 1, 0)
	Frame3.Name = grossHubUIV2.RandomString()
	Frame3.Parent = Frame2
	Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame3.BackgroundTransparency = 1
	Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame3.BorderSizePixel = 0
	Frame3.Size = UDim2.new(1, 0, 0, 50)
	Frame3.ZIndex = 7
	ImageLabel.Name = grossHubUIV2.RandomString()
	ImageLabel.Parent = Frame3
	ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel.BackgroundTransparency = 1
	ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ImageLabel.BorderSizePixel = 0
	ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel.Size = UDim2.fromOffset(0, 0)
	ImageLabel.ZIndex = 7
	ImageLabel.Image = ""
	ImageLabel.ImageColor3 = grossHubUIV2.IconColor
	ImageLabel.ScaleType = Enum.ScaleType.Fit
	ImageLabel.Visible = false
	UICorner2.CornerRadius = UDim.new(0, 7)
	UICorner2.Parent = ImageLabel
	TextLabel.Name = grossHubUIV2.RandomString()
	TextLabel.Parent = Frame3
	TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.BackgroundTransparency = 1
	TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel.BorderSizePixel = 0
	TextLabel.AnchorPoint = Vector2.new(0.5, 0)
	TextLabel.Position = UDim2.new(0.5, 0, 0, 4)
	TextLabel.Size = UDim2.new(1, -20, 0, 25)
	TextLabel.ZIndex = 7
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = t15.TitleImage ~= "" and "" or t15.Name
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.TextSize = 18
	TextLabel.TextXAlignment = Enum.TextXAlignment.Center
	ImageLabel2.Name = "GrossHubWordmark"
	ImageLabel2.Parent = Frame3
	ImageLabel2.BackgroundTransparency = 1
	ImageLabel2.BorderSizePixel = 0
	ImageLabel2.AnchorPoint = Vector2.new(0.5, 0)
	ImageLabel2.Position = UDim2.new(0.5, 0, 0, 5)
	ImageLabel2.Size = UDim2.new(0, 96, 0, 23)
	ImageLabel2.ZIndex = 8
	ImageLabel2.Image = t15.TitleImage
	ImageLabel2.ImageColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel2.ScaleType = Enum.ScaleType.Fit
	TextLabel2.Name = grossHubUIV2.RandomString()
	TextLabel2.Parent = Frame3
	TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel2.BorderSizePixel = 0
	TextLabel2.AnchorPoint = Vector2.new(0, 0)
	TextLabel2.ZIndex = 7
	TextLabel2.Font = Enum.Font.GothamBold

	local v432 = tostring(t15.Content or "Ui Library V2")
	local v433 = string.match(v432, "%s+(V2)$")

	TextLabel2.Text = v433 and string.gsub(v432, "%s+V2$", "") or v432
	TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel2.TextSize = 9
	TextLabel2.TextTransparency = 0.65
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

	local X = v48:GetTextSize(TextLabel2.Text, TextLabel2.TextSize, TextLabel2.Font, Vector2.new(math.huge, 15)).X
	local X2 = v433 and v48:GetTextSize(v433, TextLabel2.TextSize, TextLabel2.Font, Vector2.new(math.huge, 15)).X or 0
	local v436 = v433 and 3 or 0
	local v437 = X + X2 + v436

	TextLabel2.Position = UDim2.new(0.5, -v437 / 2, 0, 27)
	TextLabel2.Size = UDim2.fromOffset(X, 15)
	TextLabel3.Name = "GrossHubVersionNeon"
	TextLabel3.Parent = Frame3
	TextLabel3.BackgroundTransparency = 1
	TextLabel3.BorderSizePixel = 0
	TextLabel3.Position = UDim2.new(0.5, -v437 / 2 + X + v436, 0, 27)
	TextLabel3.Size = UDim2.fromOffset(X2 + 2, 15)
	TextLabel3.ZIndex = 8
	TextLabel3.Font = Enum.Font.GothamBold
	TextLabel3.Text = v433 or ""
	TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel3.TextSize = 9
	TextLabel3.TextTransparency = 0.05
	TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel3.Visible = v433 ~= nil
	grossHubUIV2:ApplyVersionNeon(TextLabel3)
	Frame4.Name = grossHubUIV2.RandomString()
	Frame4.Parent = Frame3
	Frame4.AnchorPoint = Vector2.new(0.5, 1)
	Frame4.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
	Frame4.BackgroundTransparency = 0.65
	Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame4.BorderSizePixel = 0
	Frame4.Position = UDim2.new(0.5, 0, 1, 0)
	Frame4.Size = UDim2.new(1, -10, 0, 1)
	Frame4.ZIndex = 5
	ScrollingFrame.Name = grossHubUIV2.RandomString()
	ScrollingFrame.Parent = Frame2
	ScrollingFrame.Active = true
	ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0)
	ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.Position = UDim2.new(0.5, 0, 0, 60)
	ScrollingFrame.Size = UDim2.new(1, -10, 1, -115)
	ScrollingFrame.ZIndex = 7
	ScrollingFrame.ScrollBarThickness = 0
	UIListLayout.Parent = ScrollingFrame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 5)
	grossHubUIV2:AddSignal(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		ScrollingFrame.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y + 1)
	end))
	Frame5.Name = grossHubUIV2.RandomString()
	Frame5.Parent = Frame2
	Frame5.AnchorPoint = Vector2.new(0, 1)
	Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame5.BackgroundTransparency = 1
	Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame5.BorderSizePixel = 0
	Frame5.Position = UDim2.new(0, 0, 1, 0)
	Frame5.Size = UDim2.new(1, 0, 0, 50)
	Frame5.ZIndex = 7
	ImageLabel3.Name = grossHubUIV2.RandomString()
	ImageLabel3.Parent = Frame5
	ImageLabel3.AnchorPoint = Vector2.new(0, 0.5)
	ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel3.BackgroundTransparency = 1
	ImageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ImageLabel3.BorderSizePixel = 0
	ImageLabel3.Position = UDim2.new(0, 10, 0.5, 0)
	ImageLabel3.Size = UDim2.new(0, 35, 0, 35)
	ImageLabel3.ZIndex = 7
	ImageLabel3.Image = grossHubUIV2.UserProfile or ""
	UICorner3.CornerRadius = UDim.new(1, 0)
	UICorner3.Parent = ImageLabel3
	TextLabel4.Name = grossHubUIV2.RandomString()
	TextLabel4.Parent = Frame5
	TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel4.BackgroundTransparency = 1
	TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel4.BorderSizePixel = 0
	TextLabel4.Position = UDim2.new(0, 55, 0, 5)
	TextLabel4.Size = UDim2.new(0, 100, 0, 25)
	TextLabel4.ZIndex = 7
	TextLabel4.Font = Enum.Font.GothamBold
	TextLabel4.Text = ""
	TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel4.TextSize = 14
	TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel4.TextTruncate = Enum.TextTruncate.SplitWord
	TextLabel5.Name = grossHubUIV2.RandomString()
	TextLabel5.Parent = Frame5
	TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel5.BackgroundTransparency = 1
	TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel5.BorderSizePixel = 0
	TextLabel5.Position = UDim2.new(0, 55, 0, 25)
	TextLabel5.Size = UDim2.new(0, 200, 0, 15)
	TextLabel5.ZIndex = 7
	TextLabel5.Font = Enum.Font.GothamBold
	TextLabel5.Text = "Never"
	TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel5.TextSize = 10
	TextLabel5.TextTransparency = 0.12
	TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
	grossHubUIV2:SetMemberStatusLabel(TextLabel5, "Never")
	Frame6.Name = grossHubUIV2.RandomString()
	Frame6.Parent = Frame5
	Frame6.AnchorPoint = Vector2.new(0.5, 0)
	Frame6.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
	Frame6.BackgroundTransparency = 0.65
	Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame6.BorderSizePixel = 0
	Frame6.Position = UDim2.new(0.5, 0, 0, 0)
	Frame6.Size = UDim2.new(1, -10, 0, 1)
	Frame6.ZIndex = 5
	TextLabel6.Name = grossHubUIV2.RandomString()
	TextLabel6.Parent = Frame5
	TextLabel6.AnchorPoint = Vector2.new(1, 0.5)
	TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel6.BackgroundTransparency = 1
	TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel6.BorderSizePixel = 0
	TextLabel6.Position = UDim2.new(1, -7, 0.5, 0)
	TextLabel6.Size = UDim2.new(0, 25, 0, 25)
	TextLabel6.ZIndex = 7
	TextLabel6.FontFace = grossHubUIV2.BuiltInBold
	TextLabel6.Text = "chevron-large-right"
	TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel6.TextSize = 13
	TextLabel6.TextTransparency = 0.5
	grossHubUIV2:AddSignal(Frame5.MouseEnter:Connect(function()
		grossHubUIV2.PlayAnimate(TextLabel6, tweenInfo2, { TextTransparency = 0.25 })
	end))
	grossHubUIV2:AddSignal(Frame5.MouseLeave:Connect(function()
		grossHubUIV2.PlayAnimate(TextLabel6, tweenInfo2, { TextTransparency = 0.5 })
	end))
	Frame7.Name = grossHubUIV2.RandomString()
	Frame7.Parent = Frame
	Frame7.BackgroundColor3 = Color3.fromRGB(8, 8, 13)
	Frame7.BackgroundTransparency = 0.6
	Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame7.BorderSizePixel = 0
	Frame7.ClipsDescendants = true
	Frame7.Position = UDim2.new(0, 176, 0, 0)
	Frame7.Size = UDim2.new(1, -176, 1, 0)
	Frame7.ZIndex = 8
	UIStroke.Transparency = 0.65
	UIStroke.Color = Color3.fromRGB(45, 48, 58)
	UIStroke.Parent = Frame7
	UICorner4.CornerRadius = UDim.new(0, 13)
	UICorner4.Parent = Frame7
	Frame8.Name = grossHubUIV2.RandomString()
	Frame8.Parent = Frame7
	Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame8.BackgroundTransparency = 1
	Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame8.BorderSizePixel = 0
	Frame8.Size = UDim2.new(1, 0, 0, 50)
	Frame8.ZIndex = 9
	Frame9.Name = grossHubUIV2.RandomString()
	Frame9.Parent = Frame8
	Frame9.AnchorPoint = Vector2.new(0.5, 1)
	Frame9.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
	Frame9.BackgroundTransparency = 0.65
	Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame9.BorderSizePixel = 0
	Frame9.Position = UDim2.new(0.5, 0, 1, 0)
	Frame9.Size = UDim2.new(1, -10, 0, 1)
	Frame9.ZIndex = 9
	Frame10.Name = grossHubUIV2.RandomString()
	Frame10.Parent = Frame8
	Frame10.AnchorPoint = Vector2.new(0, 0.5)
	Frame10.BackgroundColor3 = Color3.fromRGB(13, 17, 22)
	Frame10.BackgroundTransparency = 0.75
	Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame10.BorderSizePixel = 0
	Frame10.Position = UDim2.new(0, 10, 0.5, 0)
	Frame10.Size = UDim2.new(0, 115, 0, 30)
	Frame10.ZIndex = 9
	UIStroke2.Transparency = 0.65
	UIStroke2.Color = Color3.fromRGB(45, 48, 58)
	UIStroke2.Parent = Frame10
	UICorner5.CornerRadius = UDim.new(0, 4)
	UICorner5.Parent = Frame10
	TextLabel7.Name = grossHubUIV2.RandomString()
	TextLabel7.Parent = Frame10
	TextLabel7.AnchorPoint = Vector2.new(0, 0.5)
	TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel7.BackgroundTransparency = 1
	TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel7.BorderSizePixel = 0
	TextLabel7.Position = UDim2.new(0, 2, 0.5, 0)
	TextLabel7.Size = UDim2.new(0, 25, 0, 25)
	TextLabel7.ZIndex = 9
	TextLabel7.FontFace = grossHubUIV2.BuiltInBold
	TextLabel7.Text = "floppy-disk"
	TextLabel7.TextColor3 = Color3.fromRGB(223, 223, 223)
	TextLabel7.TextSize = 16
	TextLabel7.TextTransparency = 0.25
	TextLabel7.TextWrapped = true
	Frame11.Name = grossHubUIV2.RandomString()
	Frame11.Parent = Frame10
	Frame11.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
	Frame11.BackgroundTransparency = 0.65
	Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame11.BorderSizePixel = 0
	Frame11.Position = UDim2.new(0, 30, 0, 0)
	Frame11.Size = UDim2.new(0, 1, 1, 0)
	TextLabel8.Name = grossHubUIV2.RandomString()
	TextLabel8.Parent = Frame10
	TextLabel8.AnchorPoint = Vector2.new(0, 0.5)
	TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel8.BackgroundTransparency = 1
	TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel8.BorderSizePixel = 0
	TextLabel8.Position = UDim2.new(0, 40, 0.5, 0)
	TextLabel8.Size = UDim2.new(1, -7, 0, 15)
	TextLabel8.ZIndex = 9
	TextLabel8.Font = Enum.Font.GothamMedium
	TextLabel8.Text = "Default"
	TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel8.TextSize = 12
	TextLabel8.TextTransparency = 0.35
	TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel9.Name = grossHubUIV2.RandomString()
	TextLabel9.Parent = Frame10
	TextLabel9.AnchorPoint = Vector2.new(1, 0.5)
	TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel9.BackgroundTransparency = 1
	TextLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel9.BorderSizePixel = 0
	TextLabel9.Position = UDim2.new(1, -2, 0.5, 0)
	TextLabel9.Size = UDim2.new(0, 25, 0, 25)
	TextLabel9.ZIndex = 9
	TextLabel9.FontFace = grossHubUIV2.BuiltInBold
	TextLabel9.Text = "chevron-small-down"
	TextLabel9.TextColor3 = Color3.fromRGB(223, 223, 223)
	TextLabel9.TextSize = 16
	TextLabel9.TextTransparency = 0.25
	TextLabel9.TextWrapped = true
	Frame12.Name = grossHubUIV2.RandomString()
	Frame12.Parent = Frame8
	Frame12.AnchorPoint = Vector2.new(1, 0.5)
	Frame12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame12.BackgroundTransparency = 1
	Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame12.BorderSizePixel = 0
	Frame12.ClipsDescendants = true
	Frame12.Position = UDim2.new(1, -86, 0.5, 0)
	Frame12.Size = UDim2.new(0, 30, 0, 30)
	Frame12.ZIndex = 12
	TextLabel10.Name = grossHubUIV2.RandomString()
	TextLabel10.Parent = Frame12
	TextLabel10.AnchorPoint = Vector2.new(0, 0.5)
	TextLabel10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel10.BackgroundTransparency = 1
	TextLabel10.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel10.BorderSizePixel = 0
	TextLabel10.Position = UDim2.new(0, 2, 0.5, 0)
	TextLabel10.Size = UDim2.new(0, 25, 0, 25)
	TextLabel10.ZIndex = 12
	TextLabel10.FontFace = grossHubUIV2.BuiltInBold
	TextLabel10.Text = "magnifying-glass"
	TextLabel10.TextColor3 = Color3.fromRGB(223, 223, 223)
	TextLabel10.TextSize = 14
	TextLabel10.TextTransparency = 0.45
	TextLabel10.TextWrapped = true
	TextBox.Name = grossHubUIV2.RandomString()
	TextBox.Parent = Frame12
	TextBox.AnchorPoint = Vector2.new(0, 0.5)
	TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextBox.BackgroundTransparency = 1
	TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextBox.BorderSizePixel = 0
	TextBox.Position = UDim2.new(0, 35, 0.5, 0)
	TextBox.Size = UDim2.new(1, -35, 0, 25)
	TextBox.ZIndex = 12
	TextBox.ClearTextOnFocus = false
	TextBox.Font = Enum.Font.GothamMedium
	TextBox.PlaceholderText = "Search"
	TextBox.Text = ""
	TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextBox.TextSize = 13
	TextBox.TextTransparency = 1
	TextBox.TextXAlignment = Enum.TextXAlignment.Left

	local DiscordButton = instanceNew("TextButton")
	DiscordButton.Name = "GrossHubDiscordButton"
	DiscordButton.Parent = Frame8
	DiscordButton.AnchorPoint = Vector2.new(1, 0.5)
	DiscordButton.BackgroundColor3 = Color3.fromRGB(13, 17, 22)
	DiscordButton.BackgroundTransparency = 1
	DiscordButton.BorderSizePixel = 0
	DiscordButton.Position = UDim2.new(1, -48, 0.5, 0)
	DiscordButton.Size = UDim2.fromOffset(30, 30)
	DiscordButton.AutoButtonColor = false
	DiscordButton.Text = ""
	DiscordButton.ZIndex = 12
	instanceNew("UICorner", DiscordButton).CornerRadius = UDim.new(0, 6)

	local DiscordIcon = instanceNew("TextLabel")
	DiscordIcon.Name = "DiscordIcon"
	DiscordIcon.Parent = DiscordButton
	DiscordIcon.BackgroundTransparency = 1
	DiscordIcon.Size = UDim2.fromScale(1, 1)
	DiscordIcon.FontFace = grossHubUIV2.BuiltInBold
	DiscordIcon.Text = "discord"
	DiscordIcon.TextColor3 = Color3.fromRGB(223, 223, 223)
	DiscordIcon.TextSize = 16
	DiscordIcon.TextTransparency = 0.25
	DiscordIcon.ZIndex = 13

	grossHubUIV2:AddSignal(DiscordButton.MouseEnter:Connect(function()
		DiscordIcon.TextColor3 = Color3.fromRGB(88, 101, 242)
		DiscordIcon.TextTransparency = 0
	end))
	grossHubUIV2:AddSignal(DiscordButton.MouseLeave:Connect(function()
		DiscordIcon.TextColor3 = Color3.fromRGB(223, 223, 223)
		DiscordIcon.TextTransparency = 0.25
	end))

	local CloseButton = instanceNew("ImageButton")
	CloseButton.Name = "GrossHubCloseButton"
	CloseButton.Parent = Frame8
	CloseButton.AnchorPoint = Vector2.new(1, 0.5)
	CloseButton.BackgroundColor3 = Color3.fromRGB(13, 17, 22)
	CloseButton.BackgroundTransparency = 1
	CloseButton.BorderSizePixel = 0
	CloseButton.Position = UDim2.new(1, -10, 0.5, 0)
	CloseButton.Size = UDim2.fromOffset(30, 30)
	CloseButton.AutoButtonColor = false
	CloseButton.Image = grossHubUIV2.GrossHubCloseIcon
	CloseButton.ImageColor3 = Color3.fromRGB(223, 223, 223)
	CloseButton.ImageTransparency = 0.25
	CloseButton.ScaleType = Enum.ScaleType.Fit
	CloseButton.ZIndex = 12
	instanceNew("UICorner", CloseButton).CornerRadius = UDim.new(0, 6)

	grossHubUIV2:AddSignal(CloseButton.MouseEnter:Connect(function()
		CloseButton.ImageColor3 = Color3.fromRGB(255, 90, 90)
		CloseButton.ImageTransparency = 0
	end))
	grossHubUIV2:AddSignal(CloseButton.MouseLeave:Connect(function()
		CloseButton.ImageColor3 = Color3.fromRGB(223, 223, 223)
		CloseButton.ImageTransparency = 0.25
	end))
	grossHubUIV2:AddSignal(CloseButton.Activated:Connect(function()
		t15:Destroy()
	end))

	Frame13.Name = grossHubUIV2.RandomString()
	Frame13.Parent = Frame7
	Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame13.BackgroundTransparency = 1
	Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame13.BorderSizePixel = 0
	Frame13.ClipsDescendants = true
	Frame13.Position = UDim2.new(0, 0, 0, 50)
	Frame13.Size = UDim2.new(1, 0, 1, -50)
	Frame13.ZIndex = 5
	t15.Searching = false

	local v438 = grossHubUIV2:CreateInput(TextLabel10, function()
		t15.Searching = not t15.Searching

		if t15.Searching then
			grossHubUIV2.PlayAnimate(Frame12, tweenInfo3, { Size = UDim2.new(0, 220, 0, 30) })
			grossHubUIV2.PlayAnimate(TextLabel10, tweenInfo2, { TextTransparency = 0.25 })
			grossHubUIV2.PlayAnimate(TextBox, tweenInfo3, { TextTransparency = 0.350 })
		else
			grossHubUIV2.PlayAnimate(Frame12, tweenInfo3, { Size = UDim2.new(0, 30, 0, 30) })
			grossHubUIV2.PlayAnimate(TextLabel10, tweenInfo2, { TextTransparency = 0.45 })
			grossHubUIV2.PlayAnimate(TextBox, tweenInfo2, { TextTransparency = 1 })
			TextBox.Text = ""
		end
	end)
	local now = tick()
	local thread
	local n2 = 0.2

	grossHubUIV2:AddSignal(TextBox:GetPropertyChangedSignal("Text"):Connect(function()
		if not TextBox.Text:byte() then
			for h, h in next, grossHubUIV2.NameRegisitry do
				h.Root.Visible = true
			end

			return
		end

		now = tick()

		if thread then
			task.cancel(thread)
			thread = nil
		end

		thread = task.delay(n2, function()
			if TextBox.Text:byte() and (tick() - now) > n2 then
				for h, h in next, grossHubUIV2.NameRegisitry do
					if string.find(string.lower(h.Idx), string.lower(TextBox.Text), 1, true) then
						h.Root.Visible = true
					else
						h.Root.Visible = false
					end
				end
			end
		end)
	end))
	grossHubUIV2:AddSignal(v438.MouseEnter:Connect(function()
		grossHubUIV2.PlayAnimate(TextLabel10, tweenInfo2, { TextTransparency = 0.25 })
	end))
	grossHubUIV2:AddSignal(v438.MouseLeave:Connect(function()
		if t15.Searching then
			grossHubUIV2.PlayAnimate(TextLabel10, tweenInfo2, { TextTransparency = 0.25 })
		else
			grossHubUIV2.PlayAnimate(TextLabel10, tweenInfo2, { TextTransparency = 0.45 })
		end
	end))

	if t15.Enable3DRenderer then
		local Part = instanceNew("Part")

		Part.Name = grossHubUIV2.RandomString()
		Part.Anchored = true
		Part.Transparency = 1
		Part.CanCollide = false
		Part.CanTouch = false
		Part.AudioCanCollide = false
		Part.CollisionGroup = grossHubUIV2.RandomString()
		Part.CFrame = CFrame.new(0, 0, 0)
		Part.Size = Vector3.zero

		local SurfaceGui = instanceNew("SurfaceGui")

		SurfaceGui.Parent = grossHubUIV2.ScreenGui
		SurfaceGui.Adornee = Part
		SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		SurfaceGui.AlwaysOnTop = true
		SurfaceGui.LightInfluence = 1
		SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
		SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		SurfaceGui.PixelsPerStud = 40
		t15.SurfaceGui = SurfaceGui
		grossHubUIV2.GlobalSurfaceGui = SurfaceGui

		local vector2 = Vector2.new(1920, 1380)

		t15.Load3DBlock = function()
			if not t15.Signal:GetValue() then
				local _, h = v61:WorldToViewportPoint(Part.Position)

				if h then
					grossHubUIV2.PlayAnimate(Part, tweenInfo3, { CFrame = v61.CFrame * CFrame.new(0, 0, -15.0) * CFrame.Angles(0, 3.141592653589793, 0) })
				end

				return
			end

			local h = Vector2.new(vector2.X + 5, vector2.Y * 1.35) / 25.0
			local L = h.Magnitude
			local h = L / 1.35

			Part.Parent = grossHubUIV2.BlurModuleParent or workspace
			grossHubUIV2.PlayAnimate(Part, tweenInfo3, { CFrame = (v61.CFrame * CFrame.new(0, 0, -25.0)) * CFrame.Angles(0, 3.141592653589793, 0) })
			Part.Size = Vector3.new(vector2.X / h, vector2.Y / h, 0)
		end
		t15.Set3DRender = function(p115, p116)
			t15.__3DRender = p116
			grossHubUIV2.Global3DRenderMode = p116

			if p116 then
				t15.Load3DBlock()
			else
				Part.Parent = nil
			end

			v430()
		end
	end

	local function addTabLabel(p117, p118)
		local TextLabel11 = instanceNew("TextLabel")
		local Frame15 = instanceNew("Frame")

		TextLabel11.Name = grossHubUIV2.RandomString()
		TextLabel11.Parent = ScrollingFrame
		TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel11.BackgroundTransparency = 1
		TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel11.BorderSizePixel = 0
		TextLabel11.Size = UDim2.new(1, -7, 0, 15)
		TextLabel11.ZIndex = 8
		TextLabel11.Font = Enum.Font.GothamMedium
		TextLabel11.Text = p118
		TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel11.TextSize = 11
		TextLabel11.TextTransparency = 0.5
		TextLabel11.TextXAlignment = Enum.TextXAlignment.Left

		local X3 = v48:GetTextSize(p118, TextLabel11.TextSize, TextLabel11.Font, Vector2.new(math.huge, 15)).X

		Frame15.Name = "TabDividerLine"
		Frame15.Parent = TextLabel11
		Frame15.AnchorPoint = Vector2.new(0, 0.5)
		Frame15.Position = UDim2.new(0, X3 + 8, 0.5, 0)
		Frame15.Size = UDim2.new(1, -(X3 + 18), 0, 1)
		Frame15.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
		Frame15.BackgroundTransparency = 0.65
		Frame15.BorderSizePixel = 0
		Frame15.ZIndex = 8

		local function v458(h)
			if h then
				grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 0.500 })
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 0.650 })
			else
				grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 1 })
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 1 })
			end
		end

		v458(t15.Signal:GetValue())

		return t15.Signal:Connect(v458)
	end

	t15.AddTabLabel = addTabLabel
	t15.AddTab = function(p119, p120)
		local v459 = grossHubUIV2:ProcessParams(p120, {
			Icon = "crosshairs",
			Name = "Tab",
			Type = "Double"
		})
		local t16 = {
			Signal = grossHubUIV2:CreateSignal(false),
			Sections = {}
		}
		local Frame15 = instanceNew("Frame")
		local UICorner6 = instanceNew("UICorner")
		local TextLabel11 = instanceNew("TextLabel")
		local TextLabel12 = instanceNew("TextLabel")

		t16.Idx = Frame15
		Frame15.Name = grossHubUIV2.RandomString()
		Frame15.Parent = ScrollingFrame
		Frame15.BackgroundColor3 = Color3.fromRGB(41, 45, 49)
		Frame15.BackgroundTransparency = 0.5
		Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame15.BorderSizePixel = 0
		Frame15.Size = UDim2.new(1, -1, 0, 30)
		Frame15.ZIndex = 8
		UICorner6.CornerRadius = UDim.new(0, 6)
		UICorner6.Parent = Frame15
		TextLabel11.Name = grossHubUIV2.RandomString()
		TextLabel11.Parent = Frame15
		TextLabel11.AnchorPoint = Vector2.new(0, 0.5)
		TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel11.BackgroundTransparency = 1
		TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel11.BorderSizePixel = 0
		TextLabel11.Position = UDim2.new(0, 2, 0.5, 0)
		TextLabel11.Size = UDim2.new(0, 25, 0, 25)
		TextLabel11.ZIndex = 9
		TextLabel11.FontFace = grossHubUIV2.BuiltInBold
		TextLabel11.Text = v459.Icon
		TextLabel11.TextColor3 = grossHubUIV2.AccentColor
		TextLabel11.TextSize = 16
		TextLabel11.TextWrapped = true
		TextLabel12.Name = grossHubUIV2.RandomString()
		TextLabel12.Parent = Frame15
		TextLabel12.AnchorPoint = Vector2.new(0, 0.5)
		TextLabel12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel12.BackgroundTransparency = 1
		TextLabel12.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel12.BorderSizePixel = 0
		TextLabel12.Position = UDim2.new(0, 30, 0.5, 0)
		TextLabel12.Size = UDim2.new(1, -7, 0, 15)
		TextLabel12.ZIndex = 9
		TextLabel12.Font = Enum.Font.GothamMedium
		TextLabel12.Text = v459.Name
		TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel12.TextSize = 12
		TextLabel12.TextXAlignment = Enum.TextXAlignment.Left

		local Frame16 = instanceNew("Frame")
		local ScrollingFrame2 = instanceNew("ScrollingFrame")
		local UIListLayout2 = instanceNew("UIListLayout")
		local ScrollingFrame3 = instanceNew("ScrollingFrame")
		local UIListLayout3 = instanceNew("UIListLayout")

		Frame16.Name = grossHubUIV2.RandomString()
		Frame16.Parent = Frame13
		Frame16.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame16.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame16.BackgroundTransparency = 1
		Frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame16.BorderSizePixel = 0
		Frame16.ClipsDescendants = true
		Frame16.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame16.Size = UDim2.new(1, 0, 1, 0)
		Frame16.Visible = true
		ScrollingFrame2.Name = grossHubUIV2.RandomString()
		ScrollingFrame2.Parent = Frame16
		ScrollingFrame2.Active = true
		ScrollingFrame2.AnchorPoint = Vector2.new(0.5, 0.5)
		ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ScrollingFrame2.BackgroundTransparency = 1
		ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ScrollingFrame2.BorderSizePixel = 0
		ScrollingFrame2.ClipsDescendants = false
		ScrollingFrame2.Position = UDim2.new(0.25, 0, 0.5, 0)
		ScrollingFrame2.Size = UDim2.new(0.5, 0, 1, -5)
		ScrollingFrame2.ScrollBarThickness = 0
		UIListLayout2.Parent = ScrollingFrame2
		UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Right
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.Padding = UDim.new(0, 5)
		grossHubUIV2:AddSignal(UIListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, UIListLayout2.AbsoluteContentSize.Y + 1)
		end))
		ScrollingFrame3.Name = grossHubUIV2.RandomString()
		ScrollingFrame3.Parent = Frame16
		ScrollingFrame3.Active = true
		ScrollingFrame3.AnchorPoint = Vector2.new(0.5, 0.5)
		ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ScrollingFrame3.BackgroundTransparency = 1
		ScrollingFrame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ScrollingFrame3.BorderSizePixel = 0
		ScrollingFrame3.ClipsDescendants = false
		ScrollingFrame3.Position = UDim2.new(0.75, 0, 0.5, 0)
		ScrollingFrame3.Size = UDim2.new(0.5, 0, 1, -5)
		ScrollingFrame3.ScrollBarThickness = 0
		UIListLayout3.Parent = ScrollingFrame3
		UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout3.Padding = UDim.new(0, 5)

		if v459.Type == "Single" then
			UIListLayout3:Destroy()
			ScrollingFrame3:Destroy()
			ScrollingFrame3 = ScrollingFrame2
			UIListLayout3 = UIListLayout2
			ScrollingFrame2.Size = UDim2.new(1, 0, 1, -5)
			ScrollingFrame2.Position = UDim2.new(0.5, 0, 0.5, 0)
		else
			grossHubUIV2:AddSignal(UIListLayout3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				ScrollingFrame3.CanvasSize = UDim2.fromOffset(0, UIListLayout3.AbsoluteContentSize.Y + 1)
			end))
		end

		local function updateResponsiveLayout()
			if v459.Type ~= "Single" then
				if Frame16.Parent then
					local compact = Frame16.AbsoluteSize.X < 500

					if t16.Compact == compact then
						return
					end

					t16.Compact = compact

					if compact then
						ScrollingFrame2.Position = UDim2.new(0.5, 0, 0.5, 0)
						ScrollingFrame2.Size = UDim2.new(1, 0, 1, -5)
						ScrollingFrame3.Visible = false

						for _, section in ipairs(t16.Sections) do
							section.Frame.Parent = ScrollingFrame2
						end
					else
						ScrollingFrame2.Position = UDim2.new(0.25, 0, 0.5, 0)
						ScrollingFrame2.Size = UDim2.new(0.5, 0, 1, -5)
						ScrollingFrame3.Position = UDim2.new(0.75, 0, 0.5, 0)
						ScrollingFrame3.Size = UDim2.new(0.5, 0, 1, -5)
						ScrollingFrame3.Visible = true

						for _, section in ipairs(t16.Sections) do
							section.Frame.Parent = section.Column == "left" and ScrollingFrame2 or ScrollingFrame3
						end
					end

					return
				end
			end
		end

		t16.UpdateResponsiveLayout = updateResponsiveLayout
		grossHubUIV2:AddSignal(Frame16:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateResponsiveLayout))
		task.defer(updateResponsiveLayout)
		grossHubUIV2:AddSignal(TextLabel11:GetPropertyChangedSignal("TextTransparency"):Connect(function()
			if TextLabel11.TextTransparency > 0.4 then
				UIListLayout2.Parent = nil
				UIListLayout3.Parent = nil
				Frame16.Visible = false
				Frame16.Parent = nil
			else
				UIListLayout2.Parent = ScrollingFrame2
				UIListLayout3.Parent = ScrollingFrame3
				Frame16.Visible = true
				Frame16.Parent = Frame13
			end
		end))
		t16.SetValue = function(N)
			t16.Signal:SetValue(N)

			if N then
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 0.500 })
				grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 0, TextColor3 = grossHubUIV2.AccentColor })
				grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, { TextTransparency = 0 })
			else
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 1 })
				grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 0.5, TextColor3 = Color3.fromRGB(252, 252, 252) })
				grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, { TextTransparency = 0.5 })
			end
		end
		table.insert(t15.Tabs, t16)

		if t15.Tabs[t15.CurrentTab] == t16 then
			t16.SetValue(true)
		else
			t16.SetValue(false)
		end

		local v476 = grossHubUIV2:CreateInput(Frame15, function()
			for h, Q in next, t15.Tabs do
				if Q.Idx == Frame15 then
					Q.SetValue(true)
					t15.CurrentTab = h
				else
					Q.SetValue(false)
				end
			end
		end)

		grossHubUIV2:AddSignal(v476.MouseEnter:Connect(function()
			if t15.Tabs[t15.CurrentTab] == t16 then
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 0.500 })
			else
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 0.8 })
			end
		end))
		grossHubUIV2:AddSignal(v476.MouseLeave:Connect(function()
			if t15.Tabs[t15.CurrentTab] == t16 then
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 0.500 })
			else
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 1 })
			end
		end))
		t15.Signal:Connect(function(h)
			if h then
				if t15.Tabs[t15.CurrentTab] == t16 then
					t16.SetValue(true)
				else
					t16.SetValue(false)
				end
			else
				t16.SetValue(false)
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 1 })
				grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 1 })
				grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, { TextTransparency = 1 })
			end
		end)
		t16.AddSection = function(p121, p122)
			local v479 = grossHubUIV2:ProcessParams(p122, {
				Name = "SECTION",
				Position = "left"
			})
			local Frame17 = instanceNew("Frame")
			local TextLabel13 = instanceNew("TextLabel")
			local Frame18 = instanceNew("Frame")
			local UIStroke3 = instanceNew("UIStroke")
			local UICorner7 = instanceNew("UICorner")
			local UIListLayout4 = instanceNew("UIListLayout")
			local v486 = string.lower(v479.Position) == "left" and "left" or "right"

			Frame17.Name = grossHubUIV2.RandomString()
			Frame17.Parent = (t16.Compact or v486 == "left") and ScrollingFrame2 or ScrollingFrame3
			Frame17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Frame17.BackgroundTransparency = 1
			Frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame17.BorderSizePixel = 0
			Frame17.ClipsDescendants = true
			Frame17.Size = UDim2.new(1, -5, 0, 0)
			Frame17.ZIndex = 9
			Frame17.LayoutOrder = #t16.Sections + 1
			table.insert(t16.Sections, {
				Frame = Frame17,
				Column = v486
			})
			TextLabel13.Name = grossHubUIV2.RandomString()
			TextLabel13.Parent = Frame17
			TextLabel13.AnchorPoint = Vector2.new(0.5, 0)
			TextLabel13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel13.BackgroundTransparency = 1
			TextLabel13.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel13.BorderSizePixel = 0
			TextLabel13.Position = UDim2.new(0.5, 0, 0, 0)
			TextLabel13.Size = UDim2.new(1, -35, 0, 15)
			TextLabel13.ZIndex = 9
			TextLabel13.Font = Enum.Font.GothamMedium
			TextLabel13.Text = v479.Name
			TextLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel13.TextSize = 11
			TextLabel13.TextTransparency = 0.5
			TextLabel13.TextXAlignment = Enum.TextXAlignment.Left
			Frame18.Name = grossHubUIV2.RandomString()
			Frame18.Parent = Frame17
			Frame18.AnchorPoint = Vector2.new(0.5, 0)
			Frame18.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
			Frame18.BackgroundTransparency = 0.5
			Frame18.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame18.BorderSizePixel = 0
			Frame18.ClipsDescendants = true
			Frame18.Position = UDim2.new(0.5, 0, 0, 20)
			Frame18.Size = UDim2.new(1, -10, 1, -21)
			Frame18.ZIndex = 9
			UIStroke3.Transparency = 0.65
			UIStroke3.Color = Color3.fromRGB(45, 48, 58)
			UIStroke3.Parent = Frame18
			UICorner7.CornerRadius = UDim.new(0, 10)
			UICorner7.Parent = Frame18
			UIListLayout4.Parent = Frame18
			UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout4:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if UIListLayout4.AbsoluteContentSize.Y <= 1 then
					grossHubUIV2.PlayAnimate(Frame17, tweenInfo3, { Size = UDim2.new(1, -5.0, 0, 0) })
				else
					grossHubUIV2.PlayAnimate(Frame17, tweenInfo3, { Size = UDim2.new(1, -5.0, 0, UIListLayout4.AbsoluteContentSize.Y + 19.5) })
				end
			end)

			local v487 = grossHubUIV2:RegisiterItem(Frame18, t16.Signal)

			v487.Root = Frame18
			v487.Frame = Frame17
			v487.SetRender = function(h)
				if h then
					grossHubUIV2.PlayAnimate(TextLabel13, tweenInfo2, { TextTransparency = 0.500 })
					grossHubUIV2.PlayAnimate(Frame18, tweenInfo2, { BackgroundTransparency = 0.500 })
					grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 0.650 })
				else
					grossHubUIV2.PlayAnimate(TextLabel13, tweenInfo2, { TextTransparency = 1 })
					grossHubUIV2.PlayAnimate(Frame18, tweenInfo2, { BackgroundTransparency = 1 })
					grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 1 })
				end
			end
			v487.SetRender(t16.Signal:GetValue())
			t16.Signal:Connect(v487.SetRender)

			return v487
		end

		return t16
	end
	t15._InitConfig = function()
		local v488 = grossHubUIV2:CreateSignal(false)
		local t17 = {
			Signals = {}
		}
		local Frame15 = instanceNew("Frame")
		local UICorner6 = instanceNew("UICorner")
		local UIListLayout2 = instanceNew("UIListLayout")
		local UIStroke3 = instanceNew("UIStroke")
		local Frame16 = instanceNew("Frame")
		local TextLabel11 = instanceNew("TextLabel")
		local Frame17 = instanceNew("Frame")
		local Frame18 = instanceNew("Frame")
		local UIListLayout3 = instanceNew("UIListLayout")
		local Frame19 = instanceNew("Frame")
		local UICorner7 = instanceNew("UICorner")
		local UIStroke4 = instanceNew("UIStroke")
		local TextBox2 = instanceNew("TextBox")
		local Frame20 = instanceNew("Frame")
		local TextLabel12 = instanceNew("TextLabel")
		local UICorner8 = instanceNew("UICorner")
		local UICorner9 = instanceNew("UICorner")
		local v507 = grossHubUIV2:CreateShadow(Frame15)

		t17.SetRender = function(h)
			if h then
				Frame15.Position = UDim2.fromOffset(Frame10.AbsolutePosition.X + 110, Frame10.AbsolutePosition.Y + 96)
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 0.035, Position = UDim2.fromOffset(Frame10.AbsolutePosition.X + 110, Frame10.AbsolutePosition.Y + 95) })
				grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 0.650 })
				grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 0.200 })
				grossHubUIV2.PlayAnimate(UIStroke4, tweenInfo2, { Transparency = 0.65 })
				grossHubUIV2.PlayAnimate(Frame17, tweenInfo2, { BackgroundTransparency = 0.650 })
				grossHubUIV2.PlayAnimate(Frame19, tweenInfo2, { BackgroundTransparency = 0 })
				grossHubUIV2.PlayAnimate(TextBox2, tweenInfo2, { TextTransparency = 0.350 })
				grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, { TextTransparency = 0.350 })
				grossHubUIV2.PlayAnimate(TextLabel9, tweenInfo2, { Rotation = 180 })
				v507:Render(true)
			else
				grossHubUIV2.PlayAnimate(TextLabel9, tweenInfo2, { Rotation = 0 })
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { BackgroundTransparency = 1, Position = UDim2.fromOffset(Frame10.AbsolutePosition.X + 110, Frame10.AbsolutePosition.Y + 96) })
				grossHubUIV2.PlayAnimate(UIStroke4, tweenInfo2, { Transparency = 1 })
				grossHubUIV2.PlayAnimate(UIStroke3, tweenInfo2, { Transparency = 1 })
				grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 1 })
				grossHubUIV2.PlayAnimate(Frame17, tweenInfo2, { BackgroundTransparency = 1 })
				grossHubUIV2.PlayAnimate(Frame19, tweenInfo2, { BackgroundTransparency = 1 })
				grossHubUIV2.PlayAnimate(TextBox2, tweenInfo2, { TextTransparency = 1 })
				grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, { TextTransparency = 1 })
				v507:Render(false)
			end
		end
		grossHubUIV2:AddSignal(Frame15:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
			if Frame15.BackgroundTransparency > 0.9 then
				Frame15.Visible = false
				UIListLayout2.Parent = nil
				Frame15.Parent = nil
			else
				Frame15.Visible = true
				UIListLayout2.Parent = Frame15

				if grossHubUIV2.Global3DRenderMode then
					Frame15.Parent = grossHubUIV2.GlobalSurfaceGui
				else
					Frame15.Parent = grossHubUIV2.ScreenGui
				end
			end
		end))
		Frame15.Name = grossHubUIV2.RandomString()
		Frame15.Parent = grossHubUIV2.ScreenGui
		Frame15.AnchorPoint = Vector2.new(0.5, 0)
		Frame15.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
		Frame15.BackgroundTransparency = 0.035
		Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame15.BorderSizePixel = 0
		Frame15.ClipsDescendants = true
		Frame15.Position = UDim2.new(255, 255, 255, 255)
		Frame15.Size = UDim2.new(0, 220, 0, 110)
		Frame15.ZIndex = 151
		UICorner6.CornerRadius = UDim.new(0, 10)
		UICorner6.Parent = Frame15
		UIListLayout2.Parent = Frame15
		UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.Padding = UDim.new(0, 4)
		UIStroke3.Transparency = 0.65
		UIStroke3.Color = Color3.fromRGB(45, 48, 58)
		UIStroke3.Parent = Frame15
		Frame16.Name = grossHubUIV2.RandomString()
		Frame16.Parent = Frame15
		Frame16.BackgroundColor3 = Color3.fromRGB(25, 27, 33)
		Frame16.BackgroundTransparency = 1
		Frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame16.BorderSizePixel = 0
		Frame16.Size = UDim2.new(1, 0, 0, 30)
		Frame16.ZIndex = 154
		TextLabel11.Name = grossHubUIV2.RandomString()
		TextLabel11.Parent = Frame16
		TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel11.BackgroundTransparency = 1
		TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel11.BorderSizePixel = 0
		TextLabel11.Position = UDim2.new(0, 11, 0, 6)
		TextLabel11.Size = UDim2.new(0, 1, 0, 15)
		TextLabel11.ZIndex = 154
		TextLabel11.Font = Enum.Font.GothamMedium
		TextLabel11.Text = "Config"
		TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel11.TextSize = 13
		TextLabel11.TextTransparency = 0.2
		TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
		Frame17.Name = grossHubUIV2.RandomString()
		Frame17.Parent = Frame16
		Frame17.AnchorPoint = Vector2.new(0.5, 1)
		Frame17.BackgroundColor3 = Color3.fromRGB(45, 48, 58)
		Frame17.BackgroundTransparency = 0.65
		Frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame17.BorderSizePixel = 0
		Frame17.Position = UDim2.new(0.5, 0, 1, 0)
		Frame17.Size = UDim2.new(1, -20, 0, 1)
		Frame17.ZIndex = 154
		Frame18.Name = grossHubUIV2.RandomString()
		Frame18.Parent = Frame16
		Frame18.AnchorPoint = Vector2.new(1, 0)
		Frame18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame18.BackgroundTransparency = 1
		Frame18.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame18.BorderSizePixel = 0
		Frame18.Position = UDim2.new(1, -11, 0, 2)
		Frame18.Size = UDim2.new(1, -20, 0, 25)
		Frame18.ZIndex = 154
		UIListLayout3.Parent = Frame18
		UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Right
		UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout3.Padding = UDim.new(0, 5)
		grossHubUIV2:AddSignal(UIListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			if #t17.Signals <= 0 then
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { Size = UDim2.new(0, 220, 0, UIListLayout2.AbsoluteContentSize.Y + 0) })
			else
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { Size = UDim2.new(0, 220, 0, UIListLayout2.AbsoluteContentSize.Y + 5) })
			end
		end))
		Frame19.Name = grossHubUIV2.RandomString()
		Frame19.Parent = Frame18
		Frame19.BackgroundColor3 = Color3.fromRGB(26, 28, 36)
		Frame19.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame19.BorderSizePixel = 0
		Frame19.ClipsDescendants = true
		Frame19.Size = UDim2.new(0, 100, 0, 18)
		Frame19.ZIndex = 154
		UICorner7.CornerRadius = UDim.new(0, 4)
		UICorner7.Parent = Frame19
		UIStroke4.Transparency = 0.65
		UIStroke4.Color = Color3.fromRGB(45, 48, 58)
		UIStroke4.Parent = Frame19
		TextBox2.Parent = Frame19
		TextBox2.AnchorPoint = Vector2.new(0, 0.5)
		TextBox2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextBox2.BackgroundTransparency = 1
		TextBox2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextBox2.BorderSizePixel = 0
		TextBox2.Position = UDim2.new(0, 5, 0.5, 0)
		TextBox2.Size = UDim2.new(1, -5, 0, 17)
		TextBox2.ZIndex = 154
		TextBox2.ClearTextOnFocus = false
		TextBox2.Font = Enum.Font.GothamMedium
		TextBox2.PlaceholderText = "Config Name ..."
		TextBox2.Text = ""
		TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextBox2.TextSize = 11
		TextBox2.TextTransparency = 0.35
		TextBox2.TextXAlignment = Enum.TextXAlignment.Left
		Frame20.Name = grossHubUIV2.RandomString()
		Frame20.Parent = Frame18
		Frame20.BackgroundColor3 = Color3.fromRGB(39, 40, 49)
		Frame20.BackgroundTransparency = 1
		Frame20.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame20.BorderSizePixel = 0
		Frame20.ClipsDescendants = true
		Frame20.Size = UDim2.new(0, 20, 0, 18)
		Frame20.ZIndex = 153
		TextLabel12.Name = grossHubUIV2.RandomString()
		TextLabel12.Parent = Frame20
		TextLabel12.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel12.BackgroundTransparency = 1
		TextLabel12.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel12.BorderSizePixel = 0
		TextLabel12.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextLabel12.Size = UDim2.new(1, 0, 1, 0)
		TextLabel12.ZIndex = 153
		TextLabel12.FontFace = grossHubUIV2.BuiltInBold
		TextLabel12.Text = "plus-large"
		TextLabel12.TextColor3 = Color3.fromRGB(223, 223, 223)
		TextLabel12.TextSize = 16
		TextLabel12.TextTransparency = 0.35
		TextLabel12.TextWrapped = true
		UICorner8.CornerRadius = UDim.new(0, 4)
		UICorner8.Parent = Frame20
		UICorner9.CornerRadius = UDim.new(0, 10)
		UICorner9.Parent = Frame16

		local TextButton = instanceNew("TextButton")
		local UICorner10 = instanceNew("UICorner")

		TextButton.Name = grossHubUIV2.RandomString()
		TextButton.Parent = Frame10
		TextButton.AnchorPoint = Vector2.new(0, 0.5)
		TextButton.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
		TextButton.BackgroundTransparency = 1
		TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton.BorderSizePixel = 0
		TextButton.Position = UDim2.new(0, 31, 0.5, 0)
		TextButton.Size = UDim2.new(1, -31, 1, 0)
		TextButton.ZIndex = 10
		TextButton.Font = Enum.Font.SourceSans
		TextButton.Text = ""
		TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
		TextButton.TextSize = 14
		UICorner10.CornerRadius = UDim.new(0, 4)
		UICorner10.Parent = TextButton
		t17.SetRender(false)
		v488:Connect(t17.SetRender)
		t17.UnsafeThread = nil
		t17.SelectedConfig = "Default"

		local function v510()
			local h = v48:GetTextSize(TextLabel8.Text, TextLabel8.TextSize, TextLabel8.Font, Vector2.new(Infinity, Infinity))

			grossHubUIV2.PlayAnimate(Frame10, tweenInfo2, { Size = UDim2.fromOffset(h.X + 75, 30) })
		end

		v510()
		t17.GetData = function(p123, p124)
			local t18 = {}
			local n3 = 0

			for k, v in next, grossHubUIV2.Flags, nil do
				if v and v.GetValue then
					local value = v:GetValue()

					if typeof(value) == "Color3" then
						table.insert(t18, {
							Idx = k,
							Value = value:ToHex()
						})
					else
						table.insert(t18, {
							Idx = k,
							Value = value
						})
					end
				end

				if p124 and n3 % 35 == 1 then
					task.wait()
				end

				n3 += 1
			end

			return grossHubUIV2.Base64Encode(t1.new(v51:JSONEncode(t18)))
		end
		t17.LoadData = function(p125, p126)
			for _, v in next, v51:JSONDecode(t1.reverse(grossHubUIV2.Base64Decode(p126))), nil do
				if v.Idx and grossHubUIV2.Flags[v.Idx] then
					task.spawn(function()
						grossHubUIV2.Flags[v.Idx]:SetValue(v.Value)
					end)
				end
			end
		end
		t17.RefreshConfig = function()
			if not isfolder(t15.ConfigFolder) then
				grossHubUIV2:EnsureFolder(t15.ConfigFolder)
			end

			if not isfile(t15.ConfigFolder .. "/Default") then
				writefile(t15.ConfigFolder .. "/Default", t17:GetData())
			end

			local next_ = next
			local children, v521 = Frame15:GetChildren()

			for _, v in next_, children, v521 do
				if v:GetAttribute("ConfigItem") then
					v:Destroy()
				end
			end

			for _, v in next, t17.Signals, nil do
				v:Disconnect()
			end

			table.clear(t17.Signals)

			local t19 = {}
			local next_2 = next
			local v528, v529 = listfiles(t15.ConfigFolder)

			for _, v in next_2, v528, v529 do
				local v532 = string.sub(v, #t15.ConfigFolder + 2)

				table.insert(t19, v532)
			end

			for _, v in next, t19, nil do
				local Frame21 = instanceNew("Frame")
				local Frame22 = instanceNew("Frame")
				local UIListLayout4 = instanceNew("UIListLayout")
				local Frame23 = instanceNew("Frame")
				local TextLabel13 = instanceNew("TextLabel")
				local UICorner11 = instanceNew("UICorner")
				local Frame24 = instanceNew("Frame")
				local TextLabel14 = instanceNew("TextLabel")
				local UICorner12 = instanceNew("UICorner")
				local UICorner13 = instanceNew("UICorner")
				local TextLabel15 = instanceNew("TextLabel")
				local UIStroke5 = instanceNew("UIStroke")

				Frame21.Name = grossHubUIV2.RandomString()
				Frame21.Parent = Frame15
				Frame21.BackgroundColor3 = Color3.fromRGB(21, 20, 27)
				Frame21.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame21.BorderSizePixel = 0
				Frame21.Size = UDim2.new(1, -10, 0, 30)
				Frame21.ZIndex = 153
				Frame21:SetAttribute("ConfigItem", true)
				Frame22.Name = grossHubUIV2.RandomString()
				Frame22.Parent = Frame21
				Frame22.AnchorPoint = Vector2.new(1, 0)
				Frame22.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame22.BackgroundTransparency = 1
				Frame22.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame22.BorderSizePixel = 0
				Frame22.Position = UDim2.new(1, -11, 0, 2)
				Frame22.Size = UDim2.new(1, -20, 0, 25)
				Frame22.ZIndex = 153
				UIListLayout4.Parent = Frame22
				UIListLayout4.FillDirection = Enum.FillDirection.Horizontal
				UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Right
				UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
				UIListLayout4.Padding = UDim.new(0, 5)
				Frame23.Name = grossHubUIV2.RandomString()
				Frame23.Parent = Frame22
				Frame23.BackgroundColor3 = Color3.fromRGB(39, 40, 49)
				Frame23.BackgroundTransparency = 1
				Frame23.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame23.BorderSizePixel = 0
				Frame23.ClipsDescendants = true
				Frame23.Size = UDim2.new(0, 20, 0, 18)
				Frame23.ZIndex = 153
				TextLabel13.Name = grossHubUIV2.RandomString()
				TextLabel13.Parent = Frame23
				TextLabel13.AnchorPoint = Vector2.new(0.5, 0.5)
				TextLabel13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel13.BackgroundTransparency = 1
				TextLabel13.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel13.BorderSizePixel = 0
				TextLabel13.Position = UDim2.new(0.5, 0, 0.5, 0)
				TextLabel13.Size = UDim2.new(1, 0, 1, 0)
				TextLabel13.ZIndex = 153
				TextLabel13.FontFace = grossHubUIV2.BuiltInBold
				TextLabel13.Text = "trash-can"
				TextLabel13.TextColor3 = Color3.fromRGB(223, 223, 223)
				TextLabel13.TextSize = 16
				TextLabel13.TextTransparency = 0.4
				TextLabel13.TextWrapped = true
				UICorner11.CornerRadius = UDim.new(0, 4)
				UICorner11.Parent = Frame23
				Frame24.Name = grossHubUIV2.RandomString()
				Frame24.Parent = Frame22
				Frame24.BackgroundColor3 = Color3.fromRGB(39, 40, 49)
				Frame24.BackgroundTransparency = 1
				Frame24.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame24.BorderSizePixel = 0
				Frame24.ClipsDescendants = true
				Frame24.Size = UDim2.new(0, 20, 0, 18)
				Frame24.ZIndex = 153
				TextLabel14.Name = grossHubUIV2.RandomString()
				TextLabel14.Parent = Frame24
				TextLabel14.AnchorPoint = Vector2.new(0.5, 0.5)
				TextLabel14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel14.BackgroundTransparency = 1
				TextLabel14.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel14.BorderSizePixel = 0
				TextLabel14.Position = UDim2.new(0.5, 0, 0.5, 0)
				TextLabel14.Size = UDim2.new(1, 0, 1, 0)
				TextLabel14.ZIndex = 153
				TextLabel14.FontFace = grossHubUIV2.BuiltInBold
				TextLabel14.Text = "arrow-right-from-portrait-rectangle"
				TextLabel14.TextColor3 = Color3.fromRGB(223, 223, 223)
				TextLabel14.TextSize = 16
				TextLabel14.TextTransparency = 0.4
				TextLabel14.TextWrapped = true
				UICorner12.CornerRadius = UDim.new(0, 4)
				UICorner12.Parent = Frame24
				UICorner13.CornerRadius = UDim.new(0, 5)
				UICorner13.Parent = Frame21
				TextLabel15.Name = grossHubUIV2.RandomString()
				TextLabel15.Parent = Frame21
				TextLabel15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel15.BackgroundTransparency = 1
				TextLabel15.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel15.BorderSizePixel = 0
				TextLabel15.Position = UDim2.new(0, 11, 0, 7)
				TextLabel15.Size = UDim2.new(0, 1, 0, 15)
				TextLabel15.ZIndex = 153
				TextLabel15.Font = Enum.Font.GothamMedium
				TextLabel15.Text = v
				TextLabel15.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel15.TextSize = 13
				TextLabel15.TextTransparency = 0.2
				TextLabel15.TextXAlignment = Enum.TextXAlignment.Left
				UIStroke5.Transparency = 0.5
				UIStroke5.Color = Color3.fromRGB(45, 48, 58)
				UIStroke5.Parent = Frame21

				local function v547(h)
					if h then
						grossHubUIV2.PlayAnimate(Frame21, tweenInfo2, { BackgroundTransparency = 0 })
						grossHubUIV2.PlayAnimate(TextLabel13, tweenInfo2, { TextTransparency = 0.400 })
						grossHubUIV2.PlayAnimate(TextLabel14, tweenInfo2, { TextTransparency = 0.400 })
						grossHubUIV2.PlayAnimate(TextLabel15, tweenInfo2, { TextTransparency = 0.200 })
						grossHubUIV2.PlayAnimate(UIStroke5, tweenInfo2, { Transparency = 0.500 })
					else
						grossHubUIV2.PlayAnimate(Frame21, tweenInfo2, { BackgroundTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel13, tweenInfo2, { TextTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel14, tweenInfo2, { TextTransparency = 1 })
						grossHubUIV2.PlayAnimate(TextLabel15, tweenInfo2, { TextTransparency = 1 })
						grossHubUIV2.PlayAnimate(UIStroke5, tweenInfo2, { Transparency = 1 })
					end
				end

				v547(v488:GetValue())
				table.insert(t17.Signals, v488:Connect(v547))
				table.insert(t17.Signals, Frame21.MouseEnter:Connect(function()
					grossHubUIV2.PlayAnimate(UIStroke5, tweenInfo2, { Transparency = 0.25 })
				end))
				table.insert(t17.Signals, Frame21.MouseLeave:Connect(function()
					grossHubUIV2.PlayAnimate(UIStroke5, tweenInfo2, { Transparency = 0.500 })
				end))

				local v548, v549 = grossHubUIV2:CreateInput(Frame23, function()
					if v == "Default" then
						v393.new("trash-can", "You can't delete default config!", 3.5)

						return
					end

					delfile(t15.ConfigFolder .. "/" .. v)
					v510()
					t17:RefreshConfig()
					v393.new("trash-can", "Deleted " .. tostring(v), 3.5)
				end)
				local _, v551 = grossHubUIV2:CreateInput(Frame24, function()
					local v552 = t15.ConfigFolder .. "/" .. v

					if isfile(v552) then
						local v553 = readfile(v552)

						t17:LoadData(v553)
						t17.SelectedConfig = v
						TextLabel8.Text = v
						v510()
						t17:RefreshConfig()
						v393.new("folder", "Loaded " .. tostring(v), 3.5)
					end
				end)

				table.insert(t17.Signals, v549)
				table.insert(t17.Signals, v551)
				table.insert(t17.Signals, v548.MouseEnter:Connect(function()
					grossHubUIV2.PlayAnimate(TextLabel13, tweenInfo2, { TextTransparency = 0.2, TextColor3 = Color3.fromRGB(223, 125, 125) })
				end))
				table.insert(t17.Signals, v548.MouseLeave:Connect(function()
					grossHubUIV2.PlayAnimate(TextLabel13, tweenInfo2, { TextTransparency = 0.400, TextColor3 = Color3.fromRGB(223, 223, 223) })
				end))
				table.insert(t17.Signals, Frame24.MouseEnter:Connect(function()
					grossHubUIV2.PlayAnimate(TextLabel14, tweenInfo2, { TextTransparency = 0.2, TextColor3 = grossHubUIV2.AccentColor })
				end))
				table.insert(t17.Signals, Frame24.MouseLeave:Connect(function()
					grossHubUIV2.PlayAnimate(TextLabel14, tweenInfo2, { TextTransparency = 0.400, TextColor3 = Color3.fromRGB(223, 223, 223) })
				end))
			end

			table.clear(t19)
		end
		task.delay(1, function()
			if t17.SelectedConfig == "Default" then
				local v554 = t15.ConfigFolder .. "/Default"

				if isfile(v554) then
					local v555 = readfile(v554)

					t17:LoadData(v555)
					t17.SelectedConfig = "Default"
					TextLabel8.Text = "Default"
					v510()
					t17:RefreshConfig()
					v393.new("folder", "Loaded Default Config", 3.5)
					task.spawn(function()
						while true do
							task.wait(5.75)

							if isfile(v554) and t17.SelectedConfig == "Default" then
								writefile(t15.ConfigFolder .. "/Default", t17:GetData(true))
							end
						end
					end)
				end
			end
		end)

		local v556 = grossHubUIV2:CreateInput(TextLabel7, function()
			if isfile(t15.ConfigFolder .. "/" .. (t17.SelectedConfig or "Default")) then
				writefile(t15.ConfigFolder .. "/" .. (t17.SelectedConfig or "Default"), t17:GetData())
				v393.new("folder", "Saved " .. tostring(t17.SelectedConfig), 3.5)
			end
		end)

		grossHubUIV2:AddSignal(v556.MouseEnter:Connect(function()
			grossHubUIV2.PlayAnimate(TextLabel7, tweenInfo2, { TextTransparency = 0.1 })
		end))
		grossHubUIV2:AddSignal(v556.MouseLeave:Connect(function()
			grossHubUIV2.PlayAnimate(TextLabel7, tweenInfo2, { TextTransparency = 0.25 })
		end))

		local v557 = grossHubUIV2:CreateInput(Frame20, function()
			local Text = TextBox2.Text

			if Text and Text:byte() and not Text:find("/", 1, true) and not Text:find("\\", 1, true) then
				local selectedConfig = string.sub(Text, 1, 24)

				writefile(t15.ConfigFolder .. "/" .. selectedConfig, t17:GetData())
				t17.SelectedConfig = selectedConfig
				TextLabel8.Text = selectedConfig
				v393.new("folder", "Created " .. tostring(selectedConfig), 3.5)
				TextBox2.Text = ""
				v510()
				t17:RefreshConfig()
			end
		end)

		grossHubUIV2:AddSignal(v557.MouseEnter:Connect(function()
			grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, {
				TextTransparency = 0.1
			})
		end))
		grossHubUIV2:AddSignal(v557.MouseLeave:Connect(function()
			grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, {
				TextTransparency = 0.35
			})
		end))
		t17:RefreshConfig()
		TextButton.MouseButton1Click:Connect(function()
			if t17.UnsafeThread then
				t17.UnsafeThread:Disconnect()
				t17.UnsafeThread = nil
			end

			v488:SetValue(true)
			t17.UnsafeThread = v47.InputBegan:Connect(function(h)
				if h.UserInputType == Enum.UserInputType.MouseButton1 or h.UserInputType == Enum.UserInputType.Touch then
					if not grossHubUIV2:IsMouseOverFrame(Frame15) then
						if t17.UnsafeThread then
							t17.UnsafeThread:Disconnect()
							t17.UnsafeThread = nil
						end

						v488:SetValue(false)
					end
				end
			end)
		end)

		return t17
	end

	if grossHubUIV2.ConfigSupported then
		t15:_InitConfig()
	end

	local v560 = grossHubUIV2:CreateOptionWindow(Frame5, Frame5.ZIndex + 13)
	local connection

	grossHubUIV2:CreateInput(Frame5, function()
		if connection then
			connection:Disconnect()
			connection = nil
		end

		v560.Signal:SetValue(true)
		connection = v47.InputBegan:Connect(function(h)
			if h.UserInputType == Enum.UserInputType.MouseButton1 or h.UserInputType == Enum.UserInputType.Touch then
				if not grossHubUIV2:IsMouseOverFrame(v560.Root) and not grossHubUIV2:IsMouseOverFrame(Frame5) and not grossHubUIV2.IsMosueOverOtherFrame then
					if connection then
						connection:Disconnect()
						connection = nil
					end

					v560.Signal:SetValue(false)
				end
			end
		end)
	end)
	t15.UserSettings = v560
	grossHubUIV2:AddSignal(t15.Signal:Connect(function(p127)
		if p127 then
			return
		end

		if connection then
			connection:Disconnect()
			connection = nil
		end

		v560.Signal:SetValue(false)
	end))
	t15.SetAccount = function(p128, p129)
		local v562 = grossHubUIV2:ProcessParams(p129, {
			Profile = grossHubUIV2.UserProfile,
			Username = LocalPlayer.DisplayName,
			Expires = "Never"
		})

		TextLabel4.Text = v562.Username
		ImageLabel3.Image = v562.Profile
		grossHubUIV2:SetMemberStatusLabel(TextLabel5, v562.Expires)
		t15.Username = v562.Username or t15.Username
		t15.Profile = v562.Profile or t15.Profile
		t15.Expires = v562.Expires or t15.Expires

		if t15.UserSettings.UserFrame then
			t15.UserSettings.UserFrame:SetUsername(t15.Username)
			t15.UserSettings.UserFrame:SetProfile(t15.Profile)
			t15.UserSettings.UserFrame:SetExpires(t15.Expires)
		else
			t15.UserSettings.UserFrame = v560:AddUserFrame(t15.Username, t15.Profile, t15.Expires)
		end
	end
	t15.SetSize = function(p130, p131)
		t15.BaseSize = p131 or t15.BaseSize
		t15.Size = t15.BaseSize

		if t15.Responsive and v61 and t15.BaseSize.X.Scale == 0 and t15.BaseSize.Y.Scale == 0 then
			local ViewportSize = v61.ViewportSize
			local v564 = math.min(1, math.max(320, ViewportSize.X - 24) / t15.BaseSize.X.Offset, math.max(260, ViewportSize.Y - 24) / t15.BaseSize.Y.Offset)

			t15.Size = UDim2.fromOffset(math.floor(t15.BaseSize.X.Offset * v564), math.floor(t15.BaseSize.Y.Offset * v564))
		end

		if t15.Signal:GetValue() then
			grossHubUIV2.PlayAnimate(Frame, tweenInfo3, {
				Size = t15.Size
			})
		end
	end
	t15:SetAccount()
	t15:SetSize(t15.BaseSize)

	if v61 then
		grossHubUIV2:AddSignal(v61:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			if not t15.__Destroyed then
				t15:SetSize(t15.BaseSize)
			end
		end))
	end

	if t15.Keybind then
		grossHubUIV2:AddSignal(v47.InputBegan:Connect(function(h, _)
			if h.UserInputType == Enum.UserInputType.Keyboard and (h.KeyCode == t15.Keybind or h.KeyCode.Name == t15.Keybind) then
				if not _ then
					t15:ToggleInterface()
				end
			end
		end))
	end

	t15.ToggleInterface = function()
		t15.Signal:SetValue(not t15.Signal:GetValue())

		if t15.__3DRender then
			t15.Load3DBlock()
		end
	end
	t15.SetVisible = function(p132, p133)
		t15.Signal:SetValue(p133 == true)

		if t15.__3DRender then
			t15.Load3DBlock()
		end
	end
	t15.Toggle = function()
		t15:ToggleInterface()
	end
	t15.Notify = function(p134, p135)
		local v565 = p135 or {}

		return grossHubUIV2:CreateNotification().new({
			Title = v565.Title or "Gross Hub",
			Content = v565.Content or v565.Text or "",
			Duration = v565.Duration or 4
		})
	end
	t15.Watermark = function()
		if grossHubUIV2.__WatermarkCache then
			return grossHubUIV2.__WatermarkCache
		end

		local t20 = {}
		local Frame15 = instanceNew("Frame")
		local UICorner6 = instanceNew("UICorner")
		local UIListLayout2 = instanceNew("UIListLayout")
		local v570 = grossHubUIV2:CreateShadow(Frame15)

		Frame15.Name = grossHubUIV2.RandomString()
		Frame15.Parent = grossHubUIV2.ScreenGui
		Frame15.AnchorPoint = Vector2.new(1, 0)
		Frame15.BackgroundColor3 = Color3.fromRGB(8, 8, 13)
		Frame15.BackgroundTransparency = 0.2
		Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame15.BorderSizePixel = 0
		Frame15.ClipsDescendants = true
		Frame15.Position = UDim2.new(1, -10, 0, 10)
		Frame15.Size = UDim2.new(0, 120, 0, 30)
		Frame15.ZIndex = 16
		UICorner6.CornerRadius = UDim.new(0, 25)
		UICorner6.Parent = Frame15
		UIListLayout2.Parent = Frame15
		UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Right

		local Frame16 = instanceNew("Frame")

		Frame16.Size = UDim2.fromOffset(15, 0)
		Frame16.BackgroundTransparency = 1
		Frame16.Parent = Frame15
		Frame16.LayoutOrder = 5
		Frame15:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
			if Frame15.BackgroundTransparency > 0.9 then
				Frame15.Visible = false
				Frame15.Parent = nil
			else
				Frame15.Parent = grossHubUIV2.ScreenGui
				Frame15.Visible = true
			end
		end)
		UIListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, { Size = UDim2.new(0, UIListLayout2.AbsoluteContentSize.X + 5, 0, 30) })
		end)
		grossHubUIV2.__WatermarkCache = t20
		v570:Render(true)
		t20.Renders = {}
		t20.Status = true
		t20.SetRender = function(p136, p137)
			t20.Status = p137

			if p137 then
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, {
					BackgroundTransparency = 0.2
				})
				v570:Render(true)

				for _, v in next, t20.Renders, nil do
					pcall(v, true)
				end
			else
				grossHubUIV2.PlayAnimate(Frame15, tweenInfo2, {
					BackgroundTransparency = 1
				})
				v570:Render(false)

				for _, v in next, t20.Renders, nil do
					pcall(v, false)
				end
			end
		end
		t20.AddBlock = function(p138, p139, p140)
			local t21 = {}
			local Frame17 = instanceNew("Frame")
			local TextLabel11 = instanceNew("TextLabel")
			local TextLabel12 = instanceNew("TextLabel")

			Frame17.Parent = Frame15
			Frame17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Frame17.BackgroundTransparency = 1
			Frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame17.BorderSizePixel = 0
			Frame17.Size = UDim2.new(0, 50, 0, 30)
			TextLabel11.Name = grossHubUIV2.RandomString()
			TextLabel11.Parent = Frame17
			TextLabel11.AnchorPoint = Vector2.new(0, 0.5)
			TextLabel11.BackgroundColor3 = Color3.fromRGB(186, 186, 186)
			TextLabel11.BackgroundTransparency = 1
			TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel11.BorderSizePixel = 0
			TextLabel11.Position = UDim2.new(0, 35, 0.5, 0)
			TextLabel11.Size = UDim2.new(0, 1, 0, 25)
			TextLabel11.ZIndex = 17
			TextLabel11.Font = Enum.Font.GothamBold
			TextLabel11.Text = p140
			TextLabel11.TextColor3 = Color3.fromRGB(186, 186, 186)
			TextLabel11.TextSize = 15
			TextLabel11.TextTransparency = 0.2
			TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel12.Name = grossHubUIV2.RandomString()
			TextLabel12.Parent = Frame17
			TextLabel12.AnchorPoint = Vector2.new(0, 0.5)
			TextLabel12.BackgroundColor3 = Color3.fromRGB(186, 186, 186)
			TextLabel12.BackgroundTransparency = 1
			TextLabel12.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel12.BorderSizePixel = 0
			TextLabel12.Position = UDim2.new(0, 10, 0.5, 0)
			TextLabel12.Size = UDim2.new(0, 20, 0, 20)
			TextLabel12.ZIndex = 17
			TextLabel12.FontFace = grossHubUIV2.BuiltInBold
			TextLabel12.Text = p139
			TextLabel12.TextColor3 = grossHubUIV2.AccentColor
			TextLabel12.TextSize = 18
			TextLabel12.TextTransparency = 0.25
			TextLabel12.TextWrapped = true
			t21.Update = function(h)
				local h = v48:GetTextSize(TextLabel11.Text, TextLabel11.TextSize, TextLabel11.Font, Vector2.new(Infinity, Infinity))

				if t21.Visible then
					grossHubUIV2.PlayAnimate(Frame17, tweenInfo3, { Size = UDim2.new(0, h.X + 35, 0, 30) })
				else
					grossHubUIV2.PlayAnimate(Frame17, tweenInfo3, { Size = UDim2.new(0, 0, 0, 30) })
				end
			end
			t21.Visible = true
			t21.Update()
			t21.SetVisible = function(p141, p142)
				t21.Visible = p142

				if t20.Status then
					t21.SetRender(p142)
				end

				t21.Update()
			end
			t21.SetRender = function(h)
				if h and t21.Visible then
					grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 0.200 })
					grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, { TextTransparency = 0.250 })
				else
					grossHubUIV2.PlayAnimate(TextLabel11, tweenInfo2, { TextTransparency = 1 })
					grossHubUIV2.PlayAnimate(TextLabel12, tweenInfo2, { TextTransparency = 1 })
				end
			end
			table.insert(t20.Renders, t21.SetRender)
			t21.SetText = function(p143, p144)
				TextLabel11.Text = p144
				t21.Update()
			end

			local function input(p145, p146)
				local _, v583 = grossHubUIV2:CreateInput(Frame17, p146)

				return v583
			end

			t21.Input = input

			return t21
		end

		return t20
	end
	t15.Frame = Frame
	table.insert(grossHubUIV2.Windows, t15)
	t15.Destroy = function()
		if t15.__Destroyed then
			return
		end

		t15.__Destroyed = true
		grossHubUIV2:Unload()
	end
	t15:SetRender(false)

	return t15
end
grossHubUIV2.CreateNotification = function()
	if grossHubUIV2.__Notification_Cache then
		return grossHubUIV2.__Notification_Cache
	end

	local t22 = {}
	local Frame = instanceNew("Frame")
	local UIListLayout = instanceNew("UIListLayout")

	Frame.Name = grossHubUIV2.RandomString()
	Frame.Parent = grossHubUIV2.ScreenGui
	Frame.AnchorPoint = Vector2.new(1, 0)
	Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame.BackgroundTransparency = 1
	Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new(1, -25, 0, 25)
	Frame.Size = UDim2.new(0, 25, 0, 25)
	UIListLayout.Parent = Frame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 0)
	grossHubUIV2.__Notification_Cache = t22

	local function new(p147)
		local v588 = grossHubUIV2
		local ProcessParams = grossHubUIV2.ProcessParams
		local v590 = p147
		local t23 = {
			Title = "Notification",
			Content = "Hello World!"
		}

		t23.Logo = grossHubUIV2.GlobalLogo or "rbxasset://textures/ui/VerifiedBadgeNameIcon.png"
		t23.Duration = 5

		local v592 = ProcessParams(v588, v590, t23)

		if grossHubUIV2.__WatermarkCache then
			grossHubUIV2.PlayAnimate(Frame, tweenInfo2, {
				Position = UDim2.new(1, -25, 0, 55)
			})
		end

		local Frame2 = instanceNew("Frame")
		local Frame3 = instanceNew("Frame")
		local UICorner = instanceNew("UICorner")
		local UIStroke = instanceNew("UIStroke")
		local ImageLabel = instanceNew("ImageLabel")
		local UICorner2 = instanceNew("UICorner")
		local TextLabel = instanceNew("TextLabel")
		local TextLabel2 = instanceNew("TextLabel")
		local v601 = grossHubUIV2:CreateShadow(Frame3, true)

		Frame2.Name = grossHubUIV2.RandomString()
		Frame2.Parent = Frame
		Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame2.BackgroundTransparency = 1
		Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame2.BorderSizePixel = 0
		Frame2.Size = UDim2.new(0, 0, 0, 100)
		Frame3.Name = grossHubUIV2.RandomString()
		Frame3.Parent = Frame2
		Frame3.AnchorPoint = Vector2.new(1, 0)
		Frame3.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
		Frame3.BackgroundTransparency = 0.075
		Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame3.BorderSizePixel = 0
		Frame3.ClipsDescendants = true
		Frame3.Position = UDim2.new(0, 750, 0, 0)
		Frame3.Size = UDim2.new(0, 220, 0, 55)
		Frame3.ZIndex = 130
		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = Frame3
		UIStroke.Transparency = 0.65
		UIStroke.Color = Color3.fromRGB(45, 48, 58)
		UIStroke.Parent = Frame3
		ImageLabel.Name = grossHubUIV2.RandomString()
		ImageLabel.Parent = Frame3
		ImageLabel.AnchorPoint = Vector2.new(0, 0.5)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BorderSizePixel = 0
		ImageLabel.Position = UDim2.new(0, 10, 0.5, 0)
		ImageLabel.Size = UDim2.new(0, 35, 0, 35)
		ImageLabel.ZIndex = 131
		ImageLabel.Image = v592.Logo
		ImageLabel.ImageColor3 = grossHubUIV2.IconColor
		UICorner2.CornerRadius = UDim.new(0, 7)
		UICorner2.Parent = ImageLabel
		TextLabel.Name = grossHubUIV2.RandomString()
		TextLabel.Parent = Frame3
		TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundTransparency = 1
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0
		TextLabel.Position = UDim2.new(0, 50, 0, 7)
		TextLabel.Size = UDim2.new(0, 200, 0, 20)
		TextLabel.ZIndex = 132
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.Text = v592.Title
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.TextSize = 17
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.Name = grossHubUIV2.RandomString()
		TextLabel2.Parent = Frame3
		TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel2.BorderSizePixel = 0
		TextLabel2.Position = UDim2.new(0, 50, 0, 28)
		TextLabel2.Size = UDim2.new(0, 200, 0, 15)
		TextLabel2.ZIndex = 132
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.Text = v592.Content
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.TextSize = 12
		TextLabel2.TextTransparency = 0.65
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		Frame3.Size = UDim2.new(0, math.max(v48:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(math.huge, math.huge)).X, v48:GetTextSize(TextLabel2.Text, TextLabel2.TextSize, TextLabel2.Font, Vector2.new(math.huge, math.huge)).X) + 65, 0, 55)
		v601:Render(true)
		grossHubUIV2.PlayAnimate(Frame3, tweenInfo3, {
			Position = UDim2.new(1, 0, 0, 0)
		})
		Frame2.Size = UDim2.new(0, 0, 0, 65)
		task.delay(v592.Duration or 5, function()
			if grossHubUIV2.__WatermarkCache then
				grossHubUIV2.PlayAnimate(Frame, tweenInfo2, { Position = UDim2.new(1, -25.0, 0, 55) })
			end

			v601:Render(false)
			grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
			grossHubUIV2.PlayAnimate(ImageLabel, tweenInfo2, { ImageTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 1 })
			task.wait(0.125)
			grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { Size = UDim2.new(0, 0, 0, 0) })
			task.wait(0.125)
			Frame2:Destroy()
		end)
	end

	t22.new = new

	return t22
end
grossHubUIV2.CreateLogger = function()
	if grossHubUIV2.__LogSystem then
		return grossHubUIV2.__LogSystem
	end

	local t24 = {}
	local Frame = instanceNew("Frame")
	local UIListLayout = instanceNew("UIListLayout")

	Frame.Name = grossHubUIV2.RandomString()
	Frame.Parent = grossHubUIV2.ScreenGui
	Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame.BackgroundTransparency = 1
	Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new(0, 25, 0, 5 + math.abs(grossHubUIV2.ScreenGui.AbsolutePosition.Y))
	Frame.Size = UDim2.new(0, 25, 0, 25)
	UIListLayout.Parent = Frame
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 12)
	grossHubUIV2.__LogSystem = t24
	t24.new = function(p148, p149, p150)
		local v605 = p150 or 3
		local text = p149 or "Log"
		local text2 = p148 or "crosshairs"
		local Frame2 = instanceNew("Frame")
		local UICorner = instanceNew("UICorner")
		local UIStroke = instanceNew("UIStroke")
		local TextLabel = instanceNew("TextLabel")
		local Frame3 = instanceNew("Frame")
		local UICorner2 = instanceNew("UICorner")
		local TextLabel2 = instanceNew("TextLabel")
		local v615 = grossHubUIV2:CreateShadow(Frame2, true)

		Frame2.Name = grossHubUIV2.RandomString()
		Frame2.Parent = Frame
		Frame2.AnchorPoint = Vector2.new(0.5, 0)
		Frame2.BackgroundColor3 = Color3.fromRGB(20, 22, 27)
		Frame2.BackgroundTransparency = 1
		Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame2.BorderSizePixel = 0
		Frame2.ClipsDescendants = true
		Frame2.Position = UDim2.new(0, 0, 0, 0)
		Frame2.Size = UDim2.new(0, 0, 0, 20)
		Frame2.ZIndex = 130
		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = Frame2
		UIStroke.Transparency = 1
		UIStroke.Color = Color3.fromRGB(45, 48, 58)
		UIStroke.Parent = Frame2
		TextLabel.Name = grossHubUIV2.RandomString()
		TextLabel.Parent = Frame2
		TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundTransparency = 1
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0
		TextLabel.Position = UDim2.new(0, 25, 0, 2)
		TextLabel.Size = UDim2.new(0, 200, 0, 15)
		TextLabel.ZIndex = 132
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.Text = text
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.TextSize = 12
		TextLabel.TextTransparency = 1
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		Frame3.Name = grossHubUIV2.RandomString()
		Frame3.Parent = Frame2
		Frame3.AnchorPoint = Vector2.new(0, 0.5)
		Frame3.BackgroundColor3 = grossHubUIV2.AccentColor
		Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame3.BackgroundTransparency = 1
		Frame3.BorderSizePixel = 0
		Frame3.Position = UDim2.new(0, -2, 0.5, 0)
		Frame3.Size = UDim2.new(0, 5, 1, 0)
		Frame3.ZIndex = 131
		UICorner2.CornerRadius = UDim.new(0, 4)
		UICorner2.Parent = Frame3
		TextLabel2.Name = grossHubUIV2.RandomString()
		TextLabel2.Parent = Frame2
		TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel2.BorderSizePixel = 0
		TextLabel2.Position = UDim2.new(0, 7, 0, 3)
		TextLabel2.Size = UDim2.new(0, 15, 0, 15)
		TextLabel2.ZIndex = 133
		TextLabel2.FontFace = grossHubUIV2.BuiltInBold
		TextLabel2.Text = text2
		TextLabel2.TextColor3 = Color3.fromRGB(223, 223, 223)
		TextLabel2.TextSize = 13
		TextLabel2.TextTransparency = 1
		TextLabel2.TextWrapped = true
		grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, {
			Size = UDim2.new(0, v48:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(math.huge, math.huge)).X + 35, 0, 20),
			BackgroundTransparency = 0.075
		})
		task.delay(0.15, function()
			v615:Render(true)
			grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 0.650 })
			grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 0.25 })
			grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 0 })
			grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 0.25 })
			task.wait(v605 + 0.1)
			v615:Render(false)
			grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(UIStroke, tweenInfo2, { Transparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel, tweenInfo2, { TextTransparency = 1 })
			grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 1 })
			grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo2, { TextTransparency = 1 })
			task.wait(0.25)
			Frame2:Destroy()
		end)
	end

	return t24
end
grossHubUIV2.CreateIndicator = function()
	local Frame = instanceNew("Frame")
	local UIListLayout = instanceNew("UIListLayout")

	Frame.Name = grossHubUIV2.RandomString()
	Frame.Parent = grossHubUIV2.ScreenGui
	Frame.AnchorPoint = Vector2.new(0, 0.5)
	Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame.BackgroundTransparency = 1
	Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new(0, 15, 0.5, 0)
	Frame.Size = UDim2.new(0, 100, 0, 100)
	Frame.ZIndex = 15
	UIListLayout.Parent = Frame
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 10)

	local t25

	t25 = {
		Color = {
			Red = Color3.fromRGB(255, 102, 105),
			Green = Color3.fromRGB(135, 255, 143),
			White = Color3.fromRGB(186, 186, 186)
		},
		Root = Frame,
		new = function(p151)
			local v619 = grossHubUIV2:ProcessParams(p151, {
				Name = "Indicator",
				Icon = "crosshairs",
				Color = "Red"
			})
			local t26 = {
				CurrentColor = v619.Color,
				Visible = false
			}
			local Frame2 = instanceNew("Frame")
			local UICorner = instanceNew("UICorner")
			local Frame3 = instanceNew("Frame")
			local UICorner2 = instanceNew("UICorner")
			local UIGradient = instanceNew("UIGradient")
			local TextLabel = instanceNew("TextLabel")
			local TextLabel2 = instanceNew("TextLabel")
			local v628 = grossHubUIV2:CreateShadow(Frame2)

			Frame2.Name = grossHubUIV2.RandomString()
			Frame2.BackgroundColor3 = Color3.fromRGB(8, 8, 13)
			Frame2.BackgroundTransparency = 1
			Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame2.BorderSizePixel = 0
			Frame2.ClipsDescendants = true
			Frame2.Size = UDim2.new(0, 85, 0, 40)
			Frame2.ZIndex = 16
			Frame2.Visible = false
			Frame2:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
				if Frame2.BackgroundTransparency > 0.9 then
					Frame2.Parent = nil
					Frame2.Visible = false
				else
					Frame2.Parent = Frame
					Frame2.Visible = true
				end
			end)
			UICorner.CornerRadius = UDim.new(0, 25)
			UICorner.Parent = Frame2
			Frame3.Name = grossHubUIV2.RandomString()
			Frame3.Parent = Frame2
			Frame3.AnchorPoint = Vector2.new(0, 0.5)
			Frame3.BackgroundColor3 = Color3.fromRGB(186, 186, 186)
			Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame3.BorderSizePixel = 0
			Frame3.Position = UDim2.new(0, 2, 0.5, 0)
			Frame3.BackgroundTransparency = 1
			Frame3.Size = UDim2.new(0, 3, 0.649999976, 0)
			Frame3.ZIndex = 17
			UICorner2.CornerRadius = UDim.new(0, 25)
			UICorner2.Parent = Frame3
			UIGradient.Rotation = 90
			UIGradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(1, 1)
			})
			UIGradient.Parent = Frame3
			TextLabel.Name = grossHubUIV2.RandomString()
			TextLabel.Parent = Frame2
			TextLabel.AnchorPoint = Vector2.new(0, 0.5)
			TextLabel.BackgroundColor3 = Color3.fromRGB(186, 186, 186)
			TextLabel.BackgroundTransparency = 1
			TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel.BorderSizePixel = 0
			TextLabel.Position = UDim2.new(0, 10, 0.5, 0)
			TextLabel.Size = UDim2.new(0, 25, 0, 25)
			TextLabel.ZIndex = 17
			TextLabel.FontFace = grossHubUIV2.BuiltInBold
			TextLabel.Text = v619.Icon
			TextLabel.TextColor3 = Color3.fromRGB(186, 186, 186)
			TextLabel.TextSize = 21
			TextLabel.TextTransparency = 1
			TextLabel.TextWrapped = true
			TextLabel2.Name = grossHubUIV2.RandomString()
			TextLabel2.Parent = Frame2
			TextLabel2.AnchorPoint = Vector2.new(0, 0.5)
			TextLabel2.BackgroundColor3 = Color3.fromRGB(186, 186, 186)
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel2.BorderSizePixel = 0
			TextLabel2.Position = UDim2.new(0, 40, 0.5, 0)
			TextLabel2.Size = UDim2.new(1, -40, 0, 25)
			TextLabel2.ZIndex = 17
			TextLabel2.Font = Enum.Font.GothamBold
			TextLabel2.Text = v619.Name
			TextLabel2.TextColor3 = Color3.fromRGB(186, 186, 186)
			TextLabel2.TextSize = 20
			TextLabel2.TextTransparency = 1
			TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
			t26.Update = function()
				local h = v48:GetTextSize(TextLabel2.Text, TextLabel2.TextSize, TextLabel2.Font, Vector2.new(Infinity, Infinity))

				grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { Size = UDim2.new(0, h.X + 60, 0, 40) })
			end
			t26.SetRender = function(h, h)
				t26.Visible = h

				if h then
					grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 0.200 })
					grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 0, BackgroundColor3 = t25.Color[t26.CurrentColor] })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo3, { TextTransparency = 0.250, TextColor3 = t25.Color[t26.CurrentColor] })
					grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo3, { TextTransparency = 0.2, TextColor3 = t25.Color[t26.CurrentColor] })
					v628:Render(true)
				else
					grossHubUIV2.PlayAnimate(Frame2, tweenInfo2, { BackgroundTransparency = 1 })
					grossHubUIV2.PlayAnimate(Frame3, tweenInfo2, { BackgroundTransparency = 1, BackgroundColor3 = t25.Color[t26.CurrentColor] })
					grossHubUIV2.PlayAnimate(TextLabel, tweenInfo3, { TextTransparency = 1, TextColor3 = t25.Color[t26.CurrentColor] })
					grossHubUIV2.PlayAnimate(TextLabel2, tweenInfo3, { TextTransparency = 1, TextColor3 = t25.Color[t26.CurrentColor] })
					v628:Render(false)
				end

				t26.Update()
			end
			t26.Update()
			t26:SetRender(false)
			t26.SetColor = function(p152, p153)
				t26.CurrentColor = p153

				if t26.Visible then
					t26:SetRender(true)
				end
			end
			t26.SetText = function(p154, p155)
				v619.Name = p155
				TextLabel2.Text = v619.Name
				t26.Update()
			end

			return t26
		end
	}

	return t25
end
grossHubUIV2.CreateESPPreview = function(p156, p157)
	local v630 = grossHubUIV2:ProcessParams(p157, {
		Title = "ESP PREVIEW",
		Visible = false,
		Position = UDim2.new(1, -270, 1, -350),
		Image = grossHubUIV2.ESPPreviewAvatar,
		Name = "PLAYER",
		NameSide = "Top",
		Box = true,
		ShowName = true,
		Color = grossHubUIV2.AccentColor
	})
	local t27 = {
		Visible = v630.Visible == true,
		Signal = grossHubUIV2:CreateSignal(v630.Visible == true),
		NameSide = v630.NameSide
	}
	local Frame = instanceNew("Frame")
	local Frame2 = instanceNew("Frame")
	local UICorner = instanceNew("UICorner")
	local UIStroke = instanceNew("UIStroke")
	local Frame3 = instanceNew("Frame")
	local Frame4 = instanceNew("Frame")
	local TextLabel = instanceNew("TextLabel")
	local Frame5 = instanceNew("Frame")
	local UICorner2 = instanceNew("UICorner")
	local ImageLabel = instanceNew("ImageLabel")
	local Frame6 = instanceNew("Frame")
	local UIStroke2 = instanceNew("UIStroke")
	local TextLabel2 = instanceNew("TextLabel")

	Frame.Name = "GrossHubESPPreview"
	Frame.Parent = grossHubUIV2.ScreenGui
	Frame.Position = v630.Position
	Frame.Size = UDim2.fromOffset(250, 330)
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Active = true
	Frame.Visible = t27.Visible
	Frame.ZIndex = 29
	Frame2.Name = "Panel"
	Frame2.Parent = Frame
	Frame2.Size = UDim2.fromScale(1, 1)
	Frame2.BackgroundColor3 = Color3.fromRGB(8, 8, 13)
	Frame2.BackgroundTransparency = grossHubUIV2.EnabledBlur and 0.055 or 0.0255
	Frame2.BorderSizePixel = 0
	Frame2.ClipsDescendants = true
	Frame2.ZIndex = 30
	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = Frame2
	UIStroke.Color = Color3.fromRGB(45, 48, 58)
	UIStroke.Transparency = 0.65
	UIStroke.Thickness = 1
	UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	UIStroke.Parent = Frame2

	local v645 = grossHubUIV2:CreateShadow(Frame2)

	v645:Render(t27.Visible)

	if grossHubUIV2.EnabledBlur then
		grossHubUIV2:CreateBlurModule(Frame2, t27.Signal)
	end

	Frame3.Name = "Header"
	Frame3.Parent = Frame2
	Frame3.Size = UDim2.new(1, 0, 0, 38)
	Frame3.BackgroundTransparency = 1
	Frame3.Active = true
	Frame3.ZIndex = 31
	Frame4.Name = "Divider"
	Frame4.Parent = Frame3
	Frame4.AnchorPoint = Vector2.new(0, 1)
	Frame4.Position = UDim2.fromScale(0, 1)
	Frame4.Size = UDim2.new(1, 0, 0, 1)
	Frame4.BackgroundColor3 = Color3.fromRGB(42, 45, 56)
	Frame4.BackgroundTransparency = 0.3
	Frame4.BorderSizePixel = 0
	Frame4.ZIndex = 32
	TextLabel.Parent = Frame3
	TextLabel.Position = UDim2.fromScale(0, 0)
	TextLabel.Size = UDim2.fromScale(1, 1)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = v630.Title
	TextLabel.TextColor3 = Color3.fromRGB(235, 237, 244)
	TextLabel.TextSize = 12
	TextLabel.TextXAlignment = Enum.TextXAlignment.Center
	TextLabel.TextYAlignment = Enum.TextYAlignment.Center
	TextLabel.ZIndex = 32
	Frame5.Name = "Stage"
	Frame5.Parent = Frame2
	Frame5.Position = UDim2.fromOffset(12, 50)
	Frame5.Size = UDim2.new(1, -24, 1, -62)
	Frame5.BackgroundColor3 = Color3.fromRGB(12, 13, 19)
	Frame5.BackgroundTransparency = 0.2
	Frame5.BorderSizePixel = 0
	Frame5.ClipsDescendants = true
	Frame5.ZIndex = 31
	UICorner2.CornerRadius = UDim.new(0, 6)
	UICorner2.Parent = Frame5
	ImageLabel.Name = "Avatar"
	ImageLabel.Parent = Frame5
	ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel.Position = UDim2.fromScale(0.5, 0.53)
	ImageLabel.Size = UDim2.new(1, -18, 1, -18)
	ImageLabel.BackgroundTransparency = 1
	ImageLabel.Image = v630.Image
	ImageLabel.ScaleType = Enum.ScaleType.Fit
	ImageLabel.ZIndex = 32
	Frame6.Name = "Box"
	Frame6.Parent = Frame5
	Frame6.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame6.Position = UDim2.fromScale(0.5, 0.5)
	Frame6.Size = UDim2.new(0.58, 0, 0.72, 0)
	Frame6.BackgroundTransparency = 1
	Frame6.BorderSizePixel = 0
	Frame6.Visible = v630.Box == true
	Frame6.ZIndex = 33
	UIStroke2.Color = v630.Color
	UIStroke2.Thickness = 1.5
	UIStroke2.Transparency = 0
	UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	UIStroke2.Parent = Frame6
	TextLabel2.Name = "ESPName"
	TextLabel2.Parent = Frame5
	TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
	TextLabel2.Position = UDim2.fromScale(0.5, 0.09)
	TextLabel2.Size = UDim2.fromOffset(120, 18)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Active = true
	TextLabel2.Font = Enum.Font.GothamBold
	TextLabel2.Text = tostring(v630.Name)
	TextLabel2.TextColor3 = v630.Color
	TextLabel2.TextSize = 11
	TextLabel2.TextStrokeColor3 = Color3.new(0, 0, 0)
	TextLabel2.TextStrokeTransparency = 0.35
	TextLabel2.Visible = v630.ShowName == true
	TextLabel2.ZIndex = 34
	grossHubUIV2.Drag(Frame3, Frame, 0.1)

	local u646 = false
	local NameSide = v630.NameSide

	local function v648()
		local AbsoluteSize = Frame5.AbsoluteSize
		local X = AbsoluteSize.X > 0 and AbsoluteSize.X or 226
		local Y = AbsoluteSize.Y > 0 and AbsoluteSize.Y or 268
		local textSize = v48:GetTextSize(TextLabel2.Text, TextLabel2.TextSize, TextLabel2.Font, Vector2.new(math.huge, 18))

		return {
			Top = Vector2.new(0.5, 0.14 - (textSize.Y / 2 + 7) / Y),
			Right = Vector2.new(0.79 + (textSize.X / 2 + 7) / X, 0.5),
			Bottom = Vector2.new(0.5, 0.86 + (textSize.Y / 2 + 7) / Y),
			Left = Vector2.new(0.21 - (textSize.X / 2 + 7) / X, 0.5)
		}
	end
	local function v653(p158)
		local tostring_ = tostring
		local v655 = p158
		local v656 = tostring_(v655 or "Top")
		local nameSide = string.upper(string.sub(v656, 1, 1)) .. string.lower(string.sub(v656, 2))
		local v658 = v648()

		if not v658[nameSide] then
			nameSide = "Top"
		end

		t27.NameSide = nameSide
		t27.NamePosition = v658[nameSide]
		TextLabel2.Position = UDim2.fromScale(t27.NamePosition.X, t27.NamePosition.Y)

		if type(v630.NameSideChanged) == "function" then
			v630.NameSideChanged(nameSide)
		end
	end
	local function v659(p159)
		local AbsoluteSize = Frame5.AbsoluteSize

		if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
			return
		end

		local vector2 = Vector2.new(math.clamp((p159.Position.X - Frame5.AbsolutePosition.X) / AbsoluteSize.X, 0.02, 0.98), math.clamp((p159.Position.Y - Frame5.AbsolutePosition.Y) / AbsoluteSize.Y, 0.035, 0.965))

		TextLabel2.Position = UDim2.fromScale(vector2.X, vector2.Y)

		local v662 = vector2 - Vector2.new(0.5, 0.5)

		NameSide = math.abs(v662.X / 0.29) > math.abs(v662.Y / 0.36) and (v662.X > 0 and "Right" or "Left") or v662.Y > 0 and "Bottom" or "Top"
	end

	v653(v630.NameSide)
	grossHubUIV2:AddSignal(TextLabel2.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end

		u646 = true
		NameSide = t27.NameSide
		v659(input)

		local connection

		connection = input.Changed:Connect(function()
			if input.UserInputState ~= Enum.UserInputState.End then
				return
			end

			u646 = false
			v653(NameSide)
			connection:Disconnect()
		end)
	end))
	grossHubUIV2:AddSignal(v47.InputChanged:Connect(function(input)
		if u646 then
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				v659(input)
			end
		end
	end))
	t27.SetVisible = function(p160, p161)
		t27.Visible = p161 == true
		Frame.Visible = t27.Visible
		t27.Signal:SetValue(t27.Visible)
		v645:Render(t27.Visible)
	end
	t27.SetBox = function(p162, p163)
		Frame6.Visible = p163 == true
	end
	t27.SetNameVisible = function(p164, p165)
		TextLabel2.Visible = p165 == true
	end
	t27.SetName = function(p166, p167)
		TextLabel2.Text = tostring(p167 or "PLAYER")
		v653(t27.NameSide)
	end
	t27.SetNamePosition = function(p168, p169)
		local v664 = p169 - Vector2.new(0.5, 0.5)

		v653(math.abs(v664.X) > math.abs(v664.Y) and (v664.X > 0 and "Right" or "Left") or v664.Y > 0 and "Bottom" or "Top")
	end
	t27.GetNamePosition = function()
		return t27.NamePosition
	end
	t27.SetNameSide = function(p170, p171)
		v653(p171)
	end
	t27.GetNameSide = function()
		return t27.NameSide
	end
	t27.SetColor = function(p172, p173)
		UIStroke2.Color = p173
		TextLabel2.TextColor3 = p173
	end
	t27.SetImage = function(p174, p175)
		ImageLabel.Image = grossHubUIV2:ResolveImage(p175, "esp-preview-custom.webp", grossHubUIV2.ESPPreviewAvatar)
	end
	t27.Destroy = function()
		t27.Signal:SetValue(false)
		v645:Render(false)

		if Frame then
			Frame:Destroy()
		end
	end
	t27.Instance = Frame
	t27.Panel = Frame2
	t27.Avatar = ImageLabel

	return t27
end
grossHubUIV2.CreateKeybindList = function(p176, p177)
	local v665 = grossHubUIV2:ProcessParams(p177, {
		Title = "KEYBIND",
		Visible = true,
		Position = UDim2.new(1, -250, 0, 55)
	})
	local t28 = {
		Items = {},
		Visible = v665.Visible == true,
		Signal = grossHubUIV2:CreateSignal(v665.Visible == true)
	}
	local Frame = instanceNew("Frame")
	local Frame2 = instanceNew("Frame")
	local UICorner = instanceNew("UICorner")
	local UIStroke = instanceNew("UIStroke")
	local Frame3 = instanceNew("Frame")
	local Frame4 = instanceNew("Frame")
	local TextLabel = instanceNew("TextLabel")
	local Frame5 = instanceNew("Frame")
	local UIListLayout = instanceNew("UIListLayout")

	Frame.Name = "GrossHubKeybindHUD"
	Frame.Parent = grossHubUIV2.ScreenGui
	Frame.Position = v665.Position
	Frame.Size = UDim2.fromOffset(230, 38)
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Active = true
	Frame.Visible = t28.Visible
	Frame.ZIndex = 29
	Frame2.Name = "Panel"
	Frame2.Parent = Frame
	Frame2.Position = UDim2.fromScale(0, 0)
	Frame2.Size = UDim2.fromOffset(230, 38)
	Frame2.BackgroundColor3 = Color3.fromRGB(8, 8, 13)
	Frame2.BackgroundTransparency = grossHubUIV2.EnabledBlur and 0.055 or 0.0255
	Frame2.BorderSizePixel = 0
	Frame2.Active = true
	Frame2.ClipsDescendants = true
	Frame2.ZIndex = 30
	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = Frame2
	UIStroke.Color = Color3.fromRGB(45, 48, 58)
	UIStroke.Transparency = 0.65
	UIStroke.Thickness = 1
	UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	UIStroke.Parent = Frame2

	local v676 = grossHubUIV2:CreateShadow(Frame2)

	v676:Render(t28.Visible)

	if grossHubUIV2.EnabledBlur then
		grossHubUIV2:CreateBlurModule(Frame2, t28.Signal)
	end

	Frame3.Name = "Header"
	Frame3.Parent = Frame2
	Frame3.Size = UDim2.new(1, 0, 0, 38)
	Frame3.BackgroundTransparency = 1
	Frame3.Active = true
	Frame3.ZIndex = 31
	Frame4.Name = "Divider"
	Frame4.Parent = Frame3
	Frame4.AnchorPoint = Vector2.new(0, 1)
	Frame4.Position = UDim2.fromScale(0, 1)
	Frame4.Size = UDim2.new(1, 0, 0, 1)
	Frame4.BackgroundColor3 = Color3.fromRGB(42, 45, 56)
	Frame4.BackgroundTransparency = 0.3
	Frame4.BorderSizePixel = 0
	Frame4.ZIndex = 32
	TextLabel.Parent = Frame3
	TextLabel.Position = UDim2.fromScale(0, 0)
	TextLabel.Size = UDim2.fromScale(1, 1)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = v665.Title
	TextLabel.TextColor3 = Color3.fromRGB(235, 237, 244)
	TextLabel.TextSize = 12
	TextLabel.TextXAlignment = Enum.TextXAlignment.Center
	TextLabel.TextYAlignment = Enum.TextYAlignment.Center
	TextLabel.ZIndex = 32
	Frame5.Parent = Frame2
	Frame5.Position = UDim2.fromOffset(0, 38)
	Frame5.Size = UDim2.new(1, 0, 0, 0)
	Frame5.BackgroundTransparency = 1
	Frame5.ClipsDescendants = true
	Frame5.ZIndex = 31
	UIListLayout.Parent = Frame5
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local function v677()
		local n4 = 0

		for _, v in next, t28.Items, nil do
			if v.Visible then
				n4 += 1
			end
		end

		Frame5.Size = UDim2.new(1, 0, 0, n4 * 28)
		Frame.Size = UDim2.fromOffset(230, 38 + n4 * 28)
		Frame2.Size = UDim2.fromOffset(230, 38 + n4 * 28)
	end

	grossHubUIV2.Drag(Frame3, Frame, 0.1)
	t28.Add = function(p178, p179, p180, p181)
		local t29 = {
			Visible = true,
			Active = p181 == true
		}
		local Frame6 = instanceNew("Frame")
		local Frame7 = instanceNew("Frame")
		local UICorner2 = instanceNew("UICorner")
		local TextLabel2 = instanceNew("TextLabel")
		local TextLabel3 = instanceNew("TextLabel")

		Frame6.Parent = Frame5
		Frame6.Size = UDim2.new(1, 0, 0, 28)
		Frame6.BackgroundColor3 = grossHubUIV2.MainColor
		Frame6.BackgroundTransparency = 1
		Frame6.BorderSizePixel = 0
		Frame6.ZIndex = 31
		Frame7.Parent = Frame6
		Frame7.Position = UDim2.fromOffset(12, 11)
		Frame7.Size = UDim2.fromOffset(6, 6)
		Frame7.BorderSizePixel = 0
		Frame7.ZIndex = 32
		UICorner2.CornerRadius = UDim.new(1, 0)
		UICorner2.Parent = Frame7
		TextLabel2.Parent = Frame6
		TextLabel2.Position = UDim2.fromOffset(26, 0)
		TextLabel2.Size = UDim2.new(1, -96, 1, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Font = Enum.Font.GothamMedium
		TextLabel2.Text = tostring(p179 or "Bind")
		TextLabel2.TextColor3 = Color3.fromRGB(220, 222, 230)
		TextLabel2.TextSize = 11
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.ZIndex = 32
		TextLabel3.Parent = Frame6
		TextLabel3.Position = UDim2.new(1, -72, 0, 0)
		TextLabel3.Size = UDim2.fromOffset(60, 28)
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Font = Enum.Font.GothamBold
		TextLabel3.Text = string.upper(tostring(p180 or "NONE"))
		TextLabel3.TextColor3 = grossHubUIV2.AccentColor
		TextLabel3.TextSize = 10
		TextLabel3.TextXAlignment = Enum.TextXAlignment.Right
		TextLabel3.ZIndex = 32

		local function v687()
			Frame7.BackgroundColor3 = t29.Active and grossHubUIV2.AccentColor or Color3.fromRGB(68, 70, 80)
			TextLabel2.TextTransparency = t29.Active and 0 or 0.4
			TextLabel3.TextTransparency = t29.Active and 0 or 0.45
		end

		t29.SetActive = function(p182, p183)
			t29.Active = p183 == true
			v687()
		end
		t29.SetKey = function(p184, p185)
			TextLabel3.Text = string.upper(tostring(p185 or "NONE"))
		end
		t29.SetText = function(p186, p187)
			TextLabel2.Text = tostring(p187 or "Bind")
		end
		t29.SetVisible = function(p188, p189)
			t29.Visible = p189 == true
			Frame6.Visible = t29.Visible
			v677()
		end
		t29.Instance = Frame6
		table.insert(t28.Items, t29)
		v687()
		v677()

		return t29
	end
	t28.SetVisible = function(p190, p191)
		t28.Visible = p191 == true
		Frame.Visible = t28.Visible
		t28.Signal:SetValue(t28.Visible)
		v676:Render(t28.Visible)
	end
	t28.Destroy = function()
		t28.Signal:SetValue(false)
		v676:Render(false)

		if Frame then
			Frame:Destroy()
		end
	end
	t28.Instance = Frame
	t28.Panel = Frame2

	return t28
end
grossHubUIV2.Unload = function()
	if grossHubUIV2.__Unloaded then
		return
	end

	grossHubUIV2.__Unloaded = true

	for _, v in next, grossHubUIV2.Windows, nil do
		v.__Destroyed = true

		if v.Set3DRender then
			pcall(v.Set3DRender, v, false)
		end
	end

	for _, v in next, grossHubUIV2.GlobalSignals, nil do
		pcall(v.Disconnect, v)
	end

	table.clear(grossHubUIV2.GlobalSignals)
	table.clear(grossHubUIV2.Windows)
	table.clear(grossHubUIV2.Flags)

	if grossHubUIV2.ScreenGui and grossHubUIV2.ScreenGui.Parent then
		grossHubUIV2.ScreenGui:Destroy()
	end

	if genv.__GROSSHUB_UI_V2_LIBRARY == grossHubUIV2 then
		genv.__GROSSHUB_UI_V2_LIBRARY = nil
	end
end
grossHubUIV2.DestroyAll = grossHubUIV2.Unload
genv.__GROSSHUB_UI_V2_LIBRARY = grossHubUIV2
genv.GrossHubUIV2 = grossHubUIV2

do
	local genv2 = getgenv and getgenv() or _G
	local GrossHubUIV22 = genv2.GrossHubUIV2 or genv2.__GROSSHUB_UI_V2_LIBRARY

	assert(GrossHubUIV22, "GrossHub UI Lib V2 nao carregada")

	local grossHubUI = {
		Config = {
			Folder = "GrossHub/sintonia"
		}
	}
	local UserInputService = game:GetService("UserInputService")
	local TextService = game:GetService("TextService")
	local t30 = {
		user = "person",
		cross = "mascara",
		["repeat"] = "two-arrows-spin-clockwise",
		["trash-2"] = "trash-can",
		wrench = "gear",
		target = "crosshairs",
		crosshair = "crosshairs",
		globe = "globe-detailed",
		["map-pin"] = "location-pin-map",
		hammer = "hammer-code",
		car = "compass",
		settings = "gear"
	}

	local function resolveIcon(p192)
		local v699 = t30[p192] or p192

		return v699 or "crosshairs"
	end

	grossHubUI.ResolveIcon = resolveIcon

	local function v700(p193)
		return getgenv and getgenv()[p193] or getfenv and getfenv(0)[p193] or _G and _G[p193]
	end
	local function v701(p194)
		local v702 = v700("isfolder")
		local v703 = v700("makefolder")

		if not v702 or not v703 then
			return false
		end

		local s3 = ""

		for match in string.gmatch(p194, "[^/]+") do
			s3 = s3 == "" and match or s3 .. "/" .. match

			if not v702(s3) then
				v703(s3)
			end
		end

		return true
	end

	grossHubUI.Config.isSupported = function()
		return v700("writefile") ~= nil and v700("readfile") ~= nil and v700("listfiles") ~= nil and v700("isfolder") ~= nil and v700("makefolder") ~= nil
	end
	grossHubUI.Config._sanitize = function(p195)
		return tostring(p195 or ""):gsub("[^%w%-_ ]", ""):gsub("^%s+", ""):gsub("%s+$", "")
	end
	grossHubUI.Config.list = function()
		local t31 = {}
		local v707 = v700("listfiles")

		if not v707 or not v701(grossHubUI.Config.Folder) then
			return t31
		end

		local ok, result = pcall(v707, grossHubUI.Config.Folder)

		if not ok then
			return t31
		end

		for _, v in ipairs(result) do
			local match = tostring(v):match("([^/\\]+)%.json$")

			if match then
				t31[#t31 + 1] = match
			end
		end

		table.sort(t31)

		return t31
	end
	grossHubUI.Config.save = function(p196, p197)
		local v713 = grossHubUI.Config._sanitize(p196)

		if v713 == "" then
			return false, "nome invalido"
		end

		if not grossHubUI.Config.isSupported() or not v701(grossHubUI.Config.Folder) then
			return false, "executor sem filesystem"
		end

		local ok, result = pcall(function()
			return game:GetService("HttpService"):JSONEncode(p197 or {})
		end)

		if not ok then
			return false, "falha ao serializar"
		end

		local ok2 = pcall(v700("writefile"), grossHubUI.Config.Folder .. "/" .. v713 .. ".json", result)
		local v717 = ok2

		if ok2 then
		end

		return v717, "falha ao escrever"
	end
	grossHubUI.Config.load = function(p198)
		local v718 = grossHubUI.Config._sanitize(p198)
		local v719 = v700("readfile")

		if not (v718 ~= "" and v719) then
			return nil, "config invalida"
		end

		local ok, result = pcall(v719, grossHubUI.Config.Folder .. "/" .. v718 .. ".json")

		if not ok then
			return nil, "falha ao ler"
		end

		local ok2, result2 = pcall(function()
			return game:GetService("HttpService"):JSONDecode(result)
		end)
		local v724 = ok2 and result2 or nil

		if ok2 then
		end

		return v724, "arquivo corrompido"
	end
	grossHubUI.Config.delete = function(p199)
		local v725 = grossHubUI.Config._sanitize(p199)
		local v726 = v700("delfile")

		if v725 ~= "" then
			if v726 then
				local ok = pcall(v726, grossHubUI.Config.Folder .. "/" .. v725 .. ".json")
				local v728 = ok

				if ok then
				end

				return v728, "falha ao apagar"
			end
		end

		return false, "falha ao apagar"
	end

	local function v729(p200, p201)
		if p201 and p201 ~= "" and type(p200.ToolTip) == "function" then
			p200:ToolTip(p201)
		end
	end
	local function v730(p202, p203, p204, p205)
		return {
			Instance = p203.Root,
			Native = p202,
			Get = function()
				local value = p202:GetValue()

				return p204 and p204(value) or value
			end,
			Set = function(p206, p207)
				p202:SetValue(p205 and p205(p207) or p207)
			end,
			SetOptions = function(p208, p209)
				if p202.SetValues then
					p202:SetValues(p209 or {})
				end
			end
		}
	end

	local t32 = {}

	t32.__index = t32

	local function order(p210)
		p210._nextOrder = (p210._nextOrder or 0) + 1

		return p210._nextOrder
	end

	t32._order = order

	local function v734(p211, p212)
		if p212 then
			p212.LayoutOrder = p211:_order()
		end
	end

	t32._row = function(p213, p214)
		local v735 = p213.Native:AddLabel(tostring(p214.Text or p214.Name or "Controle"))

		v734(p213, v735.Root)
		v729(v735, p214.Hint or p214.ToolTip)

		return v735
	end
	t32.AddToggle = function(p215, p216)
		local v736 = p216 or {}
		local v737 = p215:_row(v736)

		return v730(v737:AddToggle({
			Default = v736.Default == true,
			Callback = v736.Callback or function()
			end,
			Flag = v736.Flag
		}), v737)
	end
	t32.AddSlider = function(p217, p218)
		local v738 = p218 or {}
		local v739 = p217:_row(v738)
		local match = tostring(tonumber(v738.Step) or 1):match("%.(%d+)")

		return v730(v739:AddSlider({
			Default = tonumber(v738.Default) or 0,
			Min = tonumber(v738.Min) or 0,
			Max = tonumber(v738.Max) or 100,
			Rounding = match and #match or 0,
			Type = v738.Suffix or "",
			Callback = v738.Callback or function()
			end,
			Flag = v738.Flag
		}), v739)
	end
	t32.AddDropdown = function(p219, p220)
		local v741 = p220 or {}
		local v742 = p219:_row(v741)

		return v730(v742:AddDropdown({
			Default = v741.Default,
			Values = v741.Options or v741.Values or {},
			Multi = v741.Multi == true,
			Callback = v741.Callback or function()
			end,
			Flag = v741.Flag
		}), v742)
	end
	t32.AddTextbox = function(p221, p222)
		local v743 = p222 or {}
		local v744 = p221:_row(v743)

		return v730(v744:AddTextInput({
			Default = v743.Default or "",
			Placeholder = v743.Placeholder or "",
			Numeric = v743.Numeric == true,
			Callback = v743.Callback or function()
			end,
			Flag = v743.Flag
		}), v744)
	end
	t32.AddTextInput = t32.AddTextbox
	t32.AddKeybind = function(p223, p224)
		local v745 = p224 or {}
		local v746 = p223:_row(v745)
		local Default = v745.Default

		local function v748(p225)
			if typeof(p225) == "EnumItem" then
				return p225
			end

			local ok, result = pcall(function()
				return Enum.KeyCode[tostring(p225)]
			end)

			return ok and result or p225
		end

		local v751 = v746:AddKeybind({
			Default = typeof(Default) == "EnumItem" and Default.Name or Default,
			Callback = function(p226)
				Default = v748(p226)

				if v745.OnChanged then
					v745.OnChanged(Default)
				end
			end,
			Flag = v745.Flag
		})

		GrossHubUIV22:AddSignal(UserInputService.InputBegan:Connect(function(input, gameProcessed)
			if not gameProcessed and input.UserInputType == Enum.UserInputType.Keyboard and not UserInputService:GetFocusedTextBox() and v745.Callback and input.KeyCode == v748(Default) then
				v745.Callback()
			end
		end))

		local function v752()
			return v748(Default)
		end
		local function v753(p227)
			Default = v748(p227)

			return typeof(Default) == "EnumItem" and Default.Name or Default
		end

		return v730(v751, v746, v752, v753)
	end
	t32.AddButton = function(p228, p229)
		local v754 = p229 or {}
		local Native = p228.Native
		local v756 = Native
		local AddButton = Native.AddButton
		local tostring_ = tostring
		local Text = v754.Text or v754.Name
		local t33 = {
			Name = tostring_(Text or "Button"),
			Icon = "mouse-button-left",
			ToolTip = v754.Hint or v754.ToolTip,
			Callback = v754.Callback or function()
			end
		}
		local v761 = AddButton(v756, t33)

		v734(p228, v761.Root)

		return {
			Instance = v761.Root,
			Label = v761.Label,
			Icon = v761.Icon,
			Native = v761
		}
	end
	t32.AddLabel = function(p230, p231)
		local v762 = p230.Native:AddLabel(tostring(p231 or ""), true)

		v734(p230, v762.Root)

		local TextLabel = v762.Root and v762.Root:FindFirstChildWhichIsA("TextLabel")

		if not TextLabel then
			return {
				Instance = v762.Root,
				Native = v762,
				SetText = function(p232, p233)
					v762:SetText(p233)
				end
			}
		end

		TextLabel.TextWrapped = true
		TextLabel.TextTruncate = Enum.TextTruncate.None
		TextLabel.TextYAlignment = Enum.TextYAlignment.Center

		local Offset = TextLabel.Position.Y.Offset

		if Offset < 0 then
			Offset = 0
		end

		TextLabel.Size = UDim2.new(1, -22, 1, -Offset * 2)

		local Offset2 = v762.Root.Size.Y.Offset

		if Offset2 < 2 then
			Offset2 = 30
		end

		local function v766()
			if not v762.Root.Parent then
				return
			end

			local X = TextLabel.AbsoluteSize.X

			if X <= 1 then
				X = math.max(1, v762.Root.AbsoluteSize.X - 22)
			end

			v762.Root.Size = UDim2.new(1, 0, 0, math.max(Offset2, TextService:GetTextSize(TextLabel.RichText and TextLabel.Text:gsub("<[^>]->", "") or TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(X, math.huge)).Y + Offset * 2 + 4))
		end

		GrossHubUIV22:AddSignal(TextLabel:GetPropertyChangedSignal("Text"):Connect(v766))
		GrossHubUIV22:AddSignal(v762.Root:GetPropertyChangedSignal("AbsoluteSize"):Connect(v766))
		task.defer(v766)
		task.delay(0.25, v766)

		return {
			Instance = TextLabel,
			Native = v762,
			SetText = function(p234, p235)
				TextLabel.Text = tostring(p235)
			end
		}
	end
	grossHubUI.MergeKeybindRow = function(p236, p237)
		local Instance_2 = p236 and p236.Instance
		local Instance_3 = p237 and p237.Instance

		if not Instance_2 or not Instance_3 then
			return p237
		end

		local function v770(p238)
			for _, child in ipairs(p238:GetChildren()) do
				if child:IsA("Frame") then
					if child:FindFirstChildWhichIsA("UIListLayout") then
						return child
					end
				end
			end
		end

		local v773 = v770(Instance_3)
		local v774 = v770(Instance_2)

		if not v773 or not v774 then
			return p237
		end

		local n5 = 0

		for _, child in ipairs(v774:GetChildren()) do
			if child:IsA("GuiObject") and child.LayoutOrder < n5 then
				n5 = child.LayoutOrder
			end
		end

		for _, child in ipairs(v773:GetChildren()) do
			if child:IsA("GuiObject") then
				child.LayoutOrder = n5 - 1
				child.Parent = v774
			end
		end

		Instance_3:Destroy()

		return p237
	end
	t32.AddDivider = function(p239, p240)
		return p239:AddLabel("â€” " .. tostring(p240 or "") .. " â€”")
	end

	local t34 = {}

	t34.__index = t34
	t34.AddSection = function(p241, p242)
		local v781 = p241.Tab.Native:AddSection({
			Name = tostring(p242 or "SECAO"),
			Position = p241.Position
		})

		return setmetatable({
			Native = v781,
			Body = v781.Root,
			Container = v781.Frame,
			_nextOrder = 0
		}, t32)
	end

	t34.AddGroupBox = t34.AddSection

	local t35 = {}

	t35.__index = t35
	t35.AddColumn = function(p243)
		p243.ColumnCount += 1

		return setmetatable({
			Tab = p243,
			Position = p243.ColumnCount % 2 == 1 and "left" or "right"
		}, t34)
	end
	t35.AddSection = function(p244, p245)
		if not p244.DefaultColumn then
			p244.DefaultColumn = p244:AddColumn()
		end

		return p244.DefaultColumn:AddSection(p245)
	end

	t35.AddGroupBox = t35.AddSection

	local t36 = {}

	t36.__index = t36
	t36.AddTopTab = function(p246, p247)
		local v784 = p247 or {}

		return setmetatable({
			Native = p246.Window.Native:AddTab({
				Name = v784.Name or "Tab",
				Icon = resolveIcon(v784.Icon)
			}),
			ColumnCount = 0
		}, t35)
	end

	local t37 = {}

	t37.__index = t37
	t37._track = function(p248, p249)
		return GrossHubUIV22:AddSignal(p249)
	end
	t37.SetVisible = function(p250, p251)
		local targetVisible = p251 == true

		p250._targetVisible = targetVisible
		p250.Native:SetVisible(targetVisible)
	end
	t37.Toggle = function(p252)
		local now = os.clock()

		if now - (p252._lastToggleAt or 0) < 0.22 then
			return
		end

		p252._lastToggleAt = now
		p252:SetVisible(not p252._targetVisible)
	end
	t37.ToggleInterface = t37.Toggle
	t37.SetUser = function(p253, p254)
		local v788 = p254 or {}

		p253.Native:SetAccount({
			Username = v788.Username or game:GetService("Players").LocalPlayer.DisplayName,
			Profile = v788.Profile or GrossHubUIV22.UserProfile,
			Expires = "Gross Membro"
		})
	end
	t37.Notify = function(p255, p256)
		return p255.Native:Notify(p256)
	end
	t37.Destroy = function(p257)
		return p257.Native:Destroy()
	end
	t37.AddSideTab = function(p258, p259)
		local v789 = p259 or {}

		p258.Native:AddTabLabel(v789.Name or v789.Group or "SECAO")

		return setmetatable({
			Window = p258
		}, t36)
	end

	local t38 = {
		Background = Color3.fromRGB(8, 8, 13),
		Panel = Color3.fromRGB(17, 18, 24),
		Card = Color3.fromRGB(25, 27, 33),
		Border = Color3.fromRGB(45, 48, 58),
		Accent = GrossHubUIV22.AccentColor,
		Text = Color3.fromRGB(235, 237, 244),
		TextMuted = Color3.fromRGB(150, 152, 160),
		Cyan = Color3.fromRGB(75, 245, 255)
	}

	grossHubUI.CreateWindow = function(p260, p261)
		local v791 = p261 or {}
		local v792 = GrossHubUIV22:ResolveImage(v791.LogoUrl, "sintonia-logo.png", GrossHubUIV22.GrossHubIcon)
		local v793 = GrossHubUIV22:CreateWindow({
			Name = "Gross Hub",
			Content = v791.Subtitle or "Sintonia V2",
			Logo = v792,
			TitleImage = GrossHubUIV22.GrossHubWordmark,
			Size = UDim2.fromOffset(tonumber(v791.Width) or 900, tonumber(v791.Height) or 560),
			ConfigFolder = "GrossHub/configs/sintonia-v2",
			Enable3DRenderer = false,
			Responsive = true,
			Keybind = false
		})
		local v794 = tonumber(v791.ToggleButtonSize) or 48
		local v795 = tonumber(v791.ToggleButtonImageInset) or 0
		local ImageButton = instanceNew("ImageButton")

		ImageButton.Name = "GrossHubSintoniaToggle"
		ImageButton.Parent = GrossHubUIV22.ScreenGui
		ImageButton.Position = UDim2.new(0, 14, 0.5, -v794 / 2)
		ImageButton.Size = UDim2.fromOffset(v794, v794)
		ImageButton.BackgroundColor3 = t38.Panel
		ImageButton.BackgroundTransparency = 0.08
		ImageButton.BorderSizePixel = 0
		ImageButton.Image = ""
		ImageButton.ZIndex = 80
		instanceNew("UICorner", ImageButton).CornerRadius = UDim.new(1, 0)

		local UIStroke = instanceNew("UIStroke", ImageButton)

		UIStroke.Color = t38.Border
		UIStroke.Thickness = 1

		local ImageLabel = instanceNew("ImageLabel")

		ImageLabel.Name = "Glyph"
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Position = UDim2.fromOffset(v795, v795)
		ImageLabel.Size = UDim2.new(1, -v795 * 2, 1, -v795 * 2)
			ImageLabel.Image = GrossHubUIV22:ResolveImage(v791.ToggleButtonImage, "grosshub-toggle-120694317945692.png", v792)
		ImageLabel.ScaleType = Enum.ScaleType.Fit
		ImageLabel.ZIndex = 81
		ImageLabel.Parent = ImageButton
		instanceNew("UICorner", ImageLabel).CornerRadius = UDim.new(1, 0)

		local obj = setmetatable({
			Native = v793,
			Root = v793.Frame,
			ScreenGui = GrossHubUIV22.ScreenGui,
			ToggleButton = ImageButton,
			Theme = t38,
			_targetVisible = true
		}, t37)

	GrossHubUIV22:AddSignal(ImageButton.Activated:Connect(function()
		obj:Toggle()
	end))

	GrossHubUIV22:AddSignal(v47.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.RightShift then
			obj:Toggle()
		end
	end))

	return obj
	end
	grossHubUI.CreateLoader = function(p262, p263)
		local t39 = {
			Closed = false,
			Close = function(p264)
				p264.Closed = true
			end
		}

		task.defer(function()
			if not t39.Closed and p263 and p263.OnLoad then
				p263.OnLoad()
			end
		end)

		return t39
	end
	grossHubUI.DestroyAll = function()
		GrossHubUIV22:Unload()
	end
	genv2.GrossHubUI = grossHubUI
	genv2.__GROSSHUB_UI_LIBRARY = grossHubUI
	genv2.__KNWARE_UI_LIBRARY = grossHubUI
end
-- Grosstar public facade.
do
    local env = getgenv and getgenv() or _G
    local library = env.GrossHubUI or env.__GROSSHUB_UI_LIBRARY
    if library then
        library.Name = "Grosstar"
        library.Version = "1.0.0"
        library.Icons = library.Icons or {
            Home = "home",
            User = "user",
            Settings = "settings",
            Search = "magnifying-glass",
            Eye = "eye",
            Shield = "shield-check",
            Target = "crosshairs",
            Location = "location-pin",
            Shopping = "shopping-basket",
            Sun = "sun",`r`n            Star = "star",
            Check = "check",
            Close = "x",
            Plus = "plus-large",
            Minus = "minus-large"
        }
        library.ResolveIcon = library.ResolveIcon or function(_, name)
            return library.Icons[name] or name
        end
        env.Grosstar = library
        env.__GROSSTAR_LIBRARY = library
    end
end

local env = getgenv and getgenv() or _G
return env.Grosstar or env.__GROSSTAR_LIBRARY or env.GrossHubUI

