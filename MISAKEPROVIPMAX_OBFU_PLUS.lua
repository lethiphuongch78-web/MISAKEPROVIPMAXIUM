-- MISAKE runtime string decoder
local function __MskDecode(__v)
    local __t = {}
    for __i = 1, #__v do
        __t[__i] = string.char((string.byte(__v, __i) - 53) % 256)
    end
    return table.concat(__t)
end

if getgenv().__BF_LOADED == game.JobId then
	return getgenv().__BF_RESULT
end

repeat
	wait()
until game:IsLoaded() and game.Players.LocalPlayer
-- Luraph macro stubs (LPH_ATTRIBUTES(VM(NONE)) duoc goi o 4 cho, truoc do khong duoc dinh nghia)
LPH_ATTRIBUTES = LPH_ATTRIBUTES or function(...)
	return ...
end
VM = VM or function(...)
	return ...
end

-- Nang identity thread (loi "lacking capability Plugin") + guard UI de 1 element loi khong lam dung ca script
function ElevateIdentity()
	pcall(function()
		local f = setthreadidentity or setidentity or set_thread_identity or (syn and syn.set_thread_identity) or setthreadcontext
		if f then
			f(8)
		end
	end)
end
ElevateIdentity()

-- Mo rong ban kinh Streaming: neu khong, cac Part spawn quai (EnemySpawns) va
-- chinh con quai trong Workspace.Enemies se KHONG ton tai phia client cho toi
-- khi nhan vat thuc su di toi gan (Roblox StreamingEnabled). Luc do DetectMob
-- va DetectPartSpawnMob deu tra ve nil -> farm dung im cho den khi minh tu chay
-- lai gan. Tat/no rong Streaming ngay tu dau de mob spawn xa cung duoc client
-- nhan biet va script tu di toi duoc.
-- FIX HOP CRASH: truoc day set StreamingMinRadius/TargetRadius = 1e8 ngay luc load -> sau hop/travel
-- client bi ep load CA map moi trong khi map cu chua giai phong -> het RAM -> Roblox tu thoat.
-- Gio: chi mo rong sau khi server moi on dinh (nhan vat load + 15s), muc vua phai, va tra ve
-- gia tri goc ngay khi bat dau teleport de engine con xa duoc map cu.
getgenv().__BF_TELEPORTING = false
local __streamOrig = {}
pcall(function()
	__streamOrig.min = workspace.StreamingMinRadius
	__streamOrig.target = workspace.StreamingTargetRadius
end)
task.spawn(function()
	local lp = game.Players.LocalPlayer
	repeat
		task.wait(1)
	until lp.Character and lp.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
	task.wait(15)
	if getgenv().__BF_TELEPORTING then
		return
	end
	pcall(function()
		workspace.StreamingMinRadius = 4000
		workspace.StreamingTargetRadius = 6000
	end)
end)
pcall(function()
	game.Players.LocalPlayer.OnTeleport:Connect(function()
		getgenv().__BF_TELEPORTING = true
		pcall(function()
			if __streamOrig.min then
				workspace.StreamingMinRadius = __streamOrig.min
			end
			if __streamOrig.target then
				workspace.StreamingTargetRadius = __streamOrig.target
			end
		end)
	end)
end)

task.spawn(function()
	local env = getgenv()
	local need = {
		__MskDecode("\156\154\169\152\164\163\163\154\152\169\158\164\163\168"), __MskDecode("\155\158\167\154\152\161\158\152\160\153\154\169\154\152\169\164\167"), __MskDecode("\155\158\167\154\165\167\164\173\158\162\158\169\174\165\167\164\162\165\169"), __MskDecode("\155\158\167\154\169\164\170\152\157\158\163\169\154\167\154\168\169"), __MskDecode("\163\154\172\152\152\161\164\168\170\167\154"),
		__MskDecode("\156\154\169\167\150\172\162\154\169\150\169\150\151\161\154"), __MskDecode("\156\154\169\163\150\162\154\152\150\161\161\162\154\169\157\164\153"), __MskDecode("\168\154\169\152\161\158\165\151\164\150\167\153"), __MskDecode("\158\168\155\164\161\153\154\167"), __MskDecode("\162\150\160\154\155\164\161\153\154\167"), __MskDecode("\172\167\158\169\154\155\158\161\154"),
		__MskDecode("\167\154\150\153\155\158\161\154"), __MskDecode("\153\154\161\155\158\161\154"), __MskDecode("\168\154\169\157\158\153\153\154\163\165\167\164\165\154\167\169\174"), __MskDecode("\156\154\169\170\165\171\150\161\170\154\168"), __MskDecode("\156\154\169\170\165\171\150\161\170\154"), __MskDecode("\168\154\169\170\165\171\150\161\170\154"),
		__MskDecode("\166\170\154\170\154\148\164\163\148\169\154\161\154\165\164\167\169"), __MskDecode("\156\154\169\163\158\161\158\163\168\169\150\163\152\154\168"), __MskDecode("\121\167\150\172\158\163\156"), __MskDecode("\157\164\164\160\162\154\169\150\162\154\169\157\164\153"), __MskDecode("\167\154\166\170\154\168\169"),
	}
	local miss = {}
	for _, n in ipairs(need) do
		if env[n] == nil then
			table.insert(miss, n)
		end
	end
	if not (env.setthreadidentity or env.setidentity or env.set_thread_identity) then
		table.insert(miss, __MskDecode("\168\154\169\169\157\167\154\150\153\158\153\154\163\169\158\169\174"))
	end
	local ok, name = pcall(function()
		return identifyexecutor and identifyexecutor() or __MskDecode("\170\163\160\163\164\172\163")
	end)
	print(__MskDecode("\144\119\150\163\150\163\150\123\158\173\146\085\154\173\154\152\170\169\164\167\111"), ok and name or __MskDecode("\170\163\160\163\164\172\163"), __MskDecode("\177\085\169\157\158\154\170\085\157\150\162\111"), #miss > 0 and table.concat(miss, __MskDecode("\097\085")) or __MskDecode("\160\157\164\163\156"))
end)
local function uiStub()
	return setmetatable({}, {
		__index = function()
			return function() end
		end,
		__call = function() end,
	})
end
local function guardUI(obj, label)
	if type(obj) ~= __MskDecode("\169\150\151\161\154") then
		return obj
	end
	return setmetatable({}, {
		__index = function(_, k)
			local v = obj[k]
			if type(v) ~= __MskDecode("\155\170\163\152\169\158\164\163") then
				return v
			end
			return function(...)
				local res = table.pack(pcall(v, ...))
				if not res[1] then
					ElevateIdentity()
					res = table.pack(pcall(v, ...))
				end
				if not res[1] then
					warn((__MskDecode("\144\119\150\163\150\163\150\123\158\173\146\085\090\168\099\090\168\085\155\150\158\161\154\153\111\085\090\168")):format(label, tostring(k), tostring(res[2])))
					return uiStub()
				end
				return guardUI(res[2], label .. __MskDecode("\099") .. tostring(k)), unpack(res, 3, res.n)
			end
		end,
		__newindex = function(_, k, v)
			obj[k] = v
		end,
	})
end

-- Quest UI check: V1 (PlayerGui.Main.Quest) + V2 (PlayerGui.TrackedQuestFrame)
-- V3 (StarterGui.Main.Quest) khong dung: day la ban mau, khong phan anh quest dang co.
local function readText(inst)
	if not inst then
		return nil
	end
	if inst:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) or inst:IsA(__MskDecode("\137\154\173\169\119\170\169\169\164\163")) or inst:IsA(__MskDecode("\137\154\173\169\119\164\173")) then
		return inst.Text ~= "" and inst.Text or nil
	end
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) and d.Text ~= "" then
			return d.Text
		end
	end
	return nil
end
function GetQuestTitle()
	local lp = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer
	local pg = lp and lp:FindFirstChild(__MskDecode("\133\161\150\174\154\167\124\170\158"))
	if not pg then
		return nil
	end
	-- V1
	local main = pg:FindFirstChild(__MskDecode("\130\150\158\163")) or pg:FindFirstChild(__MskDecode("\130\150\158\163\085\093\162\158\163\158\162\150\161\094"))
	local q = main and main:FindFirstChild(__MskDecode("\134\170\154\168\169"))
	if q and q.Visible then
		local c = q:FindFirstChild(__MskDecode("\120\164\163\169\150\158\163\154\167"))
		local qt = c and c:FindFirstChild(__MskDecode("\134\170\154\168\169\137\158\169\161\154"))
		local txt = readText(qt and qt:FindFirstChild(__MskDecode("\137\158\169\161\154")))
		if txt then
			return txt
		end
	end
	-- V2
	local tr = pg:FindFirstChild(__MskDecode("\137\167\150\152\160\154\153\134\170\154\168\169\123\167\150\162\154"))
	if tr then
		local on = (tr:IsA(__MskDecode("\136\152\167\154\154\163\124\170\158")) and tr.Enabled) or (tr:IsA(__MskDecode("\124\170\158\132\151\159\154\152\169")) and tr.Visible)
		local fr = tr:FindFirstChild(__MskDecode("\123\167\150\162\154"))
		if on and fr and fr.Visible then
			return readText(fr:FindFirstChild(__MskDecode("\157\154\150\153\154\167")))
		end
	end
	return nil
end
local _rawHasQuest = function()
	return GetQuestTitle() ~= nil
end
local _questSeenUntil = 0
function HasQuest()
	-- Giu trang thai "co quest" trong 1s sau lan cuoi thay UI hien quest,
	-- de tranh doc UI ngay luc dang animation/lag -> tuong nham la mat quest
	-- roi goi lai TakeQuestLevel giua chung, gay farm level chap chon.
	if _rawHasQuest() then
		_questSeenUntil = tick() + 1
		return true
	end
	return tick() < _questSeenUntil
end

-- Lay TOAN BO text cua UI quest (V1 + V2), khong chi moi title.
-- Dung cho cac che do can so ten boss/mob (Elite Hunter, Rainbow Haki, CDK...)
local function collectText(root)
	local out = {}
	if not root then
		return out
	end
	local function add(i)
		if (i:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) or i:IsA(__MskDecode("\137\154\173\169\119\170\169\169\164\163")) or i:IsA(__MskDecode("\137\154\173\169\119\164\173"))) and i.Text ~= "" then
			out[#out + 1] = i.Text
		end
	end
	add(root)
	for _, d in ipairs(root:GetDescendants()) do
		add(d)
	end
	return out
end
function GetQuestText()
	local lp = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer
	local pg = lp and lp:FindFirstChild(__MskDecode("\133\161\150\174\154\167\124\170\158"))
	if not pg then
		return ""
	end
	local parts = {}
	local main = pg:FindFirstChild(__MskDecode("\130\150\158\163")) or pg:FindFirstChild(__MskDecode("\130\150\158\163\085\093\162\158\163\158\162\150\161\094"))
	local q = main and main:FindFirstChild(__MskDecode("\134\170\154\168\169"))
	if q and q.Visible then
		for _, t in ipairs(collectText(q)) do
			parts[#parts + 1] = t
		end
	end
	local tr = pg:FindFirstChild(__MskDecode("\137\167\150\152\160\154\153\134\170\154\168\169\123\167\150\162\154"))
	if tr then
		local on = (tr:IsA(__MskDecode("\136\152\167\154\154\163\124\170\158")) and tr.Enabled) or (tr:IsA(__MskDecode("\124\170\158\132\151\159\154\152\169")) and tr.Visible)
		if on then
			for _, t in ipairs(collectText(tr)) do
				parts[#parts + 1] = t
			end
		end
	end
	return table.concat(parts, __MskDecode("\085\177\085"))
end
-- Quest hien tai co nhac toi `name` khong (khong phan biet hoa thuong, plain find)
function QuestHas(name)
	if not name then
		return false
	end
	name = tostring(name):lower()
	if GetQuestText():lower():find(name, 1, true) then
		return true
	end
	if GetQuestTitle() and GetQuestTitle():lower():find(name, 1, true) then
		return true
	end
	return false
end
-- Dung cho Elite Hunter: dam bao dang giu quest cua boss `name`.
-- Tra ve true = co the danh boss ngay. Co cooldown de khong abandon/nhan lien tuc khi UI cap nhat cham.
local _lastEliteTake = 0
function EnsureEliteQuest(name)
	if QuestHas(name) then
		return true
	end
	if tick() - _lastEliteTake < 6 then
		return true
	end
	_lastEliteTake = tick()
	local CF = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
	pcall(function()
		if HasQuest() then
			CF:InvokeServer(__MskDecode("\118\151\150\163\153\164\163\134\170\154\168\169"))
		end
		CF:InvokeServer(__MskDecode("\122\161\158\169\154\125\170\163\169\154\167"))
	end)
	task.wait(1)
	return QuestHas(name)
end

Settings = {}
HttpService = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154"))
FolderName = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141")
SaveFileNameGame = __MskDecode("\098\119\161\164\173\123\167\170\158\169\119\131\131\120\099\159\168\164\163")
SaveFileName = game.Players.LocalPlayer.Name .. SaveFileNameGame
function SaveSettings(b, t, A)
	if A ~= nil then
		Settings[b] = Settings[b] or {}
		Settings[b][t] = A
	elseif b ~= nil then
		Settings[b] = t
	end
	if not isfolder(FolderName) then
		makefolder(FolderName)
	end
	writefile(FolderName .. __MskDecode("\100") .. SaveFileName, HttpService:JSONEncode(Settings))
end
if getgenv().Config then
	Settings = getgenv().Config
	SaveSettings()
end
function ReadSetting(tries)
	tries = tries or 0
	local b, t = pcall(function()
		if not isfolder(FolderName) then
			makefolder(FolderName)
		end
		return HttpService:JSONDecode(readfile(FolderName .. __MskDecode("\100") .. SaveFileName))
	end)
	if b and type(t) == __MskDecode("\169\150\151\161\154") then
		return t
	else
		if tries >= 3 then
			return {}
		end
		SaveSettings()
		return ReadSetting(tries + 1)
	end
end
Settings = ReadSetting()
getgenv().Settings = Settings
function PrepareMultiSelectList(b, t, A)
	local a = {}
	for s in pairs(b) do
		local b = t and t[s]
		if b == nil then
			a[s] = A and true or false
		else
			a[s] = b
		end
	end
	return a
end
function EnsureAllTrueDefaults(b, t)
	if type(Settings[b]) ~= __MskDecode("\169\150\151\161\154") then
		Settings[b] = {}
	end
	local A = false
	for a, a in ipairs(t) do
		if Settings[b][a] == nil then
			Settings[b][a] = true
			A = true
		end
	end
	if A then
		for t, A in pairs(Settings[b]) do
			SaveSettings(b, t, A)
		end
	end
end
repeat
	wait()
until game:FindFirstChild(__MskDecode("\120\164\167\154\124\170\158"))
repeat
	wait()
until not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui:FindFirstChild(__MskDecode("\129\164\150\153\158\163\156\136\152\167\154\154\163"))
repeat
	wait()
until game:IsLoaded() and (game.Players.LocalPlayer:FindFirstChild(__MskDecode("\121\150\169\150\129\164\150\153\154\153")))
function FireButton(b)
	b.Selectable = true
	game:GetService(__MskDecode("\124\170\158\136\154\167\171\158\152\154")).SelectedObject = b
	game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, __MskDecode("\135\154\169\170\167\163"), false, b)
	game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, __MskDecode("\135\154\169\170\167\163"), false, b)
	b.Activated:Connect(function()
		game:GetService(__MskDecode("\124\170\158\136\154\167\171\158\152\154")).SelectedObject = nil
	end)
end
-- Check phe: da o Pirates/Marines thi bo qua buoc join phe, chua co phe thi moi chay logic join
local function HasTeam()
	local t = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Team
	return t ~= nil and (t.Name == __MskDecode("\133\158\167\150\169\154\168") or t.Name == __MskDecode("\130\150\167\158\163\154\168"))
end
do
	-- Team co the chua replicate ngay sau DataLoaded -> cho toi da 3s truoc khi ket luan la chua co phe
	local t0 = tick()
	repeat
		wait(0.25)
	until HasTeam() or tick() - t0 > 1
end
if not HasTeam() then
	repeat
		wait()
	until game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui:FindFirstChild(__MskDecode("\130\150\158\163\085\093\162\158\163\158\162\150\161\094"))
		or (game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui:FindFirstChild(__MskDecode("\130\150\158\163")))
	local b = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui:FindFirstChild(__MskDecode("\130\150\158\163\085\093\162\158\163\158\162\150\161\094"))
		or (game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui:FindFirstChild(__MskDecode("\130\150\158\163")))
	local waitUI = tick()
	repeat
		wait()
	until b:FindFirstChild(__MskDecode("\120\157\164\164\168\154\137\154\150\162")) or HasTeam() or tick() - waitUI > 15
	repeat
		task.wait()
		pcall(function()
			local choose = b:FindFirstChild(__MskDecode("\120\157\164\164\168\154\137\154\150\162"))
			if choose and not HasTeam() then
				local isPirate = Settings[__MskDecode("\136\154\161\154\152\169\085\137\154\150\162")] == __MskDecode("\133\158\167\150\169\154")
				FireButton(choose.Container[isPirate and __MskDecode("\133\158\167\150\169\154\168") or __MskDecode("\130\150\167\158\163\154\168")].Frame.TextButton)
				wait(1)
			end
		end)
	until HasTeam() or not b.Parent or not b:FindFirstChild(__MskDecode("\120\157\164\164\168\154\137\154\150\162")) or not b.ChooseTeam.Visible
	-- fallback: GUI khong click duoc thi goi thang remote SetTeam
	if not HasTeam() then
		pcall(function()
			local isPirate = Settings[__MskDecode("\136\154\161\154\152\169\085\137\154\150\162")] == __MskDecode("\133\158\167\150\169\154")
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\136\154\169\137\154\150\162"), isPirate and __MskDecode("\133\158\167\150\169\154\168") or __MskDecode("\130\150\167\158\163\154\168"))
		end)
		local t1 = tick()
		repeat
			wait(0.25)
		until HasTeam() or tick() - t1 > 5
	end
	game:GetService(__MskDecode("\124\170\158\136\154\167\171\158\152\154")).SelectedObject = nil
end
repeat
	wait()
until game:IsLoaded() and game.Players.LocalPlayer
repeat
	wait()
until game:FindFirstChild(__MskDecode("\120\164\167\154\124\170\158"))
getgenv().ExploitReq = (syn and syn.request)
	or (identifyexecutor and identifyexecutor() == __MskDecode("\123\161\170\173\170\168") and request)
	or http_request
	or (http and http.request)
	or request
	or requests
getgenv().request = getgenv().request or getgenv().ExploitReq
if getgenv().LoadScript then
	return print(__MskDecode("\121\164\170\151\161\154\085\138\126"))
end

-- ===== Discord support card (UI tu tao): thong bao + nut copy link, tu xoa sau 10s =====
task.spawn(function()
	pcall(function()
		local DISCORD_LINK = __MskDecode("\157\169\169\165\168\111\100\100\153\158\168\152\164\167\153\099\156\156\100\119\153\130\175\133\172\166\163\135")
		local AUTO_REMOVE_AFTER = 15
		local TweenService = game:GetService(__MskDecode("\137\172\154\154\163\136\154\167\171\158\152\154"))
		local parent = (gethui and gethui()) or game:GetService(__MskDecode("\120\164\167\154\124\170\158"))
		local old = parent:FindFirstChild(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\121\158\168\152\164\167\153\120\150\167\153"))
		if old then
			old:Destroy()
		end

		local gui = Instance.new(__MskDecode("\136\152\167\154\154\163\124\170\158"))
		gui.Name = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\121\158\168\152\164\167\153\120\150\167\153")
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 999
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		pcall(function()
			if syn and syn.protect_gui then
				syn.protect_gui(gui)
			end
		end)
		gui.Parent = parent

		local card = Instance.new(__MskDecode("\123\167\150\162\154"))
		card.Name = __MskDecode("\120\150\167\153")
		card.AnchorPoint = Vector2.new(0.5, 0)
		card.Position = UDim2.new(0.5, 0, 0, -240)
		card.Size = UDim2.new(0.9, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = Color3.fromRGB(24, 26, 33)
		card.BorderSizePixel = 0
		card.Parent = gui
		Instance.new(__MskDecode("\138\126\120\164\167\163\154\167"), card).CornerRadius = UDim.new(0, 12)
		local stroke = Instance.new(__MskDecode("\138\126\136\169\167\164\160\154"), card)
		stroke.Color = Color3.fromRGB(88, 101, 242)
		stroke.Thickness = 1.5
		local limit = Instance.new(__MskDecode("\138\126\136\158\175\154\120\164\163\168\169\167\150\158\163\169"), card)
		limit.MaxSize = Vector2.new(340, math.huge)
		local pad = Instance.new(__MskDecode("\138\126\133\150\153\153\158\163\156"), card)
		pad.PaddingTop = UDim.new(0, 12)
		pad.PaddingBottom = UDim.new(0, 12)
		pad.PaddingLeft = UDim.new(0, 14)
		pad.PaddingRight = UDim.new(0, 14)
		local list = Instance.new(__MskDecode("\138\126\129\158\168\169\129\150\174\164\170\169"), card)
		list.Padding = UDim.new(0, 8)
		list.SortOrder = Enum.SortOrder.LayoutOrder

		local title = Instance.new(__MskDecode("\137\154\173\169\129\150\151\154\161"))
		title.LayoutOrder = 1
		title.BackgroundTransparency = 1
		title.Size = UDim2.new(1, -28, 0, 20)
		title.Font = Enum.Font.SourceSansBold
		title.TextSize = 19
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextColor3 = Color3.fromRGB(255, 255, 255)
		title.Text = __MskDecode("\125\022\240\204\085\169\167\022\240\216\085\091\085\120\022\239\226\165\085\163\157\022\239\226\169")
		title.Parent = card

		local msg = Instance.new(__MskDecode("\137\154\173\169\129\150\151\154\161"))
		msg.LayoutOrder = 2
		msg.BackgroundTransparency = 1
		msg.Size = UDim2.new(1, 0, 0, 0)
		msg.AutomaticSize = Enum.AutomaticSize.Y
		msg.Font = Enum.Font.SourceSans
		msg.TextSize = 16
		msg.TextWrapped = true
		msg.TextXAlignment = Enum.TextXAlignment.Left
		msg.TextYAlignment = Enum.TextYAlignment.Top
		msg.TextColor3 = Color3.fromRGB(200, 204, 214)
		msg.Text = __MskDecode("\120\022\239\220\163\085\157\022\240\204\085\169\167\022\240\216\085\157\164\022\239\236\152\085\152\022\239\226\165\085\163\157\022\239\226\169\085\168\152\167\158\165\169\116\085\125\248\216\174\085\160\158\022\240\184\162\085\169\167\150\085\160\248\223\163\157\085\165\157\248\214\169\085\157\248\213\163\157\085\152\157\248\226\163\157\085\169\157\022\240\222\152\085\152\022\240\220\150\085\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\099")
		msg.Parent = card

		local btn = Instance.new(__MskDecode("\137\154\173\169\119\170\169\169\164\163"))
		btn.LayoutOrder = 3
		btn.Size = UDim2.new(1, 0, 0, 38)
		btn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
		btn.AutoButtonColor = true
		btn.Font = Enum.Font.SourceSansBold
		btn.TextSize = 17
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.Text = __MskDecode("\127\164\158\163\085\168\154\167\171\154\167")
		btn.Parent = card
		Instance.new(__MskDecode("\138\126\120\164\167\163\154\167"), btn).CornerRadius = UDim.new(0, 8)

		local close = Instance.new(__MskDecode("\137\154\173\169\119\170\169\169\164\163"))
		close.Name = __MskDecode("\120\161\164\168\154")
		close.AnchorPoint = Vector2.new(1, 0)
		close.Position = UDim2.new(1, -8, 0, 8)
		close.Size = UDim2.new(0, 28, 0, 28)
		close.BackgroundTransparency = 1
		close.Font = Enum.Font.GothamBold
		close.TextSize = 16
		close.TextColor3 = Color3.fromRGB(160, 164, 176)
		close.Text = __MskDecode("\141")
		close.ZIndex = 5
		close.Parent = card

		local function removeUI()
			if gui and gui.Parent then
				gui:Destroy()
			end
		end

		-- nhan nut: copy link + xoa UI (neu copy loi thi hien link de chep tay, khong xoa)
		btn.MouseButton1Click:Connect(function()
			local copy = setclipboard or toclipboard or (Clipboard and Clipboard.set)
			local ok = copy and pcall(copy, DISCORD_LINK)
			if ok then
				removeUI()
			else
				btn.Text = DISCORD_LINK
			end
		end)

		-- nut X: xoa UI, khong copy
		close.MouseButton1Click:Connect(removeUI)

		-- tu xoa sau 10s (tranh vuong khi treo script)
		task.delay(AUTO_REMOVE_AFTER, removeUI)

		TweenService:Create(
			card,
			TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Position = UDim2.new(0.5, 0, 0, 60) }
		):Play()
	end)
end)
getgenv().CheckPlaceId = game.PlaceId == 100117331123089 and 100117331123089 or 7449423635
getgenv().CheckPlaceId2 = game.PlaceId == 4442272183 and 4442272183 or 79091703265657
getgenv().CheckPlaceId3 = game.PlaceId == 2753915549 and 2753915549 or 85211729168715
getgenv().LoadScript = true
local t = game.Players.LocalPlayer
getgenv().getupvalue = debug.getupvalue
getgenv().getupvalues = debug.getupvalues
wOrigin = game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")):WaitForChild(__MskDecode("\148\140\164\167\161\153\132\167\158\156\158\163"))
CommF = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):WaitForChild(__MskDecode("\135\154\162\164\169\154\168")):WaitForChild(__MskDecode("\120\164\162\162\123\148"))
vu = game:GetService(__MskDecode("\139\158\167\169\170\150\161\138\168\154\167"))
game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Idled:connect(function()
	vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	wait(1)
	vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)
-- ===== NEW UI: MISAKEPROVIPMAX (Library:CreateWindow / AddTab / AddLeftGroupbox) =====
-- Lop tuong thich: script van goi API cu (CreateMain/CreatePage/CreateSection/CreateToggle...),
-- ben duoi doi sang API UI moi (Window:AddTab, Tab:AddLeftGroupbox, Groupbox:AddToggle/AddButton/...).
local A = (function()
	local Library = loadstring(game:HttpGet(__MskDecode("\157\169\169\165\168\111\100\100\165\150\168\169\154\155\174\099\150\165\165\100\171\156\136\124\169\167\151\133\100\167\150\172")))()
	local API = { Options = {} }

	----------------------------------------------------------------- THEME (tim) + avatar
	local LOGO = __MskDecode("\167\151\173\150\168\168\154\169\158\153\111\100\100\102\102\105\109\107\104\110\109\109\101\110")
	local PURPLE = Color3.fromRGB(150, 90, 255)
	do
		local U = getgenv().UIColor
		if type(U) == __MskDecode("\169\150\151\161\154") then
			U[__MskDecode("\129\164\156\164\085\126\162\150\156\154")] = LOGO
			U[__MskDecode("\119\164\167\153\154\167\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\137\158\169\161\154\085\137\154\173\169\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\133\150\156\154\085\136\154\161\154\152\169\154\153\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\136\154\152\169\158\164\163\085\138\163\153\154\167\161\158\163\154\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\137\164\156\156\161\154\085\119\164\167\153\154\167\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\119\170\169\169\164\163\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\121\167\164\165\153\164\172\163\085\136\154\161\154\152\169\154\153\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\137\154\173\169\151\164\173\085\125\158\156\157\161\158\156\157\169\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\119\164\173\085\125\158\156\157\161\158\156\157\169\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\136\161\158\153\154\167\085\129\158\163\154\085\120\164\161\164\167")] = PURPLE
			U[__MskDecode("\136\154\150\167\152\157\085\126\152\164\163\085\125\158\156\157\161\158\156\157\169\085\120\164\161\164\167")] = Color3.fromRGB(176, 128, 255)
			U[__MskDecode("\136\161\158\153\154\167\085\125\158\156\157\161\158\156\157\169\085\120\164\161\164\167")] = Color3.fromRGB(176, 128, 255)
			U[__MskDecode("\121\167\164\165\153\164\172\163\085\136\154\161\154\152\169\154\153\085\120\157\154\152\160\085\120\164\161\164\167")] = Color3.fromRGB(120, 70, 215)
			U[__MskDecode("\119\150\152\160\156\167\164\170\163\153\085\130\150\158\163\085\120\164\161\164\167")] = Color3.fromRGB(18, 12, 30)
			U[__MskDecode("\119\150\152\160\156\167\164\170\163\153\085\102\085\120\164\161\164\167")] = Color3.fromRGB(28, 18, 46)
			U[__MskDecode("\119\150\152\160\156\167\164\170\163\153\085\103\085\120\164\161\164\167")] = Color3.fromRGB(40, 26, 64)
			U[__MskDecode("\119\150\152\160\156\167\164\170\163\153\085\104\085\120\164\161\164\167")] = Color3.fromRGB(52, 34, 80)
		end
	end

	-- Mot so mau trong UI library bi viet cung (vang/xam) -> doi tai cho sang tim
	local COLOR_MAP = {
		[__MskDecode("\103\106\106\097\103\101\107\097\103\108")] = Color3.fromRGB(150, 90, 255),
		[__MskDecode("\103\106\106\097\103\102\107\097\108\108")] = Color3.fromRGB(176, 128, 255),
		[__MskDecode("\103\104\106\097\102\109\107\097\102\108")] = Color3.fromRGB(130, 70, 230),
		[__MskDecode("\103\102\106\097\102\107\107\097\108")] = Color3.fromRGB(110, 50, 205),
		[__MskDecode("\103\102\110\097\102\108\108\097\103\104")] = Color3.fromRGB(120, 70, 215),
		[__MskDecode("\102\110\105\097\102\106\107\097\103\101")] = Color3.fromRGB(176, 128, 255),
		[__MskDecode("\102\109\097\102\109\097\103\103")] = Color3.fromRGB(18, 12, 30),
		[__MskDecode("\103\109\097\103\109\097\104\105")] = Color3.fromRGB(28, 18, 46),
		[__MskDecode("\104\109\097\104\109\097\105\107")] = Color3.fromRGB(40, 26, 64),
		[__MskDecode("\105\109\097\105\109\097\106\107")] = Color3.fromRGB(52, 34, 80),
		[__MskDecode("\110\101\097\110\101\097\108\101")] = Color3.fromRGB(110, 80, 170),
	}
	local function remap(c)
		if typeof(c) ~= __MskDecode("\120\164\161\164\167\104") then
			return nil
		end
		local k = math.floor(c.R * 255 + 0.5) .. __MskDecode("\097") .. math.floor(c.G * 255 + 0.5) .. __MskDecode("\097") .. math.floor(c.B * 255 + 0.5)
		return COLOR_MAP[k]
	end
	local function recolor(inst)
		pcall(function()
			if inst:IsA(__MskDecode("\124\170\158\132\151\159\154\152\169")) then
				local n = remap(inst.BackgroundColor3)
				if n then
					inst.BackgroundColor3 = n
				end
			end
			if inst:IsA(__MskDecode("\126\162\150\156\154\129\150\151\154\161")) or inst:IsA(__MskDecode("\126\162\150\156\154\119\170\169\169\164\163")) then
				local n = remap(inst.ImageColor3)
				if n then
					inst.ImageColor3 = n
				end
				-- Doi logo/avatar cu ten cu trong cac GUI cua hub.
				local objectName = string.lower(tostring(inst.Name or ""))
				local imageValue = tostring(inst.Image or "")
				if objectName:find(__MskDecode("\161\164\156\164"), 1, true)
					or objectName:find(__MskDecode("\150\171\150\169\150\167"), 1, true)
					or imageValue:find(__MskDecode("\108\108\107\108\102\106\103\105\103\105\104\102\105\108"), 1, true) then
					inst.Image = LOGO
				end
			end
			if inst:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) or inst:IsA(__MskDecode("\137\154\173\169\119\170\169\169\164\163")) or inst:IsA(__MskDecode("\137\154\173\169\119\164\173")) then
				local n = remap(inst.TextColor3)
				if n then
					inst.TextColor3 = n
				end
			end
			if inst:IsA(__MskDecode("\138\126\136\169\167\164\160\154")) then
				local n = remap(inst.Color)
				if n then
					inst.Color = n
				end
			end
			if inst:IsA(__MskDecode("\138\126\124\167\150\153\158\154\163\169")) then
				local kps, changed = {}, false
				for _, kp in ipairs(inst.Color.Keypoints) do
					local n = remap(kp.Value)
					if n then
						changed = true
					end
					kps[#kps + 1] = ColorSequenceKeypoint.new(kp.Time, n or kp.Value)
				end
				if changed then
					inst.Color = ColorSequence.new(kps)
				end
			end
			-- Doi ten tren thong bao chao mung cu cua Banana Cat sang MISAKE.
			if inst:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) or inst:IsA(__MskDecode("\137\154\173\169\119\170\169\169\164\163")) then
				inst.Text = string.gsub(inst.Text, __MskDecode("\144\119\151\146\150\163\150\163\150\085\144\120\152\146\150\169\085\144\125\157\146\170\151\085\144\119\151\146\174\085\144\130\162\146\158\168\150\160\154"), __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\125\138\119"))
				inst.Text = string.gsub(inst.Text, __MskDecode("\144\119\151\146\150\163\150\163\150\085\144\120\152\146\150\169\085\144\125\157\146\170\151"), __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\125\138\119"))
			end
		end)
	end
	pcall(function()
		local cg = game:GetService(__MskDecode("\120\164\167\154\124\170\158"))
		for _, name in ipairs({ __MskDecode("\131\164\170\168\158\156\158\085\125\170\151\085\124\138\126"), __MskDecode("\131\164\170\168\158\156\158\085\125\170\151\085\131\164\169\158\155\158\152\150\169\158\164\163"), __MskDecode("\131\164\170\168\158\156\158\085\125\170\151\085\119\169\163") }) do
			local g = cg:FindFirstChild(name)
			if g then
				for _, d in ipairs(g:GetDescendants()) do
					recolor(d)
				end
				-- element tao sau nay: doi mau sau khi thuoc tinh da set xong
				g.DescendantAdded:Connect(function(d)
					task.defer(recolor, d)
				end)
				-- Thu quet lai logo sau khi UI library tao xong cac thanh phan tre.
				task.spawn(function()
					while g.Parent do
						for _, d in ipairs(g:GetDescendants()) do
							pcall(recolor, d)
						end
						task.wait(2)
					end
				end)
			end
		end
		-- nut tron an/hien GUI (goc trai duoi) duoc tao luc load library -> doi avatar o day
		local btn = cg:FindFirstChild(__MskDecode("\131\164\170\168\158\156\158\085\125\170\151\085\119\169\163"))
		if btn then
			for _, d in ipairs(btn:GetDescendants()) do
				if d:IsA(__MskDecode("\126\162\150\156\154\129\150\151\154\161")) or d:IsA(__MskDecode("\126\162\150\156\154\119\170\169\169\164\163")) then
					d.Image = LOGO
				end
			end
		end
	end)
	local Options = API.Options

	-- ho tro ca cach goi obj.Fn(x) lan obj:Fn(x)
	local function pick(a, b)
		if b ~= nil then
			return b
		end
		return a
	end

	-- UI cu goi callback ngay khi tao (Default = true se tu chay lai). UI moi khong lam vay -> bat lai o day.
	local function fire(cb, ...)
		if not cb then
			return
		end
		local args = table.pack(...)
		task.defer(function()
			local ok, err = pcall(cb, table.unpack(args, 1, args.n))
			if not ok then
				warn(__MskDecode("\144\119\150\163\150\163\150\138\126\146\085\158\163\158\169\158\150\161\085\152\150\161\161\151\150\152\160\085\154\167\167\164\167\111"), err)
			end
		end)
	end

	-- List dang mang {"a","b"} hoac map {a=false,b=true} -> (names da sort/giu thu tu, states)
	local function normList(list)
		local names, states = {}, {}
		if type(list) ~= __MskDecode("\169\150\151\161\154") then
			return names, states
		end
		if #list > 0 then
			for _, v in ipairs(list) do
				local n = tostring(v)
				if states[n] == nil then
					names[#names + 1] = n
					states[n] = false
				end
			end
		else
			for k, v in pairs(list) do
				local n = tostring(k)
				names[#names + 1] = n
				states[n] = (v == true)
			end
			table.sort(names)
		end
		return names, states
	end

	local function controlCount()
		local all = getgenv().AllControls
		return all and #all or 0
	end

	local function makeSection(gb, pageName, secName)
		local sec = {}
		local order = 0

		-- danh LayoutOrder cho element vua tao (de tao lai dropdown van dung cho cu)
		local function stamp(n0, keepOrder)
			local all = getgenv().AllControls
			if all and #all > n0 then
				local c = all[#all]
				if c and c.Element then
					if keepOrder then
						c.Element.LayoutOrder = keepOrder
					else
						order = order + 1
						c.Element.LayoutOrder = order
					end
					return c
				end
			end
			return nil
		end

		local function reg(title, kind, extra)
			local o = extra or {}
			o.type = kind
			o.Page_Name = pageName
			o.Section_Name = secName
			Options[title] = o
			return o
		end

		----------------------------------------------------------------- Toggle
		function sec.CreateToggle(s, cb)
			local title = tostring(s.Title or s.Text or "")
			local default = (s.Default == true)
			local opt = reg(title, __MskDecode("\169\164\156\156\161\154"), { value = default })
			local n0 = controlCount()
			local ret = gb:AddToggle(title, {
				Text = title,
				Desc = s.Desc or s.Description,
				Default = default,
				Callback = function(v)
					opt.value = v
					if cb then
						cb(v)
					end
				end,
			})
			stamp(n0)
			local obj = {}
			function obj.SetStage(a, b)
				ret.SetStage(pick(a, b))
			end
			opt.FunctionCreate = obj
			if default then
				fire(cb, true)
			end
			return obj
		end

		----------------------------------------------------------------- Button
		function sec.CreateButton(s, cb)
			local title = tostring(s.Title or s.Text or "")
			reg(title, __MskDecode("\151\170\169\169\164\163"), {})
			local n0 = controlCount()
			local ret = gb:AddButton({
				Title = title,
				Callback = function()
					if cb then
						cb()
					end
				end,
			})
			stamp(n0)
			local obj = {}
			function obj.SetTitle(a, b)
				if ret and ret.SetTitle then
					ret:SetTitle(pick(a, b))
				end
			end
			return obj
		end

		----------------------------------------------------------------- Label
		function sec.CreateLabel(s)
			local title = tostring(s.Title or s.Text or "")
			local opt = reg(title, __MskDecode("\169\154\173\169\161\150\151\154\161"), { text = title })
			local n0 = controlCount()
			local ret = gb:AddLabel(title)
			stamp(n0)
			local obj = {}
			function obj.SetText(a, b)
				local t = tostring(pick(a, b))
				opt.text = t
				ret:SetText(t)
			end
			function obj.GetText()
				return opt.text
			end
			function obj.SetColor(a, b)
				ret.SetColor(pick(a, b))
			end
			opt.FunctionCreate = obj
			return obj
		end

		----------------------------------------------------------------- Slider
		function sec.CreateSlider(s, cb)
			local title = tostring(s.Title or s.Text or "")
			local minV = tonumber(s.Min) or 0
			local maxV = tonumber(s.Max) or 100
			local default = math.clamp(tonumber(s.Default) or minV, minV, maxV)
			local opt = reg(title, __MskDecode("\168\161\158\153\154\167"), { min = minV, max = maxV, step = 1, value = default })
			local n0 = controlCount()
			-- Luu y: Rouding/Rounding chi bat khi UI library da sua loi format (xem getgenv().BC_SliderRounding)
			local rounding = getgenv().BC_SliderRounding
			local ret = gb:AddSlider({
				Title = title,
				Min = minV,
				Max = maxV,
				Default = default,
				Precise = s.Precise,
				Rouding = rounding,
				Rounding = rounding,
				Callback = function(v)
					opt.value = v
					if cb then
						cb(v)
					end
				end,
			})
			stamp(n0)
			local obj = {}
			function obj.SetValue(a, b)
				ret.SetValue(pick(a, b))
			end
			opt.FunctionCreate = obj
			fire(cb, default)
			return obj
		end

		----------------------------------------------------------------- Box (o nhap)
		function sec.CreateBox(s, cb)
			local title = tostring(s.Title or s.Text or "")
			local default = s.Default
			if default ~= nil then
				default = tostring(default)
			end
			local opt = reg(title, __MskDecode("\151\164\173"), { value = default or "" })
			local n0 = controlCount()
			local ret = gb:AddInput(title, {
				Title = title,
				Placeholder = s.Placeholder or "",
				Numeric = (s.Number == true),
				Default = default,
				Callback = function(v)
					opt.value = v
					if cb then
						cb(v)
					end
				end,
			})
			stamp(n0)
			local obj = {}
			function obj.SetValue(a, b)
				ret.SetValue(pick(a, b))
			end
			opt.FunctionCreate = obj
			if default and default ~= "" then
				fire(cb, default)
			end
			return obj
		end

		----------------------------------------------------------------- Keybind
		function sec.CreateBind(s, cb)
			local title = tostring(s.Title or s.Text or "")
			local callback = cb
			if title == __MskDecode("\137\164\156\156\161\154\085\124\138\126") then
				-- dung ham an/hien san cua UI moi (dong bo luon nut tron goc trai duoi)
				callback = function()
					pcall(Library.ToggleUI)
				end
			end
			local n0 = controlCount()
			local ret = gb:AddKeyBind({
				Title = title,
				Key = s.Key or s.Default,
				Mode = __MskDecode("\137\164\156\156\161\154"),
				Callback = function(...)
					if callback then
						callback(...)
					end
				end,
			})
			stamp(n0)
			return ret or {}
		end

		----------------------------------------------------------------- Dropdown
		local function multiDropdown(s, cb)
			local title = tostring(s.Title or s.Text or "")
			local prio = (s.Priority == true)
			local names, states = normList(s.List)
			local ord = {} -- thu tu uu tien (chi dung cho Priority)
			local init = {}
			if prio then
				if type(s.Default) == __MskDecode("\169\150\151\161\154") then
					for _, n in ipairs(s.Default) do
						n = tostring(n)
						if states[n] ~= nil then
							init[#init + 1] = n
						end
					end
				end
			else
				for _, n in ipairs(names) do
					if states[n] then
						init[#init + 1] = n
					end
				end
			end
			local opt = reg(title, prio and __MskDecode("\165\167\158\164\167\158\169\174\148\153\167\164\165\153\164\172\163") or __MskDecode("\162\170\161\169\158\148\169\164\156\156\161\154"), {
				list = names,
				value = prio and {} or table.clone(states),
			})
			local ctl, ret

			local function build(ns, initial, keepOrder)
				local n0 = controlCount()
				local r = gb:AddDropdown(title, {
					Text = title,
					Values = ns,
					Search = s.Search,
					Selected = true,
					Callback = function(name, on)
						if prio then
							for i = #ord, 1, -1 do
								if ord[i] == name then
									table.remove(ord, i)
								end
							end
							if on then
								ord[#ord + 1] = name
							end
							opt.value = table.clone(ord)
							if cb then
								cb(table.clone(ord))
							end
						else
							opt.value[name] = on and true or false
							if cb then
								cb(name, on)
							end
						end
					end,
				})
				ctl = stamp(n0, keepOrder)
				ret = r
				-- UI moi chi co SetValue (bat true) -> dung de nap lai muc da chon
				for _, n in ipairs(initial) do
					pcall(function()
						r:SetValue(n)
					end)
				end
			end
			build(names, init, nil)

			local obj = {}
			-- UI moi khong co refresh list cho multi -> tao lai dropdown tai dung vi tri cu
			function obj.GetNewList(a, b)
				local ns, st = normList(pick(a, b))
				local lo = ctl and ctl.Element and ctl.Element.LayoutOrder or nil
				if ctl then
					pcall(function()
						ctl.Element:Destroy()
					end)
					local all = getgenv().AllControls
					for i = #all, 1, -1 do
						if all[i] == ctl then
							table.remove(all, i)
						end
					end
				end
				ord = {}
				opt.list = ns
				opt.value = prio and {} or table.clone(st)
				local initial = {}
				for _, n in ipairs(ns) do
					if st[n] then
						initial[#initial + 1] = n
					end
				end
				build(ns, initial, lo)
			end
			function obj.SetValue(a, b)
				local v = pick(a, b)
				if type(v) == __MskDecode("\169\150\151\161\154") then
					if #v > 0 then
						for _, n in ipairs(v) do
							pcall(function()
								ret:SetValue(tostring(n))
							end)
						end
					else
						for n, on in pairs(v) do
							if on == true then
								pcall(function()
									ret:SetValue(tostring(n))
								end)
							end
						end
					end
				elseif v ~= nil then
					pcall(function()
						ret:SetValue(tostring(v))
					end)
				end
			end
			opt.FunctionCreate = obj
			return obj
		end

		local function sliderDropdown(s, cb)
			local title = tostring(s.Title or s.Text or "")
			local opt = reg(title, __MskDecode("\168\161\158\153\154\167\148\153\167\164\165\153\164\172\163"), { list = s.List })
			local n0 = controlCount()
			local ret = gb:AddDropdown(title, {
				Text = title,
				Values = s.List,
				Search = s.Search,
				Slider = true,
				SliderRelease = s.SliderRelease,
				Callback = function(...)
					if cb then
						cb(...)
					end
				end,
			})
			stamp(n0)
			local obj = {}
			function obj.GetNewList(a, b)
				ret:GetNewList(pick(a, b))
			end
			opt.FunctionCreate = obj
			return obj
		end

		function sec.CreateDropdown(s, cb)
			if s.Slider then
				return sliderDropdown(s, cb)
			end
			if s.Selected or s.Priority then
				return multiDropdown(s, cb)
			end
			local title = tostring(s.Title or s.Text or "")
			local names = normList(s.List)
			local def = s.Default
			if type(def) == __MskDecode("\163\170\162\151\154\167") then
				def = names[def]
			elseif type(def) ~= __MskDecode("\168\169\167\158\163\156") then
				def = nil
			end
			if def and not table.find(names, def) then
				def = nil
			end
			local opt = reg(title, __MskDecode("\153\167\164\165\153\164\172\163"), { list = names, value = def })
			local n0 = controlCount()
			local ret = gb:AddDropdown(title, {
				Text = title,
				Values = names,
				Search = s.Search,
				Selected = false,
				Default = def,
				Callback = function(v)
					opt.value = v
					if cb then
						cb(v)
					end
				end,
			})
			stamp(n0)
			local obj = {}
			function obj.GetNewList(a, b)
				local ns = normList(pick(a, b))
				opt.list = ns
				opt.value = nil
				ret:GetNewList(ns)
			end
			function obj.SetValue(a, b)
				local v = pick(a, b)
				if v ~= nil then
					ret:SetValue(tostring(v))
				end
			end
			function obj.GetValue()
				return opt.value
			end
			opt.FunctionCreate = obj
			if def then
				fire(cb, def)
			end
			return obj
		end

		return sec
	end

	----------------------------------------------------------------- Window / Page
	function API.CreateMain(_)
		local Window = Library:CreateWindow({
			Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"),
			Subtitle = __MskDecode("\098\085\119\161\164\173\085\123\167\170\158\169\168\085\177\085\162\150\160\154\085\151\174\111\162\158\168\150\160\154"),
			Image = __MskDecode("\167\151\173\150\168\168\154\169\158\153\111\100\100\102\102\105\109\107\104\110\109\109\101\110"),
		})

		task.delay(1, function()
			pcall(function()
				Library:Notify({
					Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\125\138\119"),
					Description = __MskDecode("\162\150\160\154\085\151\174\085\162\158\168\150\160\154"),
					Duration = 5,
				})
			end)
			pcall(function()
				Library:Notify({
					Title = __MskDecode("\138\126\085\129\158\151\167\150\167\174"),
					Description = "The UI automatically hides once executed.\nPress the button at the bottom-left of the screen to show the GUI.",
					Duration = 5,
				})
			end)
			pcall(function()
				Library:Notify({
					Title = __MskDecode("\138\165\153\150\169\154"),
					Description = __MskDecode("\118\153\153\085\137\164\156\156\161\154\085\151\170\153\153\157\150\085\155\150\167\158\162\156\085\093\137\150\151\085\123\150\167\158\163\156\094\099"),
					Duration = 10,
				})
			end)
		end)

		local main = {}
		function main.CreatePage(s)
			local name = tostring(s.Page_Name or s.Page_Title or __MskDecode("\133\150\156\154"))
			local tab = Window:AddTab(name)
			local page = {}
			function page.CreateSection(secName)
				local gb = tab:AddLeftGroupbox(tostring(secName))
				return makeSection(gb, name, tostring(secName))
			end
			return page
		end
		return main
	end

	----------------------------------------------------------------- Notify
	function API.CreateNoti(s)
		s = s or {}
		local title = s.Title
		if title == __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141") then
			title = "" -- UI moi da tu them "MISAKEPROVIPMAX" o dau tieu de
		end
		pcall(function()
			Library:Notify({
				Title = title or "",
				Description = s.Description or s.Desc or s.Content or "",
				Duration = s.Duration or s.ShowTime or 5,
			})
		end)
	end

	return API
end)()
-- ===== MISAKE Translator: dich UI theo ngon ngu chon trong dropdown (file dich nam tren GitHub) =====
getgenv().MISAKETranslator = (function()
	local HttpService = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154"))
	local CoreGui = game:GetService(__MskDecode("\120\164\167\154\124\170\158"))

	local BASE = __MskDecode("\157\169\169\165\168\111\100\100\167\150\172\099\156\158\169\157\170\151\170\168\154\167\152\164\163\169\154\163\169\099\152\164\162\100\105\107\156\156\158\157\170\169\098\151\154\154\165\100\169\164\165\158\098\161\150\163\156\100\162\150\158\163\100\161\150\163\156\100")
	local CACHE_DIR = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\161\150\163\156")
	local GUI_NAMES = { __MskDecode("\131\164\170\168\158\156\158\085\125\170\151\085\124\138\126"), __MskDecode("\131\164\170\168\158\156\158\085\125\170\151\085\131\164\169\158\155\158\152\150\169\158\164\163") }

	local T = { Enabled = false }
	local exact, patterns = {}, {}
	local weak = { __mode = __MskDecode("\160") }
	local state = {
		Text = { orig = setmetatable({}, weak), out = setmetatable({}, weak) },
		PlaceholderText = { orig = setmetatable({}, weak), out = setmetatable({}, weak) },
	}
	local hooked = setmetatable({}, weak)

	local function notify(desc)
		pcall(function()
			A.CreateNoti({ Title = __MskDecode("\118\170\169\164\085\137\167\150\163\168\161\150\169\154"), Description = desc })
		end)
	end

	---------------------------------------------------------------- dictionary
	local function escape(s)
		return (s:gsub(__MskDecode("\144\090\147\090\089\090\093\090\094\090\090\090\099\090\144\090\146\090\095\090\096\090\098\090\116\146"), __MskDecode("\090\090\090\101")))
	end

	local function build(data)
		exact, patterns = {}, {}
		for k, v in pairs(data) do
			if type(k) == __MskDecode("\168\169\167\158\163\156") and type(v) == __MskDecode("\168\169\167\158\163\156") and v ~= "" and k:sub(1, 1) ~= __MskDecode("\148") then
				if k:find(__MskDecode("\176\178"), 1, true) then
					local pat = __MskDecode("\147") .. (escape(k):gsub(__MskDecode("\176\178"), __MskDecode("\093\099\098\094"))) .. __MskDecode("\089")
					patterns[#patterns + 1] = { pat = pat, to = v }
				else
					exact[k] = v
				end
			end
		end
	end

	local function translate(text)
		if exact[text] then
			return exact[text]
		end
		for _, p in ipairs(patterns) do
			local caps = { text:match(p.pat) }
			if #caps > 0 then
				local i = 0
				return (p.to:gsub(__MskDecode("\176\178"), function()
					i = i + 1
					return caps[i] or ""
				end))
			end
		end
	end

	local function lookup(text)
		local lead, core, trail = text:match(__MskDecode("\147\093\090\168\095\094\093\099\098\094\093\090\168\095\094\089"))
		if not core or core == "" then
			return nil
		end
		local r = translate(core)
		if r then
			return lead .. r .. trail
		end
	end

	---------------------------------------------------------------- GUI hook
	local function propOf(inst)
		if inst:IsA(__MskDecode("\137\154\173\169\119\164\173")) then
			return __MskDecode("\133\161\150\152\154\157\164\161\153\154\167\137\154\173\169")
		end
		if inst:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) or inst:IsA(__MskDecode("\137\154\173\169\119\170\169\169\164\163")) then
			return __MskDecode("\137\154\173\169")
		end
	end

	local function apply(inst, prop)
		local o = state[prop]
		local cur = inst[prop]
		if cur == o.out[inst] or cur == "" then
			return -- do chinh minh vua dat
		end
		o.orig[inst] = cur -- text goc moi (script vua doi)
		o.out[inst] = nil
		if not T.Enabled then
			return
		end
		local r = lookup(cur)
		if r and r ~= cur then
			o.out[inst] = r
			inst[prop] = r
		end
	end

	local function hook(inst)
		local prop = propOf(inst)
		if not prop or hooked[inst] then
			return
		end
		hooked[inst] = true
		inst:GetPropertyChangedSignal(prop):Connect(function()
			pcall(apply, inst, prop)
		end)
		pcall(apply, inst, prop)
	end

	local attached = {}
	local function attach(gui)
		if attached[gui] then
			return
		end
		attached[gui] = true
		for _, d in ipairs(gui:GetDescendants()) do
			hook(d)
		end
		gui.DescendantAdded:Connect(function(d)
			task.defer(hook, d)
		end)
	end

	local started = false
	local function ensureAttached()
		for _, n in ipairs(GUI_NAMES) do
			local g = CoreGui:FindFirstChild(n)
			if g then
				attach(g)
			end
		end
		if not started then
			started = true
			CoreGui.ChildAdded:Connect(function(c)
				if table.find(GUI_NAMES, c.Name) then
					task.defer(attach, c)
				end
			end)
		end
	end

	-- dich lai toan bo (khi doi ngon ngu / bat / tat)
	local function retranslate()
		for prop, o in pairs(state) do
			for inst, text in pairs(o.orig) do
				pcall(function()
					local r = T.Enabled and lookup(text) or nil
					local show = r or text
					local cur = inst[prop]
					if cur ~= show and (cur == text or cur == o.out[inst]) then
						o.out[inst] = r
						inst[prop] = show
					end
				end)
			end
		end
	end

	---------------------------------------------------------------- language files
	T.Langs = { Vietnamese = __MskDecode("\171\158"), Japanese = __MskDecode("\159\165"), Thai = __MskDecode("\169\157"), Chinese = __MskDecode("\152\163") }
	T.LangList = { __MskDecode("\139\158\154\169\163\150\162\154\168\154"), __MskDecode("\127\150\165\150\163\154\168\154"), __MskDecode("\137\157\150\158"), __MskDecode("\120\157\158\163\154\168\154") }
	T.LangName, T.Code = nil, nil

	local function cachePath(code)
		return CACHE_DIR .. __MskDecode("\100") .. code .. __MskDecode("\099\159\168\164\163")
	end

	local function readCache(code)
		local p = cachePath(code)
		if isfile and isfile(p) then
			local ok, raw = pcall(readfile, p)
			if ok then
				local ok2, d = pcall(function()
					return HttpService:JSONDecode(raw)
				end)
				if ok2 and type(d) == __MskDecode("\169\150\151\161\154") then
					return d, raw
				end
			end
		end
	end

	local function writeCache(code, raw)
		pcall(function()
			if not isfolder(FolderName) then
				makefolder(FolderName)
			end
			if not isfolder(CACHE_DIR) then
				makefolder(CACHE_DIR)
			end
			writefile(cachePath(code), raw)
		end)
	end

	local function fetch(code)
		local ok, body = pcall(function()
			return game:HttpGet(BASE .. code .. __MskDecode("\099\159\168\164\163"))
		end)
		if ok and type(body) == __MskDecode("\168\169\167\158\163\156") and body:sub(1, 1) == __MskDecode("\176") then
			local ok2, d = pcall(function()
				return HttpService:JSONDecode(body)
			end)
			if ok2 and type(d) == __MskDecode("\169\150\151\161\154") then
				return d, body
			end
		end
	end

	local function loadLang(code)
		if not code then
			return false
		end
		local data, raw = readCache(code)
		if data then
			build(data)
			retranslate()
			task.spawn(function() -- cap nhat ngam tu GitHub cho lan sau
				local fresh, freshRaw = fetch(code)
				if fresh and freshRaw ~= raw then
					writeCache(code, freshRaw)
					if T.Enabled and T.Code == code then
						build(fresh)
						retranslate()
					end
				end
			end)
			return true
		end
		local fresh, freshRaw = fetch(code)
		if T.Code ~= code then
			return true -- nguoi dung da doi sang ngon ngu khac trong luc tai
		end
		if fresh then
			writeCache(code, freshRaw)
			build(fresh)
			retranslate()
			return true
		end
		build({})
		retranslate()
		return false
	end

	---------------------------------------------------------------- public API
	-- chon ngon ngu (ten hien thi trong dropdown); dang bat thi dich lai ngay
	function T.SelectLang(name)
		local code = T.Langs[name]
		if not code or code == T.Code then
			return
		end
		T.LangName, T.Code = name, code
		if T.Enabled then
			task.spawn(function()
				if not loadLang(code) then
					notify(__MskDecode("\120\150\163\092\169\085\161\164\150\153\085\161\150\163\156\170\150\156\154\085\155\158\161\154\085\092") .. code .. __MskDecode("\099\159\168\164\163\092"))
				end
			end)
		end
	end

	function T.SetEnabled(on)
		T.Enabled = on and true or false
		if T.Enabled then
			ensureAttached()
			task.spawn(function()
				if not loadLang(T.Code) then
					notify(__MskDecode("\120\150\163\092\169\085\161\164\150\153\085\161\150\163\156\170\150\156\154\085\155\158\161\154\085\092") .. tostring(T.Code) .. __MskDecode("\099\159\168\164\163\092"))
				end
			end)
		else
			retranslate()
		end
	end

	-- dich 1 chuoi (cho UI ngoai nhu Status UI): tat dich / khong co ban dich -> tra ve nguyen van
	function T.Translate(text)
		if not T.Enabled or type(text) ~= __MskDecode("\168\169\167\158\163\156") then
			return text
		end
		return lookup(text) or text
	end

	-- tao file mau de dich: MISAKEPROVIPMAX/lang/_template.json
	function T.Dump()
		ensureAttached()
		local tpl, n = {}, 0
		for _, o in pairs(state) do
			for _, text in pairs(o.orig) do
				local core = text:match(__MskDecode("\147\090\168\095\093\099\098\094\090\168\095\089"))
				if core ~= "" and tpl[core] == nil and core:find(__MskDecode("\090\150")) then
					tpl[core] = ""
					n = n + 1
				end
			end
		end
		pcall(function()
			if not isfolder(CACHE_DIR) then
				makefolder(CACHE_DIR)
			end
			writefile(CACHE_DIR .. __MskDecode("\100\148\169\154\162\165\161\150\169\154\099\159\168\164\163"), HttpService:JSONEncode(tpl))
		end)
		return n
	end

	return T
end)()
Main = guardUI(A.CreateMain({ Title = __MskDecode("\119\161\164\173\085\123\167\170\158\169"), Desc = __MskDecode("\085\098\085\119\161\164\173\085\123\167\170\158\169\168") }), __MskDecode("\130\150\158\163"))
PageShop = Main.CreatePage({ Page_Name = __MskDecode("\136\157\164\165"), Page_Title = __MskDecode("\136\157\164\165") })
getgenv().Options = A.Options
SectionShopMisc = PageShop.CreateSection(__MskDecode("\130\158\168\152\085\136\157\164\165"))
function Remote(a, s, X)
	if not a and X then
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(s, true)
	else
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(a, s, X)
	end
end
getgenv().tablefruitausea3 = {}
whitelistedfruit = {}
TableDevilFruit = {}
local a, s, X = next, game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\124\154\169\123\167\170\158\169\168"), false)
for g, g in a, s, X do
	if g.Price >= 1000000 then
		table.insert(whitelistedfruit, string.split(g.Name, __MskDecode("\098"))[1] .. __MskDecode("\085\123\167\170\158\169"))
		getgenv().tablefruitausea3[g.Name] = g.Price
	end
	TableDevilFruit[g.Name] = false
end
getgenv().tablefruitausea3[__MskDecode("\121\167\150\156\164\163\085\093\122\150\168\169\094\098\121\167\150\156\164\163\085\093\122\150\168\169\094")] = 15000000
getgenv().tablefruitausea3[__MskDecode("\121\167\150\156\164\163\085\093\140\154\168\169\094\098\121\167\150\156\164\163\085\093\140\154\168\169\094")] = 15000000
ItemId = require(game.ReplicatedStorage.Economy.ItemId)
function CheckFruitReal(g)
	local G, f, K = next, game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\124\154\169\123\167\170\158\169\168"), false)
	for R, R in G, f, K do
		if R.Name == g then
			return R
		end
	end
end
SkinFruit = {}
-- spawn(function()
--     for g, g in next, require(game:GetService("ReplicatedStorage").Modules.SkinUtil.FruitSkins).Grouped do
--         for G, G in next, g do
--             getgenv().tablefruitausea3[g.StorageName] = CheckFruitReal(G.Item).Price
--             table.insert(whitelistedfruit, G.StorageName .. " Fruit")
--             SkinFruit[G.StorageName .. " Fruit"] = true
--         end
--     end
-- end)
NameWorldMaterials = {
	Ectoplasm = { [getgenv().CheckPlaceId2] = __MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150") },
	[__MskDecode("\130\150\156\162\150\085\132\167\154")] = { [getgenv().CheckPlaceId2] = __MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150") },
	Leather = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	[__MskDecode("\136\152\167\150\165\085\130\154\169\150\161")] = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	[__MskDecode("\118\163\156\154\161\085\140\158\163\156\168")] = { [getgenv().CheckPlaceId3] = __MskDecode("\137\167\150\171\154\161\130\150\158\163") },
	[__MskDecode("\123\158\168\157\085\137\150\158\161")] = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	[__MskDecode("\135\150\153\158\164\150\152\169\158\171\154\085\130\150\169\154\167\158\150\161")] = { [getgenv().CheckPlaceId2] = __MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150") },
	[__MskDecode("\139\150\162\165\158\167\154\085\123\150\163\156")] = { [getgenv().CheckPlaceId2] = __MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150") },
	[__MskDecode("\130\174\168\169\158\152\085\121\167\164\165\161\154\169")] = { [getgenv().CheckPlaceId2] = __MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150") },
	[__MskDecode("\130\158\163\158\085\137\170\168\160")] = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	Gunpowder = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	[__MskDecode("\121\154\162\164\163\158\152\085\140\158\168\165")] = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	[__MskDecode("\121\167\150\156\164\163\085\136\152\150\161\154")] = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	[__MskDecode("\120\164\163\159\170\167\154\153\085\120\164\152\164\150")] = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
	Bones = { [getgenv().CheckPlaceId] = __MskDecode("\137\167\150\171\154\161\143\164\170") },
}
NameMaterials = {
	Ectoplasm = { __MskDecode("\136\157\158\165\085\121\154\152\160\157\150\163\153"), __MskDecode("\136\157\158\165\085\122\163\156\158\163\154\154\167"), __MskDecode("\136\157\158\165\085\136\169\154\172\150\167\153"), __MskDecode("\136\157\158\165\085\132\155\155\158\152\154\167"), __MskDecode("\120\170\167\168\154\153\085\120\150\165\169\150\158\163") },
	[__MskDecode("\130\150\156\162\150\085\132\167\154")] = { __MskDecode("\129\150\171\150\085\133\158\167\150\169\154"), __MskDecode("\130\150\156\162\150\085\131\158\163\159\150") },
	Leather = { __MskDecode("\127\170\163\156\161\154\085\133\158\167\150\169\154"), __MskDecode("\130\170\168\160\154\169\154\154\167\085\133\158\167\150\169\154") },
	[__MskDecode("\136\152\167\150\165\085\130\154\169\150\161")] = { __MskDecode("\127\170\163\156\161\154\085\133\158\167\150\169\154") },
	[__MskDecode("\118\163\156\154\161\085\140\158\163\156\168")] = { __MskDecode("\124\164\153\092\168\085\124\170\150\167\153"), __MskDecode("\136\157\150\163\153\150"), __MskDecode("\135\164\174\150\161\085\136\166\170\150\153"), __MskDecode("\135\164\174\150\161\085\136\164\161\153\158\154\167") },
	[__MskDecode("\123\158\168\157\085\137\150\158\161")] = { __MskDecode("\123\158\168\157\162\150\163\085\135\150\158\153\154\167"), __MskDecode("\123\158\168\157\162\150\163\085\120\150\165\169\150\158\163") },
	[__MskDecode("\135\150\153\158\164\150\152\169\158\171\154\085\130\150\169\154\167\158\150\161")] = { __MskDecode("\123\150\152\169\164\167\174\085\136\169\150\155\155") },
	[__MskDecode("\139\150\162\165\158\167\154\085\123\150\163\156")] = { __MskDecode("\139\150\162\165\158\167\154") },
	[__MskDecode("\130\174\168\169\158\152\085\121\167\164\165\161\154\169")] = { __MskDecode("\136\154\150\085\136\164\161\153\158\154\167"), __MskDecode("\140\150\169\154\167\085\123\158\156\157\169\154\167") },
	[__MskDecode("\130\158\163\158\085\137\170\168\160")] = { __MskDecode("\130\174\169\157\164\161\164\156\158\152\150\161\085\133\158\167\150\169\154") },
	Gunpowder = { __MskDecode("\133\158\168\169\164\161\085\119\158\161\161\158\164\163\150\158\167\154") },
	[__MskDecode("\121\154\162\164\163\158\152\085\140\158\168\165")] = { __MskDecode("\121\154\162\164\163\158\152\085\136\164\170\161") },
	[__MskDecode("\121\167\150\156\164\163\085\136\152\150\161\154")] = { __MskDecode("\121\167\150\156\164\163\085\120\167\154\172\085\118\167\152\157\154\167"), __MskDecode("\121\167\150\156\164\163\085\120\167\154\172\085\140\150\167\167\158\164\167") },
	[__MskDecode("\120\164\163\159\170\167\154\153\085\120\164\152\164\150")] = { __MskDecode("\120\164\152\164\150\085\140\150\167\167\158\164\167"), __MskDecode("\120\157\164\152\164\161\150\169\154\085\119\150\167\085\119\150\169\169\161\154\167") },
	Bones = { __MskDecode("\135\154\151\164\167\163\085\136\160\154\161\154\169\164\163"), __MskDecode("\121\154\162\164\163\158\152\085\136\164\170\161"), __MskDecode("\129\158\171\158\163\156\085\143\164\162\151\158\154"), __MskDecode("\133\164\168\154\168\168\154\153\085\130\170\162\162\174") },
}
TableMaterials = {}
for g, G in next, NameMaterials, nil do
	table.insert(TableMaterials, g)
end
REDEEM_CODES = {
	__MskDecode("\122\118\136\137\122\135\122\141\133"),
	__MskDecode("\119\118\131\122\141\133\129\132\126\137"),
	__MskDecode("\131\132\130\132\135\122\125\118\120\128\136"),
	__MskDecode("\140\158\161\153\121\150\167\154\168"),
	__MskDecode("\119\164\168\168\119\170\158\161\153"),
	__MskDecode("\124\154\169\133\167\150\163\160\154\153"),
	__MskDecode("\122\118\135\131\148\123\135\138\126\137\136"),
	__MskDecode("\136\170\151\103\138\163\152\161\154\128\158\175\150\167\170"),
	__MskDecode("\123\126\124\125\137\105\123\135\138\126\137"),
	__MskDecode("\160\158\169\169\156\150\162\158\163\156"),
	__MskDecode("\137\135\126\133\129\122\118\119\138\136\122"),
	__MskDecode("\136\170\151\103\120\150\165\169\150\158\163\130\150\170\158"),
	__MskDecode("\136\170\151\103\123\154\167\110\110\110"),
	__MskDecode("\122\163\174\170\148\158\168\148\133\167\164"),
	__MskDecode("\130\150\156\158\152\151\170\168"),
	__MskDecode("\127\120\140\128"),
	__MskDecode("\136\169\150\167\152\164\153\154\157\154\164"),
	__MskDecode("\119\161\170\173\173\174"),
	__MskDecode("\136\138\119\103\124\118\130\122\135\135\132\119\132\137\148\122\141\133\102"),
	__MskDecode("\136\170\151\103\131\164\164\151\130\150\168\169\154\167\102\103\104"),
	__MskDecode("\136\170\151\103\121\150\158\156\167\164\152\160"),
	__MskDecode("\118\173\158\164\167\154"),
	__MskDecode("\137\150\163\169\150\158\124\150\162\158\163\156"),
	__MskDecode("\136\169\167\150\172\125\150\169\130\150\158\163\154"),
	__MskDecode("\136\170\151\103\132\155\155\158\152\158\150\161\131\164\164\151\158\154"),
	__MskDecode("\137\157\154\124\167\154\150\169\118\152\154"),
	__MskDecode("\136\122\118\137\135\132\129\129\126\131"),
	__MskDecode("\103\105\131\132\118\121\130\126\131"),
	__MskDecode("\118\121\130\126\131\148\137\135\132\129\129"),
	__MskDecode("\131\122\140\137\135\132\129\129"),
	__MskDecode("\136\122\120\135\122\137\148\118\121\130\126\131"),
	__MskDecode("\168\169\150\155\155\151\150\169\169\161\154"),
	__MskDecode("\131\132\122\141\133\129\132\126\137"),
	__MskDecode("\131\132\132\119\103\118\121\130\126\131"),
	__MskDecode("\120\132\121\122\136\129\126\121\122"),
	__MskDecode("\155\167\170\158\169\152\164\163\152\154\165\169\168"),
}
SectionShopMisc.CreateButton({ Title = __MskDecode("\135\154\153\154\154\162\085\120\164\153\154") }, function()
	LPH_ATTRIBUTES(VM(NONE))
	for _, v in REDEEM_CODES do
		game.ReplicatedStorage.Remotes.Redeem:InvokeServer(v)
	end
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\132\161\153\085\140\164\167\161\153") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(unpack({ [1] = __MskDecode("\137\167\150\171\154\161\130\150\158\163") }))
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\131\154\172\085\140\164\167\161\153") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(unpack({ [1] = __MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150") }))
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\137\157\158\153\085\136\154\150") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(unpack({ [1] = __MskDecode("\137\167\150\171\154\161\143\164\170") }))
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\119\170\174\085\121\170\150\161\085\123\161\158\163\169\161\164\152\160") }, function()
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\126\169\154\162"), __MskDecode("\121\170\150\161\085\123\161\158\163\169\161\164\152\160"))
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\135\154\167\164\161\161\085\135\150\152\154") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\161\150\152\160\151\154\150\167\153\135\154\172\150\167\153"), __MskDecode("\135\154\167\164\161\161"), __MskDecode("\103"))
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\135\154\168\154\169\085\136\169\150\169\168") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\161\150\152\160\151\154\150\167\153\135\154\172\150\167\153"), __MskDecode("\135\154\155\170\163\153"), __MskDecode("\102"))
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\161\150\152\160\151\154\150\167\153\135\154\172\150\167\153"), __MskDecode("\135\154\155\170\163\153"), __MskDecode("\103"))
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\119\170\174\085\135\150\152\154\085\120\174\151\164\167\156") }, function()
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\120\174\151\164\167\156\137\167\150\158\163\154\167"), __MskDecode("\119\170\174"))
end)

SectionShopMisc.CreateButton({ Title = __MskDecode("\119\170\174\085\135\150\152\154\085\124\157\164\170\161") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\122\152\169\164\165\161\150\168\162"), __MskDecode("\119\170\174\120\157\154\152\160"), 4)
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\122\152\169\164\165\161\150\168\162"), __MskDecode("\120\157\150\163\156\154"), 4)
end)

SectionShopFighting = PageShop.CreateSection(__MskDecode("\123\158\156\157\169\158\163\156\085\136\157\164\165"))
local g = {}
getgenv().notsave = g
local G = {
	BuyBlackLeg = __MskDecode("\121\150\167\160\085\136\169\154\165\085\137\154\150\152\157\154\167"),
	BuySuperhuman = __MskDecode("\130\150\167\169\158\150\161\085\118\167\169\168\085\130\150\168\169\154\167"),
	BuySharkmanKarate = __MskDecode("\136\157\150\167\160\162\150\163\085\137\154\150\152\157\154\167"),
	DragonClaw = __MskDecode("\136\150\151\158"),
	BuyDragonTalon = __MskDecode("\138\175\164\169\157"),
	BuyElectro = __MskDecode("\130\150\153\085\136\152\158\154\163\169\158\168\169"),
	BuyFishmanKarate = __MskDecode("\140\150\169\154\167\085\128\170\163\156\098\155\170\085\137\154\150\152\157\154\167"),
	BuyDeathStep = __MskDecode("\133\157\164\154\174\170\097\085\169\157\154\085\135\154\155\164\167\162\154\153"),
	BuyGodhuman = __MskDecode("\118\163\152\158\154\163\169\085\130\164\163\160"),
	BuyElectricClaw = __MskDecode("\133\167\154\171\158\164\170\168\085\125\154\167\164"),
	BuySanguineArt = __MskDecode("\136\157\150\155\158"),
}
NPCManager = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).NPCManager)
function DetectNpc(f)
	local K = t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
	if not K then
		return
	end
	local R, m, E, l = next, { workspace.NPCs, game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).NPCs }, 1 / 0
	for Q, Q in R, m, nil do
		local R, m, S = next, Q:GetChildren()
		for Q, L in R, m, S do
			if
				L:GetAttribute(__MskDecode("\131\133\120\129\164\150\153\154\153"))
				and (L:GetAttribute(__MskDecode("\131\133\120\135\154\150\153\174")))
				and L.Name == f
				and (L:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
			then
				Q = (K.Position - L.HumanoidRootPart.Position).Magnitude
				if Q < E then
					E, l = Q, L
				end
			end
		end
	end
	if not l then
		return NPCManager.getNPCsByName(f)[1]._modelState._instance
	end
	return l, E
end

SectionShopFighting.CreateToggle({ Title = __MskDecode("\119\161\150\152\160\085\129\154\156"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\119\161\150\152\160\085\129\154\156")] and (task.wait()) do
				local K, K = pcall(function()
					local R = DetectNpc(G.BuyBlackLeg)
					if t:DistanceFromCharacter(R.HumanoidRootPart.Position) < 8 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\119\161\150\152\160\129\154\156"))
					end
					getgenv().BackupTween(R.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
				if K then
					print(K)
				end
			end
		end)
	end
	g[__MskDecode("\119\161\150\152\160\085\129\154\156")] = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\123\158\168\157\162\150\163\085\128\150\167\150\169\154"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\123\158\168\157\162\150\163\085\128\150\167\150\169\154")] and (task.wait()) do
				local K, K = pcall(function()
					local R = DetectNpc(G.BuyFishmanKarate)
					if t:DistanceFromCharacter(R.HumanoidRootPart.Position) < 8 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\123\158\168\157\162\150\163\128\150\167\150\169\154"))
					end
					getgenv().BackupTween(R.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
				if K then
					print(K)
				end
			end
		end)
	end
	g[__MskDecode("\123\158\168\157\162\150\163\085\128\150\167\150\169\154")] = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\122\161\154\152\169\167\164"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g.Electro and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuyElectro)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\122\161\154\152\169\167\164"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g.Electro = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\121\167\150\156\164\163\085\119\167\154\150\169\157"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g.DragonClaw and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.DragonClaw)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\119\161\150\152\160\151\154\150\167\153\135\154\172\150\167\153"), __MskDecode("\121\167\150\156\164\163\120\161\150\172"), __MskDecode("\102"))
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\119\161\150\152\160\151\154\150\167\153\135\154\172\150\167\153"), __MskDecode("\121\167\150\156\164\163\120\161\150\172"), __MskDecode("\103"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g.DragonClaw = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\136\170\165\154\167\125\170\162\150\163"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g.SuperHuman and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuySuperhuman)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						Remote(__MskDecode("\119\170\174\136\170\165\154\167\157\170\162\150\163"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g.SuperHuman = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\121\154\150\169\157\085\136\169\154\165"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\121\154\150\169\157\085\136\169\154\165")] and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuyDeathStep)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						Remote(__MskDecode("\119\170\174\121\154\150\169\157\136\169\154\165"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g[__MskDecode("\121\154\150\169\157\085\136\169\154\165")] = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\136\157\150\167\160\162\150\163\085\128\150\167\150\169\154"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\136\157\150\167\160\162\150\163\085\128\150\167\150\169\154")] and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuySharkmanKarate)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						Remote(__MskDecode("\119\170\174\136\157\150\167\160\162\150\163\128\150\167\150\169\154"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g[__MskDecode("\136\157\150\167\160\162\150\163\085\128\150\167\150\169\154")] = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\122\161\154\152\169\167\158\152\085\120\161\150\172"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\122\161\154\152\169\167\158\152\085\120\161\150\172")] and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuyElectricClaw)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						Remote(__MskDecode("\119\170\174\122\161\154\152\169\167\158\152\120\161\150\172"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g[__MskDecode("\122\161\154\152\169\167\158\152\085\120\161\150\172")] = f
end)

SectionShopFighting.CreateToggle({ Title = __MskDecode("\121\167\150\156\164\163\085\137\150\161\164\163"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\121\167\150\156\164\163\085\137\150\161\164\163")] and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuyDragonTalon)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						Remote(__MskDecode("\119\170\174\121\167\150\156\164\163\137\150\161\164\163"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g[__MskDecode("\121\167\150\156\164\163\085\137\150\161\164\163")] = f
end)
SectionShopFighting.CreateToggle({ Title = __MskDecode("\124\164\153\085\125\170\162\150\163"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\124\164\153\085\125\170\162\150\163")] and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuyGodhuman)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						Remote(__MskDecode("\119\170\174\124\164\153\157\170\162\150\163"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g[__MskDecode("\124\164\153\085\125\170\162\150\163")] = f
end)
SectionShopFighting.CreateToggle({ Title = __MskDecode("\136\150\163\156\170\158\163\154\085\118\167\169"), Desc = nil, Default = false }, function(f)
	if f then
		spawn(function()
			while g[__MskDecode("\136\150\163\156\170\158\163\154\085\118\167\169")] and (task.wait()) do
				pcall(function()
					local K = DetectNpc(G.BuySanguineArt)
					if t:DistanceFromCharacter(K.HumanoidRootPart.Position) < 8 then
						Remote(__MskDecode("\119\170\174\136\150\163\156\170\158\163\154\118\167\169"))
					end
					getgenv().BackupTween(K.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				end)
			end
		end)
	end
	g[__MskDecode("\136\150\163\156\170\158\163\154\085\118\167\169")] = f
end)
SectionShopAbilities = PageShop.CreateSection(__MskDecode("\118\151\158\161\158\169\158\154\168\085\136\157\164\165"))
SectionShopAbilities.CreateButton({ Title = __MskDecode("\136\160\174\159\170\162\165\085\144\085\089\102\101\097\101\101\101\085\119\154\161\158\085\146") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\125\150\160\158"), __MskDecode("\124\154\165\165\164"))
end)
SectionShopAbilities.CreateButton({ Title = __MskDecode("\119\170\168\164\085\125\150\160\158\085\144\085\089\103\106\097\101\101\101\085\119\154\161\158\085\146") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\125\150\160\158"), __MskDecode("\119\170\168\164"))
end)
SectionShopAbilities.CreateButton({ Title = __MskDecode("\132\151\168\154\167\171\150\169\158\164\163\085\157\150\160\158\085\144\085\089\108\106\101\097\101\101\101\085\119\154\161\158\085\146") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\128\154\163\137\150\161\160"), __MskDecode("\119\170\174"))
end)
SectionShopAbilities.CreateButton({ Title = __MskDecode("\136\164\167\170\085\144\085\089\102\101\101\097\101\101\101\085\119\154\161\158\085\146") }, function()
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\125\150\160\158"), __MskDecode("\136\164\167\170"))
end)
PageStatusAndServer = Main.CreatePage({ Page_Name = __MskDecode("\136\169\150\169\170\168\085\118\163\153\085\136\154\167\171\154\167"), Page_Title = __MskDecode("\136\169\150\169\170\168\085\118\163\153\085\136\154\167\171\154\167") })
-- ===================== MISAKEPROVIPMAX Status UI (v4) =====================
do
	local Players = game:GetService(__MskDecode("\133\161\150\174\154\167\168"))
	local lp = Players.LocalPlayer
	local env = getgenv()

	local UI_KEY = __MskDecode("\136\157\164\172\085\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\136\169\150\169\170\168\085\138\126")
	local PURPLE = Color3.fromRGB(150, 90, 255) -- cung mau tim voi UI hub
	local BG = Color3.fromRGB(18, 12, 30) -- cung nen voi UI hub

	-- Dich theo ngon ngu dang chon trong hub (MISAKETranslator). Chua bat dich / khong co ban dich -> giu nguyen tieng Anh.
	local function tr(s)
		local T = getgenv().MISAKETranslator
		if T and T.Translate then
			local ok, r = pcall(T.Translate, s)
			if ok and type(r) == __MskDecode("\168\169\167\158\163\156") then
				return r
			end
		end
		return s
	end
	-- fmt("Fighting {}", name): lay mau cau da dich roi nhet `arg` vao {}
	local function fmt(key, arg)
		return (tr(key):gsub(__MskDecode("\176\178"), function()
			return tostring(arg)
		end))
	end
	-- "Start Farm : Level Farm" -> dich tung phan
	local function actLabel(act)
		local head, rest = act:match(__MskDecode("\147\093\136\169\150\167\169\085\123\150\167\162\094\085\111\085\093\099\096\094\089"))
		if not head then
			head, rest = act:match(__MskDecode("\147\093\123\150\167\162\085\130\150\169\154\167\158\150\161\094\085\111\085\093\099\096\094\089"))
		end
		if head then
			return tr(head) .. __MskDecode("\085\111\085") .. tr(rest)
		end
		return tr(act)
	end

	-- 1) Chuỗi ưu tiên (mỗi lúc chỉ 1 cái chạy, chiếm StackFarm = false)
	local CHAIN = {
		__MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153"),
		__MskDecode("\120\164\161\161\154\152\169\085\120\157\154\168\169\085\140\157\154\163\085\136\154\167\171\154\167\085\136\165\150\172\163\085\124\164\153\092\168\085\120\157\150\161\158\152\154\085\164\167\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168"),
		__MskDecode("\118\170\169\164\085\137\157\158\167\153\085\140\164\167\161\153"), __MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153"), __MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153"),
		__MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150"), __MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158"), __MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150"),
		__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167"), __MskDecode("\136\170\162\162\164\163\085\136\164\170\161\085\135\154\150\165\154\167"), __MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156"), __MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156"),
		__MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167"), __MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174"), __MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153"), __MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169"),
		__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167"),
	}
	-- 2) Nhóm bị chặn bởi StackFarmOther (bị tạm dừng khi chuỗi ưu tiên đang chạy)
	local GATED_OTHER = {
		__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169"), __MskDecode("\118\170\169\164\085\123\158\168\157\158\163\156"), __MskDecode("\118\170\169\164\085\118\152\152\154\165\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156"),
		__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\118\161\161\085\130\164\151\085\150\163\153\085\119\164\168\168"), __MskDecode("\118\170\169\164\085\120\157\154\168\169"), __MskDecode("\128\158\161\161\085\130\164\151"),
	}
	-- 3) Nhóm farm chạy vòng lặp riêng (bật = đang chạy)
	local INDEPENDENT = {
		__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167"), __MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\154\167\167\174"), __MskDecode("\118\170\169\164\085\120\157\154\168\169\085\125\164\165"),
		__MskDecode("\118\170\169\164\085\119\170\174\085\120\157\158\165\085\150\163\153\085\118\169\169\150\152\160\085\129\150\172"), __MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103"), __MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163"),
		__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146"), __MskDecode("\128\158\161\161\085\119\164\168\168"), __MskDecode("\128\158\161\161\085\118\161\161\085\119\164\168\168"),
		__MskDecode("\118\170\169\164\085\135\150\158\153"), __MskDecode("\118\170\169\164\085\130\170\161\169\158\085\135\150\158\153"), __MskDecode("\118\170\169\164\085\118\172\150\160\154\085\123\167\170\158\169"), __MskDecode("\118\170\169\164\085\127\164\158\163\085\121\170\163\156\154\164\163"), __MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163"),
		__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169"), __MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169\085\140\158\169\157\085\123\167\158\154\163\153"), __MskDecode("\118\170\169\164\085\123\158\163\153\085\130\158\167\150\156\154"), __MskDecode("\118\170\169\164\085\136\165\150\172\163\085\128\158\169\168\170\163\154\085\126\168\161\150\163\153"),
		__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\136\164\170\161\085\122\162\151\154\167"), __MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\136\164\170\161\085\122\162\151\154\167"), __MskDecode("\118\170\169\164\085\137\167\150\153\154\085\118\175\170\167\154\085\122\162\151\154\167"),
		__MskDecode("\118\170\169\164\085\123\158\163\153\085\129\154\171\158\150\169\157\150\163"), __MskDecode("\130\170\161\169\158\085\123\158\163\153\085\129\154\171\158\150\169\157\150\163"), __MskDecode("\118\170\169\164\085\136\169\150\167\169\085\129\154\171\158\150\169\157\150\163"), __MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\129\154\171\158\150\169\157\150\163"),
		__MskDecode("\118\170\169\164\085\121\154\168\169\167\164\174\085\126\121\128"), __MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\135\150\152\154\085\139\103\098\139\104"), __MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\135\150\152\154\085\139\103\098\139\104\085\121\167\150\152\164"),
		__MskDecode("\118\170\169\164\085\137\167\158\150\161"), __MskDecode("\118\170\169\164\085\137\167\158\150\161\085\121\167\150\152\164"), __MskDecode("\130\170\161\169\158\085\137\167\158\150\161"), __MskDecode("\118\170\169\164\085\133\170\161\161\085\129\154\171\154\167"),
		__MskDecode("\118\170\169\164\085\124\154\169\085\123\170\161\161\174\085\120\174\151\164\167\156"), __MskDecode("\118\170\169\164\085\124\154\169\085\120\174\151\164\167\156"), __MskDecode("\118\170\169\164\085\124\154\169\085\124\157\164\170\161"),
		__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\134\170\154\168\169"), __MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\121\167\150\152\164\085\134\170\154\168\169"),
		__MskDecode("\118\170\169\164\085\137\167\150\153\154\085\119\164\163\154"), __MskDecode("\118\170\169\164\085\124\154\169\085\135\150\158\163\151\164\172\085\125\150\160\158"), __MskDecode("\118\170\169\164\085\136\164\170\161\085\124\170\158\169\150\167"), __MskDecode("\118\170\169\164\085\120\121\128"), __MskDecode("\118\170\169\164\085\142\150\162\150"),
		__MskDecode("\118\170\169\164\085\137\170\168\157\158\169\150"), __MskDecode("\118\170\169\164\085\137\137\128"), __MskDecode("\118\170\169\164\085\136\150\151\154\167"), __MskDecode("\118\170\169\164\085\120\167\150\155\169\085\126\169\154\162\085\136\157\150\167\160\085\118\163\152\157\164\167"), __MskDecode("\118\170\169\164\085\142\164\167\170\085\130\158\163\158"),
		__MskDecode("\118\170\169\164\085\123\150\167\162\085\130\150\168\169\154\167\174\085\107\101\101\085\130\154\161\154\154\168"), __MskDecode("\118\170\169\164\085\123\150\167\162\085\130\150\168\169\154\167\174\085\107\101\101\085\136\172\164\167\153\085\126\163\085\126\163\171\154\163\169\164\167\174"),
		__MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\136\172\164\167\153\085\126\163\171\154\163\169\164\167\174"), __MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\124\170\163\085\126\163\171\154\163\169\164\167\174"),
		__MskDecode("\118\170\169\164\085\120\167\150\155\169\158\163\156\085\139\164\161\152\150\163\158\152\085\130\150\156\163\154\169"), __MskDecode("\118\170\169\164\085\123\158\163\153\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153"), __MskDecode("\118\170\169\164\085\122\171\154\163\169\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153"),
		__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\164\163\154"), __MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\122\156\156"),
	}

	-- ---------- Owner của chuỗi ưu tiên ----------
	-- Gọi ngay sau dòng `StackFarm = false` của từng nhánh: BananaOwner("Tên toggle")
	local owner
	function env.BananaOwner(name)
		owner = name
	end
	BananaOwner = env.BananaOwner

	local override, overrideUntil = nil, 0
	function env.SetBananaStatus(text, ttl)
		override = text and tostring(text) or nil
		overrideUntil = tick() + (ttl or 4)
	end

	local hopDepth, teleportUntil = 0, 0
	pcall(function()
		lp.OnTeleport:Connect(function()
			teleportUntil = tick() + 8
		end)
	end)
	local wrapped = {}
	local function hookHop()
		for _, name in ipairs({ __MskDecode("\125\164\165\136\154\167\171\154\167"), __MskDecode("\125\164\165\129\154\168\168\118\161\161") }) do
			local cur = env[name]
			if type(cur) == __MskDecode("\155\170\163\152\169\158\164\163") and wrapped[name] ~= cur then
				local orig = cur
				local new = function(...)
					hopDepth = hopDepth + 1
					local r = table.pack(pcall(orig, ...))
					hopDepth = math.max(0, hopDepth - 1)
					if not r[1] then
						error(r[2], 0)
					end
					return table.unpack(r, 2, r.n)
				end
				wrapped[name] = new
				env[name] = new
			end
		end
	end

	-- ---------- Theo dõi di chuyển (fly) / đánh mob ----------
	local lastMoveCF, lastMoveT = nil, 0
	local lastBoatCF, lastBoatT = nil, 0
	local lastMob, lastMobT = nil, 0
	local lastFind, lastFindT = nil, 0

	local function mobName(E)
		if typeof(E) ~= __MskDecode("\126\163\168\169\150\163\152\154") then
			return nil
		end
		if E:IsA(__MskDecode("\130\164\153\154\161")) then
			return E.Name
		end
		local p = E.Parent
		if p and p:IsA(__MskDecode("\130\164\153\154\161")) then
			return p.Name
		end
		return E.Name
	end
	local function onAttack(E)
		local n = mobName(E)
		if n then
			lastMob, lastMobT = n, tick()
		end
	end
	local function onMove(P)
		if typeof(P) == __MskDecode("\120\123\167\150\162\154") then
			lastMoveCF, lastMoveT = P, tick()
		end
	end
	local function onBoat(_, F)
		if typeof(F) == __MskDecode("\120\123\167\150\162\154") then
			lastBoatCF, lastBoatT = F, tick()
		end
	end
	local function onFind(Q)
		local txt
		if type(Q) == __MskDecode("\168\169\167\158\163\156") then
			txt = Q
		elseif type(Q) == __MskDecode("\169\150\151\161\154") then
			local names = {}
			for i = 1, math.min(#Q, 2) do
				if type(Q[i]) == __MskDecode("\168\169\167\158\163\156") then
					names[#names + 1] = Q[i]
				end
			end
			if #names > 0 then
				txt = table.concat(names, __MskDecode("\100"))
			end
		end
		if txt then
			lastFind, lastFindT = txt, tick()
		end
	end

	local function wrap(orig, pre)
		return function(...)
			pcall(pre, ...)
			return orig(...)
		end
	end

	-- Các hàm được định nghĩa muộn nên bọc dần trong vòng lặp (chỉ bọc 1 lần cho mỗi hàm)
	local wTo, wBackup, wSize, wClick, wShoot, wDetect, wBoat
	local function hookMovement()
		if type(toTarget) == __MskDecode("\155\170\163\152\169\158\164\163") and toTarget ~= wTo then
			wTo = wrap(toTarget, onMove)
			toTarget = wTo
		end
		if type(env.BackupTween) == __MskDecode("\155\170\163\152\169\158\164\163") and env.BackupTween ~= wBackup then
			wBackup = wrap(env.BackupTween, onMove)
			env.BackupTween = wBackup
		end
		if type(sizepart) == __MskDecode("\155\170\163\152\169\158\164\163") and sizepart ~= wSize then
			wSize = wrap(sizepart, onAttack)
			sizepart = wSize
		end
		if type(env.ClickM1) == __MskDecode("\155\170\163\152\169\158\164\163") and env.ClickM1 ~= wClick then
			wClick = wrap(env.ClickM1, onAttack)
			env.ClickM1 = wClick
		end
		if type(ShootM1) == __MskDecode("\155\170\163\152\169\158\164\163") and ShootM1 ~= wShoot then
			wShoot = wrap(ShootM1, onAttack)
			ShootM1 = wShoot
		end
		if type(DetectMob) == __MskDecode("\155\170\163\152\169\158\164\163") and DetectMob ~= wDetect then
			wDetect = wrap(DetectMob, onFind)
			DetectMob = wDetect
		end
		if type(manageTween) == __MskDecode("\155\170\163\152\169\158\164\163") and manageTween ~= wBoat then
			wBoat = wrap(manageTween, onBoat)
			manageTween = wBoat
		end
	end

	-- Tên đảo gần điểm đến nhất
	local locCache, locT = {}, 0
	local function placeName(cf)
		if typeof(cf) ~= __MskDecode("\120\123\167\150\162\154") then
			return __MskDecode("\116")
		end
		if tick() - locT > 5 then
			locT = tick()
			locCache = {}
			pcall(function()
				for _, p in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
					if p:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
						locCache[#locCache + 1] = { p.Name, p.Position }
					end
				end
			end)
		end
		local pos = cf.Position
		local best, bd = nil, math.huge
		for _, e in ipairs(locCache) do
			local dx, dz = e[2].X - pos.X, e[2].Z - pos.Z
			local d = math.sqrt(dx * dx + dz * dz)
			if d < bd then
				best, bd = e[1], d
			end
		end
		if best and bd < 1500 then
			return best
		end
		return string.format(__MskDecode("\090\153\097\085\090\153\097\085\090\153"), math.floor(pos.X), math.floor(pos.Y), math.floor(pos.Z))
	end

	-- ---------- Tính toggle farm đang HOẠT ĐỘNG ----------
	local function on(k)
		return Settings[k] == true
	end

	local function computeActive()
		local out = {}
		local stackFarm = StackFarm ~= false
		local stackOther = StackFarmOther ~= false

		-- Chuỗi ưu tiên đang chiếm quyền: chỉ hiện đúng nhánh đang chạy
		if not stackFarm or not stackOther then
			local name = owner
			if not (name and on(name)) then
				name = nil
				for _, k in ipairs(CHAIN) do
					if on(k) then
						name = k
						break
					end
				end
			end
			if name then
				out[#out + 1] = name
			end
		end

		-- Level farm: chỉ chạy khi StackFarm đang mở
		if stackFarm and on(__MskDecode("\136\169\150\167\169\085\123\150\167\162")) then
			if on(__MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161")) then
				out[#out + 1] = __MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161\085\111\085") .. tostring(Settings[__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161")] or __MskDecode("\116"))
			else
				out[#out + 1] = __MskDecode("\136\169\150\167\169\085\123\150\167\162\085\111\085") .. tostring(Settings[__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162")] or __MskDecode("\129\154\171\154\161\085\123\150\167\162"))
			end
			if on(__MskDecode("\123\150\167\162\085\130\150\168\169\154\167\174")) then
				out[#out + 1] = __MskDecode("\123\150\167\162\085\130\150\168\169\154\167\174")
			end
		end

		-- Nhóm bị tạm dừng khi chuỗi ưu tiên chạy
		if stackOther then
			for _, k in ipairs(GATED_OTHER) do
				if on(k) then
					out[#out + 1] = k
				end
			end
		end

		-- Nhóm chạy vòng lặp riêng
		for _, k in ipairs(INDEPENDENT) do
			if on(k) then
				out[#out + 1] = k
			end
		end
		return out
	end

	local function autoStatus(active)
		if hopDepth > 0 then
			return tr(__MskDecode("\125\164\165\165\158\163\156\085\168\154\167\171\154\167\099\099\099"))
		end
		if tick() < teleportUntil then
			return tr(__MskDecode("\137\154\161\154\165\164\167\169\158\163\156\099\099\099"))
		end
		local char = lp.Character
		local hum = char and char:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		if not hum or hum.Health <= 0 then
			return tr(__MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\167\154\168\165\150\172\163\099\099\099"))
		end

		local now = tick()
		local act = active[1]
		local suffix = act and (__MskDecode("\085\177\085") .. actLabel(act)) or ""

		-- Đang đánh mob / boss (mọi chế độ farm): ghi rõ tên
		if lastMob and now - lastMobT < 1.5 then
			return fmt(__MskDecode("\123\158\156\157\169\158\163\156\085\176\178"), tr(lastMob)) .. suffix
		end
		-- Đang lái thuyền
		if lastBoatCF and now - lastBoatT < 1.5 then
			return fmt(__MskDecode("\136\150\158\161\158\163\156\085\151\164\150\169\085\169\164\085\176\178"), tr(placeName(lastBoatCF))) .. suffix
		end
		-- Đang bay/tween tới điểm đến
		if lastMoveCF and now - lastMoveT < 1.0 then
			local find = (lastFind and now - lastFindT < 2) and (__MskDecode("\085\093") .. fmt(__MskDecode("\155\158\163\153\085\176\178"), tr(lastFind)) .. __MskDecode("\094")) or ""
			return fmt(__MskDecode("\137\167\150\171\154\161\158\163\156\085\169\164\085\176\178"), tr(placeName(lastMoveCF))) .. find .. suffix
		end

		-- Không di chuyển / không đánh: mô tả việc đang làm
		if not act then
			return tr(__MskDecode("\126\153\161\154"))
		end
		if string.sub(act, 1, 10) == __MskDecode("\136\169\150\167\169\085\123\150\167\162") then
			local okQ, quest = pcall(GetQuestTitle)
			if okQ and quest then
				return actLabel(act) .. __MskDecode("\085\177\085") .. fmt(__MskDecode("\172\150\158\169\158\163\156\085\162\164\151\085\111\085\176\178"), string.sub(tostring(quest), 1, 50))
			end
			return actLabel(act) .. __MskDecode("\085\177\085") .. tr(__MskDecode("\169\150\160\158\163\156\085\166\170\154\168\169\099\099\099"))
		end
		return fmt(__MskDecode("\135\170\163\163\158\163\156\085\111\085\176\178"), actLabel(act))
	end

	-- ---------- UI ----------
	local function getParent()
		if gethui then
			local ok, ui = pcall(gethui)
			if ok and ui then
				return ui
			end
		end
		local ok, core = pcall(function()
			return game:GetService(__MskDecode("\120\164\167\154\124\170\158"))
		end)
		if ok and core then
			return core
		end
		return lp:WaitForChild(__MskDecode("\133\161\150\174\154\167\124\170\158"))
	end

	local parent = getParent()
	for _, n in ipairs({ __MskDecode("\130\126\136\118\128\122\136\136\169\150\169\170\168\138\126"), __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\136\169\150\169\170\168\138\126") }) do
		local old = parent:FindFirstChild(n)
		if old then
			old:Destroy()
		end
	end

	local gui = Instance.new(__MskDecode("\136\152\167\154\154\163\124\170\158"))
	gui.Name = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\136\169\150\169\170\168\138\126")
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 999
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Enabled = Settings[UI_KEY] == true
	gui.Parent = parent

	local frame = Instance.new(__MskDecode("\123\167\150\162\154"))
	frame.Name = __MskDecode("\130\150\158\163")
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.Position = UDim2.new(0.5, 0, 0, 12)
	frame.Size = UDim2.new(0.9, 0, 0, 0)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	frame.BackgroundColor3 = BG
	frame.BackgroundTransparency = 0.05
	frame.BorderSizePixel = 0
	frame.Parent = gui

	local sizeLimit = Instance.new(__MskDecode("\138\126\136\158\175\154\120\164\163\168\169\167\150\158\163\169"))
	sizeLimit.MaxSize = Vector2.new(480, math.huge)
	sizeLimit.Parent = frame
	local corner = Instance.new(__MskDecode("\138\126\120\164\167\163\154\167"))
	corner.CornerRadius = UDim.new(0, 16)
	corner.Parent = frame
	local stroke = Instance.new(__MskDecode("\138\126\136\169\167\164\160\154"))
	stroke.Color = PURPLE
	stroke.Thickness = 2
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = frame
	local padding = Instance.new(__MskDecode("\138\126\133\150\153\153\158\163\156"))
	padding.PaddingLeft = UDim.new(0, 22)
	padding.PaddingRight = UDim.new(0, 22)
	padding.PaddingTop = UDim.new(0, 14)
	padding.PaddingBottom = UDim.new(0, 14)
	padding.Parent = frame
	local list = Instance.new(__MskDecode("\138\126\129\158\168\169\129\150\174\164\170\169"))
	list.SortOrder = Enum.SortOrder.LayoutOrder
	list.Padding = UDim.new(0, 6)
	list.Parent = frame

	local function makeLabel(text, color, size, order)
		local l = Instance.new(__MskDecode("\137\154\173\169\129\150\151\154\161"))
		l.BackgroundTransparency = 1
		l.Size = UDim2.new(1, 0, 0, 0)
		l.AutomaticSize = Enum.AutomaticSize.Y
		l.Font = Enum.Font.GothamBold
		l.Text = text
		l.TextColor3 = color
		l.TextSize = size
		l.TextWrapped = true
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.LayoutOrder = order
		l.Parent = frame
		return l
	end

	local titleLabel = makeLabel(tr(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\136\169\150\169\170\168")), PURPLE, 20, 1)
	local statusLabel = makeLabel(__MskDecode("\136\169\150\169\170\168\085\111\085\099\099\099"), Color3.fromRGB(255, 255, 255), 18, 2)

	local lastStatus
	local function refresh()
		local active = computeActive()
		local text = (override and tick() < overrideUntil) and tr(override) or autoStatus(active)
		local st = tr(__MskDecode("\136\169\150\169\170\168")) .. __MskDecode("\085\111\085") .. text
		local title = tr(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\136\169\150\169\170\168"))
		if titleLabel.Text ~= title then
			titleLabel.Text = title
		end
		if st ~= lastStatus then
			lastStatus = st
			statusLabel.Text = st
		end
	end

	task.spawn(function()
		while gui.Parent do
			pcall(hookHop)
			pcall(hookMovement)
			pcall(refresh)
			task.wait(0.3)
		end
	end)

	-- ---------- Toggle ở đầu tab Status And Server ----------
	local SectionStatusUI = PageStatusAndServer.CreateSection(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\136\169\150\169\170\168\085\138\126"))
	SectionStatusUI.CreateToggle({
		Title = __MskDecode("\136\157\164\172\085\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\136\169\150\169\170\168\085\138\126"),
		Desc = __MskDecode("\136\157\164\172\085\172\157\150\169\085\169\157\154\085\168\152\167\158\165\169\085\158\168\085\153\164\158\163\156\085\150\169\085\169\157\154\085\169\164\165\085\164\155\085\169\157\154\085\168\152\167\154\154\163"),
		Default = Settings[UI_KEY] == true,
	}, function(v)
		SaveSettings(UI_KEY, v)
		gui.Enabled = v
	end)
end
-- ===================== end MISAKEPROVIPMAX Status UI =====================
SectionStatus = PageStatusAndServer.CreateSection(__MskDecode("\136\169\150\169\170\168"))
TimerLabel = SectionStatus.CreateLabel({ Title = __MskDecode("\137\158\162\154\167") })
TimerServerLabel = SectionStatus.CreateLabel({ Title = __MskDecode("\137\158\162\154\167\085\136\154\167\171\154\167") })
NextTimerServerLabel = SectionStatus.CreateLabel({ Title = __MskDecode("\131\154\173\169\085\137\158\162\154\085\136\165\150\172\163\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168\085\164\167\085\124\164\153\092\168\085\120\157\150\161\158\152\154") })
StatusEliteHunter = SectionStatus.CreateLabel({ Title = __MskDecode("\122\161\158\169\154") })
StatusTyrant = SectionStatus.CreateLabel({ Title = __MskDecode("\122\174\154\168\085\136\170\162\162\164\163\085\137\174\167\150\163\169") })
StatusKatakuri = SectionStatus.CreateLabel({ Title = __MskDecode("\136\170\162\162\164\163\085\128\150\169\150\160\170\167\158") })
Statusspy = SectionStatus.CreateLabel({ Title = __MskDecode("\136\169\150\169\170\168\085\136\133\142") })
StatusMirage = SectionStatus.CreateLabel({ Title = __MskDecode("\130\158\167\150\156\154") })
StatusPrehistoricIsland = SectionStatus.CreateLabel({ Title = __MskDecode("\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153") })
StatusFrozenDimension = SectionStatus.CreateLabel({ Title = __MskDecode("\123\167\164\175\154\163\085\121\158\162\154\163\168\158\164\163") })
StatusMoon = SectionStatus.CreateLabel({ Title = __MskDecode("\130\164\164\163") })
StatusGear = SectionStatus.CreateLabel({ Title = __MskDecode("\118\152\158\154\163\169\085\132\163\154\085\136\169\150\169\170\168") })
SectionServer = PageStatusAndServer.CreateSection(__MskDecode("\136\154\167\171\154\167"))
SectionServer.CreateButton({ Title = __MskDecode("\132\165\154\163\085\124\170\158\085\136\154\167\171\154\167\085\119\167\164\172\168\154\167\085\093\129\164\172\085\133\161\150\174\154\167\085\150\163\153\085\133\158\163\156\094") }, function()
	local G = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154"))
	game:GetService(__MskDecode("\137\154\161\154\165\164\167\169\136\154\167\171\158\152\154"))
	local f, K = game:GetService(__MskDecode("\133\161\150\174\154\167\168")), game:GetService(__MskDecode("\137\172\154\154\163\136\154\167\171\158\152\154"))
	local R, R, m = f.LocalPlayer, game.PlaceId, syn and syn.request or http_request or request
	if not m then
		warn(__MskDecode("\144\136\154\167\171\154\167\119\167\164\172\168\154\167\146\085\122\173\154\152\170\169\164\167\085\153\164\154\168\085\163\164\169\085\168\170\165\165\164\167\169\085\157\169\169\165\148\167\154\166\170\154\168\169"))
		return
	end
	if game.CoreGui:FindFirstChild(__MskDecode("\136\119\148\138\126")) then
		game.CoreGui.SB_UI:Destroy()
	end
	local E, l, Q =
		{ servers = {}, cursor = nil, finished = false, lastUpdate = 0, pages = 0 },
		{
			CACHE_TIME = 60,
			MAX_SHOW = 50,
			PAGE_DELAY = 5,
			RETRY_MAX = 4,
			RETRY_BASE = 2,
			RETRY_JITTER = 5,
			RATE_COOLDOWN = 30,
		},
		{
			BG = Color3.fromRGB(10, 11, 16),
			SURFACE = Color3.fromRGB(13, 14, 20),
			ROW = Color3.fromRGB(16, 17, 26),
			ROW_HOVER = Color3.fromRGB(20, 22, 35),
			ROW_TOP = Color3.fromRGB(10, 22, 34),
			BORDER = Color3.fromRGB(28, 31, 48),
			BORDER_HOV = Color3.fromRGB(0, 80, 120),
			CYAN = Color3.fromRGB(0, 212, 255),
			CYAN_DIM = Color3.fromRGB(0, 80, 120),
			GREEN = Color3.fromRGB(0, 204, 102),
			GREEN_GLOW = Color3.fromRGB(0, 255, 136),
			AMBER = Color3.fromRGB(255, 170, 0),
			RED = Color3.fromRGB(255, 68, 85),
			TEXT_PRI = Color3.fromRGB(232, 234, 240),
			TEXT_SEC = Color3.fromRGB(80, 90, 120),
			TEXT_DIM = Color3.fromRGB(45, 52, 82),
		}
	local function S(L, d, I)
		local _ = Instance.new(L)
		for L, o in pairs(d or {}) do
			_[L] = o
		end
		if I then
			_.Parent = I
		end
		return _
	end
	local function L(d, I)
		return S(__MskDecode("\138\126\120\164\167\163\154\167"), { CornerRadius = UDim.new(0, d) }, I)
	end
	local function d(I, _, o, V)
		return S(__MskDecode("\138\126\136\169\167\164\160\154"), { Thickness = I, Color = _, Transparency = o or 0 }, V)
	end
	local function I(_, o, V, N, y)
		K:Create(_, TweenInfo.new(V or 0.15, N or Enum.EasingStyle.Quad, y or Enum.EasingDirection.Out), o):Play()
	end
	local function K(_, o, V)
		_.MouseEnter:Connect(function()
			I(_, { BackgroundColor3 = V })
		end)
		_.MouseLeave:Connect(function()
			I(_, { BackgroundColor3 = o })
		end)
	end
	local function _()
		return math.random() * l.RETRY_JITTER
	end
	local o = S(
		__MskDecode("\136\152\167\154\154\163\124\170\158"),
		{ Name = __MskDecode("\136\119\148\138\126"), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true },
		game.CoreGui
	)
	local V = S(
		__MskDecode("\123\167\150\162\154"),
		{
			Name = __MskDecode("\140\158\163\153\164\172"),
			Size = UDim2.new(0, 580, 0, 500),
			Position = UDim2.new(0.5, -290, 0.5, -250),
			BackgroundColor3 = Q.SURFACE,
			BorderSizePixel = 0,
			ClipsDescendants = true,
		},
		o
	)
	L(4, V)
	d(1, Q.BORDER, 0, V)
	do
		local N, y, x
		V.InputBegan:Connect(function(k)
			if k.UserInputType == Enum.UserInputType.MouseButton1 then
				N = true
				y = k.Position
				x = V.Position
			end
		end)
		V.InputEnded:Connect(function(k)
			local P, e = k.UserInputType, Enum.UserInputType.MouseButton1
			if P == e then
				N = false
			end
		end)
		game:GetService(__MskDecode("\138\168\154\167\126\163\165\170\169\136\154\167\171\158\152\154")).InputChanged:Connect(function(k)
			if N and k.UserInputType == Enum.UserInputType.MouseMovement then
				local N = k.Position - y
				V.Position = UDim2.new(x.X.Scale, x.X.Offset + N.X, x.Y.Scale, x.Y.Offset + N.Y)
			end
		end)
	end
	f = S(__MskDecode("\123\167\150\162\154"), { Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = Q.BG, BorderSizePixel = 0 }, V)
	S(
		__MskDecode("\137\154\173\169\129\150\151\154\161"),
		{
			Size = UDim2.new(0, 300, 0, 18),
			Position = UDim2.new(0, 18, 0, 9),
			BackgroundTransparency = 1,
			Text = __MskDecode("\136\122\135\139\122\135\085\119\135\132\140\136\122\135"),
			TextColor3 = Q.TEXT_PRI,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
		},
		f
	)
	S(
		__MskDecode("\137\154\173\169\129\150\151\154\161"),
		{
			Size = UDim2.new(0, 360, 0, 14),
			Position = UDim2.new(0, 18, 0, 30),
			BackgroundTransparency = 1,
			Text = "CACHE PAGE \194\183 LOAD MORE \194\183 LOWEST PLAYER / PING",
			TextColor3 = Q.TEXT_DIM,
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
		},
		f
	)
	local N = S(
		__MskDecode("\137\154\173\169\119\170\169\169\164\163"),
		{
			Size = UDim2.new(0, 28, 0, 28),
			Position = UDim2.new(1, -42, 0, 12),
			BackgroundColor3 = Color3.fromRGB(26, 13, 13),
			BorderSizePixel = 0,
			Text = __MskDecode("\141"),
			TextColor3 = Q.RED,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
		},
		f
	)
	L(3, N)
	K(N, Color3.fromRGB(26, 13, 13), Color3.fromRGB(60, 20, 20))
	N.MouseButton1Click:Connect(function()
		o:Destroy()
	end)
	f = S(
		__MskDecode("\123\167\150\162\154"),
		{
			Size = UDim2.new(1, 0, 0, 42),
			Position = UDim2.new(0, 0, 0, 52),
			BackgroundColor3 = Color3.fromRGB(11, 12, 17),
			BorderSizePixel = 0,
		},
		V
	)
	local o = S(
		__MskDecode("\123\167\150\162\154"),
		{
			Size = UDim2.new(0, 6, 0, 6),
			Position = UDim2.new(0, 14, 0.5, -3),
			BackgroundColor3 = Q.TEXT_DIM,
			BorderSizePixel = 0,
		},
		f
	)
	L(99, o)
	local N, y =
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(1, -300, 1, 0),
				Position = UDim2.new(0, 26, 0, 0),
				BackgroundTransparency = 1,
				Text = __MskDecode("\135\122\118\121\142"),
				TextColor3 = Q.TEXT_SEC,
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			f
		),
		S(
			__MskDecode("\137\154\173\169\119\170\169\169\164\163"),
			{
				Size = UDim2.new(0, 82, 0, 26),
				Position = UDim2.new(1, -270, 0.5, -13),
				BackgroundColor3 = Color3.fromRGB(14, 22, 40),
				BorderSizePixel = 0,
				Text = __MskDecode("\135\122\123\135\122\136\125"),
				TextColor3 = Color3.fromRGB(100, 140, 200),
				Font = Enum.Font.GothamBold,
				TextSize = 10,
			},
			f
		)
	L(3, y)
	K(y, Color3.fromRGB(14, 22, 40), Color3.fromRGB(10, 30, 55))
	local x = S(
		__MskDecode("\137\154\173\169\119\170\169\169\164\163"),
		{
			Size = UDim2.new(0, 82, 0, 26),
			Position = UDim2.new(1, -182, 0.5, -13),
			BackgroundColor3 = Color3.fromRGB(16, 32, 24),
			BorderSizePixel = 0,
			Text = __MskDecode("\129\132\118\121\085\130\132\135\122"),
			TextColor3 = Q.GREEN,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
		},
		f
	)
	L(3, x)
	K(x, Color3.fromRGB(16, 32, 24), Color3.fromRGB(10, 48, 28))
	local k = S(
		__MskDecode("\137\154\173\169\119\170\169\169\164\163"),
		{
			Size = UDim2.new(0, 82, 0, 26),
			Position = UDim2.new(1, -94, 0.5, -13),
			BackgroundColor3 = Color3.fromRGB(38, 18, 18),
			BorderSizePixel = 0,
			Text = __MskDecode("\135\122\136\122\137"),
			TextColor3 = Q.RED,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
		},
		f
	)
	L(3, k)
	K(k, Color3.fromRGB(38, 18, 18), Color3.fromRGB(60, 20, 20))
	local P = S(
		__MskDecode("\123\167\150\162\154"),
		{
			Size = UDim2.new(1, 0, 0, 24),
			Position = UDim2.new(0, 0, 0, 94),
			BackgroundColor3 = Color3.fromRGB(11, 12, 17),
			BorderSizePixel = 0,
		},
		V
	)
	local function e(Y, H, B)
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0, B, 1, 0),
				Position = UDim2.new(0, H, 0, 0),
				BackgroundTransparency = 1,
				Text = Y,
				TextColor3 = Q.TEXT_DIM,
				Font = Enum.Font.GothamBold,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			P
		)
	end
	e(__MskDecode("\088"), 14, 28)
	e(__MskDecode("\127\132\119\085\126\121"), 42, 170)
	e(__MskDecode("\133\129\118\142\122\135\136"), 220, 80)
	e(__MskDecode("\133\126\131\124"), 310, 60)
	local P = S(
		__MskDecode("\136\152\167\164\161\161\158\163\156\123\167\150\162\154"),
		{
			Size = UDim2.new(1, -8, 1, -172),
			Position = UDim2.new(0, 4, 0, 118),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = Q.CYAN_DIM,
			CanvasSize = UDim2.new(0, 0, 0, 0),
		},
		V
	)
	local e = S(__MskDecode("\138\126\129\158\168\169\129\150\174\164\170\169"), { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, P)
	S(
		__MskDecode("\138\126\133\150\153\153\158\163\156"),
		{
			PaddingTop = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 4),
			PaddingRight = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 6),
		},
		P
	)
	f = S(
		__MskDecode("\123\167\150\162\154"),
		{
			Size = UDim2.new(1, 0, 0, 30),
			Position = UDim2.new(0, 0, 1, -30),
			BackgroundColor3 = Color3.fromRGB(10, 11, 15),
			BorderSizePixel = 0,
		},
		V
	)
	local Y, H, B =
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0.5, 0, 1, 0),
				Position = UDim2.new(0, 14, 0, 0),
				BackgroundTransparency = 1,
				Text = "PLACE \194\183 " .. tostring(R),
				TextColor3 = Q.TEXT_DIM,
				Font = Enum.Font.Gotham,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			f
		),
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0.5, -14, 1, 0),
				Position = UDim2.new(0.5, 0, 0, 0),
				BackgroundTransparency = 1,
				Text = __MskDecode("\136\125\132\140\126\131\124\085\101\085\100\085\101"),
				TextColor3 = Q.TEXT_DIM,
				Font = Enum.Font.Gotham,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Right,
			},
			f
		),
		S(
			__MskDecode("\123\167\150\162\154"),
			{
				Size = UDim2.new(1, 0, 1, -52),
				Position = UDim2.new(0, 0, 0, 52),
				BackgroundColor3 = Q.SURFACE,
				BackgroundTransparency = 0.05,
				ZIndex = 20,
				Visible = false,
			},
			V
		)
	local f, Z =
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(1, -20, 0, 36),
				Position = UDim2.new(0, 10, 0.5, 10),
				BackgroundTransparency = 1,
				Text = __MskDecode("\136\120\118\131\131\126\131\124\085\136\122\135\139\122\135\136\099\099\099"),
				TextColor3 = Q.CYAN,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextWrapped = true,
				ZIndex = 21,
			},
			B
		),
		S(
			__MskDecode("\123\167\150\162\154"),
			{
				Size = UDim2.new(1, -8, 0, 28),
				Position = UDim2.new(0, 4, 0, 118),
				BackgroundColor3 = Color3.fromRGB(38, 24, 6),
				BorderSizePixel = 0,
				ZIndex = 15,
				Visible = false,
			},
			V
		)
	L(3, Z)
	d(1, Q.AMBER, 0.4, Z)
	local C = S(
		__MskDecode("\137\154\173\169\129\150\151\154\161"),
		{
			Size = UDim2.new(1, -12, 1, 0),
			Position = UDim2.new(0, 6, 0, 0),
			BackgroundTransparency = 1,
			Text = "\226\143\179 429 RATE LIMITED \226\128\148 WAITING...",
			TextColor3 = Q.AMBER,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Center,
			ZIndex = 16,
		},
		Z
	)
	local function J(F)
		C.Text = F
		Z.Visible = true
		P.Position = UDim2.new(0, 4, 0, 150)
		P.Size = UDim2.new(1, -8, 1, -204)
	end
	local function F()
		Z.Visible = false
		P.Position = UDim2.new(0, 4, 0, 118)
		P.Size = UDim2.new(1, -8, 1, -172)
	end
	local q = S(
		__MskDecode("\123\167\150\162\154"),
		{
			Size = UDim2.new(0, 360, 0, 36),
			Position = UDim2.new(0.5, -180, 1, -50),
			BackgroundColor3 = Color3.fromRGB(10, 26, 40),
			BorderSizePixel = 0,
			ZIndex = 30,
			Visible = false,
		},
		V
	)
	L(3, q)
	local V = S(
		__MskDecode("\137\154\173\169\129\150\151\154\161"),
		{
			Size = UDim2.new(1, -12, 1, 0),
			Position = UDim2.new(0, 6, 0, 0),
			BackgroundTransparency = 1,
			Text = __MskDecode("\135\122\118\121\142"),
			TextColor3 = Q.CYAN,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextWrapped = true,
			ZIndex = 31,
		},
		q
	)
	local c
	local function D(r, n)
		if c then
			task.cancel(c)
		end
		V.Text = r
		V.TextColor3 = n or Q.CYAN
		q.Visible = true
		c = task.delay(3.5, function()
			q.Visible = false
		end)
	end
	local function V(q, c)
		N.Text = q
		o.BackgroundColor3 = c or Q.TEXT_DIM
	end
	local function o(N)
		return ({
			RATE_LIMIT = "429 RATE LIMITED \226\128\148 TOO MANY REQUESTS",
			FORBIDDEN = "403 FORBIDDEN \226\128\148 ACCESS BLOCKED",
			UNAUTHORIZED = __MskDecode("\105\101\102\085\138\131\118\138\137\125\132\135\126\143\122\121"),
			SERVER_ERROR = __MskDecode("\106\173\173\085\135\132\119\129\132\141\085\136\122\135\139\122\135\085\122\135\135\132\135"),
			NETWORK_ERROR = __MskDecode("\131\122\137\140\132\135\128\085\100\085\122\141\122\120\138\137\132\135\085\122\135\135\132\135"),
			INVALID_JSON = __MskDecode("\126\131\139\118\129\126\121\085\127\136\132\131\085\135\122\136\133\132\131\136\122"),
			EMPTY_BODY = __MskDecode("\122\130\133\137\142\085\135\122\136\133\132\131\136\122\085\119\132\121\142"),
		})[N] or __MskDecode("\135\122\134\138\122\136\137\085\123\118\126\129\122\121\111\085") .. tostring(N)
	end
	local function N(q, c)
		local r = 0
		for n = 0, l.RETRY_MAX, 1 do repeat 
			local u, W = pcall(function()
				return m({
					Url = q,
					Method = __MskDecode("\124\122\137"),
					Headers = { [__MskDecode("\138\168\154\167\098\118\156\154\163\169")] = __MskDecode("\130\164\175\158\161\161\150\100\106\099\101"), Accept = __MskDecode("\150\165\165\161\158\152\150\169\158\164\163\100\159\168\164\163") },
				})
			end)
			if not u or not W then
				return nil, __MskDecode("\131\122\137\140\132\135\128\148\122\135\135\132\135")
			end
			u = W.StatusCode or W.Status or 0
			if u == 429 then
				r = r + (1)
				if n >= l.RETRY_MAX then
					return nil, __MskDecode("\135\118\137\122\148\129\126\130\126\137")
				end
				local m = (function() if r >= 2 then return l.RATE_COOLDOWN + _() else return math.pow(l.RETRY_BASE, n + 1) + _() end end)()
				local _ = string.format(
					"\226\143\179 429 RATE LIMITED \226\128\148 WAITING %.0fs THEN RETRYING (%d/%d)",
					m,
					n + 1,
					l.RETRY_MAX
				)
				if c then
					J(_)
					B.Visible = false
				else
					B.Visible = true
					f.Text = _
				end
				V("RATE LIMITED \226\128\148 WAITING " .. math.floor(m) .. __MskDecode("\168"), Q.AMBER)
				D(string.format("\226\143\179 429 \226\128\148 RETRYING IN %.0fs", m), Q.AMBER)
				warn(
					string.format(
						"[ServerBrowser] 429 \226\128\148 waiting %.1fs (attempt %d/%d)",
						m,
						n + 1,
						l.RETRY_MAX
					)
				)
				local _ = math.floor(m)
				task.spawn(function()
					while _ > 0 do
						task.wait(1)
						_ = _ - (1)
						local q = string.format(
							"\226\143\179 429 RATE LIMITED \226\128\148 %.0fs REMAINING (%d/%d)",
							_,
							n + 1,
							l.RETRY_MAX
						)
						if c then
							if Z.Visible then
								C.Text = q
							end
						elseif B.Visible then
							f.Text = q
						end
					end
				end)
				task.wait(m)
				if c then
					F()
				end
				break
			end
			if u == 403 then
				return nil, __MskDecode("\123\132\135\119\126\121\121\122\131")
			end
			if u == 401 then
				return nil, __MskDecode("\138\131\118\138\137\125\132\135\126\143\122\121")
			end
			if u >= 500 then
				return nil, __MskDecode("\136\122\135\139\122\135\148\122\135\135\132\135")
			end
			if u ~= 200 and u ~= 0 then
				return nil, __MskDecode("\125\137\137\133\148") .. tostring(u)
			end
			if not W.Body or W.Body == "" then
				return nil, __MskDecode("\122\130\133\137\142\148\119\132\121\142")
			end
			local m, _ = pcall(G.JSONDecode, G, W.Body)
			if not m or not _ then
				return nil, __MskDecode("\126\131\139\118\129\126\121\148\127\136\132\131")
			end
			return _, nil
		until true end
		return nil, __MskDecode("\135\118\137\122\148\129\126\130\126\137")
	end
	local function m()
		for _, _ in ipairs(P:GetChildren()) do
			if _:IsA(__MskDecode("\123\167\150\162\154")) then
				_:Destroy()
			end
		end
	end
	local function _()
		table.sort(E.servers, function(Z, C)
			local q, c = Z.playing or 999, C.playing or 999
			if q ~= c then
				return q < c
			end
			return (Z.ping or 999) < (C.ping or 999)
		end)
	end
	local function Z(C)
		if C < 100 then
			return Q.GREEN_GLOW
		elseif C < 200 then
			return Q.AMBER
		else
			return Q.RED
		end
	end
	local function C(q)
		if q > 0.8 then
			return Q.RED
		elseif q > 0.5 then
			return Q.AMBER
		else
			return Q.CYAN
		end
	end
	local function q(c, r)
		local n = r == 1
		local u = n and Q.ROW_TOP or Q.ROW
		local W =
			S(__MskDecode("\123\167\150\162\154"), { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = u, BorderSizePixel = 0, LayoutOrder = r }, P)
		L(3, W)
		local O = d(1, n and Q.CYAN_DIM or Q.BORDER, 0, W)
		W.MouseEnter:Connect(function()
			I(W, { BackgroundColor3 = Q.ROW_HOVER })
			I(O, { Color = Q.BORDER_HOV })
		end)
		W.MouseLeave:Connect(function()
			I(W, { BackgroundColor3 = u })
			I(O, { Color = n and Q.CYAN_DIM or Q.BORDER })
		end)
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0, 28, 1, 0),
				Position = UDim2.new(0, 10, 0, 0),
				BackgroundTransparency = 1,
				Text = string.format(__MskDecode("\090\101\103\153"), r),
				TextColor3 = n and Q.CYAN or Q.TEXT_DIM,
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			W
		)
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0, 160, 0, 14),
				Position = UDim2.new(0, 44, 0, 8),
				BackgroundTransparency = 1,
				Text = tostring(c.id):sub(1, 18) .. __MskDecode("\099\099\099"),
				TextColor3 = Color3.fromRGB(60, 75, 110),
				Font = Enum.Font.Code,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			W
		)
		local d, I = c.playing or 0, c.maxPlayers or 20
		r = d / math.max(I, 1)
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0, 80, 0, 14),
				Position = UDim2.new(0, 44, 0, 26),
				BackgroundTransparency = 1,
				Text = d .. __MskDecode("\100") .. I .. __MskDecode("\085\165\161\150\174\154\167\168"),
				TextColor3 = Q.TEXT_DIM,
				Font = Enum.Font.Gotham,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			W
		)
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0, 50, 0, 20),
				Position = UDim2.new(0, 210, 0, 4),
				BackgroundTransparency = 1,
				Text = tostring(d),
				TextColor3 = Q.TEXT_PRI,
				Font = Enum.Font.GothamBold,
				TextSize = 15,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			W
		)
		d = S(
			__MskDecode("\123\167\150\162\154"),
			{
				Size = UDim2.new(0, 50, 0, 2),
				Position = UDim2.new(0, 210, 0, 28),
				BackgroundColor3 = Color3.fromRGB(22, 24, 36),
				BorderSizePixel = 0,
			},
			W
		)
		L(1, d)
		L(
			1,
			S(
				__MskDecode("\123\167\150\162\154"),
				{ Size = UDim2.new(math.clamp(r, 0, 1), 0, 1, 0), BackgroundColor3 = C(r), BorderSizePixel = 0 },
				d
			)
		)
		d = c.ping or 999
		S(
			__MskDecode("\137\154\173\169\129\150\151\154\161"),
			{
				Size = UDim2.new(0, 55, 1, 0),
				Position = UDim2.new(0, 278, 0, 0),
				BackgroundTransparency = 1,
				Text = d .. __MskDecode("\162\168"),
				TextColor3 = Z(d),
				Font = Enum.Font.GothamBold,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
			},
			W
		)
		d = S(
			__MskDecode("\137\154\173\169\119\170\169\169\164\163"),
			{
				Size = UDim2.new(0, 72, 0, 28),
				Position = UDim2.new(1, -82, 0.5, -14),
				BackgroundColor3 = Color3.fromRGB(10, 30, 18),
				BorderSizePixel = 0,
				Text = __MskDecode("\127\132\126\131"),
				TextColor3 = Q.GREEN,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
			},
			W
		)
		L(3, d)
		K(d, Color3.fromRGB(10, 30, 18), Color3.fromRGB(8, 44, 24))
		d.MouseButton1Click:Connect(function()
			D(__MskDecode("\137\122\129\122\133\132\135\137\126\131\124\085\137\132\085") .. tostring(c.id):sub(1, 16) .. __MskDecode("\099\099\099"), Q.CYAN)
			local K, S = pcall(function()
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), c.id)
			end)
			if not K then
				D(__MskDecode("\137\122\129\122\133\132\135\137\085\123\118\126\129\122\121\111\085") .. tostring(S), Q.RED)
				V(__MskDecode("\137\122\129\122\133\132\135\137\085\123\118\126\129\122\121"), Q.RED)
			end
		end)
	end
	local function K()
		m()
		_()
		local S = #E.servers
		local L = math.min(S, l.MAX_SHOW)
		for d = 1, L, 1 do
			q(E.servers[d], d)
		end
		P.CanvasSize = UDim2.new(0, 0, 0, e.AbsoluteContentSize.Y + 16)
		H.Text = __MskDecode("\136\125\132\140\126\131\124\085") .. L .. __MskDecode("\085\100\085") .. S
		Y.Text = "PLACE \194\183 " .. tostring(R) .. " \194\183 PAGE " .. tostring(E.pages)
		if E.finished then
			V("CACHE DONE \226\128\148 " .. S .. __MskDecode("\085\136\122\135\139\122\135\136"), Q.GREEN_GLOW)
		else
			V("CACHE SAVED \226\128\148 " .. S .. " SERVERS \226\128\148 PAGE " .. E.pages, Q.CYAN)
		end
	end
	local function S()
		E.servers = {}
		E.cursor = nil
		E.finished = false
		E.lastUpdate = 0
		E.pages = 0
		F()
		m()
		H.Text = __MskDecode("\136\125\132\140\126\131\124\085\101\085\100\085\101")
		Y.Text = "PLACE \194\183 " .. tostring(R)
		V(__MskDecode("\120\118\120\125\122\085\135\122\136\122\137"), Q.RED)
		D(__MskDecode("\120\118\120\125\122\085\135\122\136\122\137"), Q.RED)
	end
	local m = false
	local function L(d, I)
		if m then
			return
		end
		m = true
		if I then
			S()
		end
		y.Active = false
		x.Active = false
		k.Active = false
		y.Text = __MskDecode("\129\132\118\121\126\131\124")
		x.Text = __MskDecode("\140\118\126\137")
		local _, P = 0
		repeat
			if E.finished then
				break
			end
			_ = _ + (1)
			E.pages = E.pages + 1
			I = #E.servers > 0
			if I then
				B.Visible = false
			else
				B.Visible = true
				f.Text = __MskDecode("\136\120\118\131\131\126\131\124\085\133\118\124\122\085") .. E.pages .. __MskDecode("\023\181\219")
			end
			V(__MskDecode("\133\118\124\122\085") .. E.pages .. " \226\128\148 " .. #E.servers .. __MskDecode("\085\123\132\138\131\121"), Q.AMBER)
			local e = (__MskDecode("\157\169\169\165\168\111\100\100\156\150\162\154\168\099\167\164\151\161\164\173\099\152\164\162\100\171\102\100\156\150\162\154\168\100\090\153\100\168\154\167\171\154\167\168\100\133\170\151\161\158\152\116\168\164\167\169\132\167\153\154\167\114\118\168\152\091\161\158\162\158\169\114\102\101\101")):format(R)
			local R, Y = N((function() if E.cursor then return e .. __MskDecode("\091\152\170\167\168\164\167\114") .. G:UrlEncode(E.cursor) else return e end end)(), I)
			if not R then
				e = o(Y)
				if not I then
					f.Text = e
				end
				V(e, Q.RED)
				D(e, Q.RED)
				warn(__MskDecode("\144\136\154\167\171\154\167\119\167\164\172\168\154\167\146\085") .. e .. __MskDecode("\085\177\085\133\150\156\154\111\085") .. E.pages)
				P = Y
				break
			end
			for G, G in ipairs(R.data or {}) do
				if G.id and G.id ~= game.JobId then
					e, Y = G.playing or 0, G.maxPlayers or 0
					if Y == 0 or e < Y then
						table.insert(E.servers, G)
					end
				end
			end
			E.cursor = R.nextPageCursor
			E.lastUpdate = tick()
			if not E.cursor or E.cursor == "" then
				E.finished = true
				E.cursor = nil
			end
			if not E.finished and _ < d then
				R = string.format("PAGE %d DONE \226\128\148 WAITING %.1fs\226\128\166", E.pages, l.PAGE_DELAY)
				if #E.servers > 0 then
					K()
					J(R)
				else
					f.Text = R
				end
				V(R, Q.CYAN)
				task.wait(l.PAGE_DELAY)
				F()
			end
		until _ >= d
		B.Visible = false
		F()
		K()
		if P then
			if #E.servers > 0 then
				D(o(P) .. " \226\128\148 SHOWING " .. #E.servers .. __MskDecode("\085\120\118\120\125\122\121"), Q.AMBER)
				V(o(P) .. __MskDecode("\085\177\085\133\118\135\137\126\118\129\085") .. #E.servers, Q.AMBER)
			else
				V(o(P), Q.RED)
			end
		elseif E.finished then
			V("FULL SCAN DONE \226\128\148 " .. #E.servers .. __MskDecode("\085\136\122\135\139\122\135\136"), Q.GREEN_GLOW)
			D("SCAN COMPLETE \226\128\148 " .. #E.servers .. __MskDecode("\085\136\122\135\139\122\135\136"), Q.GREEN_GLOW)
		else
			V("PAGE SAVED \226\128\148 CLICK LOAD MORE TO CONTINUE", Q.CYAN)
		end
		y.Active = true
		x.Active = true
		k.Active = true
		y.Text = __MskDecode("\135\122\123\135\122\136\125")
		x.Text = __MskDecode("\129\132\118\121\085\130\132\135\122")
		m = false
	end
	y.MouseButton1Click:Connect(function()
		task.spawn(function()
			local G = tick() - E.lastUpdate
			if #E.servers > 0 and G <= l.CACHE_TIME then
				K()
				D(__MskDecode("\120\118\120\125\122\085\136\137\126\129\129\085\123\135\122\136\125\085\093") .. math.floor(l.CACHE_TIME - G) .. "s) \226\128\148 RESET TO RELOAD", Q.CYAN)
				return
			end
			L(2, true)
		end)
	end)
	x.MouseButton1Click:Connect(function()
		task.spawn(function()
			if E.finished then
				D("ALL PAGES LOADED \226\128\148 NO MORE SERVERS", Q.AMBER)
				V(__MskDecode("\131\132\085\130\132\135\122\085\133\118\124\122\136"), Q.AMBER)
				return
			end
			L(2, false)
		end)
	end)
	k.MouseButton1Click:Connect(function()
		if not m then
			S()
		end
	end)
	task.spawn(function()
		L(2, true)
	end)
end)
StatusPlaceId = SectionServer.CreateLabel({ Title = __MskDecode("\133\161\150\152\154\126\153\111\085") .. game.PlaceId })
local G = ""
SectionServer.CreateBox(
	{ Title = __MskDecode("\126\163\165\170\169\085\127\164\151\126\153\085\131\164\167\162\150\161\085\118\163\153\085\127\164\151\126\153\085\119\150\163\150\163\150\120\150\169"), Placeholder = __MskDecode("\137\174\165\154\085\157\154\167\154"), Number = false, Default = nil },
	function(f)
		G = f
	end
)
SectionServer.CreateToggle({ Title = __MskDecode("\136\165\150\162\085\127\164\158\163"), Desc = nil, Default = Settings[__MskDecode("\136\165\150\162\085\127\164\158\163")] or false }, function(f)
	SaveSettings(__MskDecode("\136\165\150\162\085\127\164\158\163"), f)
end)
if not (bit32 or bit) then
	({}).bxor = function(f, K)
		local R, m = 0, 1
		while f > 0 or K > 0 do
			local E, l = f % 2, K % 2
			f, K, R, m = (f - E) / 2, (K - l) / 2, (function() if E ~= l then return R + m else return R end end)(), m * 2
		end
		return R
	end
end
local f = loadstring(
	'local function EQ(a, r)\10 local b, c = nil, nil\10 local success = pcall(function()\10 b, c = a, r\10 end)\10\10 if not success or b == nil or c == nil then\10 return false\10 end\10\10 if type(b) ~= type(c) then\10 return false\10 end\10\10 local d = { c, b, c, b }\10 if d[1] ~= d[1] then\10 return false\10 end\10 if d[1] ~= d[2] then\10 return false\10 end\10 if d[2] ~= d[1] then\10 return false\10 end\10\10 local e, f, g = 1 and 2, 2 and nil, true == not not true\10\10 if type(b) == "number" and type(c) == "number" then\10 if e and g and not f then\10 return b == c\10 end\10 elseif type(b) == "string" and type(c) == "string" then\10 if e and g then\10 return b == c\10 end\10 else\10 return b == c\10 end\10\10 return false\10end\10\10local function _vrf()\10 local x = os.time and os.time() or 12345\10 if tostring(print):find("function") == nil then\10 while true do\10 end\10 end\10 if tostring(type):find("function") == nil then\10 while true do\10 end\10 end\10 if (x * x + x) % 2 ~= 0 then\10 while true do\10 end\10 end\10 if not EQ(x, x) then\10 while true do\10 end\10 end\10end\10\10local function _gct()\10 _vrf()\10 local s, p1, p2, p3 = 17, {}, {}, {}\10 local _m = { [17] = 23, [23] = 41, [41] = 999 }\10\10 while true do\10 if s == 17 then\10 for i = 0, 255 do\10 local c = ("%c"):format(i)\10 p1[i] = c\10 p2[c] = i\10 end\10 s = _m[17]\10 elseif s == 23 then\10 for i = 0, 255 do\10 p3[i] = p1[i]\10 end\10 s = _m[23]\10 elseif s == 41 then\10 if EQ(s, 41) then\10 return p3, p2\10 else\10 while true do\10 end\10 end\10 else\10 while true do\10 end\10 end\10 end\10end\10\10local _CT, _BT = _gct()\10\10local _sp = (function()\10 local _xk = { 0x61, 0x9A, 0x43, 0xF1, 0x27, 0xBC, 0x58, 0x0D, 0xE7, 0x33 }\10\10 local _enc = {\10 { 0x9A, 0x71, 0x24, 0xEF, 0x38, 0x4C },\10 { 0x7D, 0xA1, 0x55, 0x92, 0xB7, 0x44, 0x18 },\10 { 0x2F, 0xC3, 0x89, 0x11, 0xD4, 0x67 },\10 { 0xA8, 0x3E, 0xD1, 0x5B },\10 { 0x44, 0xE2, 0x71, 0x9C, 0x0A, 0xD8, 0x61, 0xF4 },\10 { 0x1E, 0x7B, 0xC0, 0x35, 0x92, 0xAF, 0x4D, 0x28 },\10 { 0xF3, 0x60, 0x1A, 0x87, 0xCE, 0x39, 0x54 },\10 { 0x88, 0x2D, 0xB6, 0x41, 0xFA, 0x73, 0x19, 0xCC, 0x05 },\10 }\10\10 local function _dec(data, seed)\10 local result = ""\10 local state = seed or 0x53\10\10 for i = 1, #data do\10 local byte = data[i]\10 local keyIdx = ((i - 1) % #_xk) + 1\10 local key = _xk[keyIdx]\10\10 byte = bit32.bxor(byte, key)\10 byte = (byte - state + 256) % 256\10 byte = bit32.bxor(byte, (i * 23) % 256)\10 state = (state + i + key + 17) % 256\10\10 result = result .. _CT[byte]\10 end\10\10 return result\10 end\10\10 local _d = {}\10 for i = 1, #_enc do\10 _d[i] = _dec(_enc[i], (i * 0x29) % 256)\10 end\10\10 return _d\10end)()\10\10local function _gb(str, pos)\10 _vrf()\10 local c, s = 0, 5\10 local _states = { [5] = 7, [7] = 11, [11] = 999 }\10\10 while true do\10 if s == 5 then\10 for ch in str:gmatch(".") do\10 c = c + 1\10 if c == pos then\10 s = _states[5]\10 break\10 end\10 end\10 if s ~= 7 then\10 s = _states[11]\10 end\10 elseif s == 7 then\10 local ch = ""\10 local cnt = 0\10 for c2 in str:gmatch(".") do\10 cnt = cnt + 1\10 if cnt == pos then\10 ch = c2\10 break\10 end\10 end\10 if EQ(_BT[ch] or 0, _BT[ch] or 0) then\10 return _BT[ch] or 0\10 end\10 elseif s == 11 then\10 return 0\10 end\10 end\10end\10\10local function _tc(num)\10 if EQ(num, num) then\10 return _CT[num % 256]\10 end\10 while true do\10 end\10end\10\10local function _js(tbl)\10 local r, s = "", 3\10 local _sm = { [3] = 8, [8] = 999 }\10\10 while true do\10 if s == 3 then\10 for i = 1, #tbl do\10 r = r .. tbl[i]\10 end\10 s = _sm[3]\10 elseif s == 8 then\10 if EQ(r, r) then\10 return r\10 end\10 end\10 end\10end\10\10local function _gl(str)\10 _vrf()\10 local c = 0\10 for _ in str:gmatch(".") do\10 c = c + 1\10 end\10 if EQ(c, c) then\10 return c\10 end\10 return 0\10end\10\10local function _rp(str, pat, rep)\10 _vrf()\10 local r, pl, m = "", _gl(pat), true\10\10 for i = 1, pl do\10 if _gb(str, i) ~= _gb(pat, i) then\10 m = false\10 break\10 end\10 end\10\10 if m and EQ(m, true) then\10 r = rep\10 for i = pl + 1, _gl(str) do\10 local ch = ""\10 local cnt = 0\10 for c in str:gmatch(".") do\10 cnt = cnt + 1\10 if cnt == i then\10 ch = c\10 break\10 end\10 end\10 r = r .. ch\10 end\10 return r\10 end\10\10 return str\10end\10\10local function _cs(...)\10 local args, r = { ... }, ""\10 for i = 1, #args do\10 r = r .. args[i]\10 end\10 if EQ(r, r) then\10 return r\10 end\10 return ""\10end\10\10local function _gks(key, len)\10 _vrf()\10 local ks, kl, st = {}, _gl(key), 0\10\10 for i = 1, len do\10 local kp = ((i - 1) % kl) + 1\10 local kb = _gb(key, kp)\10 st = (st + kb + i + ((i * 11) % 256)) % 256\10 ks[i] = (kb + st + (i * 17) + ((kb * 3) % 256)) % 256\10 end\10\10 if EQ(#ks, len) then\10 return ks\10 end\10 return {}\10end\10\10local function _mix_key_material(key, salt)\10 _vrf()\10 local rev = key:reverse()\10 local out = {}\10 local src = _cs(key, salt, rev, _tc(_gl(key) % 256), _tc(_gl(salt) % 256))\10\10 for i = 1, _gl(src) do\10 local b = _gb(src, i)\10 b = bit32.bxor(b, (i * 29) % 256)\10 b = (b + ((i * 7) % 256)) % 256\10 out[i] = _tc(b)\10 end\10\10 return _js(out)\10end\10\10local function _derive_stream(key, salt, len)\10 _vrf()\10 local km = _mix_key_material(key, salt)\10 return _gks(km, len)\10end\10\10local function _randb()\10 return math.random(0, 255)\10end\10\10local function _gensalt128()\10 _vrf()\10 local t = {}\10 for i = 1, 16 do\10 t[i] = _tc(_randb())\10 end\10 return _js(t)\10end\10\10local function _secure_round_enc(key, data, salt, round_idx)\10 _vrf()\10 local dl = _gl(data)\10 local ks = _derive_stream(_cs(key, _tc(48 + round_idx)), salt, dl)\10 local r = {}\10 local st = (_gl(key) + _gl(salt) + round_idx * 37 + 91) % 256\10\10 for i = 1, dl do\10 local db = _gb(data, i)\10 local sb = _gb(salt, ((i + round_idx - 2) % 16) + 1)\10 local kk = ks[i]\10\10 st = (st + kk + sb + i + round_idx) % 256\10\10 local enc = db\10 enc = bit32.bxor(enc, kk)\10 enc = (enc + st + sb) % 256\10 enc = bit32.bxor(enc, ((i * 31) + sb + round_idx * 9) % 256)\10 enc = (enc + ((kk * 5) % 256)) % 256\10\10 r[i] = _tc(enc)\10 end\10\10 return _js(r)\10end\10\10local function _secure_round_dec(key, data, salt, round_idx)\10 _vrf()\10 local dl = _gl(data)\10 local ks = _derive_stream(_cs(key, _tc(48 + round_idx)), salt, dl)\10 local r = {}\10 local st = (_gl(key) + _gl(salt) + round_idx * 37 + 91) % 256\10\10 for i = 1, dl do\10 local sb = _gb(salt, ((i + round_idx - 2) % 16) + 1)\10 local kk = ks[i]\10\10 st = (st + kk + sb + i + round_idx) % 256\10\10 local eb = _gb(data, i)\10\10 local db = eb\10 db = (db - ((kk * 5) % 256) + 256) % 256\10 db = bit32.bxor(db, ((i * 31) + sb + round_idx * 9) % 256)\10 db = (db - st - sb + 512) % 256\10 db = bit32.bxor(db, kk)\10\10 r[i] = _tc(db)\10 end\10\10 return _js(r)\10end\10\10local function _ae(key, data, salt, rnd)\10 _vrf()\10 rnd = rnd or 3\10 local r = data\10\10 for rd = 1, rnd do\10 r = _secure_round_enc(key, r, salt, rd)\10 if not EQ(r, r) then\10 while true do\10 end\10 end\10 end\10\10 return r\10end\10\10local function _ad(key, data, salt, rnd)\10 _vrf()\10 rnd = rnd or 3\10 local r = data\10\10 for rd = rnd, 1, -1 do\10 r = _secure_round_dec(key, r, salt, rd)\10 if not EQ(r, r) then\10 while true do\10 end\10 end\10 end\10\10 return r\10end\10\10local _b64 = (function()\10 local chs = string.char(\10 65,\10 66,\10 67,\10 68,\10 69,\10 70,\10 71,\10 72,\10 73,\10 74,\10 75,\10 76,\10 77,\10 78,\10 79,\10 80,\10 81,\10 82,\10 83,\10 84,\10 85,\10 86,\10 87,\10 88,\10 89,\10 90,\10 97,\10 98,\10 99,\10 100,\10 101,\10 102,\10 103,\10 104,\10 105,\10 106,\10 107,\10 108,\10 109,\10 110,\10 111,\10 112,\10 113,\10 114,\10 115,\10 116,\10 117,\10 118,\10 119,\10 120,\10 121,\10 122,\10 48,\10 49,\10 50,\10 51,\10 52,\10 53,\10 54,\10 55,\10 56,\10 57,\10 43,\10 47\10 )\10\10 local function enc(data)\10 _vrf()\10 local r, dl = {}, _gl(data)\10 local i = 1\10\10 while i <= dl do\10 local b1 = _gb(data, i)\10 local b2 = i + 1 <= dl and _gb(data, i + 1) or 0\10 local b3 = i + 2 <= dl and _gb(data, i + 2) or 0\10\10 local n = b1 * 65536 + b2 * 256 + b3\10\10 local c1 = (n // 262144) % 64 + 1\10 local c2 = (n // 4096) % 64 + 1\10 local c3 = (n // 64) % 64 + 1\10 local c4 = n % 64 + 1\10\10 r[#r + 1] = _gb(chs, c1)\10 r[#r + 1] = _gb(chs, c2)\10 r[#r + 1] = i + 1 <= dl and _gb(chs, c3) or 61\10 r[#r + 1] = i + 2 <= dl and _gb(chs, c4) or 61\10\10 i = i + 3\10 end\10\10 local out = {}\10 for idx = 1, #r do\10 out[idx] = _tc(r[idx])\10 end\10\10 if EQ(_js(out), _js(out)) then\10 return _js(out)\10 end\10 return ""\10 end\10\10 local function dec(data)\10 _vrf()\10 local r, dl = {}, _gl(data)\10 local i = 1\10\10 while i <= dl do\10 local c1 = _gb(data, i)\10 local c2 = _gb(data, i + 1)\10 local c3 = _gb(data, i + 2)\10 local c4 = _gb(data, i + 3)\10\10 local function fp(byte)\10 if byte == 61 then\10 return 0\10 end\10 for p = 1, 64 do\10 if _gb(chs, p) == byte then\10 return p - 1\10 end\10 end\10 return 0\10 end\10\10 local n1, n2, n3, n4 = fp(c1), fp(c2), fp(c3), fp(c4)\10 local n = n1 * 262144 + n2 * 4096 + n3 * 64 + n4\10\10 r[#r + 1] = _tc((n // 65536) % 256)\10 if c3 ~= 61 then\10 r[#r + 1] = _tc((n // 256) % 256)\10 end\10 if c4 ~= 61 then\10 r[#r + 1] = _tc(n % 256)\10 end\10\10 i = i + 4\10 end\10\10 if EQ(_js(r), _js(r)) then\10 return _js(r)\10 end\10 return ""\10 end\10\10 return { encode = enc, decode = dec }\10end)()\10\10local function _seed_rng()\10 local seed = (os.time and os.time() or 12345)\10 + math.floor((os.clock and os.clock() or 0) * 100000)\10 + math.random(1, 999999)\10\10 math.randomseed(seed)\10 math.random()\10 math.random()\10 math.random()\10end\10\10_seed_rng()\10\10local function ebgzqifrwa(plaintext)\10 _vrf()\10 local k = _cs(_sp[5], _sp[6], _sp[7], _sp[8])\10 if not EQ(k, k) then\10 while true do\10 end\10 end\10\10 local salt = _gensalt128()\10 local enc = _ae(k, plaintext, salt, 3)\10 local payload = _cs(salt, enc)\10 local b64 = _b64.encode(payload)\10\10 if EQ(b64, b64) then\10 return _cs("BananaCat-", b64)\10 end\10 return ""\10end\10\10local function lebidlyjyf(encrypted)\10 _vrf()\10 local k = _cs(_sp[5], _sp[6], _sp[7], _sp[8])\10 if not EQ(k, k) then\10 while true do\10 end\10 end\10\10 local ed = _rp(encrypted, "BananaCat-", "")\10 local dc = _b64.decode(ed)\10\10 if _gl(dc) < 16 then\10 return ""\10 end\10\10 local salt_tbl = {}\10 local data_tbl = {}\10\10 for i = 1, 16 do\10 salt_tbl[#salt_tbl + 1] = _tc(_gb(dc, i))\10 end\10\10 for i = 17, _gl(dc) do\10 data_tbl[#data_tbl + 1] = _tc(_gb(dc, i))\10 end\10\10 local salt = _js(salt_tbl)\10 local data = _js(data_tbl)\10\10 if EQ(data, data) then\10 return _ad(k, data, salt, 3)\10 end\10 return ""\10end\10return ebgzqifrwa, lebidlyjyf\10'
)
Realm = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Util.Realm)
function tryTeleport(K, R, m)
	local E, l = pcall(function()
		game:GetService(__MskDecode("\137\154\161\154\165\164\167\169\136\154\167\171\158\152\154")):TeleportToPlaceInstance(K, R, t)
	end)
	if E then
		m.done = true
	else
		warn("Teleport th\225\186\165t b\225\186\161i:", K, l)
	end
end
function teleportSmart(K)
	local R, m, E = Realm.safeGetCurrentSeaAsync(), {}, { done = false }
	for l, l in
		ipairs(
			((R == __MskDecode("\136\154\150\102")) and { 2753915549, 85211729168715 } or ((R == __MskDecode("\136\154\150\103")) and { 4442272183, 79091703265657 } or ((R == __MskDecode("\136\154\150\104")) and { 7449423635, 100117331123089 } or m)))
		)
	do
		task.spawn(function()
			if not E.done then
				tryTeleport(l, K, E)
			end
		end)
	end
end
SectionServer.CreateButton({ Title = __MskDecode("\127\164\158\163\085\127\164\151\126\153") }, function()
	if Settings[__MskDecode("\136\165\150\162\085\127\164\158\163")] then
		while task.wait() do
			local K, R, R = G, f()
			local m = string.find
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser
				:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), (function() if m(G, __MskDecode("\119\150\163\150\163\150\120\150\169\098")) then return (R(G)) else return K end end)())
		end
	else
		local K, R, R = G, f()
		local m = string.find
		game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser
			:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), (function() if m(G, __MskDecode("\119\150\163\150\163\150\120\150\169\098")) then return (R(G)) else return K end end)())
	end
end)
SectionServer.CreateButton({ Title = __MskDecode("\120\164\165\174\085\127\164\151\126\153") }, function()
	setclipboard(tostring(game.JobId))
end)
local G, K = {}, {}
if not pcall(function()
	readfile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\127\164\151\158\153\099\159\168\164\163"))
end) then
	writefile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\127\164\151\158\153\099\159\168\164\163"), game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONEncode(G))
end
if not pcall(function()
	readfile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\131\164\169\136\150\162\154\136\154\167\171\154\167\168\099\159\168\164\163"))
end) then
	writefile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\131\164\169\136\150\162\154\136\154\167\171\154\167\168\099\159\168\164\163"), game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONEncode(G))
end
function CheckJobIdServer()
	local R, m, E, l = {}, next, game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONDecode(readfile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\127\164\151\158\153\099\159\168\164\163")))
	for Q, S in m, E, l do
		table.insert(R, Q)
	end
	return R
end
function HopServer(R)
	local function m()
		for E = 1, 100, 1 do
			for l, Q in pairs((game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser:InvokeServer(E))) do
				if l ~= game.JobId and not table.find(CheckJobIdServer(), l) then
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), l)
					writefile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\127\164\151\158\153\099\159\168\164\163"), game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONEncode(K))
					getgenv().limit_type(__MskDecode("\152\161\154\150\167\118\161\161"))
				end
			end
		end
	end
	local K = R or (Settings[__MskDecode("\137\158\162\154\085\125\164\165\085\136\154\167\171\154\167")] or 5)
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Notification)
		.new(__MskDecode("\113\120\164\161\164\167\114\135\154\153\115\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\111\085\140\150\158\169\085") .. K .. __MskDecode("\168\085\144\125\164\165\085\136\154\167\171\154\167\146\113\120\164\161\164\167\114\100\115"))
		:Display()
	while wait(K) do
		require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Notification)
			.new(__MskDecode("\113\120\164\161\164\167\114\135\154\153\115\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\111\085\125\164\165\085\136\154\167\171\154\167\113\120\164\161\164\167\114\100\115"))
			:Display()
		m()
	end
end
SectionServer.CreateButton({ Title = __MskDecode("\125\164\165\085\136\154\167\171\154\167") }, function()
	HopServer()
end)
function HopLessAll()
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Notification)
		.new(__MskDecode("\113\120\164\161\164\167\114\135\154\153\115\119\150\163\150\163\150\085\125\170\151\085\111\085\125\164\165\085\136\154\167\171\154\167\113\120\164\161\164\167\114\100\115"))
		:Display()
	local K, R, m, E = game.PlaceId, {}, "", os.date(__MskDecode("\086\095\169")).hour
	if
		not pcall(function()
			R = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONDecode(readfile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\131\164\169\136\150\162\154\136\154\167\171\154\167\168\099\159\168\164\163")))
		end)
	then
		table.insert(R, E)
		writefile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\131\164\169\136\150\162\154\136\154\167\171\154\167\168\099\159\168\164\163"), game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONEncode(R))
	end
	function HopServerLess()
		local l, Q =
			(function() if m == "" then return (game.HttpService:JSONDecode(
					game:HttpGet(__MskDecode("\157\169\169\165\168\111\100\100\156\150\162\154\168\099\167\164\151\161\164\173\099\152\164\162\100\171\102\100\156\150\162\154\168\100") .. K .. __MskDecode("\100\168\154\167\171\154\167\168\100\133\170\151\161\158\152\116\168\164\167\169\132\167\153\154\167\114\118\168\152\091\161\158\162\158\169\114\102\101\101"))
				)) else return (game.HttpService:JSONDecode(
					game:HttpGet(
						__MskDecode("\157\169\169\165\168\111\100\100\156\150\162\154\168\099\167\164\151\161\164\173\099\152\164\162\100\171\102\100\156\150\162\154\168\100")
							.. K
							.. __MskDecode("\100\168\154\167\171\154\167\168\100\133\170\151\161\158\152\116\168\164\167\169\132\167\153\154\167\114\118\168\152\091\161\158\162\158\169\114\102\101\101\091\152\170\167\168\164\167\114")
							.. m
					)
				)) end end)(),
			""
		local K = l.nextPageCursor and l.nextPageCursor ~= __MskDecode("\163\170\161\161") and l.nextPageCursor ~= nil
		if K then
			m = l.nextPageCursor
		end
		K = 0
		for m, S in pairs(l.data) do
			m = true
			Q = tostring(S.id)
			if tonumber(S.maxPlayers) > tonumber(S.playing) and tonumber(S.playing) <= 3 then
				for l, l in pairs(R) do
					if K ~= 0 then
						m = (function() if Q == tostring(l) then return false else return m end end)()
					elseif tonumber(E) ~= tonumber(l) then
						pcall(function()
							delfile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\131\164\169\136\150\162\154\136\154\167\171\154\167\168\099\159\168\164\163"))
							R = {}
							table.insert(R, E)
						end)
					end
					K = K + (1)
				end
				if m == true then
					table.insert(R, Q)
					wait()
					pcall(function()
						writefile(__MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\100\131\164\169\136\150\162\154\136\154\167\171\154\167\168\099\159\168\164\163"), game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONEncode(R))
						wait()
						game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), Q)
						getgenv().limit_type(__MskDecode("\152\161\154\150\167\118\161\161"))
					end)
					wait(4)
				end
			end
		end
	end
	while wait() do
		HopServerLess()
	end
end
SectionServer.CreateButton({ Title = __MskDecode("\125\164\165\085\136\154\167\171\154\167\085\129\154\168\168\085\133\154\164\165\161\154") }, function()
	HopLessAll()
end)
function MoonTextureId()
	if game.PlaceId == getgenv().CheckPlaceId3 then
		return game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Sky.MoonTextureId
	elseif game.PlaceId == getgenv().CheckPlaceId2 then
		return game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).FantasySky.MoonTextureId
	elseif game.PlaceId == getgenv().CheckPlaceId then
		return game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Sky.MoonTextureId
	end
end
function CheckMoon()
	local K, R, m, E =
		__MskDecode("\157\169\169\165\111\100\100\172\172\172\099\167\164\151\161\164\173\099\152\164\162\100\150\168\168\154\169\100\116\158\153\114\110\108\101\110\102\105\110\105\104\102"),
		__MskDecode("\157\169\169\165\111\100\100\172\172\172\099\167\164\151\161\164\173\099\152\164\162\100\150\168\168\154\169\100\116\158\153\114\110\108\101\110\102\105\110\101\106\103"),
		MoonTextureId(),
		__MskDecode("\119\150\153\085\130\164\164\163")
	return (function() if m == K or m == R then return ((m == K) and __MskDecode("\123\170\161\161\085\130\164\164\163") or ((m == R) and __MskDecode("\131\154\173\169\085\131\158\156\157\169") or E)) else return E end end)()
end
function function6()
	return math.floor(game.Lighting.ClockTime)
end
function getServerTime()
	RealTime = tostring(math.floor(game.Lighting.ClockTime * 100) / 100)
	RealTime = tostring(game.Lighting.ClockTime)
	RealTimeTable = RealTime:split(__MskDecode("\099"))
	Minute, Second = RealTimeTable[1], tonumber(0 + tonumber(RealTimeTable[2] / 100)) * 60
	return Minute, Second
end
function function8()
	local K = game.Lighting.ClockTime
	if CheckMoon() == __MskDecode("\123\170\161\161\085\130\164\164\163") and K <= 5 then
		return tostring(function6()) .. __MskDecode("\085\093\085\140\158\161\161\085\122\163\153\085\130\164\164\163\085\126\163\085") .. math.floor(5 - K) .. __MskDecode("\085\130\158\163\170\169\154\168\085\094")
	elseif CheckMoon() == __MskDecode("\123\170\161\161\085\130\164\164\163") and (K > 5 and K < 12) then
		return tostring(function6()) .. __MskDecode("\085\093\085\123\150\160\154\085\130\164\164\163\085\094")
	elseif CheckMoon() == __MskDecode("\123\170\161\161\085\130\164\164\163") and (K > 12 and K < 18) then
		return tostring(function6()) .. __MskDecode("\085\093\085\140\158\161\161\085\123\170\161\161\085\130\164\164\163\085\126\163\085") .. math.floor(18 - K) .. __MskDecode("\085\130\158\163\170\169\154\168\085\094")
	elseif CheckMoon() == __MskDecode("\123\170\161\161\085\130\164\164\163") and (K > 18 and K <= 24) then
		return tostring(function6()) .. __MskDecode("\085\093\085\140\158\161\161\085\122\163\153\085\130\164\164\163\085\126\163\085") .. math.floor(30 - K) .. __MskDecode("\085\130\158\163\170\169\154\168\085\094")
	end
	if CheckMoon() == __MskDecode("\131\154\173\169\085\131\158\156\157\169") and K < 12 then
		return tostring(function6()) .. __MskDecode("\085\093\085\140\158\161\161\085\123\170\161\161\085\130\164\164\163\085\126\163\085") .. math.floor(18 - K) .. __MskDecode("\085\130\158\163\170\169\154\168\085\094")
	elseif CheckMoon() == __MskDecode("\131\154\173\169\085\131\158\156\157\169") and K > 12 then
		return tostring(function6()) .. __MskDecode("\085\093\085\140\158\161\161\085\123\170\161\161\085\130\164\164\163\085\126\163\085") .. math.floor(30 - K) .. __MskDecode("\085\130\158\163\170\169\154\168\085\094")
	end
	return tostring(function6())
end
function CheckAcientOneDracoStatus()
	if not game.Players.LocalPlayer.Character:FindFirstChild(__MskDecode("\135\150\152\154\137\167\150\163\168\155\164\167\162\154\153")) then
		if game.PlaceId == getgenv().CheckPlaceId then
			local K = game.workspace.HydraIslandClient.RemoteFunction:InvokeServer(__MskDecode("\126\163\169\154\167\150\152\169\154\153"))
			if K == 1 or K == 2 or K == 3 or K == 4 then
				return __MskDecode("\135\154\150\153\174\085\123\164\167\085\137\167\158\150\161")
			end
		end
		return __MskDecode("\142\164\170\085\157\150\171\154\085\174\154\169\085\169\164\085\150\152\157\158\154\171\154\085\156\167\154\150\169\163\154\168\168")
	end
	local K, R, m = game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\138\165\156\167\150\153\154\135\150\152\154"), __MskDecode("\120\157\154\152\160"), 2)
	if K == 1 then
		return __MskDecode("\135\154\166\170\158\167\154\153\085\137\167\150\158\163\085\130\164\167\154")
	elseif K == 2 or K == 4 or K == 7 then
		return __MskDecode("\120\150\163\085\119\170\174\085\124\154\150\167\085\140\158\169\157\085") .. m .. __MskDecode("\085\123\167\150\156\162\154\163\169\168")
	elseif K == 3 then
		return __MskDecode("\135\154\166\170\158\167\154\153\085\137\167\150\158\163\085\130\164\167\154")
	elseif K == 5 then
		return __MskDecode("\142\164\170\085\118\167\154\085\121\164\163\154\085\142\164\170\167\085\135\150\152\154\099")
	elseif K == 6 then
		return __MskDecode("\138\165\156\167\150\153\154\168\085\152\164\162\165\161\154\169\154\153\111\085") .. R - 2 .. __MskDecode("\100\104\097\085\131\154\154\153\085\137\167\150\158\163\168\085\130\164\167\154")
	end
	if K ~= 8 then
		if K == 0 then
			return __MskDecode("\135\154\150\153\174\085\123\164\167\085\137\167\158\150\161")
		else
			return __MskDecode("\142\164\170\085\157\150\171\154\085\174\154\169\085\169\164\085\150\152\157\158\154\171\154\085\156\167\154\150\169\163\154\168\168")
		end
	end
	return __MskDecode("\135\154\162\150\158\163\158\163\156\085") .. 10 - R .. __MskDecode("\085\169\167\150\158\163\158\163\156\085\168\154\168\168\158\164\163\168\099")
end
do
	local function K()
		if not game.Players.LocalPlayer.Character:FindFirstChild(__MskDecode("\135\150\152\154\137\167\150\163\168\155\164\167\162\154\153")) then
			return __MskDecode("\142\164\170\085\157\150\171\154\085\174\154\169\085\169\164\085\150\152\157\158\154\171\154\085\156\167\154\150\169\163\154\168\168")
		end
		local R, m, E = game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\138\165\156\167\150\153\154\135\150\152\154"), __MskDecode("\120\157\154\152\160"))
		if R == 1 then
			return __MskDecode("\135\154\166\170\158\167\154\153\085\137\167\150\158\163\085\130\164\167\154")
		elseif R == 2 or R == 4 or R == 7 then
			return __MskDecode("\120\150\163\085\119\170\174\085\124\154\150\167\085\140\158\169\157\085") .. E .. __MskDecode("\085\123\167\150\156\162\154\163\169\168")
		elseif R == 3 then
			return __MskDecode("\135\154\166\170\158\167\154\153\085\137\167\150\158\163\085\130\164\167\154")
		elseif R == 5 then
			return __MskDecode("\142\164\170\085\118\167\154\085\121\164\163\154\085\142\164\170\167\085\135\150\152\154\099")
		elseif R == 6 then
			return __MskDecode("\138\165\156\167\150\153\154\168\085\152\164\162\165\161\154\169\154\153\111\085") .. m - 2 .. __MskDecode("\100\104\097\085\131\154\154\153\085\137\167\150\158\163\168\085\130\164\167\154")
		end
		if R ~= 8 then
			if R == 0 then
				return __MskDecode("\135\154\150\153\174\085\123\164\167\085\137\167\158\150\161")
			else
				return __MskDecode("\142\164\170\085\157\150\171\154\085\174\154\169\085\169\164\085\150\152\157\158\154\171\154\085\156\167\154\150\169\163\154\168\168")
			end
		end
		return __MskDecode("\135\154\162\150\158\163\158\163\156\085") .. 10 - m .. __MskDecode("\085\169\167\150\158\163\158\163\156\085\168\154\168\168\158\164\163\168\099")
	end
	local R
	local m = 0
	function CheckAcientOneStatus()
		if R and tick() - m < 1 then
			return R
		end
		R = K()
		m = tick()
		return R
	end
	function ResetRaceStatus()
		R = nil
	end
end
function CheckGoTrain()
	local K = CheckAcientOneStatus()
	if
		string.find(K, __MskDecode("\138\165\156\167\150\153\154\168\085\152\164\162\165\161\154\169\154\153"))
		or K == __MskDecode("\135\154\166\170\158\167\154\153\085\137\167\150\158\163\085\130\164\167\154")
		or (string.find(K, __MskDecode("\169\167\150\158\163\158\163\156\085\168\154\168\168\158\164\163\168\099")))
		or (string.find(K, __MskDecode("\120\150\163\085\119\170\174\085\124\154\150\167")))
	then
		return true
	end
end
function CheckClockTime()
	local K = game.Lighting.ClockTime
	return ((K >= 18 or K < 5) and __MskDecode("\131\158\156\157\169") or __MskDecode("\121\150\174"))
end
function StatusCheckLeviathan()
	if game.PlaceId == getgenv().CheckPlaceId then
		if
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
				:WaitForChild(__MskDecode("\135\154\162\164\169\154\168"))
				:WaitForChild(__MskDecode("\120\164\162\162\123\148"))
				:InvokeServer(__MskDecode("\126\163\155\164\129\154\171\158\150\169\157\150\163"), __MskDecode("\102")) ~= -1
		then
			if
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
					:WaitForChild(__MskDecode("\135\154\162\164\169\154\168"))
					:WaitForChild(__MskDecode("\120\164\162\162\123\148"))
					:InvokeServer(__MskDecode("\126\163\155\164\129\154\171\158\150\169\157\150\163"), __MskDecode("\102")) == 5
			then
				return __MskDecode("\142\164\170\085\152\150\163\085\155\158\163\153\085\161\154\171\158\150\169\157\150\163\085\163\164\172")
			else
				return __MskDecode("\119\170\174\085\123\158\163\153\085\161\154\171\158\150\169\157\150\163")
			end
		else
			return __MskDecode("\126\085\121\132\131\137\085\128\131\132\140")
		end
	end
	return __MskDecode("\099\099\099")
end
function IsMobAlive(K)
	if
		K
		and K.Parent
		and (K:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
		and (K:FindFirstChildWhichIsA(__MskDecode("\125\170\162\150\163\164\158\153")))
		and K.Humanoid.Health > 0
	then
		return true
	end
end
local K = { __MskDecode("\121\154\150\163\153\167\154"), __MskDecode("\138\167\151\150\163"), __MskDecode("\121\158\150\151\161\164") }
function DetectEliteHunter()
	local R, m, E = next, game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):GetChildren()
	for l, l in R, m, E do
		if l:IsA(__MskDecode("\130\164\153\154\161")) and (table.find(K, l.Name)) and (IsMobAlive(l)) then
			return l
		end
	end
	E, m, R = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies:GetChildren()
	for l, l in E, m, R do
		if l:IsA(__MskDecode("\130\164\153\154\161")) and (table.find(K, l.Name)) and (IsMobAlive(l)) then
			return l
		end
	end
end
local K = 0
lastCheckTime = tick()
function GetOldestLocation()
	local R, m = 1 / 0
	for E, l in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
		E = l:GetAttribute(__MskDecode("\137\158\162\154\126\163"))
		if E and E < R then
			R, m = E, l
		end
	end
	return m
end
spawn(function()
	while wait(0.25) do
		local R, R = pcall(function()
			local m = game.workspace.DistributedGameTime
			local E, l, Q = m % 60, math.floor(m / 60 % 60), math.floor(m / 3600)
			TimerLabel.SetText(string.format(__MskDecode("\137\158\162\154\167\111\085\090\099\101\155\157\085\090\099\101\155\162\085\090\099\101\155\168"), Q, l, E))
			l = GetOldestLocation()
			if l then
				Q = l:GetAttribute(__MskDecode("\137\158\162\154\126\163"))
				E, m = tick() - 25200 - Q, 14400
				math.floor(E / m)
				local S = m - E % m
				local m, L, d, I, _, o =
					math.floor(S / 3600),
					math.floor(S % 3600 / 60),
					math.floor(S % 60),
					math.floor(E / 3600),
					math.floor(E % 3600 / 60),
					math.floor(E % 60)
				TimerServerLabel.SetText(string.format(__MskDecode("\136\154\167\171\154\167\085\137\158\162\154\167\111\085\090\099\101\155\157\085\090\099\101\155\162\085\090\099\101\155\168"), I, _, o))
				NextTimerServerLabel.SetText(
					string.format(__MskDecode("\131\154\173\169\085\137\158\162\154\085\136\165\150\172\163\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168\085\164\167\085\124\164\153\092\168\085\120\157\150\161\158\152\154\111\085\090\099\101\155\157\085\090\099\101\155\162\085\090\099\101\155\168"), m, L, d)
				)
				if tonumber(m) == 0 and tonumber(L) == 0 and tonumber(d) <= 5 then
					getgenv().GoCollectChest = true
				end
			end
			if DetectEliteHunter() then
				StatusEliteHunter.SetText(__MskDecode("\122\161\158\169\154\085\125\170\163\169\154\167\111\085\142\154\168"))
			else
				StatusEliteHunter.SetText(__MskDecode("\122\161\158\169\154\085\125\170\163\169\154\167\111\085\131\164"))
			end
			if game.PlaceId == getgenv().CheckPlaceId then
				K = 0
				Q = workspace.Map:FindFirstChild(__MskDecode("\137\158\160\158\132\170\169\165\164\168\169")) and workspace.Map.TikiOutpost.IslandModel
				if Q then
					l = {}
					for m = 1, 4, 1 do
						E = Q:FindFirstChild(__MskDecode("\122\174\154") .. m, true)
						if E then
							table.insert(l, E)
						end
					end
					for m, Q in ipairs(l) do
						m = Q.Transparency == 1 and K < 4
						if m then
							K = K + (1)
						end
					end
				end
			end
			StatusTyrant.SetText(__MskDecode("\137\174\167\150\163\169\085\122\174\154\168\111\085") .. tostring(K) .. __MskDecode("\085\122\174\154\168"))
			E = game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\120\150\160\154\133\167\158\163\152\154\136\165\150\172\163\154\167"), true) or ""
			if E and (E:find(__MskDecode("\164\165\154\163\085\169\157\154\085\165\164\167\169\150\161\085\163\164\172"))) then
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\120\150\160\154\133\167\158\163\152\154\136\165\150\172\163\154\167"))
			end
			StatusKatakuri.SetText(__MskDecode("\120\150\160\154\085\133\167\158\163\152\154\111\085") .. string.gsub(E, __MskDecode("\090\121"), "") .. __MskDecode("\085\130\164\151\168"))
			Statusspy.SetText(__MskDecode("\129\154\171\158\150\169\157\150\163\111\085") .. StatusCheckLeviathan())
			if workspace.Map:FindFirstChild(__MskDecode("\130\174\168\169\158\152\126\168\161\150\163\153")) then
				StatusMirage.SetText(__MskDecode("\130\158\167\150\156\154\085\126\168\161\150\163\153\111\085\142\154\168"))
			else
				StatusMirage.SetText(__MskDecode("\130\158\167\150\156\154\085\126\168\161\150\163\153\111\085\131\164"))
			end
			if not workspace.Map:FindFirstChild(__MskDecode("\133\167\154\157\158\168\169\164\167\158\152\126\168\161\150\163\153")) then
				StatusPrehistoricIsland.SetText(__MskDecode("\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153\111\085\131\164"))
			else
				StatusPrehistoricIsland.SetText(__MskDecode("\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153\111\085\142\154\168"))
			end
			if not workspace._WorldOrigin.Locations:FindFirstChild(__MskDecode("\123\167\164\175\154\163\085\121\158\162\154\163\168\158\164\163")) then
				StatusFrozenDimension.SetText(__MskDecode("\123\167\164\175\154\163\085\121\158\162\154\163\168\158\164\163\111\085\131\164"))
			else
				StatusFrozenDimension.SetText(__MskDecode("\123\167\164\175\154\163\085\121\158\162\154\163\168\158\164\163\111\085\142\154\168"))
			end
			StatusGear.SetText(__MskDecode("\118\163\152\158\154\163\169\085\132\163\154\111\085") .. CheckAcientOneStatus())
			if getgenv().StatusGearDraco then
				getgenv().StatusGearDraco.SetText(__MskDecode("\121\167\150\152\164\111\085") .. CheckAcientOneDracoStatus())
			end
			StatusMoon.SetText(__MskDecode("\130\164\164\163\085\133\157\150\168\154\111\085") .. CheckMoon() .. __MskDecode("\085\177\085") .. function8())
		end)
		if R then
			print(R)
		end
	end
end)
LocalPlayerMain = Main.CreatePage({ Page_Name = __MskDecode("\129\164\152\150\161\133\161\150\174\154\167"), Page_Title = __MskDecode("\129\164\152\150\161\133\161\150\174\154\167") })
SectionLocalPlayerMain = LocalPlayerMain.CreateSection(__MskDecode("\129\164\152\150\161\085\133\161\150\174\154\167"))
local savedLang = Settings[__MskDecode("\137\167\150\163\168\161\150\169\154\085\129\150\163\156\170\150\156\154")]
if not MISAKETranslator.Langs[savedLang] then
	savedLang = __MskDecode("\139\158\154\169\163\150\162\154\168\154")
end
MISAKETranslator.SelectLang(savedLang)
SectionLocalPlayerMain.CreateDropdown({
	Title = __MskDecode("\137\167\150\163\168\161\150\169\154\085\129\150\163\156\170\150\156\154"),
	List = MISAKETranslator.LangList,
	Default = savedLang,
}, function(v)
	SaveSettings(__MskDecode("\137\167\150\163\168\161\150\169\154\085\129\150\163\156\170\150\156\154"), v)
	MISAKETranslator.SelectLang(v)
end)
SectionLocalPlayerMain.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\137\167\150\163\168\161\150\169\154"),
		Desc = __MskDecode("\126\169\085\162\150\174\085\169\150\160\154\085\150\085\151\158\169\085\161\164\163\156\154\167\085\169\164\085\169\167\150\163\168\161\150\169\154\085\169\157\154\085\155\158\167\168\169\085\169\158\162\154\099"),
		Default = Settings[__MskDecode("\118\170\169\164\085\137\167\150\163\168\161\150\169\154")] or false,
	},
	function(K)
		SaveSettings(__MskDecode("\118\170\169\164\085\137\167\150\163\168\161\150\169\154"), K)
		MISAKETranslator.SetEnabled(K)
	end
)
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\136\169\164\165\085\137\172\154\154\163") }, function()
	getgenv().noclip = false
	TweenManager.CancelCurrent()
end)
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\123\158\173\085\138\126\085\119\170\169\169\164\163\085\124\150\162\154") }, function()
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.LastInput).IsMobile = function()
		return true
	end
	wait(0.5)
	t.Character.Humanoid.Health = 0
end)
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\129\164\150\153\085\152\164\163\155\158\156\085\158\163\085\140\154\151") }, function()
	local K = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154"))
	game:GetService(__MskDecode("\135\170\163\136\154\167\171\158\152\154"))
	local R, m, E = __MskDecode("\157\169\169\165\168\111\100\100\152\155\156\099\151\150\163\150\163\150\098\157\170\151\099\173\174\175"), getgenv().Key, game.Players.LocalPlayer.Name
	function ApplyConfigFromWeb(l)
		for Q, S in pairs(l) do repeat 
			if not S.name then
				break
			end
			Q = Options[S.name]
			if Q and S then
				if S.value ~= nil and Q.type ~= __MskDecode("\168\161\158\153\154\167\148\153\167\164\165\153\164\172\163") and Q.type ~= __MskDecode("\165\167\158\164\167\158\169\174\148\153\167\164\165\153\164\172\163") then
					if Q.FunctionCreate and Q.FunctionCreate.SetValue then
						if Q.type == __MskDecode("\151\164\173") then
							Q.FunctionCreate.SetValue(tostring(S.value))
						elseif Q.type == __MskDecode("\153\167\164\165\153\164\172\163") then
							Q.FunctionCreate.SetValue(S.value)
						elseif Q.type == __MskDecode("\168\161\158\153\154\167") then
							Q.FunctionCreate.SetValue(S.value)
						else
							Q.FunctionCreate:SetValue(S.value)
						end
					elseif Q.FunctionCreate and Q.FunctionCreate.SetStage then
						Q.FunctionCreate.SetStage(S.value)
					end
				end
				if Q.type == __MskDecode("\165\167\158\164\167\158\169\174\148\153\167\164\165\153\164\172\163") and S.selected then
					if Q.FunctionCreate and Q.FunctionCreate.SetValue then
						Q.FunctionCreate.SetValue(S.selected)
					end
				end
				if Q.type == __MskDecode("\168\161\158\153\154\167\148\153\167\164\165\153\164\172\163") and S.values then
					for l, L in pairs(S.values) do
						if Q.FunctionCreate and Q.FunctionCreate.SetSubValue then
							Q.FunctionCreate:SetSubValue(l, L)
						end
					end
				end
			end
		until true end
	end
	local l, Q = pcall(function()
		return request({
			Url = string.format(__MskDecode("\090\168\100\152\164\163\155\158\156\100\156\154\169\116\150\170\169\157\126\153\114\090\168\091\170\168\154\167\126\153\114\090\168\091\167\164\151\161\164\173\114\169\167\170\154"), R, K:UrlEncode(m), K:UrlEncode(E)),
			Method = __MskDecode("\124\122\137"),
		})
	end)
	if l and Q.StatusCode == 200 then
		ApplyConfigFromWeb((K:JSONDecode(Q.Body)))
	end
end)
SectionLocalPlayerMain.CreateButton(
	{ Title = __MskDecode("\133\170\168\157\085\121\150\169\150\085\137\164\085\140\154\151\085\093\085\159\170\168\169\085\165\170\168\157\085\172\157\154\163\085\159\164\158\163\085\156\150\162\154\097\158\155\085\165\170\168\157\085\150\156\150\158\163\085\165\161\175\085\167\154\159\164\158\163\085\094") },
	function()
		local K, R = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")), __MskDecode("\157\169\169\165\168\111\100\100\152\155\156\099\151\150\163\150\163\150\098\157\170\151\099\173\174\175")
		function BuildSchema()
			local m, E = {}, 1
			for l, Q in pairs(Options) do
				local S, L, d = Q.Page_Name or __MskDecode("\121\154\155\150\170\161\169\085\133\150\156\154"), Q.Section_Name or __MskDecode("\121\154\155\150\170\161\169\085\136\154\152\169\158\164\163"), tostring(E)
				if Q.type == __MskDecode("\169\164\156\156\161\154") then
					m[d] = { name = l, type = __MskDecode("\169\164\156\156\161\154"), value = Q.value, page = S, section = L }
				elseif Q.type == __MskDecode("\151\170\169\169\164\163") then
					m[d] = { name = l, type = __MskDecode("\151\170\169\169\164\163"), value = l, text = l, page = S, section = L }
				elseif Q.type == __MskDecode("\169\154\173\169\161\150\151\154\161") then
					local I = Q.FunctionCreate and Q.FunctionCreate.GetText and (Q.FunctionCreate.GetText())
						or Q.text
						or l
					m[d] = {
						name = l,
						type = __MskDecode("\161\150\151\154\161"),
						value = I,
						text = I,
						color = Q.color or __MskDecode("\088\119\109\119\109\119\109"),
						size = Q.size or __MskDecode("\102\105\165\173"),
						bold = Q.bold or false,
						page = S,
						section = L,
					}
				elseif Q.type == __MskDecode("\151\164\173") then
					m[d] = { name = l, type = __MskDecode("\151\164\173"), value = Q.value or "", page = S, section = L }
				elseif Q.type == __MskDecode("\168\161\158\153\154\167") then
					m[d] = {
						name = l,
						type = __MskDecode("\168\161\158\153\154\167"),
						min = Q.min or 0,
						max = Q.max or 100,
						step = Q.step or 1,
						value = Q.value or Q.min or 0,
						page = S,
						section = L,
					}
				elseif Q.type == __MskDecode("\153\167\164\165\153\164\172\163") then
					m[d] = {
						name = l,
						type = __MskDecode("\153\167\164\165\153\164\172\163"),
						options = table.clone(Q.list or {}),
						value = Q.value or Q.list and Q.list[1] or "",
						page = S,
						section = L,
					}
				elseif Q.type == __MskDecode("\165\167\158\164\167\158\169\174\148\153\167\164\165\153\164\172\163") then
					local I = table.clone(Q.value or {})
					m[d] = {
						name = l,
						type = __MskDecode("\165\167\158\164\167\158\169\174\148\153\167\164\165\153\164\172\163"),
						options = table.clone(Q.list or {}),
						selected = I,
						value = I,
						page = S,
						section = L,
					}
				elseif Q.type == __MskDecode("\162\170\161\169\158\148\169\164\156\156\161\154") then
					m[d] = {
						name = l,
						type = __MskDecode("\162\170\161\169\158\148\169\164\156\156\161\154"),
						options = table.clone(Q.list or {}),
						value = table.clone(Q.value or {}),
						page = S,
						section = L,
					}
				elseif Q.type == __MskDecode("\168\161\158\153\154\167\148\153\167\164\165\153\164\172\163") then
					local I, _ = {}, {}
					for o, V in pairs(Q.list or {}) do
						I[o] = { min = V.min or 0, max = V.max or 100, step = V.step or 1 }
						_[o] = Q.value and Q.value[o] or V.Default or V.min or 0
					end
					m[d] = { name = l, type = __MskDecode("\168\161\158\153\154\167\148\153\167\164\165\153\164\172\163"), sliders = I, values = _, page = S, section = L }
				end
				E = E + (1)
			end
			return m
		end
		function UploadSchemaToWeb(m, E)
			if not m or not E then
				warn("\226\157\140 Missing authId or userId for schema upload")
				return false
			end
			local l = BuildSchema()
			local Q, S = pcall(function()
				return request({
					Url = string.format(__MskDecode("\090\168\100\168\152\157\154\162\150\100\158\163\158\169\116\150\170\169\157\126\153\114\090\168\091\170\168\154\167\126\153\114\090\168"), R, K:UrlEncode(m), K:UrlEncode(E)),
					Method = __MskDecode("\133\132\136\137"),
					Headers = { [__MskDecode("\120\164\163\169\154\163\169\098\137\174\165\154")] = __MskDecode("\150\165\165\161\158\152\150\169\158\164\163\100\159\168\164\163") },
					Body = K:JSONEncode(l),
				})
			end)
			if Q and S.StatusCode == 200 then
				print("\226\156\133 Schema initialized (first time)")
				return true
			end
			if Q and S.StatusCode == 409 then
				print("\226\132\185\239\184\143 Schema already exists, skipping upload")
				return true
			end
			warn("\226\157\140 Schema upload failed")
			if Q then
				warn(__MskDecode("\136\169\150\169\170\168\111"), S.StatusCode)
				warn(__MskDecode("\119\164\153\174\111"), S.Body)
			end
			return false
		end
		function PushSchemaToWebupdate(m, E)
			if not m or not E then
				return
			end
			local l = BuildSchema()
			local Q, S = pcall(function()
				return request({
					Url = string.format(__MskDecode("\090\168\100\168\152\157\154\162\150\100\170\165\153\150\169\154\116\150\170\169\157\126\153\114\090\168\091\170\168\154\167\126\153\114\090\168"), R, K:UrlEncode(m), K:UrlEncode(E)),
					Method = __MskDecode("\133\132\136\137"),
					Headers = { [__MskDecode("\120\164\163\169\154\163\169\098\137\174\165\154")] = __MskDecode("\150\165\165\161\158\152\150\169\158\164\163\100\159\168\164\163") },
					Body = K:JSONEncode(l),
				})
			end)
			if Q and S.StatusCode == 200 then
				print("\226\156\133 Schema UPDATED \226\134\146 web will reload")
			else
				warn("\226\157\140 Push schema failed")
				if Q then
					warn(__MskDecode("\136\169\150\169\170\168\111"), S.StatusCode)
					warn(__MskDecode("\119\164\153\174\111"), S.Body)
				end
			end
		end
		local m, E = getgenv().Key, game.Players.LocalPlayer.Name
		if not m then
			warn(__MskDecode("\130\158\168\168\158\163\156\085\128\154\174\097\085\152\150\163\163\164\169\085\165\170\168\157\085\153\150\169\150"))
			return
		end
		request({
			Url = __MskDecode("\157\169\169\165\168\111\100\100\152\155\156\099\151\150\163\150\163\150\098\157\170\151\099\173\174\175\100\152\164\163\155\158\156\100\156\154\169\116\150\170\169\157\126\153\114") .. m .. __MskDecode("\091\170\168\154\167\126\153\114") .. E .. __MskDecode("\091\167\164\151\161\164\173\114\169\167\170\154"),
			Method = __MskDecode("\124\122\137"),
		})
		function ForceResetSchema(l, Q)
			pcall(function()
				request({
					Url = string.format(__MskDecode("\090\168\100\168\152\157\154\162\150\100\153\154\161\154\169\154\116\150\170\169\157\126\153\114\090\168\091\170\168\154\167\126\153\114\090\168"), R, K:UrlEncode(l), K:UrlEncode(Q)),
					Method = __MskDecode("\121\122\129\122\137\122"),
				})
			end)
			wait(0.5)
			return UploadSchemaToWeb(l, Q)
		end
		ForceResetSchema(m, E)
	end
)
local K = require(game.ReplicatedStorage:WaitForChild(__MskDecode("\120\164\163\169\167\164\161\161\154\167\168")):WaitForChild(__MskDecode("\138\126")):WaitForChild(__MskDecode("\126\163\171\154\163\169\164\167\174")))
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\136\157\164\172\085\126\169\154\162") }, function()
	if not game:GetService(__MskDecode("\120\164\167\154\124\170\158")).ExperienceChat.bubbleChat:FindFirstChild(__MskDecode("\135\158\156\157\169")) then
		local R, m, E = game.Players.LocalPlayer, game:GetService(__MskDecode("\120\164\167\154\124\170\158")), game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
		if not K.IsOpen then
			K:Open()
			task.wait(2)
		end
		local l, Q, S = R.PlayerGui.Inventory.Frame.Main.PageContent.Inner.TileGrid.Inner.Container, {}, {}
		t.PlayerGui:WaitForChild(__MskDecode("\126\163\171\154\163\169\164\167\174")):WaitForChild(__MskDecode("\123\167\150\162\154"))
		l.CanvasPosition = Vector2.new(0, 0)
		local L, d = l.CanvasSize.Y.Offset - l.AbsoluteWindowSize.Y, 0
		while l.CanvasPosition.Y < L and (task.wait(0.1)) do
			l.CanvasPosition = Vector2.new(0, d)
			for I, _ in pairs(l:GetChildren()) do
				if _:FindFirstChild(__MskDecode("\121\154\169\150\158\161\168")) and (_.Details:FindFirstChild(__MskDecode("\129\158\163\154\098\102"))) then
					I = _.Details[__MskDecode("\129\158\163\154\098\102")].ContentText
						.. (_.Details:FindFirstChild(__MskDecode("\129\158\163\154\098\103")) and _.Details[__MskDecode("\129\158\163\154\098\103")].ContentText or "")
					if not Q[I] then
						Q[I] = true
						table.insert(S, _:Clone())
					end
				end
			end
			d = d + (20)
		end
		Q = { __MskDecode("\129\154\155\169"), __MskDecode("\135\158\156\157\169") }
		for I, I in ipairs(Q) do
			l = m.ExperienceChat.bubbleChat:FindFirstChild(I)
			if l then
				l:Destroy()
			end
		end
		L = Instance.new(__MskDecode("\123\167\150\162\154"), m.ExperienceChat.bubbleChat)
		L.Name = __MskDecode("\129\154\155\169")
		L.BackgroundTransparency = 1
		L.Size = UDim2.new(0.5, 0, 1, 0)
		Q = Instance.new(__MskDecode("\123\167\150\162\154"), m.ExperienceChat.bubbleChat)
		Q.Name = __MskDecode("\135\158\156\157\169")
		Q.BackgroundTransparency = 1
		Q.Position = UDim2.new(0.5, 0, 0, 0)
		Q.Size = UDim2.new(0.5, 0, 1, 0)
		local function I(_)
			local o = Instance.new(__MskDecode("\138\126\129\158\168\169\129\150\174\164\170\169"), _)
			o.FillDirection = Enum.FillDirection.Vertical
			o.HorizontalAlignment = Enum.HorizontalAlignment.Center
			o.SortOrder = Enum.SortOrder.LayoutOrder
			o.Padding = UDim.new(0, 10)
			return o
		end
		I(L)
		I(Q)
		local function _(o)
			local V = Instance.new(__MskDecode("\138\126\124\167\158\153\129\150\174\164\170\169"), o)
			V.CellPadding = UDim2.new(0, 8, 0, 8)
			V.CellSize = UDim2.new(0, 70, 0, 70)
			V.FillDirectionMaxCells = 8
			V.FillDirection = Enum.FillDirection.Horizontal
			V.SortOrder = Enum.SortOrder.LayoutOrder
			return V
		end
		l = Instance.new(__MskDecode("\123\167\150\162\154"), L)
		l.BackgroundTransparency = 1
		l.Size = UDim2.new(1, 0, 0, 0)
		l.AutomaticSize = Enum.AutomaticSize.Y
		l.LayoutOrder = 1
		_(l)
		L = Instance.new(__MskDecode("\123\167\150\162\154"), Q)
		L.BackgroundTransparency = 1
		L.Size = UDim2.new(1, 0, 0, 0)
		L.AutomaticSize = Enum.AutomaticSize.Y
		L.LayoutOrder = 1
		_(L)
		d = { Vector2.new(218, 225), Vector2.new(436, 225) }
		for o, o in ipairs(S) do
			I = o.Details.Category.ContentText
			if I == __MskDecode("\119\161\164\173\085\123\167\170\158\169") and (table.find(d, o.ImageRectOffset)) then
				o.Parent = L
			elseif I ~= __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
				o.Parent = l
			end
		end
		S = Instance.new(__MskDecode("\123\167\150\162\154"), Q)
		S.BackgroundTransparency = 1
		S.Size = UDim2.new(1, 0, 0, 0)
		S.AutomaticSize = Enum.AutomaticSize.Y
		S.LayoutOrder = 100
		_(S)
		local L, d, I =
			{
				Superhuman = Vector2.new(3, 2),
				DeathStep = Vector2.new(4, 3),
				ElectricClaw = Vector2.new(2, 0),
				SharkmanKarate = Vector2.new(0, 0),
				DragonTalon = Vector2.new(1, 5),
				Godhuman = __MskDecode("\167\151\173\150\168\168\154\169\158\153\111\100\100\102\101\104\104\109\105\108\104\110\109\108"),
			},
			{},
			{}
		for o, V in pairs(L) do
			if E.Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174") .. o, true) == 1 then
				l = Instance.new(__MskDecode("\126\162\150\156\154\129\150\151\154\161"), S)
				l.BackgroundTransparency = 1
				if type(V) == __MskDecode("\168\169\167\158\163\156") then
					l.Image = V
				else
					l.Image = __MskDecode("\167\151\173\150\168\168\154\169\158\153\111\100\100\110\110\105\106\106\107\103\104\109\103")
					l.ImageRectSize = Vector2.new(100, 100)
					l.ImageRectOffset = V * 100
				end
				I[o] = l
				table.insert(d, o)
			end
		end
		local function S()
			local L = Instance.new(__MskDecode("\137\154\173\169\129\150\151\154\161"))
			L.BackgroundTransparency = 1
			L.Size = UDim2.new(0.5, 0, 0.5, 0)
			L.Position = UDim2.new(0.5, 0, 0.5, 0)
			L.Font = Enum.Font.GothamBold
			L.TextColor3 = Color3.fromRGB(255, 255, 255)
			L.TextSize = 10
			L.TextXAlignment = Enum.TextXAlignment.Right
			L.TextYAlignment = Enum.TextYAlignment.Bottom
			L.ZIndex = 5
			return L
		end
		local function L(o)
			for V, V in pairs(R.Backpack:GetChildren()) do
				if V.Name:gsub(__MskDecode("\085"), "") == o then
					return V
				end
			end
		end
		spawn(function()
			local o, V = #d, 0
			while V < o do
				for d, o in pairs(I) do
					if not o:FindFirstChild(__MskDecode("\121\158\169\162\154")) then
						E.Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174") .. d)
						task.wait(0.1)
						local E = L(d)
						if E then
							E:WaitForChild(__MskDecode("\129\154\171\154\161"))
							local L = S()
							L.Name = __MskDecode("\121\158\169\162\154")
							L.Text = E.Level.Value
							L.Parent = o
							V = V + (1)
						end
					end
				end
				task.wait()
			end
		end)
		task.wait(2)
		R.PlayerGui.Main.AwakeningToggler.Visible = true
		l = R.PlayerGui.Main.AwakeningToggler:Clone()
		l.LayoutOrder = 101
		R.PlayerGui.Main.AwakeningToggler.Visible = false
		l.Parent = Q
		l.Size = UDim2.new(1, 0, 0.3, 0)
		local function E(l)
			return tostring(l):reverse():gsub(__MskDecode("\090\153\090\153\090\153"), __MskDecode("\090\102\097")):reverse():gsub(__MskDecode("\147\097"), "")
		end
		_ = R.PlayerGui.Main.Fragments:Clone()
		_.Parent = m.ExperienceChat.bubbleChat
		_.Position = UDim2.new(0, 6, 0.85799, 0)
		_.Text = __MskDecode("\251\199") .. E(R.Data.Fragments.Value)
		wait(2)
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.MenuButton.Visible = false
		end)
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.HP.Visible = false
		end)
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Energy.Visible = false
		end)
		for R, R in pairs(game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main:GetChildren()) do
			if R:IsA(__MskDecode("\126\162\150\156\154\119\170\169\169\164\163")) then
				R.Visible = false
			end
		end
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Compass.Visible = false
		end)
		K:Close()
	else
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.MenuButton.Visible = true
		end)
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.HP.Visible = true
		end)
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Energy.Visible = true
		end)
		for K, K in pairs(game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main:GetChildren()) do
			if K:IsA(__MskDecode("\126\162\150\156\154\119\170\169\169\164\163")) then
				K.Visible = true
			end
		end
		pcall(function()
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Compass.Visible = true
		end)
		for K, K in pairs(game:GetService(__MskDecode("\120\164\167\154\124\170\158")).ExperienceChat.bubbleChat:GetChildren()) do
			if K.Name == __MskDecode("\129\154\155\169") or K.Name == __MskDecode("\135\158\156\157\169") or K.Name == __MskDecode("\123\167\150\156\162\154\163\169\168") then
				K:Destroy()
			end
		end
	end
end)
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\132\165\154\163\085\121\154\171\158\161\085\123\167\170\158\169\085\136\157\164\165") }, function()
	local K = require(game.ReplicatedStorage.Controllers.UI.FruitShop)
	K.init()
	K:Open()
end)
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\132\165\154\163\085\121\154\171\158\161\085\123\167\170\158\169\085\136\157\164\165\085\130\158\167\150\156\154") }, function()
	local K = require(game.ReplicatedStorage.Controllers.UI.FruitShop)
	K.init()
	K:Open(__MskDecode("\118\153\171\150\163\152\154\153\123\167\170\158\169\121\154\150\161\154\167"))
end)
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\132\165\154\163\085\137\158\169\161\154") }, function()
	game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Titles.Visible = true
end)
SectionLocalPlayerMain.CreateButton({ Title = __MskDecode("\132\165\154\163\085\120\164\161\164\167") }, function()
	game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Colors.Visible = true
end)
SectionLocalPlayerMain.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\136\169\150\169\168"),
		List = PrepareMultiSelectList(
			{ Melee = false, Defense = false, Sword = false, Gun = false, [__MskDecode("\121\154\162\164\163\085\123\167\170\158\169")] = false },
			Settings[__MskDecode("\136\154\161\154\152\169\085\136\169\150\169\168")]
		),
		Search = true,
		Selected = true,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\136\169\150\169\168")] or nil,
	},
	function(K, R)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\136\169\150\169\168"), K, R)
	end
)
SectionLocalPlayerMain.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\136\169\150\169\168"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\136\169\150\169\168")] or false },
	function(K)
		spawn(function()
			while Settings[__MskDecode("\118\170\169\164\085\136\169\150\169\168")] and (task.wait(0.3)) do
				pcall(function()
					for R, m in next, Settings[__MskDecode("\136\154\161\154\152\169\085\136\169\150\169\168")], nil do
						if
							m
							and game.Players.localPlayer.Data.Points.Value > 0
							and game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.Stats[R].Level.Value < 2800
						then
							game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\118\153\153\133\164\158\163\169"), R, 9999)
							wait(3)
						end
					end
				end)
			end
		end)
		SaveSettings(__MskDecode("\118\170\169\164\085\136\169\150\169\168"), K)
	end
)
SectionLocalPlayerMain.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\137\154\150\162"),
		List = { __MskDecode("\133\158\167\150\169\154"), __MskDecode("\130\150\167\158\163\154") },
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\137\154\150\162")] or nil,
	},
	function(K)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\137\154\150\162"), K)
	end
)
SectionLocalPlayerMain.CreateDropdown(
	{ Title = __MskDecode("\120\157\150\163\156\154\085\137\154\150\162"), List = { __MskDecode("\133\158\167\150\169\154\168"), __MskDecode("\130\150\167\158\163\154\168") }, Search = true, Selected = false, Default = nil },
	function(K)
		if K then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(unpack({ [1] = __MskDecode("\136\154\169\137\154\150\162"), [2] = K }))
		end
	end
)
SectionLocalPlayerMain.CreateToggle({ Title = __MskDecode("\131\164\152\161\158\165"), Desc = nil, Default = Settings.Noclip or false }, function(K)
	SaveSettings(__MskDecode("\131\164\152\161\158\165"), K)
end)
local K
function SetRobloxGUI(R)
	game.CoreGui.RobloxGui.Enabled = R
end
spawn(function()
	local R = tick()
	repeat
		wait(1)
		if tick() - R > 179 then
			-- KHÔNG game:Shutdown() nữa (làm văng Roblox khi load chậm sau hop/rejoin/đổi sea)
			pcall(function()
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\136\154\169\137\154\150\162"), __MskDecode("\133\158\167\150\169\154\168"))
			end)
			R = tick()
			wait(10)
		end
	until game:FindFirstChild(__MskDecode("\120\164\167\154\124\170\158")) and game.Players.LocalPlayer and game.Players.LocalPlayer.Character
	R = tick()
	repeat
		wait(1)
		if tick() - R > 169 then
			R = tick()
			wait(10)
		end
	until game.Players.LocalPlayer:FindFirstChild(__MskDecode("\119\150\152\160\165\150\152\160")) and (game.Players.LocalPlayer:GetMouse())
	R = Instance.new(__MskDecode("\136\152\167\154\154\163\124\170\158"))
	R.Parent = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui
	R.ResetOnSpawn = false
	getgenv().SCGUI = R
	repeat
		wait(1)
	until SCGUI
	K = Instance.new(__MskDecode("\126\162\150\156\154\129\150\151\154\161"), SCGUI)
	K.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	K.Position = UDim2.new(0, 0, 0, -50)
	K.Size = UDim2.new(1, 0, 1, 50)
	K.Visible = false
	K.Name = __MskDecode("\119\161\150\152\160\085\136\152\167\154\154\163")
	getgenv().BS_Text = Instance.new(__MskDecode("\137\154\173\169\129\150\151\154\161"), K)
	BS_Text.TextSize = 30
	BS_Text.TextColor3 = Color3.fromRGB(255, 255, 255)
	BS_Text.AnchorPoint = Vector2.new(0.5, 0)
	BS_Text.Position = UDim2.new(0.5, 0, 0.6, 0)
	BS_Text.Font = Enum.Font.SourceSansBold
	BS_Text.RichText = true
	BS_Default = '\10<font color="rgb(45, 45, 45)"><font size="20">Black Screen</font></font>'
	getgenv().UpdateBlackScreenText = function(R)
		BS_Text.Text = R .. BS_Default
	end
	UpdateBlackScreenText("")
	getgenv().DisableBlackScreen = false
end)
local R, m = {}, {}
for E, E in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).NPCs:GetChildren()) do
	if not string.find(E.Name, __MskDecode("\119\164\150\169")) and not string.find(E.Name, __MskDecode("\136\154\169\085\125\164\162\154")) then
		table.insert(R, E.Name)
		table.insert(m, E)
	end
end
for E, E in pairs(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).NPCs:GetChildren()) do
	if not string.find(E.Name, __MskDecode("\119\164\150\169")) and not string.find(E.Name, __MskDecode("\136\154\169\085\125\164\162\154")) then
		table.insert(R, E.Name)
		table.insert(m, E)
	end
end
local E = {}
if game.PlaceId == getgenv().CheckPlaceId3 then
	E = {
		[__MskDecode("\136\169\150\167\169\085\126\168\161\150\163\153")] = CFrame.new(1045.99, 72.83, 1610.05),
		[__MskDecode("\130\150\167\158\163\154\085\136\169\150\167\169")] = CFrame.new(-2636.48, 85.61, 2001.42),
		[__MskDecode("\130\158\153\153\161\154\085\137\164\172\163")] = CFrame.new(-706.22, 48.31, 1586.53),
		Jungle = CFrame.new(-1514.13, 75.22, 63.81),
		[__MskDecode("\133\158\167\150\169\154\085\139\158\161\161\150\156\154")] = CFrame.new(-1075.25, 69.30, 3914.24),
		Desert = CFrame.new(916.21, 37.65, 4412.62),
		[__MskDecode("\123\167\164\175\154\163\085\139\158\161\161\150\156\154")] = CFrame.new(1305, 121, -1334),
		MarineFord = CFrame.new(-4716, 64, 4319),
		Colosseum = CFrame.new(-1266, 115, -2836),
		[__MskDecode("\136\160\174\085\102\168\169\085\123\161\164\164\167")] = CFrame.new(-4805.72, 943.49, -894.96),
		[__MskDecode("\136\160\174\085\103\168\169\085\123\161\164\164\167")] = CFrame.new(-4270.89, 1089.60, -407.52),
		[__MskDecode("\136\160\174\085\104\168\169\085\123\161\164\164\167")] = CFrame.new(-6044.16, 5502.59, 2173.78),
		Prison = CFrame.new(5060, 134, 736),
		[__MskDecode("\130\150\156\162\150\085\139\158\161\161\150\156\154")] = CFrame.new(-5369, 82, 8610),
		[__MskDecode("\138\163\153\154\174\140\150\169\154\167\085\120\158\169\174")] = CFrame.new(61351, 120, 1287),
		[__MskDecode("\123\164\170\163\169\150\158\163\085\120\158\169\174")] = CFrame.new(5142, 152, 4021),
		[__MskDecode("\125\164\170\168\154\085\120\174\151\164\167\156\092\168")] = CFrame.new(6311, 122, 4923),
		[__MskDecode("\136\157\150\163\160\092\168\085\135\164\164\162")] = CFrame.new(-1501, 39, 15),
		[__MskDecode("\130\164\151\085\126\168\161\150\163\153")] = CFrame.new(-2868, 81, 5390),
	}
elseif game.PlaceId == getgenv().CheckPlaceId2 then
	E = {
		[__MskDecode("\123\158\167\168\169\085\136\165\164\169")] = CFrame.new(82.9490662, 18.0710983, 2834.98779),
		[__MskDecode("\128\158\163\156\153\164\162\085\164\155\085\135\164\168\154")] = game.Workspace._WorldOrigin.Locations[__MskDecode("\128\158\163\156\153\164\162\085\164\155\085\135\164\168\154")].CFrame,
		[__MskDecode("\121\150\167\160\085\118\167\154\168")] = game.Workspace._WorldOrigin.Locations[__MskDecode("\121\150\167\160\085\118\167\154\163\150")].CFrame,
		[__MskDecode("\123\161\150\162\158\163\156\164\085\130\150\163\168\158\164\163")] = CFrame.new(-390.096313, 331.886475, 673.464966),
		[__MskDecode("\123\161\150\162\158\163\156\164\085\135\164\164\162")] = CFrame.new(2302.19019, 15.1778421, 663.811035),
		[__MskDecode("\124\167\154\154\163\085\151\158\169")] = CFrame.new(-2372.14697, 72.9919434, -3166.51416),
		Cafe = CFrame.new(-385.250916, 73.0458984, 297.388397),
		Factroy = CFrame.new(430.42569, 210.019623, -432.504791),
		Colosseum = CFrame.new(-1836.58191, 44.5890656, 1360.30652),
		[__MskDecode("\124\157\164\168\169\085\126\168\161\150\163\153")] = CFrame.new(-5571.84424, 195.182297, -795.432922),
		[__MskDecode("\124\157\164\168\169\085\126\168\161\150\163\153\085\103\163\153")] = CFrame.new(-5931.77979, 5.19706631, -1189.6908),
		[__MskDecode("\136\163\164\172\085\130\164\170\163\169\150\158\163")] = CFrame.new(1384.68298, 453.569031, -4990.09766),
		[__MskDecode("\125\164\169\085\150\163\153\085\120\164\161\153")] = CFrame.new(-6026.96484, 14.7461271, -5071.96338),
		[__MskDecode("\130\150\156\162\150\085\136\158\153\154")] = CFrame.new(-5478.39209, 15.9775667, -5246.9126),
		[__MskDecode("\120\170\167\168\154\153\085\136\157\158\165")] = CFrame.new(902.059143, 124.752518, 33071.8125),
		[__MskDecode("\121\164\164\167\085\136\157\158\165")] = CFrame.new(-6495, 116, -112),
		[__MskDecode("\123\167\164\168\169\154\153\085\126\168\161\150\163\153")] = CFrame.new(5400.40381, 28.21698, -6236.99219),
		[__MskDecode("\123\164\167\156\164\169\169\154\163\085\126\168\161\150\163\153")] = CFrame.new(-3043.31543, 238.881271, -10191.5791),
		[__MskDecode("\138\168\164\150\165\165\085\126\168\161\150\163\153")] = CFrame.new(4748.78857, 8.35370827, 2849.57959),
		[__MskDecode("\135\150\158\153\168\085\129\164\172")] = CFrame.new(-5554.95313, 329.075623, -5930.31396),
		Minisky = CFrame.new(-260.358917, 49325.7031, -35259.3008),
	}
elseif game.PlaceId == getgenv().CheckPlaceId then
	E = {
		[__MskDecode("\133\164\167\169\085\137\164\172\163")] = CFrame.new(-287, 30, 5388),
		[__MskDecode("\125\174\153\150\167\085\126\168\161\150\163\153")] = CFrame.new(
			3399.32227,
			72.4142914,
			1572.99963,
			-0.809679806,
			-4.48284467E-8,
			0.586871922,
			2.42332163E-8,
			1,
			1.09818842E-7,
			-0.586871922,
			1.0313989E-7,
			-0.809679806
		),
		[__MskDecode("\135\164\164\162\085\122\163\162\150\100\142\150\162\150\085\091\085\136\154\152\167\154\169\085\137\154\162\165\161\154")] = CFrame.new(5247, 7, 1097),
		[__MskDecode("\125\164\170\168\154\085\125\174\153\150\167\085\126\168\161\150\163\153")] = CFrame.new(5245, 602, 251),
		[__MskDecode("\124\167\154\150\169\085\137\167\154\154")] = CFrame.new(2443, 36, -6573),
		[__MskDecode("\120\150\168\169\161\154\085\164\163\085\169\157\154\085\168\154\150")] = CFrame.new(-5500, 314, -2855),
		Mansion = CFrame.new(-12548, 337, -7481),
		[__MskDecode("\123\161\164\150\169\158\163\156\085\137\170\167\169\161\154")] = CFrame.new(-10016, 332, -8326),
		[__MskDecode("\125\150\170\163\169\154\153\085\120\150\168\169\161\154")] = CFrame.new(-9509.34961, 142.130661, 5535.16309),
		[__MskDecode("\133\154\150\163\170\169\085\126\168\161\150\163\153")] = CFrame.new(-2131, 38, -10106),
		[__MskDecode("\126\152\154\085\120\167\154\150\162\085\126\168\161\150\163\153")] = CFrame.new(-950, 59, -10907),
		CakeLoaf = CFrame.new(-1762, 38, -11878),
		Tiki = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375),
	}
end
b = {}
for l, Q in next, E, nil do
	table.insert(b, l)
end
SectionLocalPlayerMain.CreateDropdown(
	{ Title = __MskDecode("\136\154\161\154\152\169\085\131\165\152"), List = R, Search = true, Selected = false, Default = nil },
	function(l)
		g[__MskDecode("\136\154\161\154\152\169\085\131\165\152")] = l
	end
)
SectionLocalPlayerMain.CreateToggle({ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\131\165\152"), Desc = nil, Default = false }, function(l)
	g[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\131\165\152")] = l
end)
SectionLocalPlayerMain.CreateDropdown(
	{ Title = __MskDecode("\136\154\161\154\152\169\085\126\168\161\150\163\153"), List = b, Search = true, Selected = false, Default = nil },
	function(l)
		g[__MskDecode("\136\154\161\154\152\169\085\126\168\161\150\163\153")] = l
	end
)
SectionLocalPlayerMain.CreateToggle({ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\126\168\161\150\163\153"), Desc = nil, Default = false }, function(l)
	g[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\126\168\161\150\163\153")] = l
end)
SectionLocalPlayerMain.CreateToggle({ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\130\158\167\150\156\154"), Desc = nil, Default = false }, function(l)
	g[__MskDecode("\137\154\161\154\165\164\167\169\085\130\158\167\150\156\154")] = l
end)
SectionLocalPlayerMain.CreateToggle({ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153"), Desc = nil, Default = false }, function(l)
	g[__MskDecode("\137\154\161\154\165\164\167\169\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153")] = l
end)
function DetectPrehistoricIsland()
	local l, Q, S = next, workspace._WorldOrigin.Locations:GetChildren()
	for L, L in l, Q, S do
		if L.Name == __MskDecode("\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153") and (L:GetAttribute(__MskDecode("\120\123\167\150\162\154"))) then
			return L
		end
	end
end
function SetNoClip(l)
	getgenv().noclip = l
	local Q = t.Character
	if not Q then
		return
	end
	local S, L = Q:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")), Q:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
	if not l then
		for l, l in ipairs(Q:GetDescendants()) do
			if l:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
				l.CanCollide = true
			end
		end
		if L then
			L.PlatformStand = false
		end
		if S and (S:FindFirstChild(__MskDecode("\123\161\164\150\169\123\164\167\152\154"))) and not ToggleNoclip() then
			S.FloatForce:Destroy()
		end
	end
end
function ToggleNoclip()
	if
		Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")]
		or Settings[__MskDecode("\118\170\169\164\085\133\167\154\168\154\163\169\085\122\171\154\163\169")]
		or Settings[__MskDecode("\118\170\169\164\085\120\154\161\154\168\169\158\150\161\085\136\164\161\153\158\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\135\158\165\085\120\164\162\162\150\163\153\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\122\171\154\163\169\085\125\150\161\161\164\172\154\154\163")]
		or Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163")]
		or Settings[__MskDecode("\118\170\169\164\085\123\158\168\157\158\163\156")]
		or Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169")]
		or Settings[__MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174")]
		or Settings[__MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153")]
		or Settings[__MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158")]
		or Settings[__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150")]
		or Settings[__MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150")]
		or Settings[__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167")]
		or Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
		or Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")]
		or Settings[__MskDecode("\118\170\169\164\085\135\150\158\153")]
		or Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169")]
		or Settings[__MskDecode("\118\170\169\164\085\136\157\158\165\172\167\158\156\157\169")]
		or Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\118\152\158\154\163\169\085\120\161\164\152\160")]
		or Settings[__MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\135\150\152\154\085\139\103\098\139\104")]
		or Settings[__MskDecode("\118\170\169\164\085\137\167\158\150\161")]
		or Settings[__MskDecode("\118\170\169\164\085\124\154\169\085\124\157\164\170\161")]
		or Settings[__MskDecode("\118\170\169\164\085\124\154\169\085\120\174\151\164\167\156")]
		or Settings[__MskDecode("\118\170\169\164\085\133\170\161\161\085\129\154\171\154\167")]
		or g[__MskDecode("\137\154\161\154\165\164\167\169\085\130\158\167\150\156\154")]
		or g[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\126\168\161\150\163\153")]
		or g[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\131\165\152")]
		or g[__MskDecode("\137\154\161\154\165\164\167\169\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153")]
		or g[__MskDecode("\136\150\163\156\170\158\163\154\085\118\167\169")]
		or g[__MskDecode("\124\164\153\085\125\170\162\150\163")]
		or g[__MskDecode("\121\167\150\156\164\163\085\137\150\161\164\163")]
		or g[__MskDecode("\122\161\154\152\169\167\158\152\085\120\161\150\172")]
		or g[__MskDecode("\136\157\150\167\160\162\150\163\085\128\150\167\150\169\154")]
		or g[__MskDecode("\121\154\150\169\157\085\136\169\154\165")]
		or g.SuperHuman
		or g.DragonClaw
		or g.Electro
		or g[__MskDecode("\123\158\168\157\162\150\163\085\128\150\167\150\169\154")]
		or g[__MskDecode("\119\161\150\152\160\085\129\154\156")]
		or Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\128\158\169\168\170\163\154\085\126\168\161\150\163\153")]
		or Settings[__MskDecode("\118\170\169\164\085\136\165\150\172\163\085\128\158\169\168\170\163\154\085\126\168\161\150\163\153")]
		or Settings[__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\136\164\170\161\085\122\162\151\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\136\164\170\161\085\122\162\151\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\129\154\171\158\150\169\157\150\163")]
		or Settings[__MskDecode("\118\170\169\164\085\136\164\170\161\085\124\170\158\169\150\167")]
		or Settings[__MskDecode("\118\170\169\164\085\120\121\128")]
		or Settings[__MskDecode("\118\170\169\164\085\142\150\162\150")]
		or Settings[__MskDecode("\118\170\169\164\085\137\170\168\157\158\169\150")]
		or Settings[__MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\136\172\164\167\153\085\126\163\171\154\163\169\164\167\174")]
		or Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\133\161\150\174\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\120\157\154\168\169")]
		or Settings[__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163")]
		or Settings[__MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\124\170\163\085\126\163\171\154\163\169\164\167\174")]
		or Settings[__MskDecode("\128\158\161\161\085\119\164\168\168")]
		or Settings[__MskDecode("\128\158\161\161\085\130\164\151")]
		or Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")]
		or Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")]
		or Settings[__MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153")]
		or Settings[__MskDecode("\118\170\169\164\085\137\157\158\167\153\085\140\164\167\161\153")]
		or Settings[__MskDecode("\137\172\154\154\163\085\136\150\155\154\085\158\155\085\157\150\171\154\085\126\169\154\162\168")]
		or Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\123\167\164\175\154\163\085\121\158\162\154\163\168\158\164\163")]
		or Settings[__MskDecode("\118\170\169\164\085\142\164\167\170\085\130\158\163\158")]
		or Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")]
		or Settings[__MskDecode("\118\170\169\164\085\120\167\150\155\169\158\163\156\085\139\164\161\152\150\163\158\152\085\130\150\156\163\154\169")]
		or Settings[__MskDecode("\118\170\169\164\085\123\158\163\153\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153")]
		or Settings[__MskDecode("\118\170\169\164\085\123\158\163\153\085\130\158\167\150\156\154")]
		or Settings[__MskDecode("\118\170\169\164\085\122\171\154\163\169\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153")]
		or Settings[__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\164\163\154")]
		or Settings[__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\154\167\167\174")]
		or Settings[__MskDecode("\118\170\169\164\085\138\165\156\167\150\153\154\085\135\150\152\154\085\139\103\098\139\104\085\121\167\150\152\164")]
		or Settings[__MskDecode("\118\170\169\164\085\137\167\158\150\161\085\121\167\150\152\164")]
		or Settings[__MskDecode("\118\170\169\164\085\124\154\169\085\135\150\158\163\151\164\172\085\125\150\160\158")]
		or Settings[__MskDecode("\123\164\161\161\164\172\085\133\161\150\174\154\167\085\136\154\161\154\152\169")]
		or Settings[__MskDecode("\118\170\169\164\085\137\172\154\154\163\085\137\164\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153")]
		or Settings[__MskDecode("\118\170\169\164\085\128\158\161\161\085\124\164\161\154\162")]
		or Settings[__MskDecode("\118\170\169\164\085\123\158\173\085\139\164\161\152\150\163\164")]
		or Settings[__MskDecode("\130\170\161\169\158\085\123\158\163\153\085\129\154\171\158\150\169\157\150\163")]
		or Settings[__MskDecode("\123\170\161\161\174\085\122\171\154\163\169\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153")]
		or Settings[__MskDecode("\118\170\169\164\085\130\170\161\169\158\085\135\150\158\153")]
		or Settings[__MskDecode("\118\170\169\164\085\123\158\167\154\085\136\157\164\164\169\085\125\154\150\167\169\085\129\154\171\158\150\169\157\150\163")]
		or Settings[__MskDecode("\118\170\169\164\085\119\170\174\085\120\157\158\165\085\150\163\153\085\118\169\169\150\152\160\085\129\150\172")]
		or Settings[__MskDecode("\123\170\161\161\174\085\137\167\158\150\161\085\121\167\150\152\164")]
		or Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\134\170\154\168\169")]
		or Settings[__MskDecode("\118\170\169\164\085\121\154\168\169\167\164\174\085\126\121\128")]
		or Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\121\167\150\152\164\085\134\170\154\168\169")]
		or Settings[__MskDecode("\118\170\169\164\085\137\137\128")]
		or Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\118\161\161\085\130\164\151\085\150\163\153\085\119\164\168\168")]
		or Settings[__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\122\156\156")]
		or Settings[__MskDecode("\120\164\161\161\154\152\169\085\120\157\154\168\169\085\140\157\154\163\085\136\154\167\171\154\167\085\136\165\150\172\163\085\124\164\153\092\168\085\120\157\150\161\158\152\154\085\164\167\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")]
	then
		return true
	end
end
local l = game:GetService(__MskDecode("\137\172\154\154\163\136\154\167\171\158\152\154"))
getgenv().TweenManager = {
	currentTween = nil,
	currentPart = nil,
	currentGoal = nil,
	TweenRunning = false,
	CancelTweenOnly = function()
		local Q, S = TweenManager.currentTween, getgenv().Tween
		if Q then
			pcall(function()
				Q:Cancel()
				Q:Destroy()
			end)
		end
		if S and S ~= Q then
			pcall(function()
				S:Cancel()
				S:Destroy()
			end)
		end
		TweenManager.currentTween = nil
		TweenManager.currentPart = nil
		TweenManager.currentGoal = nil
		TweenManager.TweenRunning = false
		getgenv().Tween = nil
	end,
	PlayTween = function(Q, S, L, d)
		if not Q or not S or not L or not L.CFrame then
			return
		end
		local I = (d or {}).TargetEpsilon or 12
		if
			TweenManager.currentTween
			and TweenManager.currentPart == Q
			and TweenManager.currentGoal
			and I >= (TweenManager.currentGoal.Position - L.CFrame.Position).Magnitude
		then
			return TweenManager.currentTween
		end
		TweenManager.CancelTweenOnly()
		local d = l:Create(Q, S, L)
		TweenManager.currentTween = d
		TweenManager.currentPart = Q
		TweenManager.currentGoal = L.CFrame
		TweenManager.TweenRunning = true
		getgenv().Tween = d
		d.Completed:Connect(function()
			if TweenManager.currentTween == d then
				TweenManager.currentTween = nil
				TweenManager.currentPart = nil
				TweenManager.currentGoal = nil
				TweenManager.TweenRunning = false
				getgenv().Tween = nil
				pcall(function()
					d:Destroy()
				end)
			end
		end)
		d:Play()
		return d
	end,
	CancelCurrent = function()
		-- Auto Secret Quest dang bat: chi huy tween, giu nguyen fly (FloatForce) + noclip
		if Settings and Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] then
			TweenManager.CancelTweenOnly()
			return
		end
		local l = t.Character
		local Q = l and (l:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
		if TweenManager.currentTween or getgenv().Tween or Q and (Q:FindFirstChild(__MskDecode("\123\161\164\150\169\123\164\167\152\154"))) then
			TweenManager.CancelTweenOnly()
			pcall(function()
				if not l then
					return
				end
				for S, S in ipairs(l:GetDescendants()) do
					if S:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
						S.CanCollide = true
					end
				end
				local S = l:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
				if S then
					S.PlatformStand = false
				end
				if Q and (Q:FindFirstChild(__MskDecode("\123\161\164\150\169\123\164\167\152\154"))) then
					Q.FloatForce:Destroy()
				end
			end)
		end
	end,
}
TweenManager = getgenv().TweenManager
local l, Q, S, L, d =
	{
		Sea1 = {
			Colosseum = Vector3.new(-2143.41333, 152.074326, -3025.54614),
			Desert = Vector3.new(1330.68298, 103.55368, 4489.30615),
			Fountain = Vector3.new(5420.33643, 431.04068, 4396.38721),
			Jungle = Vector3.new(-1340.21948, 136.020538, -101.374214),
			[__MskDecode("\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168")] = Vector3.new(-5180.23828, 281.343445, 4383.03174),
			[__MskDecode("\130\158\153\153\161\154\085\137\164\172\163")] = Vector3.new(-703.16748, 9.55188751, 1575.1864),
			[__MskDecode("\133\158\167\150\169\154\085\139\158\161\161\150\156\154")] = Vector3.new(-807.662109, 27.8020515, 4119.30127),
			Prison = Vector3.new(5270.56934, 163.508469, 844.72821),
			Sky = Vector3.new(-4808.76904, 721.326355, -2668.81787),
			Snow = Vector3.new(1394.46399, 39.0448875, -1321.63904),
			[__MskDecode("\136\169\150\167\169\154\167\085\126\168\161\150\163\153")] = Vector3.new(1038.29968, 112.1365051, 1287.83447),
			[__MskDecode("\136\169\150\167\169\154\167\085\130\150\167\158\163\154")] = Vector3.new(-3096.51929, 231.443558, 2087.51929),
			Underwater = Vector3.new(61147.9766, 20.5708408, 1366.09839),
			[__MskDecode("\138\165\165\154\167\085\136\160\174")] = Vector3.new(-7950.03662, 5815.68457, -1968.3374),
			Volcano = Vector3.new(-5513.97852, 64.4943161, 8577.40039),
		},
		Sea2 = {
			Cafe = Vector3.new(-382, 74, 356),
			Colosseum = Vector3.new(-1836, 46, 1642),
			[__MskDecode("\121\150\167\160\085\118\167\154\163\150")] = Vector3.new(3948, 13, -3479),
			[__MskDecode("\121\164\152\160\168\085\102")] = Vector3.new(-923, 8, 1810),
			[__MskDecode("\121\164\152\160\168\085\103")] = Vector3.new(-13, 39, 2708),
			[__MskDecode("\121\164\152\160\168\085\104")] = Vector3.new(-1944, 9, -2594),
			[__MskDecode("\121\164\152\160\168\085\105")] = Vector3.new(-5798, 1, -5021),
			Doghouse = Vector3.new(-1984, 125, -82),
			Graveyard = Vector3.new(-5710, 126, -775),
			[__MskDecode("\125\150\170\163\169\154\153\085\136\157\158\165")] = Vector3.new(937, 125, 32879),
			Lab = Vector3.new(-5542, 335, -5924),
			Lava = Vector3.new(-5280, 7, -5618),
			Mansion = Vector3.new(-494, 339, 593),
			Raid = Vector3.new(-6503, 251, -4495),
			Remote = Vector3.new(4766, 8, 2911),
			Skull = Vector3.new(-2956.24341, 123.399323, -9981.06934),
			Snow = Vector3.new(1210, 429, -4663),
			[__MskDecode("\140\158\163\169\154\167\085\120\150\168\169\161\154")] = Vector3.new(5544.71777, 60.1393852, -6359.08887),
		},
		Sea3 = {
			[__MskDecode("\120\150\160\154\085\129\150\163\153")] = Vector3.new(-2098.970458984375, 76.39494323730469, -12128.359375),
			[__MskDecode("\120\157\164\152\164\161\150\169\154\085\129\150\163\153")] = Vector3.new(379.1396179199219, 130.20599365234375, -12720.83984375),
			[__MskDecode("\124\167\154\150\169\085\137\167\154\154")] = Vector3.new(4345.09375, 575.0524291992188, -6159.00439453125),
			[__MskDecode("\125\150\170\163\169\154\153\085\120\150\168\169\161\154")] = Vector3.new(-9515.0009765625, 149.18876647949, 5534.0502929688),
			[__MskDecode("\125\174\153\167\150\085\118\167\154\163\150")] = Vector3.new(5020.94580078125, 174.08645629882812, -2011.18505859375),
			[__MskDecode("\125\174\153\167\150\085\137\164\172\163")] = Vector3.new(5288.62158203125, 1011.6527709960938, 392.4296875),
			[__MskDecode("\126\152\154\085\120\167\154\150\162\085\129\150\163\153")] = Vector3.new(-917.54852294922, 63.364143371582, -10858.696289062),
			[__MskDecode("\133\154\150\163\170\169\085\129\150\163\153")] = Vector3.new(-2037.8001708984, 13.651118278503, -9948.2021484375),
			Port = Vector3.new(-342.4343566894531, 23.8315486907959, 5547.345703125),
			[__MskDecode("\136\154\150\085\120\150\168\169\161\154")] = Vector3.new(-5502.1787109375, 323.6708984375, -2863.4616699219),
			[__MskDecode("\137\158\160\158\085\132\170\169\165\164\168\169")] = Vector3.new(-16456.4629, 530.251953, 436.231812),
			[__MskDecode("\137\170\167\169\161\154\085\120\154\163\169\154\167")] = Vector3.new(-12007.979492188, 339.15548706055, -9178.580078125),
			[__MskDecode("\137\170\167\169\161\154\085\122\163\169\167\150\163\152\154")] = Vector3.new(-10163.96484375, 340.29028320313, -8320.767578125),
			[__MskDecode("\137\170\167\169\161\154\085\130\150\163\168\158\164\163")] = Vector3.new(-12538.421875, 339.39358520508, -7817.0708007813),
			[__MskDecode("\137\170\167\169\161\154\085\130\164\170\163\169\150\158\163")] = Vector3.new(-12856.61328125, 852.75360107422, -10715.23046875),
		},
	},
	{},
	game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")),
	0,
	false
local function I()
	L = tick() + 1.5
	if not S:HasTag(t, __MskDecode("\137\154\161\154\165\164\167\169\158\163\156")) then
		S:AddTag(t, __MskDecode("\137\154\161\154\165\164\167\169\158\163\156"))
		d = true
	end
end
task.spawn(function()
	while task.wait(0.1) do
		if d and tick() >= L then
			S:RemoveTag(t, __MskDecode("\137\154\161\154\165\164\167\169\158\163\156"))
			d = false
		end
	end
end)
spawn(function()
	local S = (game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\124\154\169\138\163\161\164\152\160\150\151\161\154\168")))
	repeat
		task.wait()
		S = (game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\124\154\169\138\163\161\164\152\160\150\151\161\154\168")))
	until S
	if S.DefeatedIndraTrueForm and game.PlaceId == getgenv().CheckPlaceId then
		Q[__MskDecode("\120\150\168\161\169\154\085\132\163\085\137\157\154\085\136\154\150")] = Vector3.new(-4967.6826171875, 314.88238525390625, -3157.098388671875)
		Q.Hydra = Vector3.new(5661.5302734375, 1013.4113159179688, -334.9619140625)
		Q.Mansion = Vector3.new(-12463.8740234375, 374.9144592285156, -7523.77392578125)
	end
	if game.PlaceId == getgenv().CheckPlaceId then
		Q[__MskDecode("\137\154\162\165\161\154\085\120\161\164\152\160")] = Vector3.new(28282.5703125, 14896.8505859375, 105.1042709350586)
	end
	if game.PlaceId == getgenv().CheckPlaceId2 then
		Q[__MskDecode("\102\103\103")] = Vector3.new(923.21252441406, 126.9760055542, 32852.83203125)
		Q[__MskDecode("\104\101\104\103")] = Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422)
	end
	if S.FlamingoAccess and game.PlaceId == getgenv().CheckPlaceId2 then
		Q.Mansion = Vector3.new(-288.46246337890625, 306.130615234375, 597.9988403320312)
		Q.Flamingo = Vector3.new(2284.912109375, 15.152046203613281, 905.48291015625)
	end
	local S, L = game.PlaceId, getgenv().CheckPlaceId3
	if S == L then
		Q = {
			[__MskDecode("\102")] = Vector3.new(-7894.6201171875, 5545.49169921875, -380.2467346191406),
			[__MskDecode("\103")] = Vector3.new(-4607.82275390625, 872.5422973632812, -1667.556884765625),
			[__MskDecode("\104")] = Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875),
			[__MskDecode("\105")] = Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875),
		}
	end
end)
local S, L, d = game:GetService(__MskDecode("\133\161\150\174\154\167\168")), game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")), game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
local function _()
	local o = t.Data:FindFirstChild(__MskDecode("\121\154\171\158\161\123\167\170\158\169"))
	if not o or o.Value ~= __MskDecode("\133\164\167\169\150\161\098\133\164\167\169\150\161") then
		return false
	end
	local V = t.PlayerGui.Main.Skills:FindFirstChild(o.Value)
	o = V and (V:FindFirstChild(__MskDecode("\120")))
	if not o or not o:IsA(__MskDecode("\123\167\150\162\154")) then
		V = t.Character:FindFirstChild(__MskDecode("\133\164\167\169\150\161\098\133\164\167\169\150\161")) or (t.Backpack:FindFirstChild(__MskDecode("\133\164\167\169\150\161\098\133\164\167\169\150\161")))
		if not V then
			return false
		end
		t.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153")):EquipTool(V)
		return false
	end
	V = o:FindFirstChild(__MskDecode("\120\164\164\161\153\164\172\163"))
	return o.Title.TextColor3 == Color3.new(1, 1, 1)
		and (V.Size == UDim2.new(0, 0, 1, -1) or V.Size == UDim2.new(1, 0, 1, -1))
end
local function o(V)
	local N = t.Character:FindFirstChild(__MskDecode("\133\164\167\169\150\161\098\133\164\167\169\150\161")) or (t.Backpack:FindFirstChild(__MskDecode("\133\164\167\169\150\161\098\133\164\167\169\150\161")))
	if not N then
		return false
	end
	t.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153")):EquipTool(N)
	N = t.PlayerGui.Main:FindFirstChild(__MskDecode("\124\150\169\154\172\150\174"))
	if not N then
		return false
	end
	d:SendKeyEvent(true, __MskDecode("\120"), false, game)
	d:SendKeyEvent(false, __MskDecode("\120"), false, game)
	local y = tick() + 3
	repeat
		task.wait(0.1)
	until N.Visible or tick() > y
	if not N.Visible then
		return false
	end
	y = N:FindFirstChild(__MskDecode("\130\150\158\163\120\164\163\169\154\163\169"))
	if not y then
		return false
	end
	N = y.ScrollingFrame:FindFirstChild(tostring(V))
	if N and N.MouseButton1Click then
		for V, V in pairs(getconnections(N.MouseButton1Click)) do
			pcall(function()
				V.Function()
			end)
		end
		return true
	end
	return false
end
G = {
	[Vector3.new(-16455.29, 527.75, 436.11)] = Vector3.new(-4967.68, 314.88, -3157.1),
	[Vector3.new(-9513.47, 142.1, 5528.84)] = Vector3.new(-4967.68, 314.88, -3157.1),
	[Vector3.new(-340.89, 20.6, 5549.8)] = Vector3.new(5661.53, 1013.41, -334.96),
	[Vector3.new(-2100.75, 69.98, -12128.27)] = Vector3.new(28282.57, 14896.85, 105.1),
	[Vector3.new(380.74, 126.58, -12726.16)] = Vector3.new(28282.57, 14896.85, 105.1),
	[Vector3.new(-916.08, 56.24, -10858.4)] = Vector3.new(28282.57, 14896.85, 105.1),
	[Vector3.new(-2039.6, 9.67, -9947.76)] = Vector3.new(28282.57, 14896.85, 105.1),
}
do
	local G = Vector3.new(28282.5703125, 14896.8505859375, 105.1042709350586)
	local function V()
		local N = t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
		return N ~= nil and (N.Position - G).Magnitude < 1000
	end
	function BorrowTempleOfTime()
		local G = game.ReplicatedStorage.MapStash:FindFirstChild(__MskDecode("\137\154\162\165\161\154\085\164\155\085\137\158\162\154"))
		if not G then
			return
		end
		G:SetAttribute(__MskDecode("\120\161\158\154\163\169\119\164\167\167\164\172\154\153"), true)
		G.Parent = workspace.Map
		task.spawn(function()
			local N = tick() + 30
			repeat
				task.wait(0.25)
			until G.Parent ~= workspace.Map or (V()) or tick() > N
			G:SetAttribute(__MskDecode("\120\161\158\154\163\169\119\164\167\167\164\172\154\153"), nil)
			if not V() and G.Parent == workspace.Map then
				G.Parent = game.ReplicatedStorage.MapStash
			end
		end)
	end
	function GetTempleOfTime()
		local G = workspace.Map:FindFirstChild(__MskDecode("\137\154\162\165\161\154\085\164\155\085\137\158\162\154"))
		if G and not G:GetAttribute(__MskDecode("\120\161\158\154\163\169\119\164\167\167\164\172\154\153")) then
			return G
		end
	end
end
local G = false
getgenv().IsPlayerDead = function()
	if not t.Character or not t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153")) or t.Character.Humanoid.Health == 0 then
		return true
	end
end
CS = game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154"))
cam = workspace.CurrentCamera
function LoadIslandByFakePoint(V)
	local N = Instance.new(__MskDecode("\133\150\167\169"))
	N.Transparency = 1
	N.CanCollide = false
	N.Anchored = true
	N.Size = Vector3.new(0, 0, 0)
	N.CFrame = CFrame.new(V:GetPivot().Position)
	CS:AddTag(N, __MskDecode("\129\164\121\133\164\168\158\169\158\164\163"))
	N.Parent = cam
	return N
end
spawn(function()
	pcall(function()
		for V, V in ipairs(workspace:GetChildren()) do
			if V:IsA(__MskDecode("\130\164\153\154\161")) and (V:GetAttribute(__MskDecode("\129\154\171\154\161\132\155\121\154\169\150\158\161\121\158\150\162\154\169\154\167"))) then
				LoadIslandByFakePoint(V)
			end
		end
		for V, V in ipairs(workspace.Map:GetChildren()) do
			if V:IsA(__MskDecode("\130\164\153\154\161")) then
				LoadIslandByFakePoint(V)
			end
		end
		for V, V in ipairs(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).FakeIslands:GetChildren()) do
			if V:IsA(__MskDecode("\130\164\153\154\161")) then
				LoadIslandByFakePoint(V)
			end
		end
	end)
end)
getgenv().TweenGuidePart = nil
getgenv().TweenConnection = nil
getgenv().TweenInProgress = false
getgenv().lastTarget = nil
local function V(N)
	local y, x
	for k, P in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
		if P:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and not P:GetAttribute(__MskDecode("\126\156\163\164\167\154\126\163\137\167\150\152\160\158\163\156")) then
			k = (P.Position - N).Magnitude
			if not y or k < y then
				y, x = k, P
			end
		end
	end
	return x
end
local function N(y)
	local x = V(y)
	if not x then
		return nil
	end
	local k = x:FindFirstChild(__MskDecode("\130\154\168\157"))
	if k then
		if k.Scale.X / 2 >= (x.Position - y).Magnitude then
			return x
		else
			return nil
		end
	end
	return x
end
function DetectNpcOni()
	local y = t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
	if not y then
		return
	end
	local x, k, P, e = next, { workspace.NPCs, game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).NPCs }, 1 / 0
	for Y, H in x, k, nil do
		local x, k, B = next, H:GetChildren()
		for H, H in x, k, B do
			if
				H:GetAttribute(__MskDecode("\131\133\120\129\164\150\153\154\153"))
				and (H:GetAttribute(__MskDecode("\131\133\120\135\154\150\153\174")))
				and H:GetAttribute(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154")) == __MskDecode("\120\154\161\154\168\169\158\150\161\085\130\154\162\151\154\167")
				and (H:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
			then
				Y = (y.Position - H.HumanoidRootPart.Position).Magnitude
				if Y < P then
					P, e = Y, H
				end
			end
		end
	end
	return e, P
end
CelestialDomainController =
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Controllers.MapServices.CelestialDomainController)
LocalPlayer = t
L = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
WorldOrigin = workspace:WaitForChild(__MskDecode("\148\140\164\167\161\153\132\167\158\156\158\163"), 10)
travelFunctions = {}
PlayerSpawnsLot = {}
BypassTpLocation = {}
PlrData = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data
localPlayerFunctions = {}
function localPlayerFunctions.IsAlive()
	local y = LocalPlayer.Character
	if not y then
		return false
	end
	local x = y:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
	if not x then
		return false
	end
	return x.Health > 0
end
function getHRP()
	local y = LocalPlayer.Character
	if not y then
		return nil
	end
	return y:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) or (y:FindFirstChild(__MskDecode("\138\165\165\154\167\137\164\167\168\164"))) or (y:FindFirstChild(__MskDecode("\137\164\167\168\164")))
end
function travelFunctions.GetDistance(y, x)
	if not localPlayerFunctions.IsAlive() then
		return 1 / 0
	end
	if not x then
		local k = getHRP()
		if not k then
			return 1 / 0
		end
		x = k.Position
	end
	return (y - x).Magnitude
end
function travelFunctions.LoadBypassTPLocation()
	table.clear(PlayerSpawnsLot)
	table.clear(BypassTpLocation)
	local y, x = WorldOrigin:FindFirstChild(__MskDecode("\133\161\150\174\154\167\136\165\150\172\163\168")), WorldOrigin:FindFirstChild(__MskDecode("\129\164\152\150\169\158\164\163\168"))
	if not y or not x then
		return
	end
	for k, k in ipairs(y:GetChildren()) do
		for y, y in ipairs(k:GetChildren()) do
			if y:IsA(__MskDecode("\130\164\153\154\161")) then
				table.insert(PlayerSpawnsLot, { y.Name, y:GetModelCFrame() })
			end
		end
		k.ChildAdded:Connect(function(y)
			task.wait()
			if y:IsA(__MskDecode("\130\164\153\154\161")) then
				table.insert(PlayerSpawnsLot, { y.Name, y:GetModelCFrame() })
			end
		end)
	end
	local function y(k)
		if not k:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
			return
		end
		BypassTpLocation[k.Name] = {}
		local P = k:FindFirstChildWhichIsA(__MskDecode("\136\165\154\152\158\150\161\130\154\168\157"))
		local e = P and P.Scale.X or 1
		P = k.Size.X * e / 2
		for e, e in ipairs(PlayerSpawnsLot) do
			if (e[2].Position - k.Position).Magnitude <= P then
				table.insert(BypassTpLocation[k.Name], e)
			end
		end
	end
	for k, k in ipairs(x:GetChildren()) do
		y(k)
	end
	x.ChildAdded:Connect(function(x)
		task.wait(3)
		y(x)
	end)
end
function travelFunctions.GetTPLocation(y)
	local x = WorldOrigin:FindFirstChild(__MskDecode("\129\164\152\150\169\158\164\163\168"))
	if not x then
		return nil
	end
	local k, P = 1 / 0
	for e, Y in ipairs(x:GetChildren()) do
		e = BypassTpLocation[Y.Name]
		if e then
			local x = Y:FindFirstChildWhichIsA(__MskDecode("\136\165\154\152\158\150\161\130\154\168\157"))
			local H = x and x.Scale.X or 1
			if Y.Size.X * H / 2 >= travelFunctions.GetDistance(y, Y.Position) then
				for x, Y in ipairs(e) do
					x = travelFunctions.GetDistance(y, Y[2].Position)
					if x < k then
						k, P = x, Y[1]
					end
				end
			end
		end
	end
	return P
end
function travelFunctions.TweenBypass(y, x)
	x = x or 0
	if x >= 5 then
		return
	end
	local k, P = pcall(function()
		if not y then
			return
		end
		if not next(BypassTpLocation) then
			travelFunctions.LoadBypassTPLocation()
		end
		local e = LocalPlayer.Character
		if not e then
			return
		end
		if not getHRP() then
			return
		end
		local Y = {}
		for H, H in pairs(BypassTpLocation) do
			for B, B in ipairs(H) do
				if not table.find(Y, B[2]) then
					table.insert(Y, B[2])
				end
			end
		end
		if #Y == 0 then
			return
		end
		table.sort(Y, function(H, B)
			return travelFunctions.GetDistance(H.Position, y.Position)
				< travelFunctions.GetDistance(B.Position, y.Position)
		end)
		local H = e:FindFirstChild(__MskDecode("\129\150\168\169\136\165\150\172\163\133\164\158\163\169"))
		if H then
			H.Disabled = true
		end
		task.wait()
		for B, Z in ipairs(Y) do
			B = travelFunctions.GetTPLocation(Z.Position)
			if B then
				local Y = travelFunctions.GetDistance(Z.Position, y.Position)
				if
					travelFunctions.GetDistance(y.Position) > Y + 500
					and travelFunctions.GetDistance(Z.Position) >= 1000
				then
					CommF:InvokeServer(__MskDecode("\136\154\169\129\150\168\169\136\165\150\172\163\133\164\158\163\169"), B)
					if PlrData.LastSpawnPoint.Value == B then
						e.Humanoid.Health = 0
						repeat
							task.wait()
						until localPlayerFunctions.IsAlive()
						if H then
							H.Disabled = false
						end
						travelFunctions.TweenBypass(y, x + 1)
						return true
					end
				end
			end
		end
		if H then
			H.Disabled = false
		end
	end)
	if not k then
		warn(__MskDecode("\144\137\172\154\154\163\119\174\165\150\168\168\085\122\135\135\132\135\146\111"), P)
	end
	return false
end
function ShouldResetTeleportSmart(y)
	if not Settings[__MskDecode("\135\154\168\154\169\085\137\154\161\154\165\164\167\169")] then
		return false
	end
	if G or ReadyToDodge then
		return false
	end
	local x = getHRP()
	if not x then
		return false
	end
	local k, P = N(y.Position), N(x.Position)
	if not k then
		return true
	end
	if P and k and P.Name == k.Name then
		return false
	end
	return true
end
task.spawn(function()
	travelFunctions.LoadBypassTPLocation()
end)
BypassTp = travelFunctions
local function y(x)
	if x:FindFirstChild(__MskDecode("\123\161\164\150\169\123\164\167\152\154")) then
		return
	end
	local k = Instance.new(__MskDecode("\119\164\153\174\139\154\161\164\152\158\169\174"))
	k.Name = __MskDecode("\123\161\164\150\169\123\164\167\152\154")
	k.Velocity = Vector3.new(0.0, 0.0, 0.0)
	k.MaxForce = Vector3.new(100000, 100000, 100000)
	k.P = 10000
	k.Parent = x
end
local x, k, P, e, Y =
	game:GetService(__MskDecode("\135\170\163\136\154\167\171\158\152\154")), { LastTP = 0, LastCF = nil, ActiveConnection = nil, LastCall = 0 }, 18, 120, 40
local function H()
	local B = getgenv().CharSpeed
	if not B then
		B = { cap = 1000, nextRaise = 0 }
		getgenv().CharSpeed = B
	end
	return B
end
local function B(Z, C, J, F)
	if not Z or typeof(C) ~= __MskDecode("\120\123\167\150\162\154") then
		return
	end
	local q = t.Character
	local c = q and (q:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153")))
	if not q or Z.Parent ~= q or not c or c.Health <= 0 then
		return
	end
	if tick() - k.LastTP < 1 and C == k.LastCF then
		return
	end
	TweenManager.CancelTweenOnly()
	if k.ActiveConnection and coroutine.status(k.ActiveConnection) == __MskDecode("\168\170\168\165\154\163\153\154\153") then
		pcall(coroutine.close, k.ActiveConnection)
	end
	J = math.max(tonumber(J) or 350, 1)
	F = tonumber(F) or 2.5
	k.LastTP = tick()
	k.LastCF = C
	local c, D = false
	local r = {}
	local function n()
		if k.ActiveConnection == D then
			k.ActiveConnection = nil
		end
		if TweenManager.currentTween == r then
			TweenManager.currentTween = nil
			TweenManager.currentPart = nil
			TweenManager.currentGoal = nil
			TweenManager.TweenRunning = false
		end
		if getgenv().Tween == r then
			getgenv().Tween = nil
		end
	end
	r.Pause = function(u)
		c = true
		if D and coroutine.status(D) == __MskDecode("\168\170\168\165\154\163\153\154\153") then
			pcall(coroutine.close, D)
		end
	end
	r.Cancel = function(u)
		u:Pause()
		n()
	end
	r.Destroy = function(u)
		u:Cancel()
	end
	D = coroutine.create(function()
		local u, W = Z.Position, C.Position
		local O, z, U, h, p, w = (W - u).Magnitude, 1 / 0, (tick()), true
		while not c do
			local M = t.Character
			local j = M and (M:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153")))
			if M ~= q or Z.Parent ~= M or not j or j.Health <= 0 or Z.Anchored or O <= F then
				break
			end
			local q, v0, T0 = x.Heartbeat:Wait(), H(), Z.Position
			M = (W - T0).Magnitude
			if M < z - 5 then
				z, U = M, (tick())
			else
				h = (function() if tick() - U > 2.5 then return false else return h end end)()
			end
			if h and p and w and M > w + Y then
				v0.cap = math.max(v0.cap * 0.7, e)
				v0.nextRaise = tick() + 3
				u = T0
			else
				u = (function() if h and p and (T0 - p).Magnitude > Y then return T0 else return u end end)()
			end
			j = W - u
			local e, Y = j.Magnitude, math.min(math.min(J, v0.cap) * q, P)
			if e > Y and tick() >= v0.nextRaise then
				v0.cap = math.min(v0.cap * 1.08, J)
				v0.nextRaise = tick() + 1.5
			end
			u = (function() if e <= Y or e <= 0.05 then return W else return u + j / e * Y end end)()
			O = (W - u).Magnitude
			I()
			getgenv().noclip = true
			Z.CFrame = CFrame.new(u)
			Z.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
			Z.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
			p, w = u, M
		end
		if not c and Z.Parent == t.Character and (W - Z.Position).Magnitude <= F then
			Z.CFrame = C
			Z.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
			Z.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
		end
		n()
	end)
	k.ActiveConnection = D
	TweenManager.currentTween = r
	TweenManager.currentPart = Z
	TweenManager.currentGoal = C
	TweenManager.TweenRunning = true
	getgenv().Tween = r
	if not coroutine.resume(D) then
		r:Cancel()
		return
	end
	return r
end

-- ===== SEA1 GATE: Sky2 <-> Sky3 | Xoáy Nước <-> Under City =====
do
	local Sea1Gate = {}
	getgenv().Sea1Gate = Sea1Gate
	local Sea2Gate = {}
	getgenv().Sea2Gate = Sea2Gate
	local CFG = {
		SKY2_POS = Vector3.new(-4210, 1092, -374),
		SKY_START_POS = Vector3.new(-6022, 5485, 2222),
		SKY_ENTRANCE_POS = Vector3.new(-4166.60986328125, 1093.697998046875, -347.16226196289062),
		UNDER_WAIT_POS = Vector3.new(4047, 10, -1816),
		UNDER_ENTRANCE_POS = Vector3.new(61163.8515625, 11.680007934570312, 1819.7840576171875),
		XOAY_WAIT_POS = Vector3.new(61170, 10, 1955),
		XOAY_ENTRANCE_POS = Vector3.new(3864.68798828125, 6.73699951171875, -1926.2139892578125),
		SKY3_Y = 4000,
		UNDER_X = 40000,
		CLOUD_RANGE = 50, -- bán kính quanh SKY2_POS để tìm mây
		CLOUD_REACH = 10, -- tới gần mây bao nhiêu stud thì bắt đầu đánh
		CLOUD_ENTRANCE_POS = Vector3.new(-6023.57666015625, 5469.7197265625, 2203.308349609375), -- arg requestEntrance sau khi click mây
		CLOUD_SKIP_TIME = 10, -- thời gian bỏ qua đám đã click mà không biến mất
		CLOUD_INTERVAL = 0.1,
	}
	local st = { lastClick = 0, arrivedAt = nil, lastEntrance = 0, cloudSkip = setmetatable({}, { __mode = __MskDecode("\160") }) }

	local function zoneOf(pos)
		if pos.X > CFG.UNDER_X then
			return __MskDecode("\138\163\153\154\167")
		end
		if pos.Y > CFG.SKY3_Y then
			return __MskDecode("\136\160\174\104")
		end
		return __MskDecode("\130\150\158\163")
	end

	local function flyTo(H, pos)
		B(H, CFrame.new(pos), tonumber(Settings[__MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085")]) or 300, 8)
	end

	-- Mây = workspace.Map.Sky.cloud (nhiều đám trùng tên). Farm như mob: bay tới từng đám còn tồn tại
	-- trong CLOUD_RANGE quanh SKY2_POS: bay tới -> click -> requestEntrance -> đám tiếp theo
	local function cloudPos(obj)
		if obj:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
			return obj.Position
		elseif obj:IsA(__MskDecode("\130\164\153\154\161")) then
			return obj:GetPivot().Position
		end
	end

	local CLICK_UDIM = UDim2.new(0.15, 0, 0.15, 0)
	local function doClick()
		local vim = game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
		local vp = workspace.CurrentCamera.ViewportSize
		local x = vp.X * CLICK_UDIM.X.Scale + CLICK_UDIM.X.Offset
		local y = vp.Y * CLICK_UDIM.Y.Scale + CLICK_UDIM.Y.Offset
		vim:SendMouseButtonEvent(x, y, 0, true, game, 1)
		vim:SendMouseButtonEvent(x, y, 0, false, game, 1)
	end

	-- đám cloud còn tồn tại, trong CLOUD_RANGE quanh SKY2_POS, chưa bị skip, gần player nhất
	local function pickCloud(hrp)
		local map = workspace:FindFirstChild(__MskDecode("\130\150\165"))
		local sky = map and map:FindFirstChild(__MskDecode("\136\160\174"))
		if not sky then
			return nil
		end
		local now = tick()
		local best, bestD
		for _, obj in ipairs(sky:GetChildren()) do
			if obj.Name:lower() == __MskDecode("\152\161\164\170\153") and (st.cloudSkip[obj] or 0) < now then
				local pos = cloudPos(obj)
				if pos and (pos - CFG.SKY2_POS).Magnitude <= CFG.CLOUD_RANGE then
					local d = (pos - hrp.Position).Magnitude
					if not bestD or d < bestD then
						best, bestD = obj, d
					end
				end
			end
		end
		return best
	end

	-- bay tới điểm chờ -> delay -> requestEntrance (có throttle, tự lặp lại nếu chưa qua được)
	local function gate(H, waitPos, entrancePos, delay, after)
		if tick() < (st.cool or 0) then
			return false
		end
		if (H.Position - waitPos).Magnitude > 15 then
			st.arrivedAt = nil
			flyTo(H, waitPos)
			return true
		end
		local now = tick()
		if not st.arrivedAt then
			st.arrivedAt = now
			return true
		end
		-- delay giam xuong 0.3s (tham so delay cu 0.6/0.7 khong dung nua)
		if now - st.arrivedAt < 0.3 or now - st.lastEntrance < 1.5 then
			return true
		end
		if not st.attemptStart or now - st.attemptStart > 60 then
			st.attemptStart, st.attempts = now, 0
		end
		st.attempts = st.attempts + 1
		if st.attempts > 5 then
			st.cool, st.arrivedAt, st.attemptStart = now + 30, nil, nil
			return false
		end
		st.lastEntrance = now
		-- chay remote -> delay 0.2 -> chay lai ... cho toi khi player thuc su bi tele (dich chuyen > 100 stud)
		-- (toi da 20s de khong treo; het gio van chua tele thi tinh la 1 lan that bai nhu cu)
		local before = H.Position
		local t0 = tick()
		while tick() - t0 < 20 do
			k.LastCall = tick() -- chong watchdog CancelCurrent khi chay blocking
			I()
			pcall(function()
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\167\154\166\170\154\168\169\122\163\169\167\150\163\152\154"), entrancePos)
			end)
			task.wait(0.2)
			local hrp = getHRP()
			if not hrp or (hrp.Position - before).Magnitude > 100 then
				break -- da tele (hoac chet) -> khong chay lan 2, lan 3 nua
			end
		end
		st.lastEntrance = tick()
		if after then
			pcall(after)
		end
		return true
	end

	-- Main -> Sky3: bay tới Sky2, bắt buộc cầm Melee, rồi với từng đám cloud còn tồn tại:
	-- bay tới mây -> click -> requestEntrance (CLOUD_ENTRANCE_POS) -> mây tiếp theo, lặp tới khi Y > SKY3_Y
	-- Trong lúc leo bật getgenv().Sky3Climbing => equiptool (farm) bị chặn, không đổi weapon
	local function startClickLoop()
		if st.clicking then
			return
		end
		st.clicking = true
		getgenv().Sky3Climbing = true
		task.spawn(function()
			local lp = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer
			local lastEquip = 0
			local target
			while tick() - (st.climbTick or 0) < 0.6 do
				local hrp = getHRP()
				if not hrp or hrp.Position.Y > CFG.SKY3_Y then
					break
				end
				if tick() - lastEquip >= 0.5 then
					lastEquip = tick()
					pcall(function()
						local char = lp.Character
						local hum = char and char:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
						local tool = NameWeapon and NameWeapon(__MskDecode("\130\154\161\154\154"), true)
						if hum and tool and not hum.Sit and tool.Parent ~= char then
							hum:EquipTool(tool)
						end
					end)
				end
				if not target or not target.Parent then
					target = pickCloud(hrp)
				end
				local pos = target and cloudPos(target)
				if pos then
					if (hrp.Position - pos).Magnitude > CFG.CLOUD_REACH then
						flyTo(hrp, pos)
					else
						-- tới mây: click -> remote -> sang đám khác
						st.cloudSkip[target] = tick() + CFG.CLOUD_SKIP_TIME
						target = nil
						pcall(doClick)
						task.wait(0.15)
						I()
						pcall(function()
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\167\154\166\170\154\168\169\122\163\169\167\150\163\152\154"), CFG.CLOUD_ENTRANCE_POS)
						end)
						task.wait(0.3)
					end
				else
					target = nil
					if (hrp.Position - CFG.SKY2_POS).Magnitude > 15 then
						flyTo(hrp, CFG.SKY2_POS)
					end
				end
				task.wait(CFG.CLOUD_INTERVAL)
			end
			getgenv().Sky3Climbing = false
			st.clicking = false
		end)
	end

	local function climbSky3(H)
		st.climbTick = tick()
		if st.clicking then
			return true -- loop đang tự bay tới mây, không kéo về SKY2_POS
		end
		local d = (H.Position - CFG.SKY2_POS).Magnitude
		if d > 60 then
			flyTo(H, CFG.SKY2_POS)
		else
			startClickLoop()
		end
		return true
	end

	-- return true = tick này đã bị cổng xử lý, toTarget phải return
	function Sea1Gate.Step(H, targetPos)
		local pz, tz = zoneOf(H.Position), zoneOf(targetPos)
		if pz == tz then
			st.arrivedAt = nil
			return false
		end
		getgenv().noclip = true
		if pz == __MskDecode("\138\163\153\154\167") then
			-- Cặp 2: Under City -> Xoáy Nước
			return gate(H, CFG.XOAY_WAIT_POS, CFG.XOAY_ENTRANCE_POS, 0.6)
		elseif pz == __MskDecode("\136\160\174\104") then
			-- Cặp 1: Sky3 -> Sky2
			return gate(H, CFG.SKY_START_POS, CFG.SKY_ENTRANCE_POS, 0.7, function()
				local hrp = getHRP()
				if hrp and hrp.Position.Y < CFG.SKY3_Y then
					hrp.CFrame = hrp.CFrame + Vector3.new(0, 30, 0)
				end
			end)
		elseif tz == __MskDecode("\136\160\174\104") then
			-- Cặp 1: Sky (1/2) -> Sky3
			return climbSky3(H)
		elseif tz == __MskDecode("\138\163\153\154\167") then
			-- Cặp 2: Xoáy Nước -> Under City
			return gate(H, CFG.UNDER_WAIT_POS, CFG.UNDER_ENTRANCE_POS, 0.6)
		end
		return false
	end

	-- ===== SEA 2: cặp 1 (Flamingo Mansion <-> Flamingo Room), cặp 2 (Cursed Ship <-> Door Ship) =====
	local C2 = {
		MANSION_WAIT = Vector3.new(-287, 328, 591),
		MANSION_ENTRANCE = Vector3.new(-286.9859619140625, 306.13739013671875, 597.8905029296875),
		ROOM_WAIT = Vector3.new(2285, 42, 911),
		ROOM_ENTRANCE = Vector3.new(2284.9091796875, 15.537796020507812, 905.4727783203125),
		MANSION_R = 900,
		MANSION_MIN_Y = 200,
		ROOM_R = 600,
		DOOR_WAIT = Vector3.new(-6498, 106, -119),
		SHIP_ENTRANCE = Vector3.new(923.2130126953125, 126.97599792480469, 32852.83203125),
		SHIP_WAIT = Vector3.new(923, 125, 32853),
		DOOR_ENTRANCE = Vector3.new(-6508.55810546875, 89.035003662109375, -132.83999633789062),
		SHIP_Z = 20000,
	}

	local SHIP_FLAG = nil -- nếu biết tên cờ unlock của Cursed Ship trong GetUnlockables thì điền vào đây

	local function horiz(a, b)
		return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude
	end

	local function flamZone(pos)
		if pos.Y > C2.MANSION_MIN_Y and horiz(pos, C2.MANSION_WAIT) < C2.MANSION_R then
			return __MskDecode("\130\150\163\168\158\164\163")
		end
		if horiz(pos, C2.ROOM_WAIT) < C2.ROOM_R then
			return __MskDecode("\135\164\164\162")
		end
		return nil
	end

	local function lift(cond, dy)
		return function()
			local hrp = getHRP()
			if hrp and cond(hrp.Position) then
				hrp.CFrame = hrp.CFrame + Vector3.new(0, dy, 0)
			end
		end
	end

	-- return true = tick này đã bị cổng xử lý, toTarget phải return
	function Sea2Gate.Step(H, targetPos)
		local pos = H.Position
		local pShip, tShip = pos.Z > C2.SHIP_Z, targetPos.Z > C2.SHIP_Z

		-- Cặp 2: Cursed Ship <-> Door Ship
		if pShip ~= tShip then
			if SHIP_FLAG and not getgenv().IsUnlocked(SHIP_FLAG) then
				return false
			end
			getgenv().noclip = true
			if tShip then
				return gate(H, C2.DOOR_WAIT, C2.SHIP_ENTRANCE, 0.6, lift(function(p)
					return p.Z > C2.SHIP_Z
				end, 60))
			end
			return gate(H, C2.SHIP_WAIT, C2.DOOR_ENTRANCE, 0.6, lift(function(p)
				return p.Z < C2.SHIP_Z
			end, 30))
		end
		if pShip then
			st.arrivedAt = nil
			return false
		end

		-- Cặp 1: Flamingo Mansion <-> Flamingo Room (chỉ khi đã unlock Flamingo, giữ nguyên check cũ)
		if not getgenv().IsUnlocked(__MskDecode("\123\161\150\162\158\163\156\164\118\152\152\154\168\168")) then
			return false
		end
		local tz = flamZone(targetPos)
		if tz then
			local dM = (pos - C2.MANSION_WAIT).Magnitude
			local dR = (pos - C2.ROOM_WAIT).Magnitude
			if tz == __MskDecode("\130\150\163\168\158\164\163") and dR < dM then
				getgenv().noclip = true
				return gate(H, C2.ROOM_WAIT, C2.MANSION_ENTRANCE, 0.6, lift(function(p)
					return flamZone(p) == __MskDecode("\130\150\163\168\158\164\163")
				end, 30))
			elseif tz == __MskDecode("\135\164\164\162") and dM < dR then
				getgenv().noclip = true
				return gate(H, C2.MANSION_WAIT, C2.ROOM_ENTRANCE, 0.6, lift(function(p)
					return flamZone(p) == __MskDecode("\135\164\164\162")
				end, 30))
			end
		end
		st.arrivedAt = nil
		return false
	end
end

-- ===== SEA 3 v2: Hydra / Castle on the Sea / Mansion / Tiki (Castle là trung tâm) =====
do
	local Sea3Gate = {}
	getgenv().Sea3Gate = Sea3Gate
	local V3 = Vector3.new

	-- ===== QUY TAC CHUNG CHO MOI "DUONG TAT" (hub Sea3, tau ngam, portal, requestEntrance) =====
	-- Mac dinh chi so TONG QUANG DUONG BAY: bay thang gan hon thi bay thang, qua duong tat gan hon thi qua duong tat.
	-- direct = player->dich, viaFly = tong cac doan bay that khi dung duong tat. (overheadSec/margin mac dinh 0, chi la tuy chon tinh them)
	getgenv().ShortcutWorth = function(direct, viaFly, overheadSec)
		local speed = tonumber(Settings[__MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085")]) or 300
		local margin = tonumber(getgenv().Sea3RouteMargin) or 0
		return viaFly + (overheadSec or 0) * speed + margin < direct
	end

	-- mỗi hop = 1 cặp cổng: bay tới `fly` -> chờ 0.6 -> (requestEntrance | nhảy) -> chờ 0.6 -> Y+100
	local HOP = {
		[__MskDecode("\120\150\168\169\161\154\115\125\174\153\167\150")] = { to = __MskDecode("\125\174\153\167\150"), fly = V3(-5027.0302734375, 330, -3206.70361328125), ent = V3(5662, 1013, -338), need = __MskDecode("\158\163\153\167\150") },
		[__MskDecode("\125\174\153\167\150\115\120\150\168\169\161\154")] = { to = __MskDecode("\120\150\168\169\161\154"), fly = V3(5659, 1030, -334), ent = V3(-5021, 314, -3194), need = __MskDecode("\158\163\153\167\150") },
		[__MskDecode("\130\150\163\168\158\164\163\115\120\150\168\169\161\154")] = { to = __MskDecode("\120\150\168\169\161\154"), fly = V3(-12463.6025390625, 398, -7566.0830078125), ent = V3(-5055, 314, -3179), need = __MskDecode("\158\163\153\167\150") },
		[__MskDecode("\120\150\168\169\161\154\115\130\150\163\168\158\164\163")] = { to = __MskDecode("\130\150\163\168\158\164\163"), fly = V3(-5060.41162109375, 330, -3193.224853515625), ent = V3(-12465, 374, -7554), need = __MskDecode("\158\163\153\167\150") },
		[__MskDecode("\137\158\160\158\115\120\150\168\169\161\154")] = { to = __MskDecode("\120\150\168\169\161\154"), fly = V3(-16800, 59, 291), jump = __MskDecode("\120\150\168\169\161\154"), need = __MskDecode("\169\158\160\158") },
		[__MskDecode("\120\150\168\169\161\154\115\137\158\160\158")] = { to = __MskDecode("\137\158\160\158"), fly = V3(-5098, 316, -3179), jump = __MskDecode("\137\158\160\158"), need = __MskDecode("\169\158\160\158") },
		-- tuyến tàu ngầm: Tiki -> Submerged Island (điểm bay tới lấy từ khối tele cũ của script)
		[__MskDecode("\137\158\160\158\115\136\170\151\162\154\167\156\154\153")] = { to = __MskDecode("\136\170\151\162\154\167\156\154\153"), fly = V3(-16269.4082, 23.9799957, 1371.66235), sub = true, need = __MskDecode("\169\158\160\158") },
	}
	local LIFT = 100

	-- điểm đại diện từng đảo (xác định player "gần" đảo nào)
	local REFS = {
		Hydra = { V3(3399, 72, 1572), V3(5245, 602, 251), V3(5288, 1011, 392), V3(5661, 1013, -334), V3(5659, 1030, -334) },
		Castle = { V3(-5500, 314, -2855), V3(-5055, 314, -3179), V3(-5027, 318, -3206), V3(-5060, 330, -3193), V3(-5098, 316, -3179) },
		Mansion = {
			V3(-12463, 375, -7549), V3(-12548, 337, -7481), V3(-12463.6, 398, -7566),
			V3(-12538, 339, -7817), -- Turtle Mansion
			V3(-12008, 339, -9179), -- Turtle Center
			V3(-10164, 340, -8321), -- Turtle Entrance
			V3(-12857, 853, -10715), -- Turtle Mountain
		},
		Tiki = { V3(-16204, 9, 479), V3(-16456, 530, 436), V3(-16800, 59, 291) },
	}
	local function minDist(pos, refs)
		local m = math.huge
		for _, r in ipairs(refs) do
			local d = (pos - r).Magnitude
			if d < m then
				m = d
			end
		end
		return m
	end

	local function nearestHub(pos)
		local best, bd
		for name, refs in pairs(REFS) do
			local d = minDist(pos, refs)
			if not bd or d < bd then
				best, bd = name, d
			end
		end
		return best, bd
	end

	-- đảo `name` có dùng được làm đích trung gian không (Castle luôn dùng được)
	local function hubOpen(name)
		if name == __MskDecode("\120\150\168\169\161\154") then
			return true
		end
		local need = HOP[__MskDecode("\120\150\168\169\161\154\115") .. name].need
		if need == __MskDecode("\158\163\153\167\150") then
			return getgenv().IsUnlocked(__MskDecode("\121\154\155\154\150\169\154\153\126\163\153\167\150\137\167\170\154\123\164\167\162"))
		end
		if need == __MskDecode("\169\158\160\158") then
			return getgenv().IsTikiBossKilled()
		end
		return true
	end

	-- đảo gần nhất trong các đảo đang mở (đích gần Tiki mà Tiki đóng -> lấy đảo gần nhất còn lại, thường là Castle)
	local function nearestOpenHub(pos)
		local best, bd
		for name, refs in pairs(REFS) do
			if hubOpen(name) then
				local d = minDist(pos, refs)
				if not bd or d < bd then
					best, bd = name, d
				end
			end
		end
		return best
	end

	-- các đảo đi bằng tàu ngầm (npc ở Submerged Island): tên dùng cho InitiateTeleport + vị trí đại diện
	local SUB_ISLANDS = {
		[__MskDecode("\137\170\167\169\161\154\085\130\164\170\163\169\150\158\163")] = V3(-9537, 7, -8348),
		[__MskDecode("\125\174\153\167\150\085\137\164\172\163")] = V3(3251, 5, 2431),
		[__MskDecode("\120\157\164\152\164\161\150\169\154\085\129\150\163\153")] = V3(-155, 7, -11938),
		[__MskDecode("\136\154\150\085\120\150\168\169\161\154")] = V3(-6071, 16, -2155),
		[__MskDecode("\125\150\170\163\169\154\153\085\120\150\168\169\161\154")] = V3(-9517, 20, 4565),
		[__MskDecode("\133\164\167\169")] = V3(6, 10, 5397),
		[__MskDecode("\133\154\150\163\170\169\085\129\150\163\153")] = V3(-2041, 4, -9826),
		[__MskDecode("\124\167\154\150\169\085\137\167\154\154")] = V3(2041, 21, -6525),
		[__MskDecode("\126\152\154\085\120\167\154\150\162\085\129\150\163\153")] = V3(-1007, 7, -10745),
		[__MskDecode("\120\150\160\154\085\129\150\163\153")] = V3(-1989, 9, -11411),
	}

	-- gần nhất trong (các đảo tàu ngầm + các đảo cổng đang mở); trả về tên đảo tàu ngầm nếu nó thắng
	local CAKE_ARENA = Vector3.new(-1990.67, 4532.97, -14973.67)
	local function nearestNode(pos, onlyOpen)
		-- arena Cake Prince nằm trên trời nên "gần nhất" bị lệch sang Chocolate Land -> coi như Cake Land
		if (pos - CAKE_ARENA).Magnitude <= 1000 then
			return __MskDecode("\120\150\160\154\085\129\150\163\153")
		end
		local best, bd
		for name, p in pairs(SUB_ISLANDS) do
			local d = (pos - p).Magnitude
			if not bd or d < bd then
				best, bd = name, d
			end
		end
		for name, refs in pairs(REFS) do
			if not onlyOpen or hubOpen(name) then
				local d = minDist(pos, refs)
				if not bd or d < bd then
					best, bd = name, d
				end
			end
		end
		return best
	end

	-- dùng cho cả Sea3Gate.Step và khối Submerged trong toTarget
	getgenv().SubmarineDest = function(pos)
		if not Settings[__MskDecode("\138\168\154\085\136\170\151\162\150\167\158\163\154\085\137\154\161\154\165\164\167\169")] then
			return nil
		end
		if not getgenv().IsTikiBossKilled() then
			return nil -- cổng Tiki đóng thì không đi tàu ngầm được
		end
		local best = nearestNode(pos, true)
		if SUB_ISLANDS[best] then
			return best
		end
		return nil
	end

	-- Castle làm trung tâm: A -> Castle -> B
	local function route(ph, dh)
		local hops = {}
		if ph ~= __MskDecode("\120\150\168\169\161\154") then
			hops[#hops + 1] = ph .. __MskDecode("\115\120\150\168\169\161\154")
		end
		if dh ~= __MskDecode("\120\150\168\169\161\154") then
			hops[#hops + 1] = __MskDecode("\120\150\168\169\161\154\115") .. dh
		end
		return hops
	end

	local running, cancelled, cool, fails = false, false, 0, 0

	local function dbg(...)
		if getgenv().DebugSea3 then
			print(__MskDecode("\144\136\154\150\104\146"), ...)
		end
	end
	local lastWhy = 0
	local function why(msg)
		if getgenv().DebugSea3 and tick() - lastWhy > 3 then
			lastWhy = tick()
			print(__MskDecode("\144\136\154\150\104\146\085\151\022\240\196\085\166\170\150\085\152\022\240\202\163\156\111"), msg)
		end
	end

	-- watchdog của script sẽ CancelCurrent (xoá FloatForce, bật CanCollide) nếu toTarget
	-- không được gọi trong 2s. Vì Sea3 chạy blocking nên phải tự làm mới LastCall.
	local function alive()
		k.LastCall = tick()
		getgenv().noclip = true
		I()
	end

	local function hold(t)
		local t0 = tick()
		while tick() - t0 < t do
			if cancelled then
				return
			end
			alive()
			task.wait(0.1)
		end
	end

	local function flyTo(pos, radius, timeout)
		radius = radius or 15
		local t0 = tick()
		while tick() - t0 < (timeout or 90) do
			if cancelled then
				return false
			end
			local hrp = getHRP()
			if not hrp then
				return false
			end
			if (hrp.Position - pos).Magnitude < radius then
				return true
			end
			alive()
			B(hrp, CFrame.new(pos), tonumber(Settings[__MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085")]) or 300, 8)
			task.wait(0.15)
		end
		dbg(__MskDecode("\155\161\174\137\164\085\169\158\162\154\164\170\169\100\157\170\022\240\236"), pos)
		return false
	end

	local function doJump()
		local ch = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Character
		local hum = ch and ch:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		if not hum then
			return
		end
		alive()
		hum.Jump = true
		pcall(function()
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end)
		local vim = game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
		vim:SendKeyEvent(true, __MskDecode("\136\165\150\152\154"), false, game)
		task.wait(0.1)
		vim:SendKeyEvent(false, __MskDecode("\136\165\150\152\154"), false, game)
	end

	-- đã gần thì thôi, chưa gần thì nhảy lặp lại ("gần" = đảo gần nhất là `name`)
	local function jumpUntilNear(name, timeout)
		local t0 = tick()
		while tick() - t0 < (timeout or 25) do
			if cancelled then
				return false
			end
			local hrp = getHRP()
			if not hrp then
				return false
			end
			if nearestHub(hrp.Position) == name then
				dbg(__MskDecode("\249\198\248\216\085\156\022\239\220\163"), name, __MskDecode("\168\150\170"), math.floor((tick() - t0) * 10) / 10, __MskDecode("\168"))
				return true
			end
			dbg(__MskDecode("\152\157\251\229\150\085\156\022\239\220\163"), name, __MskDecode("\093\249\198\150\163\156\085\156\022\239\220\163"), nearestHub(hrp.Position) .. __MskDecode("\094\085\098\115\085\163\157\022\239\216\174"))
			doJump()
			hold(0.6)
		end
		dbg(__MskDecode("\163\157\022\239\216\174\085\169\158\162\154\164\170\169\097\085\171\022\239\224\163\085\152\157\251\229\150\085\169\022\240\208\158"), name)
		return false
	end

	local function runHop(h)
		dbg(__MskDecode("\157\164\165\085\098\115"), h.to, __MskDecode("\151\150\174\085\169\022\240\208\158"), h.fly)
		if not flyTo(h.fly) then
			return false
		end
		-- bay toi -> delay 0.3 (nhay thi giu 0.6 nhu cu) -> chay remote -> delay 0.2 -> chay lai cho toi khi tele duoc
		hold(h.jump and 0.6 or 0.3)
		if h.sub then
			local b0 = getHRP()
			b0 = b0 and b0.Position
			local moved = false
			local t0 = tick()
			while tick() - t0 < 30 and not cancelled do
				alive()
				pcall(function()
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
						:FindFirstChild(__MskDecode("\135\123\100\136\170\151\162\150\167\158\163\154\140\164\167\160\154\167\136\165\154\150\160"))
						:InvokeServer(__MskDecode("\137\167\150\171\154\161\137\164\136\170\151\162\154\167\156\154\153\126\168\161\150\163\153"))
				end)
				pcall(function()
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\136\154\169\129\150\168\169\136\165\150\172\163\133\164\158\163\169"), __MskDecode("\136\170\151\162\154\167\156\154\153\126\168\161\150\163\153"))
				end)
				hold(0.2)
				local c0 = getHRP()
				if c0 and b0 and (c0.Position - b0).Magnitude > 500 then
					moved = true
					break
				end
			end
			dbg(__MskDecode("\137\167\150\171\154\161\137\164\136\170\151\162\154\167\156\154\153\126\168\161\150\163\153\085\153\022\240\192\152\157\085\152\157\170\174\022\240\184\163\111"), moved)
			return moved
		end
		if h.ent then
			local before = getHRP()
			before = before and before.Position
			local moved = false
			local attempt, t0 = 0, tick()
			-- lan dau da tele duoc thi thoi; chua duoc thi cu chay lai moi 0.2s (toi da 30s)
			while tick() - t0 < 30 and not cancelled do
				attempt = attempt + 1
				I()
				local ok, res = pcall(function()
					return game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\167\154\166\170\154\168\169\122\163\169\167\150\163\152\154"), h.ent)
				end)
				dbg(__MskDecode("\167\154\166\170\154\168\169\122\163\169\167\150\163\152\154\085\161\022\239\220\163"), attempt, h.ent, __MskDecode("\164\160\114"), ok, __MskDecode("\167\154\168\114"), typeof(res), tostring(res))
				hold(0.2)
				local cur = getHRP()
				if cur and before and (cur.Position - before).Magnitude > 500 then
					moved = true
					break
				end
				dbg(__MskDecode("\152\157\251\229\150\085\151\022\240\192\085\153\022\240\192\152\157\085\152\157\170\174\022\240\184\163\097\085\171\022\240\192\085\169\167\248\226\085\157\158\022\240\188\163\085\169\022\239\214\158"), cur and cur.Position)
			end
			if not moved then
				dbg(__MskDecode("\167\154\166\170\154\168\169\122\163\169\167\150\163\152\154\085\128\125\248\201\131\124\085\153\022\240\192\152\157\085\152\157\170\174\022\240\184\163\085\168\150\170"), attempt, __MskDecode("\161\022\239\220\163\085\098\115"), h.to)
				return false
			end
		else
			if not jumpUntilNear(h.jump) then
				return false
			end
			hold(0.6)
		end
		local hrp = getHRP()
		if not hrp then
			return false
		end
		hrp.CFrame = hrp.CFrame + Vector3.new(0, LIFT, 0)
		local hub = nearestHub(hrp.Position)
		dbg(__MskDecode("\173\164\163\156\085\157\164\165\097\085\249\198\150\163\156\085\022\240\212"), hub, __MskDecode("\162\164\163\156\085\249\198\022\240\216\158"), h.to, hrp.Position)
		return hub == h.to
	end

	function Sea3Gate.Cancel()
		cancelled = true
	end

	-- ===== CHECK QUANG DUONG: di qua hub co dang khong? =====
	-- Moi hop = bay toi `fly` -> bi dich chuyen (tele gan nhu tuc thoi) -> ha canh o `ent` (hop `jump` khong co ent
	-- thi lay diem dai dien cua dao dich). Tong doan BAY THAT = player->fly1 + ent1->fly2 + ... + entN->dich.
	-- Chi di hub khi (tong doan bay + thoi gian cho moi hop quy ra stud) ngan hon bay thang player->dich.
	local function landingOf(h)
		if h.ent then
			return h.ent + V3(0, LIFT, 0)
		end
		local r = REFS[h.to]
		return r and r[1] or h.fly
	end
	-- tau ngam: sau hop "Tiki>Submerged" ha canh trong pocket Submerged, bay toi npc roi InitiateTeleport toi dao `island`
	local SUB_POCKET, SUB_NPC = V3(11538.6, -2154.7, 9827.3), V3(11427.9, -2156.4, 9726.2)
	local function routeFlyDist(pos, hops, targetPos, island)
		local cur, dist = pos, 0
		for _, key in ipairs(hops) do
			local h = HOP[key]
			dist = dist + (cur - h.fly).Magnitude
			cur = h.sub and SUB_POCKET or landingOf(h)
		end
		if island and SUB_ISLANDS[island] then
			dist = dist + (cur - SUB_NPC).Magnitude
			cur = SUB_ISLANDS[island]
		end
		return dist + (cur - targetPos).Magnitude
	end

	-- return true = cổng đã xử lý (hoặc đang bận), toTarget phải return
	function Sea3Gate.Step(H, targetPos)
		if running then
			return true
		end
		if tick() < cool then
			return false
		end
		if (targetPos - Vector3.new(28282.5703125, 14896.8505859375, 105.1042709350586)).Magnitude <= 3000 then
			return false -- đích là Temple of Time: khối vào đền lo, không dùng cổng/tàu ngầm
		end
		local pos = H.Position
		local hops
		local island = getgenv().SubmarineDest(targetPos)
		if island then
			-- đích gần đảo đi tàu ngầm: tới Submerged bằng logic trung gian, rồi khối Submerged trong toTarget lo phần npc
			if nearestNode(pos, false) == island then
				why(__MskDecode("\165\161\150\174\154\167\085\171\248\213\085\249\198\248\226\152\157\085\152\248\238\163\156\085\156\022\239\220\163\085") .. island)
				return false
			end
			local ph = nearestHub(pos)
			hops = {}
			if ph ~= __MskDecode("\137\158\160\158") then
				if ph ~= __MskDecode("\120\150\168\169\161\154") then
					hops[#hops + 1] = ph .. __MskDecode("\115\120\150\168\169\161\154")
				end
				hops[#hops + 1] = __MskDecode("\120\150\168\169\161\154\115\137\158\160\158")
			end
			hops[#hops + 1] = __MskDecode("\137\158\160\158\115\136\170\151\162\154\167\156\154\153")
			dbg(__MskDecode("\169\248\213\170\085\163\156\022\239\220\162\085\098\115"), island, __MskDecode("\167\164\170\169\154"), ph, table.concat(hops, __MskDecode("\085\177\085")))
		else
			local dh = nearestOpenHub(targetPos) -- đích gần đảo (đang mở) nào
			local ph = nearestHub(pos) -- player gần đảo nào
			if getgenv().DebugSea3 and nearestHub(targetPos) ~= dh then
				dbg(__MskDecode("\249\198\248\226\152\157\085\156\022\239\220\163"), nearestHub(targetPos), __MskDecode("\163\157\251\229\163\156\085\152\022\240\202\163\156\085\249\198\150\163\156\085\249\198\248\232\163\156\085\098\115\085\153\248\238\163\156"), dh)
			end
			if ph == dh then
				why(__MskDecode("\165\161\150\174\154\167\085\171\248\213\085\249\198\248\226\152\157\085\152\248\238\163\156\085\156\022\239\220\163\085\249\198\022\239\216\164\085") .. ph)
				return false
			end
			hops = route(ph, dh)
			dbg(__MskDecode("\167\164\170\169\154"), ph, __MskDecode("\098\115"), dh, table.concat(hops, __MskDecode("\085\177\085")))
		end
		-- check unlock: chỉ cần 1 hop còn đóng là bỏ cả chuỗi và bay thẳng
		for _, key in ipairs(hops) do
			local need = HOP[key].need
			if need == __MskDecode("\158\163\153\167\150") and not getgenv().IsUnlocked(__MskDecode("\121\154\155\154\150\169\154\153\126\163\153\167\150\137\167\170\154\123\164\167\162")) then
				why(__MskDecode("\126\163\153\167\150\085\152\157\251\229\150\085\162\022\240\212\085\093") .. key .. __MskDecode("\094"))
				return false
			end
			if need == __MskDecode("\169\158\160\158") and not getgenv().IsTikiBossKilled() then
				why(__MskDecode("\151\164\168\168\085\137\158\160\158\085\152\157\251\229\150\085\162\022\240\212\085\093") .. key .. __MskDecode("\094\097\085\167\150\172\114") .. tostring(getgenv().TikiBossRaw))
				return false
			end
		end

		-- check quang duong (ap dung ca route hub lan route tau ngam): khong ngan hon bay thang thi bo, bay thang toi dich
		do
			local direct = (pos - targetPos).Magnitude
			local viaFly = routeFlyDist(pos, hops, targetPos, island)
			local steps = #hops + (island and 1 or 0) -- tau ngam them 1 buoc InitiateTeleport
			local overheadSec = steps * (tonumber(getgenv().Sea3HopOverheadSec) or 0)
			if not getgenv().ShortcutWorth(direct, viaFly, overheadSec) then
				why(string.format(__MskDecode("\167\164\170\169\154\085\090\168\085\153\150\158\085\157\164\163\085\151\150\174\085\169\157\150\163\156\085\093\166\170\150\085\169\154\161\154\111\085\151\150\174\085\090\099\101\155\085\096\085\152\157\164\085\090\099\101\155\168\085\115\114\085\169\157\150\163\156\085\090\099\101\155\094\085\098\115\085\151\150\174\085\169\157\150\163\156"), table.concat(hops, __MskDecode("\085\177\085")), viaFly, overheadSec, direct))
				return false
			end
			dbg(string.format(__MskDecode("\153\158\085\153\170\164\163\156\085\169\150\169\085\161\164\158\085\157\164\163\111\085\151\150\174\085\090\099\101\155\085\096\085\152\157\164\085\090\099\101\155\168\085\113\085\169\157\150\163\156\085\090\099\101\155"), viaFly, overheadSec, direct))
		end

		running, cancelled = true, false
		getgenv().noclip = true
		local allOk = true
		for _, key in ipairs(hops) do
			local ok, res = pcall(runHop, HOP[key])
			if not (ok and res) then
				allOk = false
				break
			end
		end
		running = false

		dbg(__MskDecode("\160\022\239\244\169\085\166\170\022\239\216\085\152\157\170\022\240\204\158\111"), allOk)
		if allOk then
			fails = 0
		else
			fails = fails + 1
			if fails >= 2 then
				fails = 0
				cool = tick() + 30 -- fail 2 lần liên tiếp: nghỉ 30s để toTarget bay bình thường
			end
		end
		return true
	end
end

-- ===== CLICK VÀO TOẠ ĐỘ WORLD (phá tree Tyrant bằng Skull Guitar, thay cho SpamGunSkullGuitar bị game fix) =====
do
	local st = { pos = nil, tick = 0, running = false }

	-- đổi toạ độ world của tree -> toạ độ trên màn hình; nếu tree ngoài màn hình thì quay camera về phía tree
	local function screenOf(pos)
		local cam = workspace.CurrentCamera
		local v = cam:WorldToViewportPoint(pos)
		local vp = cam.ViewportSize
		if v.Z <= 0 or v.X < 0 or v.Y < 0 or v.X > vp.X or v.Y > vp.Y then
			cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pos)
			v = cam:WorldToViewportPoint(pos)
		end
		local x = math.clamp(v.X, 1, vp.X - 1)
		local y = math.clamp(v.Y, 1, vp.Y - 1)
		if getgenv().ClickUseInset then
			y = y + game:GetService(__MskDecode("\124\170\158\136\154\167\171\158\152\154")):GetGuiInset().Y
		end
		return x, y
	end

	-- gọi mỗi tick khi đang đứng gần tree: mỗi 0.7s mới click 1 lần (không click liên tục) vào vị trí tree trên màn hình
	getgenv().ClickWorldPos = function(pos)
		local now = tick()
		if now - (st.last or 0) < (getgenv().TreeClickInterval or 0.7) then
			return
		end
		st.last = now
		local x, y = screenOf(pos)
		if getgenv().DebugTreeClick then
			print(__MskDecode("\144\137\167\154\154\120\161\158\152\160\146"), math.floor(x), math.floor(y))
		end
		local vim = game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
		vim:SendMouseButtonEvent(x, y, 0, true, game, 1)
		vim:SendMouseButtonEvent(x, y, 0, false, game, 1)
	end
end

-- ===== VÀO TEMPLE OF TIME (game fix vào từ xa: phải bay tới npc rồi mới chạy code vào đền) =====
do
	local NPC = Vector3.new(3033, 2281, -7324)
	local running = false

	local function alive()
		k.LastCall = tick() -- chống watchdog CancelCurrent khi chạy blocking
		getgenv().noclip = true
		I()
	end

	local function hold(t)
		local t0 = tick()
		while tick() - t0 < t do
			alive()
			task.wait(0.1)
		end
	end

	local function dbg(...)
		if getgenv().DebugTemple then
			print(__MskDecode("\144\137\154\162\165\161\154\146"), ...)
		end
	end

	-- entry = toạ độ vào đền (Temple Clock) lấy từ bảng entrance trong toTarget
	getgenv().EnterTempleOfTime = function(entry)
		if running then
			return
		end
		running = true
		pcall(function()
			-- 1) fly tới npc
			local t0, arrived = tick(), false
			while tick() - t0 < 120 do
				local hrp = getHRP()
				if not hrp then
					return
				end
				if (hrp.Position - NPC).Magnitude < 15 then
					arrived = true
					break
				end
				alive()
				B(hrp, CFrame.new(NPC), tonumber(Settings[__MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085")]) or 300, 8)
				task.wait(0.15)
			end
			if not arrived then
				dbg(__MskDecode("\160\157\248\233\163\156\085\151\150\174\085\169\022\240\208\158\085\249\198\251\229\022\240\216\152\085\163\165\152"))
				return
			end
			-- 2) load map đền (mượn model từ MapStash) -> delay 0.6 -> RaceV4Progress Teleport -> delay 0.6
			BorrowTempleOfTime()
			hold(0.3)
			local inside = false
			local attempt, tStart = 0, tick()
			while tick() - tStart < 30 do
				attempt = attempt + 1
				BorrowTempleOfTime() -- no-op nếu model đã được mượn
				I()
				local ok, res = pcall(function()
					return game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\135\150\152\154\139\105\133\167\164\156\167\154\168\168"), __MskDecode("\137\154\161\154\165\164\167\169"))
				end)
				dbg(__MskDecode("\135\150\152\154\139\105\133\167\164\156\167\154\168\168\085\137\154\161\154\165\164\167\169\085\161\022\239\220\163"), attempt, __MskDecode("\164\160\114"), ok, __MskDecode("\167\154\168\114"), typeof(res), tostring(res))
				hold(0.2)
				local cur = getHRP()
				if cur and (cur.Position - entry).Magnitude < 3000 then
					inside = true
					break
				end
			end
			if not inside then
				dbg(__MskDecode("\135\150\152\154\139\105\133\167\164\156\167\154\168\168\085\137\154\161\154\165\164\167\169\085\160\157\248\233\163\156\085\249\198\251\229\150\085\249\198\251\229\022\240\216\152\085\171\248\213\164\085\249\198\022\240\182\163"))
				return
			end
			-- 3) Y + 30 -> đích (toTarget các lượt sau bay tiếp)
			local hrp = getHRP()
			if hrp then
				hrp.CFrame = hrp.CFrame + Vector3.new(0, 30, 0)
			end
			dbg(__MskDecode("\249\198\248\216\085\171\248\213\164\085\249\198\022\240\182\163"))
		end)
		running = false
	end
end

-- ===== CHECK UNLOCK LIVE (GetUnlockables) =====
do
	local cache, last = {}, {}
	getgenv().IsUnlocked = function(flag)
		if cache[flag] then
			return true
		end
		if tick() - (last[flag] or 0) < 10 then
			return false
		end
		last[flag] = tick()
		local ok, res = pcall(function()
			return game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\124\154\169\138\163\161\164\152\160\150\151\161\154\168"))
		end)
		if getgenv().DebugUnlock then
			print(__MskDecode("\144\138\163\161\164\152\160\146"), flag, ok, typeof(res), type(res) == __MskDecode("\169\150\151\161\154") and tostring(res[flag]) or __MskDecode("\098"))
		end
		if ok and type(res) == __MskDecode("\169\150\151\161\154") and res[flag] then
			cache[flag] = true
		end
		return cache[flag] == true
	end
end

-- ===== CHECK ĐÃ ĐÁNH BOSS TIKI (mở SubmarineWorkerSpeak) =====
do
	local cache, lastAsk = false, 0
	getgenv().IsTikiBossKilled = function()
		if cache then
			return true
		end
		if tick() - lastAsk < 5 then
			return false
		end
		lastAsk = tick()
		local ok, res = pcall(function()
			local ev = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net:FindFirstChild(__MskDecode("\135\123\100\136\170\151\162\150\167\158\163\154\140\164\167\160\154\167\136\165\154\150\160"))
			return ev and ev:InvokeServer(__MskDecode("\118\168\160\128\158\161\161\154\153\137\158\160\158\119\164\168\168"))
		end)
		getgenv().TikiBossRaw = res -- giá trị server trả về, dùng để kiểm tra
		if getgenv().DebugTikiBoss then
			print(__MskDecode("\144\137\158\160\158\119\164\168\168\146"), ok, typeof(res), tostring(res))
		end
		if ok and res == true then
			cache = true
		end
		return cache
	end
end

function toTarget(P, e)
	LPH_ATTRIBUTES(VM(NONE))
	if typeof(P) ~= __MskDecode("\120\123\167\150\162\154") then
		return
	end
	local Y = t.Character
	if not Y or not Y:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
		return
	end
	local H, Z = Y.HumanoidRootPart, Y:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
	if not Z then
		return
	end
	k.LastCall = tick()
	if Z and Z.Sit then
		TweenManager.CancelCurrent()
		task.wait(0.1)
		getgenv().noclip = false
		d:SendKeyEvent(true, __MskDecode("\136\165\150\152\154"), false, game)
		task.wait()
		d:SendKeyEvent(false, __MskDecode("\136\165\150\152\154"), false, game)
		task.wait(0.1)
		if H:FindFirstChild(__MskDecode("\122\155\155\154\152\169\168\136\142")) then
			H.EffectsSY:Destroy()
		end
		Z.Jump = true
		task.wait(0.1)
		H.CFrame = H.CFrame * CFrame.new(0, 10, 0)
		return
	end
	if not H:FindFirstChild(__MskDecode("\123\161\164\150\169\123\164\167\152\154")) then
		y(H)
	end
	-- Dodge skill Cake Prince (CHI Cake Prince): khong tween nua, teleport thang toi boss + (0, -50, 0)
	do
		local cpMob = getgenv().DodgeCakePrinceMob
		if ReadyToDodge and cpMob and cpMob.Parent and cpMob:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
			TweenManager.CancelTweenOnly()
			I()
			H.CFrame = cpMob.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
			return
		end
	end
	Y = (P.Position - H.Position).Magnitude
	if Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\142")] then
		local d, y = Settings[__MskDecode("\090\085\125\154\150\161\169\157\085\133\161\150\174\154\167")] or 40, Z.Health / Z.MaxHealth
		local C = d / 100
		if y < C then
			G = true
		else
			d = Z.Health / Z.MaxHealth
			if d > 0.8 then
				G = false
			end
		end
	end
	if Y < (e and 8 or 150) and not G and not ReadyToDodge then
		getgenv().DodgeDescend = false
		TweenManager.CancelTweenOnly()
		I()
		H.CFrame = P
		return
	end
	if game.PlaceId ~= 122478697296975 then
		e = CFrame.new(28609.392578125, 14896.533203125, 106.4216537475586)
		if
			game.PlaceId == getgenv().CheckPlaceId
			and (P.Position - e.Position).Magnitude > 3000
			and (e.Position - H.Position).Magnitude <= 3000
		then
			B(H, e, 400, 8)
			if (e.Position - H.Position).Magnitude < 8 then
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
					:WaitForChild(__MskDecode("\135\154\162\164\169\154\168"))
					:WaitForChild(__MskDecode("\120\164\162\162\123\148"))
					:InvokeServer(__MskDecode("\135\150\152\154\139\105\133\167\164\156\167\154\168\168"), __MskDecode("\120\157\154\152\160"))
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
					:WaitForChild(__MskDecode("\135\154\162\164\169\154\168"))
					:WaitForChild(__MskDecode("\120\164\162\162\123\148"))
					:InvokeServer(__MskDecode("\135\150\152\154\139\105\133\167\164\156\167\154\168\168"), __MskDecode("\137\154\161\154\165\164\167\169\119\150\152\160"))
				TweenManager.CancelCurrent()
			end
			return
		end
		Z = Vector3.new(11538.599609375, -2154.7021484375, 9827.3125)
		if
			game.PlaceId == getgenv().CheckPlaceId
			and (P.Position - Z).Magnitude <= 3000
			and (Z - H.Position).Magnitude > 3000
			and getgenv().IsTikiBossKilled()
		then
			local d = CFrame.new(
				-16269.4082,
				23.9799957,
				1371.66235,
				-0.999388933,
				0,
				-0.0349550731,
				0,
				1,
				0,
				0.0349550731,
				0,
				-0.999388933
			)
			B(H, d, 350, 8)
			if (d.Position - H.Position).Magnitude < 8 then
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
					:FindFirstChild(__MskDecode("\135\123\100\136\170\151\162\150\167\158\163\154\140\164\167\160\154\167\136\165\154\150\160"))
					:InvokeServer(unpack({ [1] = __MskDecode("\137\167\150\171\154\161\137\164\136\170\151\162\154\167\156\154\153\126\168\161\150\163\153") }))
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
					:InvokeServer(unpack({ [1] = __MskDecode("\136\154\169\129\150\168\169\136\165\150\172\163\133\164\158\163\169"), [2] = __MskDecode("\136\170\151\162\154\167\156\154\153\126\168\161\150\163\153") }))
				TweenManager.CancelCurrent()
			end
			return
		end
		if
			game.PlaceId == getgenv().CheckPlaceId
			and (P.Position - Z).Magnitude > 3000
			and (Z - H.Position).Magnitude <= 3000
		then
			local d = CFrame.new(
				11427.9189,
				-2156.36401,
				9726.24023,
				-0.929097056,
				-7.17796156E-34,
				0.369835705,
				-7.17796156E-34,
				1,
				1.37611875E-34,
				-0.369835705,
				-1.37611875E-34,
				-0.929097056
			)
			B(H, d, 350, 8)
			if (d.Position - H.Position).Magnitude < 8 then
				local subIsland = getgenv().SubmarineDest(P.Position)
				if subIsland then
					task.wait(0.6)
				end
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
					:FindFirstChild(__MskDecode("\135\123\100\136\170\151\162\150\167\158\163\154\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
					:InvokeServer(unpack({ [1] = __MskDecode("\124\154\169\118\171\150\158\161\150\151\161\154\129\164\152\150\169\158\164\163\168") }))
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
					:FindFirstChild(__MskDecode("\135\123\100\136\170\151\162\150\167\158\163\154\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
					:InvokeServer(unpack({ [1] = __MskDecode("\126\163\158\169\158\150\169\154\137\154\161\154\165\164\167\169"), [2] = subIsland or __MskDecode("\137\158\160\158\085\132\170\169\165\164\168\169") }))
				if subIsland then
					task.wait(0.6)
				end
				TweenManager.CancelCurrent()
			end
			return
		end
		if Settings[__MskDecode("\138\168\154\085\133\164\167\169\150\161\085\137\154\161\154\165\164\167\169")] then
			local d = t.Character:FindFirstChild(__MskDecode("\133\164\167\169\150\161\098\133\164\167\169\150\161")) or (t.Backpack:FindFirstChild(__MskDecode("\133\164\167\169\150\161\098\133\164\167\169\150\161")))
			if d and d.Level.Value > 200 and (_()) then
				for d, _ in pairs(l[game.Workspace:GetAttribute(__MskDecode("\130\118\133"))] or {}) do
					if
						(P.Position - _).Magnitude <= 3000
						and Y >= 3000
						and (not getgenv().ShortcutWorth or getgenv().ShortcutWorth(Y, (P.Position - _).Magnitude, tonumber(getgenv().PortalOverheadSec) or 0))
					then
						getgenv().noclip = true
						if o(d) then
							local l = tick() + 5
							repeat
								task.wait(0.2)
							until t.Character and (t.Character.HumanoidRootPart.Position - _).Magnitude < 500
								or tick() > l
							return
						end
					end
				end
			end
		end
		if game.PlaceId == getgenv().CheckPlaceId3 and getgenv().Sea1Gate.Step(H, P.Position) then
			return
		end
		if game.PlaceId == getgenv().CheckPlaceId2 and getgenv().Sea2Gate.Step(H, P.Position) then
			return
		end
		if game.PlaceId == getgenv().CheckPlaceId and getgenv().Sea3Gate.Step(H, P.Position) then
			return
		end
		local l, d, _
		if Y >= 3000 and game.PlaceId ~= getgenv().CheckPlaceId3 and game.PlaceId ~= getgenv().CheckPlaceId2 then
			for o, y in pairs(Q) do
				local Q = (P.Position - y).Magnitude
				if
					Q <= 3000
					and (not _ or Q < _)
					and (o == __MskDecode("\137\154\162\165\161\154\085\120\161\164\152\160") or not getgenv().ShortcutWorth or getgenv().ShortcutWorth(Y, Q, tonumber(getgenv().EntranceOverheadSec) or 0))
					and not (
						game.PlaceId == getgenv().CheckPlaceId
						and (o == __MskDecode("\120\150\168\161\169\154\085\132\163\085\137\157\154\085\136\154\150") or o == __MskDecode("\125\174\153\167\150") or o == __MskDecode("\130\150\163\168\158\164\163"))
					)
				then
					_, l, d = Q, o, y
				end
			end
		end
		if d then
			getgenv().noclip = true
			if l == __MskDecode("\137\154\162\165\161\154\085\120\161\164\152\160") then
				getgenv().EnterTempleOfTime(d)
				return
			end
			I()
			game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\167\154\166\170\154\168\169\122\163\169\167\150\163\152\154"), d)
			task.wait(0.1)
			return
		end
		local Q, I, o, y = N(H.Position), N(P.Position), V(P.Position), V(H.Position)
		if I and I.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163") and (not Q or Q.Name ~= __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163")) then
			d = DetectNpcOni()
			if not d or not d:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
				return
			end
			_ = d.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
			B(H, _, 350, 12)
			if (_.Position - H.Position).Magnitude < 300 then
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
					:WaitForChild(__MskDecode("\135\123\100\120\154\161\154\168\169\158\150\161\121\164\162\150\158\163\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
					:InvokeServer(__MskDecode("\126\163\158\169\158\150\169\154\137\154\161\154\165\164\167\169\137\164\137\154\162\165\161\154"))
				CelestialDomainController:LoadMap()
				TweenManager.CancelCurrent()
				task.wait(1)
			end
			return
		end
		if o and (o.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\093\126\163\169\154\167\158\164\167\094") or o.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\113\126\163\169\154\167\158\164\167\115")) then
			if Q and Q.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163") then
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
					:WaitForChild(__MskDecode("\135\123\100\120\154\161\154\168\169\158\150\161\121\164\162\150\158\163\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
					:InvokeServer(__MskDecode("\126\163\158\169\158\150\169\154\137\154\161\154\165\164\167\169\137\164\126\163\169\154\167\158\164\167"))
				TweenManager.CancelCurrent()
				task.wait(1)
				return
			end
			l = y and (y.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\093\126\163\169\154\167\158\164\167\094") or y.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\113\126\163\169\154\167\158\164\167\115"))
			if not Q or Q.Name ~= __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163") and not l then
				_ = DetectNpcOni()
				if not _ or not _:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
					return
				end
				d = _.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
				B(H, d, 350, 12)
				if (d.Position - H.Position).Magnitude < 300 then
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
						:WaitForChild(__MskDecode("\135\123\100\120\154\161\154\168\169\158\150\161\121\164\162\150\158\163\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
						:InvokeServer(__MskDecode("\126\163\158\169\158\150\169\154\137\154\161\154\165\164\167\169\137\164\137\154\162\165\161\154"))
					CelestialDomainController:LoadMap()
					TweenManager.CancelCurrent()
					task.wait(1)
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
						:WaitForChild(__MskDecode("\135\123\100\120\154\161\154\168\169\158\150\161\121\164\162\150\158\163\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
						:InvokeServer(__MskDecode("\126\163\158\169\158\150\169\154\137\154\161\154\165\164\167\169\137\164\126\163\169\154\167\158\164\167"))
				end
				return
			end
		end
		if
			y
			and (y.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\093\126\163\169\154\167\158\164\167\094") or y.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\113\126\163\169\154\167\158\164\167\115"))
			and (not o or o.Name ~= __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\093\126\163\169\154\167\158\164\167\094") and o.Name ~= __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163\085\113\126\163\169\154\167\158\164\167\115"))
		then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
				:WaitForChild(__MskDecode("\135\123\100\120\154\161\154\168\169\158\150\161\121\164\162\150\158\163\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
				:InvokeServer(__MskDecode("\129\154\150\171\154"))
			TweenManager.CancelCurrent()
			task.wait(1)
			return
		end
		if Q and Q.Name == __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163") and (not I or I.Name ~= __MskDecode("\120\154\161\154\168\169\158\150\161\085\121\164\162\150\158\163")) then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
				:WaitForChild(__MskDecode("\135\123\100\120\154\161\154\168\169\158\150\161\121\164\162\150\158\163\137\167\150\163\168\165\164\167\169\150\169\158\164\163"))
				:InvokeServer(__MskDecode("\129\154\150\171\154"))
			TweenManager.CancelCurrent()
			return
		end
		if
			game.PlaceId == getgenv().CheckPlaceId
			and (workspace.Map:FindFirstChild(__MskDecode("\120\150\160\154\129\164\150\155")))
			and (workspace.Map.CakeLoaf:FindFirstChild(__MskDecode("\119\158\156\130\158\167\167\164\167")))
			and (workspace.Map.CakeLoaf.BigMirror:FindFirstChild(__MskDecode("\130\150\158\163")))
			and (Vector3.new(-1990.67, 4532.97, -14973.67) - P.Position).Magnitude <= 1000
			and (Vector3.new(-1990.67, 4532.97, -14973.67) - H.Position).Magnitude > 1000
		then
			B(H, workspace.Map.CakeLoaf.BigMirror.Main.CFrame, 400, 8)
			return
		end
	end
	if ShouldResetTeleportSmart(P) then
		if BypassTp.TweenBypass(P) then
			return
		end
	end
	if H.Position.Y < -60 and H.Position.Y > -100 then
		H.CFrame = H.CFrame * CFrame.new(0, 20, 0)
	end
	Z = CFrame.new()
	Z = (function() if ReadyToDodge then return (CFrame.new(0, 200, 0)) else return (function() if G then return (CFrame.new(0, Settings[__MskDecode("\121\158\168\169\150\163\152\154\085\137\154\161\154\165\164\167\169\085\142")] or 800, 0)) else return Z end end)() end end)()
	-- Dodge skill mob/Terrorshark: tween speed 1000 de ne va ha xuong (Seabeast khong dung ReadyToDodge nen giu speed slider)
	if ReadyToDodge then getgenv().DodgeDescend = true end
	local dodgeSpd = (ReadyToDodge or getgenv().DodgeDescend) and not G and 1000 or nil
	Y, e = dodgeSpd or Settings[__MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085")] or 300, P * Z
	if (e.Position - H.Position).Magnitude < 3 and not ReadyToDodge and not G then
		TweenManager.CancelTweenOnly()
		H.CFrame = e
		return
	end
	B(H, e, Y)
end
getgenv().BackupTween = toTarget
spawn(function()
	while wait(0.25) do
		local G, G = pcall(function()
			if g[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\126\168\161\150\163\153")] then
				for l, Q in next, E, nil do
					if l == g[__MskDecode("\136\154\161\154\152\169\085\126\168\161\150\163\153")] then
						toTarget(Q)
					end
				end
			end
			if g[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\131\165\152")] then
				for E, E in next, m, nil do
					if E.Name == g[__MskDecode("\136\154\161\154\152\169\085\131\165\152")] then
						toTarget(E.HumanoidRootPart.CFrame)
					end
				end
			end
			if g[__MskDecode("\137\154\161\154\165\164\167\169\085\130\158\167\150\156\154")] then
				if game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\130\174\168\169\158\152\126\168\161\150\163\153")) then
					local m = DetectNpc(__MskDecode("\118\153\171\150\163\152\154\153\085\123\167\170\158\169\085\121\154\150\161\154\167"))
					if m then
						toTarget(m.HumanoidRootPart.CFrame)
						return
					end
				end
			end
			if g[__MskDecode("\137\154\161\154\165\164\167\169\085\133\167\154\157\158\168\169\164\167\158\152\085\126\168\161\150\163\153")] then
				if game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\133\167\154\157\158\168\169\164\167\158\152\126\168\161\150\163\153")) then
					local g = DetectNpc(__MskDecode("\123\164\168\168\158\161\085\122\173\165\154\167\169"))
					if g then
						toTarget(g.HumanoidRootPart.CFrame)
						return
					end
				end
			end
			if Settings[__MskDecode("\118\170\169\164\085\167\154\159\164\158\163\085\121\158\168\152\164\163\163\154\152\169")] then
				-- ErrorPrompt chi ton tai khi bi disconnect -> phai check truoc, khong thi bao loi lien tuc
				local pg = game:GetService(__MskDecode("\120\164\167\154\124\170\158")):FindFirstChild(__MskDecode("\135\164\151\161\164\173\133\167\164\162\165\169\124\170\158"))
				local ov = pg and pg:FindFirstChild(__MskDecode("\165\167\164\162\165\169\132\171\154\167\161\150\174"))
				local ep = ov and ov:FindFirstChild(__MskDecode("\122\167\167\164\167\133\167\164\162\165\169"))
				if ep then
					local msg = ep:FindFirstChild(__MskDecode("\130\154\168\168\150\156\154\118\167\154\150"), true)
					msg = msg and msg:FindFirstChild(__MskDecode("\122\167\167\164\167\130\154\168\168\150\156\154"), true)
					local txt = msg and msg.Text or ""
					if not string.find(txt, __MskDecode("\137\154\161\154\165\164\167\169")) then
						game:GetService(__MskDecode("\137\154\161\154\165\164\167\169\136\154\167\171\158\152\154"))
							:TeleportToPlaceInstance(game.PlaceId, game.JobId, game.Players.LocalPlayer)
					end
				end
			end
		end)
		if G then
			print(G)
		end
	end
end)
function equiptool(g)
	if getgenv().Sky3Climbing then
		return
	end
	if g and (t:FindFirstChild(__MskDecode("\119\150\152\160\165\150\152\160"))) and (t.Backpack:FindFirstChild(g)) and not t.Character.Humanoid.Sit then
		t.Character.Humanoid:EquipTool(t.Backpack:FindFirstChild(g))
	end
end
function HoldDelay(key, toolName)
	local tool = t.Character and t.Character:FindFirstChild(toolName)
	local tip = tool and tool:IsA(__MskDecode("\137\164\164\161")) and tool.ToolTip or ""
	return tonumber(Settings[__MskDecode("\136\160\158\161\161\085") .. tostring(key) .. __MskDecode("\085") .. tostring(tip)]) or 0.5
end
function NameWeapon(g, G)
	local function m(E)
		local l, Q, d = next, E:GetChildren()
		for E, E in l, Q, d do
			if E:IsA(__MskDecode("\137\164\164\161")) and E.ToolTip == g then
				return G and E or E.Name
			end
		end
	end
	return m(t.Backpack) or (m(t.Character))
end
local g, G, m, E =
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Mouse),
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.CombatUtil),
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net),
	game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net:WaitForChild(__MskDecode("\135\122\100\135\154\156\158\168\169\154\167\118\169\169\150\152\160"))
local l = m:RemoteEvent(__MskDecode("\135\154\156\158\168\169\154\167\125\158\169"), true)
local function m(Q, d, I)
	local _ = {}
	for o, o in pairs(Q:GetChildren()) do
		if o:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and (o.Position - d).Magnitude <= I then
			table.insert(_, o)
		end
	end
	return _
end
local function Q(d)
	local I = {}
	for _, _ in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")):WaitForChild(__MskDecode("\122\163\154\162\158\154\168")):GetChildren()) do
		table.insert(I, _)
	end
	if d then
		for d, d in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")):WaitForChild(__MskDecode("\120\157\150\167\150\152\169\154\167\168")):GetChildren()) do
			table.insert(I, d)
		end
	end
	return I
end
getgenv().getBladeHits = function(d, I, _, o)
	local V = {}
	for N, y in pairs(Q(o)) do
		if y:IsDescendantOf(Workspace) and y ~= d and (y:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))) then
			local Q, d = y.HumanoidRootPart, S:GetPlayerFromCharacter(y) and _ / 1.5 or _
			N = { Q.Position }
			if Q.Size.Y > 5 then
				table.insert(N, (Q.CFrame * CFrame.new(0, -Q.Size.Y * 1.5 + 3, 0)).Position)
			end
			for _, _ in pairs(N) do
				if (_ - I[1].Position).Magnitude < 10 + d + Q.Size.X / 2 then
					for _, _ in pairs(m(y, I[1].Position, d + Q.Size.X / 2)) do
						table.insert(V, _)
					end
					break
				end
			end
		end
	end
	return V
end
local m = {
	RightUpperArm = true,
	RightLowerArm = true,
	RightHand = true,
	RightUpperLeg = true,
	RightLowerLeg = true,
	RightFoot = true,
	LeftUpperArm = true,
	LeftLowerArm = true,
	LeftHand = true,
	LeftUpperLeg = true,
	LeftLowerLeg = true,
	LeftFoot = true,
	UpperTorso = true,
	LowerTorso = true,
	Head = true,
}
function AttackAOE(Q, d)
	local I, _, o, V, N = {}, {}, getgenv().getBladeHits, t.Character, { t.Character.HumanoidRootPart }
	for y, P in o(V, N, Q or 80, d) do
		y = G:GetRigOfHitPart(P)
		if y and not _[y] and m[P.Name] and (G:IsVulnerable(y)) then
			local m, Q = y:FindFirstChild(__MskDecode("\136\170\162\162\164\163\154\167")), t.Character:FindFirstChild(__MskDecode("\136\170\162\162\164\163\154\167"))
			if
				y ~= t.Character
				and (not Q or y ~= Q.Value.Character)
				and (
					not S:GetPlayerFromCharacter(t.Character)
					or not m
					or m.Value ~= S:GetPlayerFromCharacter(t.Character)
				)
			then
				table.insert(I, { y, P })
				_[y] = true
			end
		end
	end
	return #I > 0 and I or nil
end
v_u_27 = 0
v_u_28 = false
v_u_33 = false
v_u_31 = nil
v_u_32 = 0
v_u_21 = 0
v_u_16 = 1
CameraShakerMain = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Util.CameraShaker.Main)
CameraShaker = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Util.CameraShaker)
function attackMelee(m)
	local Q = game.Players.LocalPlayer.Character:FindFirstChildOfClass(__MskDecode("\137\164\164\161"))
	if not Q then
		return
	end
	local d = AttackAOE(m, false)
	if not d then
		return
	end
	m = game.Players.LocalPlayer.Character.Humanoid
	local I = m and m.RootPart
	I = I and I.Parent
	local _ = G:GetMovesetAnimCache(m)
	if _ then
		m = G:GetWeaponName(Q)
		local Q = G:GetWeaponData(m)
		local o, V = Q.WeaponType, Q.Moveset
		if G:CanAttack(I, o) then
			v_u_33 = true
			v_u_32 = 5
			v_u_21 = os.clock()
			v_u_27 = v_u_27 + (1)
			if v_u_27 > #V.Basic then
				v_u_27 = 1
			end
			Q = _[G:GetPureWeaponName(m) .. __MskDecode("\098\151\150\168\158\152") .. v_u_27]
			E:FireServer(Q.Length / (Q:GetAttribute(__MskDecode("\136\165\154\154\153\130\170\161\169")) or 1))
			l:FireServer(table.remove(d, 1)[2], d)
			Q:Play(0.100000001, 1, 1 * (Q:GetAttribute(__MskDecode("\136\165\154\154\153\130\170\161\169")) or 1))
			v_u_28 = true
			task.delay(Q.Length / (Q:GetAttribute(__MskDecode("\136\165\154\154\153\130\170\161\169")) or 1) * v_u_16, function()
				v_u_28 = false
			end)
			v_u_31 = Q
			table.clear(d)
		end
	end
end
AttackFunction = function(G)
	LPH_ATTRIBUTES(VM(NONE))
	if t.Character.Stun.Value ~= 0 then
		return
	end
	if not Settings[__MskDecode("\118\169\169\150\152\160\085\131\164\085\118\163\158\162\150\169\158\164\163\085")] then
		attackMelee(G)
	else
		local m = AttackAOE(G, false)
		if not m then
			return
		end
		E:FireServer(0)
		l:FireServer(table.remove(m, 1)[2], m)
		table.clear(m)
	end
end
getgenv().AttackFunctionnhungSuperTrial = function()
	LPH_ATTRIBUTES(VM(NONE))
	if t.Character.Stun.Value ~= 0 then
		return
	end
	local G = AttackAOE(80, true)
	if not G then
		return
	end
	E:FireServer(0)
	l:FireServer(table.remove(G, 1)[2], G)
	table.clear(G)
end
getgenv().AttackFunctionnhungSuper = getgenv().AttackFunctionnhungSuperTrial
local G = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Mouse)
v_u_50 = nil
v_u_51 = 1
v_u_52 = time
v_u_53 = v_u_52()
local function m(E, l, Q)
	local d = t.Character
	local I = d and (d.PrimaryPart or (d:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))))
	if not I or not E then
		return false
	end
	local _ = Q and E.Position or E.PrimaryPart and E.PrimaryPart.Position
	if not _ then
		return false
	end
	local o, V, N =
		(_ - I.Position).Unit, ((g.Hit.Position - I.Position) * Vector3.new(1, 0, 1)).Unit, NameWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169"))
	I = N and (d:FindFirstChild(N))
	if not I then
		return false
	end
	d, E, Q = I:FindFirstChild(__MskDecode("\129\154\155\169\120\161\158\152\160\135\154\162\164\169\154")), I:FindFirstChild(__MskDecode("\135\154\162\164\169\154\123\170\163\152\169\158\164\163")), I:FindFirstChild(__MskDecode("\135\154\162\164\169\154\122\171\154\163\169"))
	if not d and E then
		if Q then
			Q:FireServer(_)
		end
		E:InvokeServer(__MskDecode("\137\118\133"))
		return true
	end
	if d and N == __MskDecode("\130\150\162\162\164\169\157\098\130\150\162\162\164\169\157") then
		d:FireServer(_)
		return true
	end
	if d then
		v_u_51 = v_u_51 + (1)
		if v_u_51 > 5 then
			v_u_51 = 1
		end
		d:FireServer(o, v_u_51)
		if l then
			d:FireServer(V, v_u_51)
		end
		return true
	end
	return false
end
getgenv().UseFruitM1 = function(g, E)
	return m(g, E, false)
end
getgenv().UseFruitM1Boat = function(g, E)
	return m(g, E, true)
end
getgenv().PathClickM1 = {}
local function g(m)
	m.ChildAdded:Connect(function(m)
		if m:IsA(__MskDecode("\137\164\164\161")) then
			task.wait(0.5)
			local E = m:FindFirstChild(__MskDecode("\135\154\162\164\169\154\123\170\163\152\169\158\164\163"))
			if E then
				getgenv().PathClickM1[m.Name] = E
			end
		end
	end)
end
if t.Character then
	g(t.Character)
end
t.CharacterAdded:Connect(g)
local function m(E)
	return t.Character
		and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
		and E
		and (E:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
		and E.Humanoid.Health > 0
		and (t.Character.HumanoidRootPart.Position - E.HumanoidRootPart.Position).Magnitude < 70
end
getgenv().ClickM1 = function(E, l)
	if E and getgenv().BuddhaFarmEnsure then
		getgenv().BuddhaFarmEnsure()
	end
	if not m(E) then
		return
	end
	if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
		if getgenv().UseFruitM1(E) then
			return
		end
	end
	AttackFunction(l and 80 or 30)
end
getgenv().ClickM1Dungeon = function(E, l)
	if E and getgenv().BuddhaFarmEnsure then
		getgenv().BuddhaFarmEnsure()
	end
	if not m(E) then
		return
	end
	if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\121\170\163\156\154\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
		if getgenv().UseFruitM1(E) then
			return
		end
	end
	AttackFunction(l and 80 or 30)
end
getgenv().ClickM1Volcano = function(E, l)
	if E and getgenv().BuddhaFarmEnsure then
		getgenv().BuddhaFarmEnsure()
	end
	if not m(E) then
		return
	end
	if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\128\158\161\161\085\124\164\161\154\162")] and Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\128\158\161\161\085\124\164\161\154\162")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
		if getgenv().UseFruitM1(E) then
			return
		end
	end
	AttackFunction(l and 80 or 30)
end
local m = L:WaitForChild(__MskDecode("\130\164\153\170\161\154\168"))
getgenv().SpamGunDragonStorm = function(E)
	local l, Q = require(m.CombatUtil), t.Character
	local d = Q and (Q:FindFirstChild(__MskDecode("\121\167\150\156\164\163\168\169\164\167\162")))
	if not d or (l:IsGunReloading(d)) then
		return
	end
	l = getupvalues(require(L.Controllers.CombatController).Attack)[9]
	local I, _, o, V, N, y, P =
		debug.getupvalue(l, 15),
		debug.getupvalue(l, 13),
		debug.getupvalue(l, 16),
		debug.getupvalue(l, 17),
		debug.getupvalue(l, 14),
		debug.getupvalue(l, 12),
		debug.getupvalue(l, 18)
	Q = y * _
	d = ((N * _ + y * I) % o * o + Q) % V
	N = math.floor(d / o)
	y = d - N * o
	P = P + (1)
	debug.setupvalue(l, 15, I)
	debug.setupvalue(l, 13, _)
	debug.setupvalue(l, 16, o)
	debug.setupvalue(l, 17, V)
	debug.setupvalue(l, 14, N)
	debug.setupvalue(l, 12, y)
	debug.setupvalue(l, 18, P)
	L.Remotes.Validator2:FireServer(math.floor(d / V * 16777215), P)
	m.Net:FindFirstChild(__MskDecode("\135\122\100\136\157\164\164\169\124\170\163\122\171\154\163\169")):FireServer(E.Position, { E })
end
-- ===== SHOOTGUN AURA (logic bắn gun lấy từ script fast attack, chỉ giữ phần bắn gun) =====
-- Target: mob, ship (Engine), sea beast, leviathan (Leviathan / Tail / Segment). Không bắn người chơi.
do
	local RS = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
	local VIM = game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
	local GuiService = game:GetService(__MskDecode("\124\170\158\136\154\167\171\158\152\154"))
	local lp = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer

	getgenv().ShootGunRange = getgenv().ShootGunRange or 500
	getgenv().ShootGunDelay = getgenv().ShootGunDelay or 0.02

	local function findNetRemote(name)
		local net = RS:FindFirstChild(__MskDecode("\130\164\153\170\161\154\168")) and RS.Modules:FindFirstChild(__MskDecode("\131\154\169"))
		if not net then
			return
		end
		local r = net:FindFirstChild(name)
		if r then
			return r
		end
		for _, v in ipairs(net:GetDescendants()) do
			if v:IsA(__MskDecode("\135\154\162\164\169\154\122\171\154\163\169")) and v.Name == name then
				return v
			end
		end
	end

	-- trả về part để bắn nếu model còn sống, không thì nil
	local function shootPart(m)
		if not m:IsA(__MskDecode("\130\164\153\154\161")) then
			return
		end
		local hum = m:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		if hum then -- mob thường, Terrorshark
			if hum.Health <= 0 then
				return
			end
			return m:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) or m:FindFirstChild(__MskDecode("\125\154\150\153"))
		end
		local hv = m:FindFirstChild(__MskDecode("\125\154\150\161\169\157"))
		if hv and hv:IsA(__MskDecode("\139\150\161\170\154\119\150\168\154")) and hv.Value <= 0 then
			return
		end
		local n = m.Name
		if n:find(__MskDecode("\129\154\171\158\150\169\157\150\163"), 1, true) then -- Leviathan / Leviathan Tail / Leviathan Segment
			if n == __MskDecode("\129\154\171\158\150\169\157\150\163") and m:GetAttribute(__MskDecode("\118\167\162\164\167\154\153")) then
				return
			end
			if n == __MskDecode("\129\154\171\158\150\169\157\150\163\085\137\150\158\161") and not m:GetAttribute(__MskDecode("\125\154\150\161\169\157\122\163\150\151\161\154\153")) then
				return
			end
			return m:FindFirstChild(__MskDecode("\125\158\169\151\164\173\102\102")) or m:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) or m.PrimaryPart
		end
		if m:FindFirstChild(__MskDecode("\122\163\156\158\163\154")) and hv then -- ship
			return m.Engine
		end
		if m:FindFirstChild(__MskDecode("\125\154\150\161\169\157\119\119\124")) then -- sea beast
			return m:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
		end
	end

	-- target gần nhất trong phạm vi shootgun (mặc định 500 studs)
	getgenv().GetShootGunTarget = function(range)
		local char = lp.Character
		local root = char and char:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
		if not root then
			return
		end
		local best, bd = nil, range or getgenv().ShootGunRange
		for _, folder in ipairs({ workspace:FindFirstChild(__MskDecode("\122\163\154\162\158\154\168")), workspace:FindFirstChild(__MskDecode("\136\154\150\119\154\150\168\169\168")) }) do
			if folder then
				for _, m in ipairs(folder:GetChildren()) do
					local part = shootPart(m)
					if part then
						local d = (root.Position - part.Position).Magnitude
						if d < bd then
							best, bd = part, d
						end
					end
				end
			end
		end
		return best
	end

	-- bắn 1 phát: chỉ khi đang cầm Dragonstorm
	getgenv().ShootGunDS = function(part)
		if not part then
			return
		end
		local char = lp.Character
		if not (char and char:FindFirstChild(__MskDecode("\121\167\150\156\164\163\168\169\164\167\162"))) then
			return
		end
		local ev = findNetRemote(__MskDecode("\135\122\100\136\157\164\164\169\124\170\163\122\171\154\163\169"))
		if ev then
			pcall(function()
				ev:FireServer(part.Position, { part })
			end)
		end
		pcall(function()
			VIM:SendMouseButtonEvent(0, 0, 0, true, game, 1)
			VIM:SendMouseButtonEvent(0, 0, 0, false, game, 1)
		end)
	end
end
function ShootM1(E)
	spawn(function()
		if
			not require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.CombatUtil):IsGunReloading(
				t.Character[NameWeapon(__MskDecode("\124\170\163"))]
			)
		then
			if NameWeapon(__MskDecode("\124\170\163")) ~= __MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167") then
				local l =
					getupvalues(require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Controllers.CombatController).Attack)[9]
				local Q, d, I, _, o, V, N =
					debug.getupvalue(l, 15),
					debug.getupvalue(l, 13),
					debug.getupvalue(l, 16),
					debug.getupvalue(l, 17),
					debug.getupvalue(l, 14),
					debug.getupvalue(l, 12),
					debug.getupvalue(l, 18)
				local y = V * d
				local P = ((o * d + V * Q) % I * I + y) % _
				o = math.floor(P / I)
				V = P - o * I
				N = N + (1)
				debug.setupvalue(l, 15, Q)
				debug.setupvalue(l, 13, d)
				debug.setupvalue(l, 16, I)
				debug.setupvalue(l, 17, _)
				debug.setupvalue(l, 14, o)
				debug.setupvalue(l, 12, V)
				debug.setupvalue(l, 18, N)
				game.ReplicatedStorage.Remotes.Validator2:FireServer(math.floor(P / _ * 16777215), N)
				if NameWeapon(__MskDecode("\124\170\163")) == __MskDecode("\120\150\163\163\164\163") then
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
						:FindFirstChild(__MskDecode("\135\122\100\136\157\164\164\169\124\170\163\122\171\154\163\169"))
						:FireServer(unpack({ [1] = E }))
				else
					_ = { [1] = E.HumanoidRootPart.Position, [2] = { [1] = E.HumanoidRootPart } }
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
						:FindFirstChild(__MskDecode("\135\122\100\136\157\164\164\169\124\170\163\122\171\154\163\169"))
						:FireServer(unpack(_))
				end
				task.wait(t.Character[NameWeapon(__MskDecode("\124\170\163"))].Cooldown.Value)
			else
				local l = { [1] = __MskDecode("\137\118\133"), [2] = E.HumanoidRootPart.Position }
				game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Character
					:FindFirstChild(__MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167")).RemoteEvent
					:FireServer(unpack(l))
				task.wait(t.Character[NameWeapon(__MskDecode("\124\170\163"))].Cooldown.Value)
			end
		end
	end)
end
getgenv().SpamGunSkullGuitar = function(E)
	local l, Q = require(m.CombatUtil), t.Character
	local m = Q and (Q:FindFirstChild(__MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167")))
	if not m or (l:IsGunReloading(m)) then
		return
	end
	m.RemoteEvent:FireServer(__MskDecode("\137\118\133"), E.Position)
end
local function m(E, l)
	local Q, d, I, _, o, V, N =
		require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.CombatUtil),
		getgenv().getBladeHits,
		E.Character,
		{ E.Character.HumanoidRootPart },
		1 / 0
	for y, P in d(I, _, l, true) do
		y = Q:GetRigOfHitPart(P)
		if y and (Q:IsVulnerable(y)) then
			local l = (E.Character.HumanoidRootPart.Position - P.Position).Magnitude
			if l < o then
				o, V, N = l, y, P
			end
		end
	end
	if V and N then
		return { V, N }
	end
	return nil
end
function DetectItemPlr(E)
	if t.Character:FindFirstChild(E) or (t.Backpack:FindFirstChild(E)) then
		return true
	end
end
function sizepart(E)
	AttackingMob = E
	if not E or not E.Parent or not E:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
		return
	end
	if t:DistanceFromCharacter(E.HumanoidRootPart.Position) <= 50 then
		local l, Q, d = next, E:GetDescendants()
		for E, E in l, Q, d do
			if (E:IsA(__MskDecode("\133\150\167\169")) or (E:IsA(__MskDecode("\130\154\168\157\133\150\167\169")))) and E.CanCollide then
				E.CanCollide = false
			end
		end
	end
end
local E, l
function DeleteIgnoredMob()
	for Q, Q in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies:GetChildren()) do
		if Q:IsA(__MskDecode("\130\164\153\154\161")) and (Q:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))) then
			Q.Ignored:Destroy()
		end
	end
end
function DetectMob(Q)
	local d, I = 1 / 0
	for _, o in pairs(game.Workspace.Enemies:GetChildren()) do
		if (typeof(Q) == __MskDecode("\169\150\151\161\154") and (table.find(Q, o.Name)) or o.Name == Q) and (IsMobAlive(o)) then
			_ = (
				o.HumanoidRootPart.Position - game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Character.HumanoidRootPart.Position
			).magnitude
			if _ < d then
				d, I = _, o
			end
		end
	end
	return I
end
function CheckNameBoss(Q)
	local d, I, _ = next, game.ReplicatedStorage:GetChildren()
	for o, o in d, I, _ do
		if (typeof(Q) == __MskDecode("\169\150\151\161\154") and (table.find(Q, o.Name)) or o.Name == Q) and (IsMobAlive(o)) then
			return o
		end
	end
	d, _, I = next, game.Workspace.Enemies:GetChildren()
	for o, o in d, _, I do
		if (typeof(Q) == __MskDecode("\169\150\151\161\154") and (table.find(Q, o.Name)) or o.Name == Q) and (IsMobAlive(o)) then
			return o
		end
	end
end
getgenv().TableMobSpawn = {}
spawn(function()
	for Q, Q in pairs(getnilinstances()) do
		if
			(function() if Q:GetAttribute(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154")) and (string.find(Q:GetAttribute(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154")), __MskDecode("\129\171\099"))) then return (Q:GetAttribute(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154")):gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), "")) else return nil end end)()
		then
			table.insert(TableMobSpawn, Q)
		end
	end
	for Q, Q in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154"))._WorldOrigin.EnemySpawns:GetChildren()) do
		if
			(function() if Q:GetAttribute(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154")) and (string.find(Q:GetAttribute(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154")), __MskDecode("\129\171\099"))) then return (Q:GetAttribute(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154")):gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), "")) else return nil end end)()
		then
			table.insert(TableMobSpawn, Q)
		end
	end
end)
function getcenter(Q)
	if string.find(Q, __MskDecode("\129\171\099")) then
		name1 = Q:gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), "")
	end
	local d
	local I = 0
	for _, o in pairs(TableMobSpawn) do
		_ = (function() if string.find(o.Name, __MskDecode("\129\171\099")) then return (o.Name:gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), "")) else return nil end end)()
		if o:IsA(__MskDecode("\133\150\167\169")) and (_ and _ == Q or Q == o.Name or name1 and o.Name == name1) then
			if d == nil then
				d, I = o.Position, I + 1
			else
				d, I = d + o.Position, I + 1
			end
		end
	end
	d = d / (I)
	return CFrame.new(d)
end
function DetectPartMobBring(Q, d, I, _)
	local o, V = {}, (function() if string.find(Q, __MskDecode("\129\171\099")) then return (Q:gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), "")) else return nil end end)()
	for N, y in pairs(TableMobSpawn) do
		N = (function() if string.find(y.Name, __MskDecode("\129\171\099")) then return (y.Name:gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), "")) else return nil end end)()
		if y:IsA(__MskDecode("\133\150\167\169")) and (N and N == Q or Q == y.Name or V and y.Name == V) then
			table.insert(o, y)
		end
	end
	if I then
		Q, V = 1 / 0
		for I, N in next, o, nil do
			I = (d.HumanoidRootPart.Position - N.Position).Magnitude
			if Q > I then
				Q, V = I, N
			end
		end
		return V
	else
		local Q = {}
		for d, d in next, o, nil do
			if (_.Position - d.Position).Magnitude <= 200 then
				table.insert(Q, d)
			end
		end
		if #Q < #o then
			return true
		end
	end
end
function isnetworkowner2(Q)
	local d, I, _ = next, game.Workspace.Characters:GetChildren()
	for o, o in d, I, _ do
		if
			o.Name ~= t.Name
			and (o:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
			and (o.HumanoidRootPart.Position - Q.Position).Magnitude <= 300
		then
			return false
		end
	end
	return true
end
function BringMob(Q)
	if not Settings[__MskDecode("\119\167\158\163\156\085\130\164\151")] then
		return
	end
	if Q and E ~= Q then
		local spawnPart = DetectPartMobBring(Q.Name, Q, true)
		if not spawnPart then
			return
		end
		E = Q
		l = spawnPart.CFrame
		local d = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.Race.Value == __MskDecode("\120\174\151\164\167\156")
			and (t.Character:FindFirstChild(__MskDecode("\135\150\152\154\137\167\150\163\168\155\164\167\162\154\153")))
			and t.Character.RaceTransformed.Value
		if d then
			l = getcenter(Q.Name)
		end
		DeleteIgnoredMob()
	end
	if DaBringMob then
		delay(0.1, function()
			getgenv().DaBringMob = false
		end)
		return
	end
	local d = {}
	if not Q:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
		table.insert(d, Q)
	end
	local I = Settings[__MskDecode("\119\167\158\163\156\085\130\164\151\085\120\164\170\163\169")] or 2
	local _, o = ((I > 2) and 350 or 200)
	if
		game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.Race.Value == __MskDecode("\120\174\151\164\167\156")
		and (t.Character:FindFirstChild(__MskDecode("\135\150\152\154\137\167\150\163\168\155\164\167\162\154\153")))
		and t.Character.RaceTransformed.Value
	then
		_, o = 300, 6
	else
		o = I
	end
	for I, I in pairs(workspace.Enemies:GetChildren()) do
		if
			I ~= Q
			and I.Name == Q.Name
			and not I:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))
			and (IsMobAlive(I))
			and (isnetworkowner2(I.HumanoidRootPart))
		then
			if (I.HumanoidRootPart.Position - l.Position).Magnitude <= _ and #d < o then
				table.insert(d, I)
			end
		end
	end
	if
		l
		and (t.Character.HumanoidRootPart.Position - Q.HumanoidRootPart.Position).Magnitude <= 50
		and (isnetworkowner2(t.Character.HumanoidRootPart))
		and #d >= 2
	then
		for Q, Q in pairs(d) do
			sizepart(Q)
			if not isnetworkowner2(Q.HumanoidRootPart) then
				Q.HumanoidRootPart.CFrame = Q.WorldPivot
				Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Q).Name = __MskDecode("\126\156\163\164\167\154\153")
				task.wait(0.3)
			else
				Q.HumanoidRootPart.CFrame = l * CFrame.new(0, math.random(0, 2), math.random(0, 2))
				task.spawn(function()
					local d = Q.Humanoid.Health
					task.wait(2.2)
					if Q.Humanoid.Health == d and not Q:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
						Q.HumanoidRootPart.CFrame = Q.WorldPivot
						Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Q).Name = __MskDecode("\126\156\163\164\167\154\153")
						task.wait(0.3)
					end
				end)
			end
			getgenv().DaBringMob = true
		end
	end
end
task.wait(1)
SettingFarmMain = Main.CreatePage({ Page_Name = __MskDecode("\136\154\169\169\158\163\156\085\123\150\167\162"), Page_Title = __MskDecode("\136\154\169\169\158\163\156\085\123\150\167\162") })
SettingFarmMainSection = SettingFarmMain.CreateSection(__MskDecode("\136\154\169\169\158\163\156\085\123\150\167\162"))
local Q, d =
	false,
	SettingFarmMainSection.CreateDropdown(
		{
			Title = __MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163"),
			List = { __MskDecode("\130\154\161\154\154"), __MskDecode("\136\172\164\167\153"), __MskDecode("\119\161\164\173\085\123\167\170\158\169") },
			Search = true,
			Selected = false,
			Default = Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] or nil,
		},
		function(I)
			SaveSettings(__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163"), I)
		end
	)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\118\169\169\150\152\160\085\131\164\085\118\163\158\162\150\169\158\164\163\085"), Desc = nil, Default = Settings[__MskDecode("\118\169\169\150\152\160\085\131\164\085\118\163\158\162\150\169\158\164\163\085")] or true },
	function(I)
		SaveSettings(__MskDecode("\118\169\169\150\152\160\085\131\164\085\118\163\158\162\150\169\158\164\163\085"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{
		Title = __MskDecode("\128\158\161\161\085\118\170\167\150\085\132\163\161\174\085\135\150\158\153\085\118\163\153\085\139\164\161\152\150\163\164"),
		Desc = nil,
		Default = Settings[__MskDecode("\128\158\161\161\085\118\170\167\150\085\132\163\161\174\085\135\150\158\153\085\118\163\153\085\139\164\161\152\150\163\164")] or false,
	},
	function(I)
		SaveSettings(__MskDecode("\128\158\161\161\085\118\170\167\150\085\132\163\161\174\085\135\150\158\153\085\118\163\153\085\139\164\161\152\150\163\164"), I)
	end
)
SettingFarmMainSection.CreateSlider(
	{ Title = __MskDecode("\137\158\162\154\085\121\154\161\150\174\085\128\158\161\161"), Min = 0, Max = 5, Default = Settings[__MskDecode("\137\158\162\154\085\121\154\161\150\174\085\128\158\161\161")] or 5, Precise = true },
	function(I)
		SaveSettings(__MskDecode("\137\158\162\154\085\121\154\161\150\174\085\128\158\161\161"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\120\161\158\152\160"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\120\161\158\152\160")] or false },
	function(I)
		if I then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\120\161\158\152\160")] and (task.wait()) do
					local _, _ = pcall(function()
						local o = NameWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169"))
						if o and (t.Character:FindFirstChild(o)) then
							local o = AttackAOE(80, true)
							if not o then
								return
							end
							getgenv().UseFruitM1(o[1][1])
						else
							getgenv().AttackFunctionnhungSuperTrial()
						end
					end)
					if _ then
						print(_)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\120\161\158\152\160"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\128\158\161\161\085\118\170\167\150\085\140\158\169\157\085\121\167\150\156\164\163\136\169\164\167\162"), Desc = nil, Default = Settings[__MskDecode("\128\158\161\161\085\118\170\167\150\085\140\158\169\157\085\121\167\150\156\164\163\136\169\164\167\162")] or false },
	function(I)
		if I and not getgenv().__DSAuraRunning then
			getgenv().__DSAuraRunning = true
			spawn(function()
				while Settings[__MskDecode("\128\158\161\161\085\118\170\167\150\085\140\158\169\157\085\121\167\150\156\164\163\136\169\164\167\162")] and task.wait(getgenv().ShootGunDelay or 0.02) do
					pcall(function()
						-- chỉ chạy khi đang cầm Dragonstorm và có target trong phạm vi shootgun
						if t.Character and t.Character:FindFirstChild(__MskDecode("\121\167\150\156\164\163\168\169\164\167\162")) then
							local part = getgenv().GetShootGunTarget()
							if part then
								getgenv().ShootGunDS(part)
							end
						end
					end)
				end
				getgenv().__DSAuraRunning = false
			end)
		end
		SaveSettings(__MskDecode("\128\158\161\161\085\118\170\167\150\085\140\158\169\157\085\121\167\150\156\164\163\136\169\164\167\162"), I)
	end
)
-- Use Dragonstorm For Sea Event: tu chay logic shoot gun khi farm sea event (khong phu thuoc toggle Kill Aura With DragonStorm)
getgenv().SeaEventDSFarmTick = 0
if not getgenv().__SeaEventDSAuraRunning then
	getgenv().__SeaEventDSAuraRunning = true
	spawn(function()
		while task.wait(getgenv().ShootGunDelay or 0.02) do
			pcall(function()
				-- Kill Aura With DragonStorm dang bat thi no da tu ban roi, khong ban doi
				if
					Settings[__MskDecode("\138\168\154\085\121\167\150\156\164\163\168\169\164\167\162\085\123\164\167\085\136\154\150\085\122\171\154\163\169")]
					and not Settings[__MskDecode("\128\158\161\161\085\118\170\167\150\085\140\158\169\157\085\121\167\150\156\164\163\136\169\164\167\162")]
					and tick() - (getgenv().SeaEventDSFarmTick or 0) < 0.5
					and t.Character
					and t.Character:FindFirstChild(__MskDecode("\121\167\150\156\164\163\168\169\164\167\162"))
				then
					local part = getgenv().GetShootGunTarget()
					if part then
						getgenv().ShootGunDS(part)
					end
				end
			end)
		end
	end)
end
function FFCMatch(m, I)
	for _, _ in pairs(m:GetChildren()) do
		if string.match(_.Name, I) then
			return _
		end
	end
	return nil
end
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\119\170\168\164"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\119\170\168\164")] or true },
	function(m)
		if m then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\119\170\168\164")] and (wait(1)) do
					pcall(function()
						if not FFCMatch(t.Character, __MskDecode("\148\119\170\168\164\129\150\174\154\167\102")) and not t.Character:FindFirstChild(__MskDecode("\125\150\168\119\170\168\164")) then
							CommF:InvokeServer(__MskDecode("\119\170\168\164"))
							task.wait(2)
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\119\170\168\164"), m)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\132\151\168\154\167\171\150\169\158\164\163"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\132\151\168\154\167\171\150\169\158\164\163")] or false },
	function(m)
		if m then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\132\151\168\154\167\171\150\169\158\164\163")] and (wait(1)) do
					pcall(function()
						if not game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Blur.Enabled then
							game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, __MskDecode("\122"), false, game)
							wait()
							game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, __MskDecode("\122"), false, game)
							wait(3)
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\132\151\168\154\167\171\150\169\158\164\163"), m)
	end
)
function TurnOnV4()
	local m = t.Character
	local I, _ = m and (m:FindFirstChild(__MskDecode("\135\150\152\154\122\163\154\167\156\174"))), m and (m:FindFirstChild(__MskDecode("\135\150\152\154\137\167\150\163\168\155\164\167\162\154\153")))
	if not I or I.Value < 1 or not _ or _.Value then
		return
	end
	_ = t.Backpack:FindFirstChild(__MskDecode("\118\172\150\160\154\163\158\163\156")) or (m:FindFirstChild(__MskDecode("\118\172\150\160\154\163\158\163\156")))
	if _ then
		_.RemoteFunction:InvokeServer(true)
	end
end
local m = SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\105"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\105")] or false },
	function(I)
		if I then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\105")] and (task.wait(1)) do
					pcall(TurnOnV4)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\105"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\104"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\104")] or false },
	function(I)
		if I then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\104")] and (task.wait(1)) do
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommE:FireServer(__MskDecode("\118\152\169\158\171\150\169\154\118\151\158\161\158\169\174"))
					wait(2)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\137\170\167\163\085\132\163\085\139\104"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\130\164\151\168"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\130\164\151\168")] or false },
	function(I)
		SaveSettings(__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\130\164\151\168"), I)
	end
)
game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies.DescendantAdded:Connect(function(descendant)
	local flag = Settings[__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\130\164\151\168")] and AttackingMob and AttackingMob.Parent and not Doding

	if flag then
		flag = descendant.Name == __MskDecode("\119\164\153\174\124\174\167\164") or descendant.Name == __MskDecode("\119\164\153\174\133\164\168\158\169\158\164\163") or descendant.Name == __MskDecode("\128\158\119\161\150\168\169\123\158\167\154\136\157\164\167\169")
	end

	if flag and descendant.Parent.Parent == AttackingMob then
		Doding = true
		-- chi Cake Prince: luu boss de toTarget teleport toi boss + (0, -30, 0) trong luc ne; mob khac giu nguyen +200 Y
		getgenv().DodgeCakePrinceMob = (AttackingMob.Name == __MskDecode("\120\150\160\154\085\133\167\158\163\152\154")) and AttackingMob or nil
		ReadyToDodge = true
		local now = tick()

		while true do local __brk = false repeat 
			wait()
			if not (not descendant or not descendant.Parent or tick() - now > 14) then
				break
			end
			__brk = true break
		until true if __brk then break end end

		if tick() - now < 2 then
			wait(0.5)
		end

		Doding = false
		ReadyToDodge = false
		getgenv().DodgeCakePrinceMob = nil
	end
end)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\142\085\158\155\085\161\164\172\085\157\154\150\161\169\157"), Desc = nil, Default = Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\142")] or false },
	function(I)
		SaveSettings(__MskDecode("\137\154\161\154\165\164\167\169\085\142"), I)
	end
)
SettingFarmMainSection.CreateSlider(
	{ Title = __MskDecode("\090\085\125\154\150\161\169\157\085\133\161\150\174\154\167"), Min = 0, Max = 100, Default = Settings[__MskDecode("\090\085\125\154\150\161\169\157\085\133\161\150\174\154\167")] or 40, Precise = true },
	function(I)
		SaveSettings(__MskDecode("\090\085\125\154\150\161\169\157\085\133\161\150\174\154\167"), I)
	end
)
SettingFarmMainSection.CreateSlider(
	{
		Title = __MskDecode("\121\158\168\169\150\163\152\154\085\137\154\161\154\165\164\167\169\085\142"),
		Min = 0,
		Max = 10000,
		Default = Settings[__MskDecode("\121\158\168\169\150\163\152\154\085\137\154\161\154\165\164\167\169\085\142")] or 800,
		Precise = true,
	},
	function(I)
		SaveSettings(__MskDecode("\121\158\168\169\150\163\152\154\085\137\154\161\154\165\164\167\169\085\142"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\137\172\154\154\163\085\136\150\155\154\085\158\155\085\157\150\171\154\085\126\169\154\162\168"), Desc = nil, Default = Settings[__MskDecode("\137\172\154\154\163\085\136\150\155\154\085\158\155\085\157\150\171\154\085\126\169\154\162\168")] or false },
	function(I)
		if I then
			spawn(function()
				while Settings[__MskDecode("\137\172\154\154\163\085\136\150\155\154\085\158\155\085\157\150\171\154\085\126\169\154\162\168")] and (wait(0.25)) do
					pcall(function()
						if CheckNameBoss(__MskDecode("\121\150\167\160\151\154\150\167\153")) and Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")] then
							return
						end
						if DetectItemPlr(__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")) and Settings[__MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153")] then
							return
						end
						if
							(DetectItemPlr(__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")) or (DetectItemPlr(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154"))))
							and Settings[__MskDecode("\137\172\154\154\163\085\136\150\155\154\085\158\155\085\157\150\171\154\085\126\169\154\162\168")]
						then
							if game.PlaceId == getgenv().CheckPlaceId2 then
								toTarget(CFrame.new(-385.250916, 73.0458984, 297.388397))
							else
								toTarget(CFrame.new(-12463, 374, -7523))
							end
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\137\172\154\154\163\085\136\150\155\154\085\158\155\085\157\150\171\154\085\126\169\154\162\168"), I)
	end
)
SettingFarmMainSection.CreateSlider(
	{ Title = __MskDecode("\137\158\162\154\085\125\164\165\085\136\154\167\171\154\167"), Min = 0, Max = 60, Default = Settings[__MskDecode("\137\158\162\154\085\125\164\165\085\136\154\167\171\154\167")] or 10, Precise = true },
	function(I)
		SaveSettings(__MskDecode("\137\158\162\154\085\125\164\165\085\136\154\167\171\154\167"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\138\168\154\085\133\164\167\169\150\161\085\137\154\161\154\165\164\167\169"), Desc = nil, Default = Settings[__MskDecode("\138\168\154\085\133\164\167\169\150\161\085\137\154\161\154\165\164\167\169")] or false },
	function(I)
		SaveSettings(__MskDecode("\138\168\154\085\133\164\167\169\150\161\085\137\154\161\154\165\164\167\169"), I)
	end
)
SettingFarmMainSection.CreateSlider(
	{ Title = __MskDecode("\119\167\158\163\156\085\130\164\151\085\120\164\170\163\169"), Min = 2, Max = 6, Default = Settings[__MskDecode("\119\167\158\163\156\085\130\164\151\085\120\164\170\163\169")] or 2, Precise = true },
	function(I)
		SaveSettings(__MskDecode("\119\167\158\163\156\085\130\164\151\085\120\164\170\163\169"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\119\167\158\163\156\085\130\164\151"), Desc = nil, Default = Settings[__MskDecode("\119\167\158\163\156\085\130\164\151")] or true },
	function(I)
		SaveSettings(__MskDecode("\119\167\158\163\156\085\130\164\151"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\135\154\168\154\169\085\137\154\161\154\165\164\167\169\085\144\085\119\154\169\150\085\146"), Desc = nil, Default = Settings[__MskDecode("\135\154\168\154\169\085\137\154\161\154\165\164\167\169")] or false },
	function(I)
		SaveSettings(__MskDecode("\135\154\168\154\169\085\137\154\161\154\165\164\167\169"), I)
	end
)
SettingFarmMainSection.CreateToggle(
	{ Title = __MskDecode("\138\168\154\085\136\170\151\162\150\167\158\163\154\085\137\154\161\154\165\164\167\169"), Desc = nil, Default = Settings[__MskDecode("\138\168\154\085\136\170\151\162\150\167\158\163\154\085\137\154\161\154\165\164\167\169")] or false },
	function(I)
		SaveSettings(__MskDecode("\138\168\154\085\136\170\151\162\150\167\158\163\154\085\137\154\161\154\165\164\167\169"), I)
	end
)
SettingFarmMainSection.CreateSlider(
	{ Title = __MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085"), Min = 0, Max = 1000, Default = Settings[__MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085")] or 300, Precise = true },
	function(I)
		SaveSettings(__MskDecode("\136\165\154\154\153\085\137\172\154\154\163\085"), I)
	end
)
SettingFarmMainSection.CreateLabel({
	Title = "Recommended: 350. If you\226\128\153re farming spots close to each other, use a higher speed",
})
SettingSkillMain =
	Main.CreatePage({ Page_Name = __MskDecode("\125\164\161\153\085\150\163\153\085\136\154\161\154\152\169\085\136\160\158\161\161"), Page_Title = __MskDecode("\136\154\169\169\158\163\156\085\125\164\161\153\085\150\163\153\085\136\154\161\154\152\169\085\136\160\158\161\161") })
SelectSkillsSection = SettingSkillMain.CreateSection(__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168"))
local function I(_, o)
	local V, N = __MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. _, {}
	for y, y in ipairs(o) do
		N[y] = false
	end
	EnsureAllTrueDefaults(V, o)
	_ = PrepareMultiSelectList(N, Settings[V], true)
	SelectSkillsSection.CreateDropdown(
		{ Title = V, List = _, Search = true, Selected = true, Default = Settings[V] or nil },
		function(_, o)
			SaveSettings(V, _, o)
		end
	)
end
I(__MskDecode("\130\154\161\154\154"), { __MskDecode("\143"), __MskDecode("\141"), __MskDecode("\120") })
I(__MskDecode("\136\172\164\167\153"), { __MskDecode("\143"), __MskDecode("\141") })
I(__MskDecode("\124\170\163"), { __MskDecode("\143"), __MskDecode("\141") })
I(__MskDecode("\119\161\164\173\085\123\167\170\158\169"), { __MskDecode("\143"), __MskDecode("\141"), __MskDecode("\120"), __MskDecode("\139"), __MskDecode("\123") })
HoldSkillsSection = SettingSkillMain.CreateSection(__MskDecode("\125\164\161\153\085\136\160\158\161\161\168"))
local function _(o, V)
	local N = {}
	for y, y in ipairs(V) do
		N[y] = {
			Title = y,
			KeyName = y,
			Min = 0,
			Max = 5,
			Default = Settings[__MskDecode("\136\160\158\161\161\085") .. y .. __MskDecode("\085") .. o] or 0.5,
			Precise = true,
		}
	end
	HoldSkillsSection.CreateDropdown({ Title = __MskDecode("\136\154\169\085\121\154\161\150\174\085") .. o, List = N, Slider = true }, function(V, V)
		if V and V.KeyName then
			SaveSettings(__MskDecode("\136\160\158\161\161\085") .. V.KeyName .. __MskDecode("\085") .. o, V.Default)
		end
	end)
end
HoldSkillsSection.CreateToggle(
	{ Title = __MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153"), Desc = nil, Default = Settings[__MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153")] or false },
	function(o)
		SaveSettings(__MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153"), o)
	end
)
_(__MskDecode("\130\154\161\154\154"), { __MskDecode("\143"), __MskDecode("\141"), __MskDecode("\120") })
_(__MskDecode("\136\172\164\167\153"), { __MskDecode("\143"), __MskDecode("\141") })
_(__MskDecode("\124\170\163"), { __MskDecode("\143"), __MskDecode("\141") })
_(__MskDecode("\119\161\164\173\085\123\167\170\158\169"), { __MskDecode("\143"), __MskDecode("\141"), __MskDecode("\120"), __MskDecode("\139"), __MskDecode("\123") })
-- ===== USE BUDDHA WITH FARMING =====
-- Phat V1: workspace.Characters.<ten>["Body Colors"] co tat ca mau = New Yeller (255,255,0)
-- Phat V2: "Body Colors" bien mat + xuat hien "FakeHead"
-- V1/V2 -> farm nhu cu. Chua phai -> dung fly, trang bi Buddha-Buddha, bam Z, cho thanh cong -> delay 0.6 -> farm
do
	local Players = game:GetService(__MskDecode("\133\161\150\174\154\167\168"))
	local VIM = game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
	local BUDDHA = __MskDecode("\119\170\153\153\157\150\098\119\170\153\153\157\150")
	local KEY = __MskDecode("\138\168\154\085\119\170\153\153\157\150\085\172\158\169\157\085\155\150\167\162\158\163\156")
	local running, retryAt = false, 0

	local function charModel()
		local p = Players.LocalPlayer
		local chars = workspace:FindFirstChild(__MskDecode("\120\157\150\167\150\152\169\154\167\168"))
		return (chars and chars:FindFirstChild(p.Name)) or p.Character
	end

	local function isYellow(c)
		return typeof(c) == __MskDecode("\120\164\161\164\167\104")
			and math.floor(c.R * 255 + 0.5) == 255
			and math.floor(c.G * 255 + 0.5) == 255
			and math.floor(c.B * 255 + 0.5) == 0
	end

	-- tra ve "V1" / "V2" / nil (chua bat phat)
	local function buddhaState()
		local ch = charModel()
		if not ch then
			return nil
		end
		local bc = ch:FindFirstChild(__MskDecode("\119\164\153\174\085\120\164\161\164\167\168"))
		if bc then
			local ok, yellow = pcall(function()
				return isYellow(bc.HeadColor3)
					and isYellow(bc.TorsoColor3)
					and isYellow(bc.LeftArmColor3)
					and isYellow(bc.RightArmColor3)
					and isYellow(bc.LeftLegColor3)
					and isYellow(bc.RightLegColor3)
			end)
			return (ok and yellow) and __MskDecode("\139\102") or nil
		end
		return ch:FindFirstChild(__MskDecode("\123\150\160\154\125\154\150\153")) and __MskDecode("\139\103") or nil
	end

	-- ten fruit dang co (Backpack hoac dang cam), nil neu khong co fruit
	getgenv().BuddhaCurrentFruit = function()
		local p = Players.LocalPlayer
		for _, holder in ipairs({ p.Character, p:FindFirstChild(__MskDecode("\119\150\152\160\165\150\152\160")) }) do
			if holder then
				for _, tool in ipairs(holder:GetChildren()) do
					if tool:IsA(__MskDecode("\137\164\164\161")) and tool.ToolTip == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						return tool.Name
					end
				end
			end
		end
		return nil
	end

	local function equipBuddha()
		local p = Players.LocalPlayer
		local ch = p.Character
		local hum = ch and ch:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		if not hum or hum.Health <= 0 or hum.Sit then
			return false
		end
		if ch:FindFirstChild(BUDDHA) then
			return true
		end
		local bp = p:FindFirstChild(__MskDecode("\119\150\152\160\165\150\152\160"))
		local tool = bp and bp:FindFirstChild(BUDDHA)
		if tool then
			hum:EquipTool(tool)
			return true
		end
		return false
	end

	local function pressZ()
		VIM:SendKeyEvent(true, __MskDecode("\143"), false, game)
		task.wait(0.1)
		VIM:SendKeyEvent(false, __MskDecode("\143"), false, game)
	end

	-- goi truoc khi danh mob (ClickM1...). Chi fly (khong danh mob) thi khong bi goi nen khong kich hoat.
	getgenv().BuddhaFarmEnsure = function()
		if running or not Settings[KEY] or getgenv().Sky3Climbing or tick() < retryAt then
			return
		end
		if buddhaState() then
			return -- da la Phat V1 hoac V2 -> farm nhu cu
		end
		local ch = Players.LocalPlayer.Character
		local hum = ch and ch:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		if not hum or hum.Health <= 0 then
			return
		end
		running = true
		pcall(function()
			pcall(function()
				TweenManager.CancelCurrent() -- dung fly truoc khi bat phat
			end)
			local ok = false
			for _ = 1, 6 do
				if not Settings[KEY] then
					break
				end
				equipBuddha()
				task.wait(0.25)
				pressZ()
				local t0 = tick()
				while tick() - t0 < 1.2 do
					if buddhaState() then -- V1 (mau vang) hoac V2 (mat Body Colors + co FakeHead)
						ok = true
						break
					end
					task.wait(0.1)
				end
				if ok then
					break
				end
			end
			if ok then
				task.wait(0.6) -- delay 0.6 roi farm binh thuong
			else
				retryAt = tick() + 5 -- that bai: nghi 5s roi thu lai, khong chan farm mai
			end
		end)
		running = false
	end
end
FarmMain = Main.CreatePage({ Page_Name = __MskDecode("\123\150\167\162\158\163\156"), Page_Title = __MskDecode("\123\150\167\162\158\163\156") })
SettingAutoFarmSection = FarmMain.CreateSection(__MskDecode("\136\154\169\169\158\163\156\085\123\150\167\162"))
SettingAutoFarmSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162"),
		List = { __MskDecode("\129\154\171\154\161\085\123\150\167\162"), __MskDecode("\123\150\167\162\085\119\164\163\154\168"), __MskDecode("\123\150\167\162\085\128\150\169\150\160\170\167\158"), __MskDecode("\123\150\167\162\085\137\174\167\150\163\169\085\164\155\085\169\157\154\085\136\160\158\154\168"), __MskDecode("\118\170\167\150\085\123\150\167\162") },
		Search = false,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162")] or nil,
	},
	function(o)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162"), o)
	end
)
SettingAutoFarmSection.CreateSlider(
	{
		Title = __MskDecode("\121\158\168\169\150\163\152\154\085\123\150\167\162\085\118\170\167\150"),
		Min = 0,
		Max = 1000,
		Default = Settings[__MskDecode("\121\158\168\169\150\163\152\154\085\123\150\167\162\085\118\170\167\150")] or 300,
		Precise = true,
	},
	function(o)
		SaveSettings(__MskDecode("\121\158\168\169\150\163\152\154\085\123\150\167\162\085\118\170\167\150"), o)
	end
)
SettingAutoFarmSection.CreateToggle(
	{ Title = __MskDecode("\126\156\163\164\167\154\085\118\169\169\150\152\160\085\128\150\169\150\160\170\167\158"), Desc = nil, Default = Settings[__MskDecode("\126\156\163\164\167\154\085\118\169\169\150\152\160\085\128\150\169\150\160\170\167\158")] or false },
	function(o)
		SaveSettings(__MskDecode("\126\156\163\164\167\154\085\118\169\169\150\152\160\085\128\150\169\150\160\170\167\158"), o)
	end
)
SettingAutoFarmSection.CreateToggle(
	{ Title = __MskDecode("\125\164\165\085\123\158\163\153\085\128\150\169\150\160\170\167\158"), Desc = nil, Default = Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\128\150\169\150\160\170\167\158")] or false },
	function(o)
		SaveSettings(__MskDecode("\125\164\165\085\123\158\163\153\085\128\150\169\150\160\170\167\158"), o)
	end
)
SettingAutoFarmSection.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\134\170\154\168\169\085\144\128\150\169\150\160\170\167\158\100\119\164\163\154\100\137\174\167\150\163\169\146"),
		Desc = nil,
		Default = Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\144\128\150\169\150\160\170\167\158\100\119\164\163\154\100\137\174\167\150\163\169\146")] or false,
	},
	function(o)
		SaveSettings(__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\144\128\150\169\150\160\170\167\158\100\119\164\163\154\100\137\174\167\150\163\169\146"), o)
	end
)
local o = SettingAutoFarmSection.CreateToggle(
	{ Title = __MskDecode("\136\169\150\167\169\085\123\150\167\162"), Desc = nil, Default = Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")] or false },
	function(V)
		SaveSettings(__MskDecode("\136\169\150\167\169\085\123\150\167\162"), V)
	end
)
getgenv().BuddhaFarmToggle = SettingAutoFarmSection.CreateToggle(
	{ Title = __MskDecode("\138\168\154\085\119\170\153\153\157\150\085\172\158\169\157\085\155\150\167\162\158\163\156"), Desc = nil, Default = Settings[__MskDecode("\138\168\154\085\119\170\153\153\157\150\085\172\158\169\157\085\155\150\167\162\158\163\156")] or false },
	function(V)
		SaveSettings(__MskDecode("\138\168\154\085\119\170\153\153\157\150\085\172\158\169\157\085\155\150\167\162\158\163\156"), V)
		if not V then
			return
		end
		task.spawn(function()
			local p = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer
			local t0 = tick()
			while tick() - t0 < 10 and not (p.Character and p:FindFirstChild(__MskDecode("\119\150\152\160\165\150\152\160"))) do
				task.wait(0.2)
			end
			task.wait(1)
			local fruit = getgenv().BuddhaCurrentFruit()
			if fruit ~= __MskDecode("\119\170\153\153\157\150\098\119\170\153\153\157\150") then
				A.CreateNoti({
					Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"),
					Desc = fruit and (__MskDecode("\133\161\150\174\154\167\085\158\168\085\170\168\158\163\156\085\155\167\170\158\169\085") .. fruit .. __MskDecode("\097\085\163\164\169\085\119\170\153\153\157\150"))
						or __MskDecode("\133\161\150\174\154\167\085\157\150\168\085\163\164\085\155\167\170\158\169\085\154\166\170\158\165\165\154\153\097\085\163\164\169\085\119\170\153\153\157\150"),
					ShowTime = 5,
				})
				SaveSettings(__MskDecode("\138\168\154\085\119\170\153\153\157\150\085\172\158\169\157\085\155\150\167\162\158\163\156"), false)
				pcall(function()
					getgenv().BuddhaFarmToggle.SetStage(false)
				end)
			end
		end)
	end
)
MasteryFarmSection = FarmMain.CreateSection(__MskDecode("\130\150\168\169\154\167\174\085\123\150\167\162"))
MasteryFarmSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162\085\130\150\168\169\154\167\174"),
		List = { __MskDecode("\119\161\164\173\085\123\167\170\158\169"), __MskDecode("\124\170\163") },
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162\085\130\150\168\169\154\167\174")] or nil,
	},
	function(V)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162\085\130\150\168\169\154\167\174"), V)
	end
)
MasteryFarmSection.CreateSlider(
	{ Title = __MskDecode("\125\154\150\161\169\157\085\090"), Min = 0, Max = 100, Default = Settings[__MskDecode("\125\154\150\161\169\157\085\090")] or 40, Precise = true },
	function(V)
		SaveSettings(__MskDecode("\125\154\150\161\169\157\085\090"), V)
	end
)
MasteryFarmSection.CreateToggle(
	{ Title = __MskDecode("\123\150\167\162\085\130\150\168\169\154\167\174"), Desc = nil, Default = Settings[__MskDecode("\123\150\167\162\085\130\150\168\169\154\167\174")] or false },
	function(V)
		SaveSettings(__MskDecode("\123\150\167\162\085\130\150\168\169\154\167\174"), V)
		if V and not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\136\169\150\167\169\085\123\150\167\162\085\133\161\175"), ShowTime = 5 })
		end
	end
)
FarmingMaterialSection = FarmMain.CreateSection(__MskDecode("\123\150\167\162\158\163\156\085\130\150\169\154\167\158\150\161"))
FarmingMaterialSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161"),
		List = TableMaterials,
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161")] or nil,
	},
	function(V)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161"), V)
	end
)
FarmingMaterialSection.CreateToggle(
	{ Title = __MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161"), Desc = nil, Default = Settings[__MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161")] or false },
	function(V)
		SaveSettings(__MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161"), V)
		if V and not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\136\169\150\167\169\085\123\150\167\162\085\133\161\175"), ShowTime = 5 })
		end
	end
)
local V, N, y, P, e, Y =
	{ __MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169"), __MskDecode("\137\167\150\158\163\154\154\168"), __MskDecode("\130\150\167\158\163\154\134\170\154\168\169"), __MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169") },
	{},
	{ __MskDecode("\119\150\160\158\163\156\085\136\169\150\155\155"), __MskDecode("\125\154\150\153\085\119\150\160\154\167"), __MskDecode("\120\150\160\154\085\124\170\150\167\153"), __MskDecode("\120\164\164\160\158\154\085\120\167\150\155\169\154\167") },
	{ __MskDecode("\120\164\152\164\150\085\140\150\167\167\158\164\167"), __MskDecode("\120\157\164\152\164\161\150\169\154\085\119\150\167\085\119\150\169\169\161\154\167"), __MskDecode("\120\150\163\153\174\085\135\154\151\154\161"), __MskDecode("\136\172\154\154\169\085\137\157\158\154\155") },
	{ __MskDecode("\135\154\151\164\167\163\085\136\160\154\161\154\169\164\163"), __MskDecode("\121\154\162\164\163\158\152\085\136\164\170\161"), __MskDecode("\129\158\171\158\163\156\085\143\164\162\151\158\154"), __MskDecode("\133\164\168\154\168\168\154\153\085\130\170\162\162\174") },
	{ __MskDecode("\126\168\161\154\085\120\157\150\162\165\158\164\163"), __MskDecode("\136\154\167\165\154\163\169\085\125\170\163\169\154\167"), __MskDecode("\136\160\170\161\161\085\136\161\150\174\154\167"), __MskDecode("\136\170\163\098\160\158\168\168\154\153\085\140\150\167\167\158\164\167") }
getgenv().NameMobQuest = ""
getgenv().NameQuest = ""
getgenv().IDQuest = 0
getgenv().questpoint = {}
local H = require(game.ReplicatedStorage.Quests)
local function B()
	local Z, C = t.Data.Level.Value, 0
	if Z >= 1450 and game.PlaceId == getgenv().CheckPlaceId2 then
		getgenv().NameMobQuest = __MskDecode("\140\150\169\154\167\085\123\158\156\157\169\154\167")
		getgenv().NameQuest = __MskDecode("\123\164\167\156\164\169\169\154\163\134\170\154\168\169")
		getgenv().IDQuest = 2
	elseif Z >= 700 and game.PlaceId == getgenv().CheckPlaceId3 then
		getgenv().NameMobQuest = __MskDecode("\124\150\161\161\154\174\085\120\150\165\169\150\158\163")
		getgenv().NameQuest = __MskDecode("\123\164\170\163\169\150\158\163\134\170\154\168\169")
		getgenv().IDQuest = 2
	else
		for J, F in pairs(H) do
			for q, c in pairs(F) do
				if not table.find(V, J) then
					local F = c.LevelReq
					for D, r in pairs(c.Task) do
						if Z >= F and F >= C and r > 1 then
							getgenv().NameMobQuest = D
							getgenv().NameQuest = J
							getgenv().IDQuest = q
							C = F
						end
					end
				end
			end
		end
	end
end
function CountQuest()
	local Z = {}
	for C, C in pairs(H) do
		for J, J in pairs(C) do
			for F, q in pairs(J.Task) do
				if F == getgenv().mobv then
					for J, J in pairs(C) do
						if J.LevelReq <= t.Data.Level.Value and J.Name ~= __MskDecode("\137\164\172\163\085\135\150\158\153") then
							for C, F in pairs(J.Task) do
								if F > 1 then
									table.insert(Z, C)
								end
							end
						end
					end
				end
			end
		end
	end
	return Z
end
local Z = require(game.ReplicatedStorage:WaitForChild(__MskDecode("\124\170\158\153\154\130\164\153\170\161\154")))
function DontQuest()
	return Z.Data and Z.Data.QuestData ~= nil
end
function GetNameDoubleQuest()
	if DontQuest() then
		for C, J in next, Z.Data.QuestData.Task, nil do
			return C
		end
	end
end
function DoubleQuest()
	wait(0.5)
	B()
	local B = {}
	if DontQuest() and GetNameDoubleQuest() == getgenv().NameMobQuest and #CountQuest() >= 2 then
		for C, J in pairs(H) do
			for F, F in pairs(J) do
				for q in pairs(F.Task) do
					if tostring(q) == getgenv().mobv then
						for F, q in pairs(J) do
							for J, c in pairs(q.Task) do
								if J ~= getgenv().mobv and c > 1 then
									B.Name = J
									B.NameQuest = C
									B.ID = F
									return B
								end
							end
						end
					end
				end
			end
		end
	else
		B.Name = getgenv().NameMobQuest
		B.NameQuest = getgenv().NameQuest
		B.ID = getgenv().IDQuest
	end
	return B
end
function CFrameQuest()
	local B = {}
	for C, J in next, H, nil do
		if C ~= __MskDecode("\130\150\167\158\163\154\134\170\154\168\169") then
			for F, F in next, J, nil do
				B[F.LevelReq] = C
			end
		end
	end
	getgenv().questpoint = {}
	for C, J in next, Z.Data.NPCList, nil do
		for F, q in next, J.Levels, nil do
			F = B[q]
			if C.Parent.Name ~= __MskDecode("\130\150\167\158\163\154\085\129\154\150\153\154\167") and F and not getgenv().questpoint[F] then
				getgenv().questpoint[F] = CFrame.new(J.Position)
			end
		end
	end
	getgenv().questpoint.SkyExp1Quest = CFrame.new(-7857.28516, 5544.34033, -382.321503)
end
local function B(C)
	local J = Z.Data.QuestData
	local F, q, c = J and (next(J.Task)), 0, {}
	for D, r in pairs(Z.Data.NPCList) do
		if not table.find(V, r.InternalQuestName) then
			for V, n in pairs(r.Levels) do
				D = H[r.InternalQuestName][V]
				if D then
					local u, W = next(D.Task)
					if W and W > 1 and n <= C and n >= q then
						c = {
							Level = n,
							Name = r.NPCName,
							QuestName = r.InternalQuestName,
							Pos = r.Position,
							Id = V,
							Mob = u,
						}
						if F == u and V > 1 then
							J = H[r.InternalQuestName][V - 1]
							if J and J.Task then
								for H, C in pairs(J.Task) do
									if H ~= F and C > 1 then
										c.Mob = H
										c.Id = V - 1
										break
									end
								end
							end
						end
						q = n
					end
				end
			end
		end
	end
	return c
end

TakeQuestLevel = function()
	local V = B(t.Data.Level.Value)
	if getgenv().DebugFarmLevel then
		print((__MskDecode("\144\137\150\160\154\134\170\154\168\169\129\154\171\154\161\146\085\129\154\171\154\161\114\090\168\085\123\164\170\163\153\114\090\168\085\133\164\168\114\090\168\085\130\164\151\114\090\168\085\134\170\154\168\169\131\150\162\154\114\090\168")):format(
			tostring(t.Data.Level.Value),
			tostring(V ~= nil),
			tostring(V and V.Pos),
			tostring(V and V.Mob),
			tostring(V and V.QuestName)
		))
	end
	if not V or not V.Pos then
		return
	end
	local H, B, C =
		typeof(V.Pos) == __MskDecode("\120\123\167\150\162\154") and V.Pos.Position or V.Pos,
		t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))),
		t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153")))
	if not B or not C then
		return
	end
	if (H - B.Position).Magnitude <= 8 and C.Health > 0 then
		wait(2)
		CommF:InvokeServer(__MskDecode("\136\169\150\167\169\134\170\154\168\169"), tostring(V.QuestName), V.Id)
	else
		toTarget(CFrame.new(H) * CFrame.new(0, 4, 2), true)
	end
end

GetLevelQuestMob = function()
	local ok, info = pcall(B, t.Data.Level.Value)
	if ok and info and info.Mob then
		return info.Mob
	end
end

-- FIX: doc ten mob cua quest DANG CAM.
-- 1) doc chinh xac tu GuideModule QuestData
-- 2) khong co thi quet text UI quest, doi chieu voi Task key cua toan bo quest (lay ten dai nhat de tranh nham "Pirate" / "Swan Pirate")
local _questMobCache = { text = nil, mob = nil }
function GetCurrentQuestMob()
	local exact = GetNameDoubleQuest()
	if exact then
		return exact
	end
	local text = GetQuestText():lower()
	if text == "" then
		return nil
	end
	if _questMobCache.text == text then
		return _questMobCache.mob
	end
	local best
	for _, quest in pairs(H) do
		if type(quest) == __MskDecode("\169\150\151\161\154") then
			for _, data in pairs(quest) do
				if type(data) == __MskDecode("\169\150\151\161\154") and type(data.Task) == __MskDecode("\169\150\151\161\154") then
					for mobName, count in pairs(data.Task) do
						if
							type(mobName) == __MskDecode("\168\169\167\158\163\156")
							and count > 1
							and text:find(mobName:lower(), 1, true)
							and (not best or #mobName > #best)
						then
							best = mobName
						end
					end
				end
			end
		end
	end
	_questMobCache.text, _questMobCache.mob = text, best
	return best
end

function DetectPartSpawnMob(V, H)
	local function B(C)
		return C:gsub(__MskDecode("\085\090\165\116\129\171\090\099\116\085\090\153\096\090\165\116"), "")
	end
	local C = string.find(V, __MskDecode("\129\171\099")) and (B(V)) or V
	for J, F in pairs(TableMobSpawn) do
		if F:IsA(__MskDecode("\133\150\167\169")) then
			J = string.find(F.Name, __MskDecode("\129\171\099")) and (B(F.Name)) or F.Name
			if (J == V or J == C) and (not H or not F:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))) then
				return F
			end
		end
	end
	for J, F in pairs(workspace._WorldOrigin.EnemySpawns:GetChildren()) do
		if F:IsA(__MskDecode("\133\150\167\169")) then
			J = string.find(F.Name, __MskDecode("\129\171\099")) and (B(F.Name)) or F.Name
			if (J == V or J == C) and (not H or not F:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))) then
				table.insert(TableMobSpawn, F)
				return F
			end
		end
	end
	for J, F in pairs(getnilinstances()) do
		if F:IsA(__MskDecode("\133\150\167\169")) then
			J = string.find(F.Name, __MskDecode("\129\171\099")) and (B(F.Name)) or F.Name
			if (J == V or J == C) and (not H or not F:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))) then
				table.insert(TableMobSpawn, F)
				return F
			end
		end
	end
	return nil
end
function DeleteIgnoredMobSpawn()
	for V, V in pairs(TableMobSpawn) do
		if V:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
			V.Ignored:Destroy()
		end
	end
end
function DetectNameTablePart(V)
	for H, H in next, V, nil do
		if not table.find(N, H) then
			return H
		end
	end
end
function TeleportSpawnMob(V)
	if typeof(V) == __MskDecode("\169\150\151\161\154") then
		if #N >= #V then
			N = {}
			return
		end
		local H = DetectPartSpawnMob(DetectNameTablePart(V))
		if H then
			toTarget(H.CFrame * CFrame.new(0, 60, 0))
			wait(0.5)
		end
	else
		wait(0.5)
		local H = DetectPartSpawnMob(V, true)
		if H then
			if (H.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100 or (DetectMob(V)) then
				Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), H).Name = __MskDecode("\126\156\163\164\167\154\153")
			end
			toTarget(H.CFrame * CFrame.new(0, 60, 0))
		else
			DeleteIgnoredMobSpawn()
		end
	end
end
function QuestBoneAndkatakuri(V, H)
	local B = getgenv().questpoint[V]
	if not B then
		CFrameQuest()
		task.wait(1.5)
		B = getgenv().questpoint[V]
		if not B then
			return
		end
	end
	local C, J =
		t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))),
		t.Character and (t.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153")))
	if not C or not J then
		return
	end
	if (B.Position - C.Position).Magnitude <= 8 then
		if J.Health > 0 then
			CommF:InvokeServer(__MskDecode("\136\169\150\167\169\134\170\154\168\169"), V, H)
			task.wait(0.5)
		end
	else
		toTarget(B * CFrame.new(0, 4, 2), true)
	end
end
local V = { __MskDecode("\120\164\163\169\167\164\161\098\120\164\163\169\167\164\161"), __MskDecode("\119\170\153\153\157\150\098\119\170\153\153\157\150"), __MskDecode("\121\158\150\162\164\163\153\098\121\158\150\162\164\163\153"), __MskDecode("\123\150\161\152\164\163\098\123\150\161\152\164\163") }
local function H(B, C)
	local J = t.PlayerGui.Main.Skills[B]:FindFirstChild(C)
	if not J then
		return false
	end
	return J:IsA(__MskDecode("\123\167\150\162\154")) and J.Title.TextColor3 == Color3.new(1, 1, 1) and J.Cooldown.Size == UDim2.new(0, 0, 1, -1)
		or J.Cooldown.Size == UDim2.new(1, 0, 1, -1)
end
local function B(C)
	if H(C, __MskDecode("\143")) then
		local H = game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
		H:SendKeyEvent(true, __MskDecode("\143"), false, game)
		H:SendKeyEvent(false, __MskDecode("\143"), false, game)
	end
end
local function H(C)
	local J = t.PlayerGui.Main.Skills[C.Name]
	if not J then
		return nil
	end
	for F, F in ipairs(J:GetChildren()) do
		if
			F:IsA(__MskDecode("\123\167\150\162\154"))
			and F.Name ~= __MskDecode("\137\154\162\165\161\150\169\154")
			and (F.Name ~= __MskDecode("\143") or F.Name == __MskDecode("\143") and not table.find(V, C.Name))
			and Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. C.ToolTip]
			and Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. C.ToolTip][F.Name]
			and (
				F.Title.TextColor3 == Color3.new(1, 1, 1) and F.Cooldown.Size == UDim2.new(0, 0, 1, -1)
				or F.Cooldown.Size == UDim2.new(1, 0, 1, -1)
			)
		then
			return F.Name
		end
	end
end
function UsedualFlock()
	equiptool(NameWeapon(Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] or __MskDecode("\130\154\161\154\154")))
end
function FarmMastery(V)
	if not V or not V:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153")) or not V:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
		return
	end
	getgenv().AimPos = V.HumanoidRootPart.CFrame
	if not Settings[__MskDecode("\123\150\167\162\085\130\150\168\169\154\167\174")] then
		UsedualFlock()
		return
	end
	if V.Humanoid.Health / V.Humanoid.MaxHealth > (Settings[__MskDecode("\125\154\150\161\169\157\085\090")] or 100) / 100 then
		UsedualFlock()
		return
	end
	local C = Settings[__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162\085\130\150\168\169\154\167\174")]
	local J, F = NameWeapon(C), NameWeapon(C, true)
	if not J or not F then
		return
	end
	if C == __MskDecode("\124\170\163") and (t.Character:FindFirstChild(J)) then
		ShootM1(V)
	end
	equiptool(J)
	if J == __MskDecode("\120\164\163\169\167\164\161\098\120\164\163\169\167\164\161") then
		C = workspace._WorldOrigin:FindFirstChild(__MskDecode("\124\161\164\151\154"))
		if not C or t:DistanceFromCharacter(C.Position) > C.AB.CurveSize0 / 1.75 then
			B(J)
			return
		end
	elseif J == __MskDecode("\119\170\153\153\157\150\098\119\170\153\153\157\150") then
		if not t.Character.HumanoidRootPart:FindFirstChild(__MskDecode("\119\170\153\153\157\150")) then
			B(J)
			return
		end
	elseif J == __MskDecode("\121\158\150\162\164\163\153\098\121\158\150\162\164\163\153") then
		if not t.Character:FindFirstChild(__MskDecode("\121\158\150\162\164\163\153\119\164\153\174")) then
			B(J)
			return
		end
	elseif J == __MskDecode("\123\150\161\152\164\163\098\123\150\161\152\164\163") then
		if not t.Character:FindFirstChild(__MskDecode("\123\150\161\152\164\163\140\158\163\156\168")) then
			B(J)
			return
		end
	end
	C = H(F)
	if C then
		V, J = Settings[__MskDecode("\136\160\158\161\161\085") .. C .. __MskDecode("\085") .. F.ToolTip] or 0.5, game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
		J:SendKeyEvent(true, C, false, game)
		if Settings[__MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153")] then
			task.wait(0.05)
		else
			task.wait(V)
		end
		J:SendKeyEvent(false, C, false, game)
	end
end
getgenv().StackFarm = true
getgenv().StackFarmOther = true
StackFarm = getgenv().StackFarm
StackFarmOther = getgenv().StackFarmOther
function DetectMobAura()
	local V, H = typeof(Settings[__MskDecode("\121\158\168\169\150\163\152\154\085\123\150\167\162\085\118\170\167\150")]) ~= __MskDecode("\163\170\162\151\154\167") and (tonumber(Settings[__MskDecode("\121\158\168\169\150\163\152\154\085\123\150\167\162\085\118\170\167\150")]))
		or Settings[__MskDecode("\121\158\168\169\150\163\152\154\085\123\150\167\162\085\118\170\167\150")]
		or 300
	for B, C in pairs(game.Workspace.Enemies:GetChildren()) do
		if IsMobAlive(C) then
			B = (
				C.HumanoidRootPart.Position - game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Character.HumanoidRootPart.Position
			).magnitude
			if B < V then
				V, H = B, C.Name
			end
		end
	end
	return H
end
getgenv().StackFarm = true
getgenv().YPosFruit = 20
function CheckCDSkillTransformation(V, H)
	local B, C, J = next, game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Skills[V.Name]:GetChildren()
	for F, F in B, C, J do
		if F:IsA(__MskDecode("\123\167\150\162\154")) then
			if
				F.Name ~= __MskDecode("\137\154\162\165\161\150\169\154")
					and not string.find(F.Title.Text, __MskDecode("\137\167\150\163\168\155\164\167\162\150\169\158\164\163"))
					and H[F.Name]
					and F.Title.TextColor3 == Color3.new(1, 1, 1)
					and F.Cooldown.Size == UDim2.new(0, 0, 1, -1)
				or F.Cooldown.Size == UDim2.new(1, 0, 1, -1)
			then
				return F, Settings[__MskDecode("\136\160\158\161\161\085") .. F.Name .. __MskDecode("\085") .. V.ToolTip]
			end
		end
	end
end
function AutoAllSkill(V)
	local V, H, B, C, J =
		NameWeapon(__MskDecode("\130\154\161\154\154"), true) or false,
		NameWeapon(__MskDecode("\136\172\164\167\153"), true) or false,
		NameWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169"), true) or false,
		NameWeapon(__MskDecode("\124\170\163"), true) or false,
		game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Skills
	if V and not J:FindFirstChild(V.Name) then
		equiptool(V.Name)
		return
	end
	if H and not J:FindFirstChild(H.Name) then
		equiptool(H.Name)
		return
	end
	if B and not J:FindFirstChild(B.Name) then
		equiptool(B.Name)
		return
	end
	if C and not J:FindFirstChild(C.Name) then
		equiptool(C.Name)
		return
	end
	J = (function() if V and (CheckCDSkillTransformation(V, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. V.ToolTip])) then return (CheckCDSkillTransformation(V, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. V.ToolTip])) else return (function() if H and (CheckCDSkillTransformation(H, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. H.ToolTip])) then return (CheckCDSkillTransformation(H, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. H.ToolTip])) else return (function() if C and (CheckCDSkillTransformation(C, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. C.ToolTip])) then return (CheckCDSkillTransformation(C, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. C.ToolTip])) else return (function() if B and (CheckCDSkillTransformation(B, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. B.ToolTip])) then return (CheckCDSkillTransformation(B, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. B.ToolTip])) else return nil end end)() end end)() end end)() end end)()
	if J then
		B = J.Parent.Name
		equiptool(B)
		if t.Character:FindFirstChild(B) then
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, J.Name, false, game)
			if Settings[__MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153")] then
				task.wait(0.05)
			else
				task.wait(HoldDelay(J.Name, B))
			end
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, J.Name, false, game)
		end
	end
end
local V, H =
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):WaitForChild(__MskDecode("\126\169\154\162\135\154\165\161\158\152\150\169\158\164\163\136\154\167\171\158\152\154"))),
	require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):WaitForChild(__MskDecode("\126\169\154\162\120\164\163\155\158\156")))
local function B()
	local C, J = {}, require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):WaitForChild(__MskDecode("\126\169\154\162\135\154\165\161\158\152\150\169\158\164\163\136\154\167\171\158\152\154"))).KEYS
	for F, F in V:GetItems(J.QUANTITY) do
		if F.Value and F.Value > 0 then
			local q, c = pcall(function()
				return H.match(F.ItemId):unwrap()
			end)
			if q and c and c.Display then
				local H, q = c.Display.Category, c.Index and c.Index.StorageKey
				local D, r =
					(function() if H == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then return q or c.Display.Name or __MskDecode("\126\169\154\162\126\153\148") .. F.ItemId else return c.Display.Name or q or __MskDecode("\126\169\154\162\126\153\148") .. F.ItemId end end)(),
					V:ReadItem(J.MASTERY, F.ItemId, F.NetworkedUID) or 0
				table.insert(
					C,
					{ Name = D, Type = H, Count = F.Value, Mastery = r, ItemId = F.ItemId, UID = F.NetworkedUID }
				)
			end
		end
	end
	return C
end
do
	local V
	local H = 0
	function CheckItemInventory(C)
		if not V or tick() - H > 1 then
			V = {}
			for J, J in B() do
				V[J.Name] = true
			end
			H = tick()
		end
		return V[C] == true
	end
end
function DetectModelDestroyTyrant()
	local V, H, C =
		next,
		(workspace.Map:FindFirstChild(__MskDecode("\137\158\160\158\132\170\169\165\164\168\169")) and (workspace.Map.TikiOutpost.IslandModel:FindFirstChild(
			__MskDecode("\122\150\156\161\154\119\164\168\168\118\167\154\163\150"),
			true
		))):GetChildren()
	for J, J in V, H, C do
		if J.Name == __MskDecode("\137\167\154\154") and not J:GetAttribute(__MskDecode("\118\161\167\154\150\153\174\121\154\168\169\167\164\174\154\153\120\161\158\154\163\169")) then
			return J
		end
	end
end
(function()
	local V = __MskDecode("\118\119\120\121\122\123\124\125\126\127\128\129\130\131\132\133\134\135\136\137\138\139\140\141\142\143\150\151\152\153\154\155\156\157\158\159\160\161\162\163\164\165\166\167\168\169\170\171\172\173\174\175\101\102\103\104\105\106\107\108\109\110\096\100")
	return {
		encode = function(H)
			return (H:gsub(__MskDecode("\099"), function(C)
				local J, F = C:byte(), ""
				for C = 8, 1, -1 do
					F = F .. (J % 2 ^ C - J % 2 ^ (C - 1) > 0 and __MskDecode("\102") or __MskDecode("\101"))
				end
				return F
			end) .. __MskDecode("\101\101\101\101")):gsub(__MskDecode("\090\153\090\153\090\153\116\090\153\116\090\153\116\090\153\116"), function(C)
				if #C < 6 then
					return ""
				end
				local J = 0
				for F = 1, 6, 1 do
					J = J + (C:sub(F, F) == __MskDecode("\102") and 2 ^ (6 - F) or 0)
				end
				return V:sub(J + 1, J + 1)
			end) .. ({ "", __MskDecode("\114\114"), __MskDecode("\114") })[#H % 3 + 1]
		end,
		decode = function(H)
			return string
				.gsub(H, __MskDecode("\144\147") .. V .. __MskDecode("\114\146"), "")
				:gsub(__MskDecode("\099"), function(H)
					if H == __MskDecode("\114") then
						return ""
					end
					local C, J = V:find(H) - 1, ""
					for V = 6, 1, -1 do
						J = J .. (C % 2 ^ V - C % 2 ^ (V - 1) > 0 and __MskDecode("\102") or __MskDecode("\101"))
					end
					return J
				end)
				:gsub(__MskDecode("\090\153\090\153\090\153\116\090\153\116\090\153\116\090\153\116\090\153\116\090\153\116"), function(V)
					if #V ~= 8 then
						return ""
					end
					local H = 0
					for C = 1, 8, 1 do
						H = H + (V:sub(C, C) == __MskDecode("\102") and 2 ^ (8 - C) or 0)
					end
					return string.char(H)
				end)
		end,
	}
end)()
local V = __MskDecode("\157\169\169\165\168\111\100\100\167\150\172\099\151\150\163\150\163\150\098\157\170\151\099\173\174\175\100\150\165\158")
local function H(C, J)
	local J
	local F, F = pcall(function()
		J =
			ExploitReq({ Url = (__MskDecode("\090\168\100\153\150\169\150\100\167\154\152\154\163\169\116\163\150\162\154\114\090\168\091\161\158\162\158\169\114\090\168")):format(V, C, 100):gsub(__MskDecode("\085"), __MskDecode("\090\090\103\101")), Method = __MskDecode("\124\122\137") })
	end)
	if F then
		return false
	end
	return J.Body
end
local V
function SpecialHop(C)
	if getgenv().Key and #getgenv().Key == 32 then
		return
	end
	if V and tick() - V < 5 then
		return
	end
	local J, F = {}, H(C, 700)
	if not F then
		return
	end
	Servers = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONDecode(F)
	for H, q in next, Servers.data, nil do
		if q and q.name == C then
			table.insert(J, H)
		end
	end
	V = tick()
	if #J > 0 then
		F = {}
		for V, V in next, Servers.data, nil do
			if V and V.name == C then
				local H, C, J, q, q = V.jobid, V.Players, V.placeid, f()
				H = (function() if string.find(H, __MskDecode("\119\150\163\150\163\150\120\150\169")) then return (q(H)) else return H end end)()
				if
					H
					and H ~= game.JobId
					and not table.find(F, H)
					and not CheckIsplayingRaid()
					and not Settings[H]
					and (C and C < game.Players.MaxPlayers or not V.Players)
					and (J and game.PlaceId == J or not J)
				then
					table.insert(F, H)
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), tostring(H))
					SaveSettings(tostring(H), true)
					getgenv().limit_type(__MskDecode("\152\161\154\150\167\118\161\161"))
				end
			end
		end
	end
end
function FarmMethod()
	local f, V, H = Settings[__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162")]
	local C, J = 9999, 2
	if f == __MskDecode("\123\150\167\162\085\128\150\169\150\160\170\167\158") then
		C, V, H = 2275, y, __MskDecode("\120\150\160\154\134\170\154\168\169\103")
	elseif f == __MskDecode("\123\150\167\162\085\119\164\163\154\168") then
		C, V, H = 2050, e, __MskDecode("\125\150\170\163\169\154\153\134\170\154\168\169\103")
	elseif f == __MskDecode("\123\150\167\162\085\137\174\167\150\163\169\085\164\155\085\169\157\154\085\136\160\158\154\168") then
		C, V, H = 2575, Y, __MskDecode("\137\158\160\158\134\170\154\168\169\104")
	else
		V = ((f == __MskDecode("\118\170\167\150\085\123\150\167\162") and (DetectMobAura())) and { DetectMobAura() } or V)
	end
	if Settings[__MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161")] then
		V = NameMaterials[Settings[__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161")]]
		if not NameWorldMaterials[Settings[__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161")]][game.PlaceId] then
			f = NameWorldMaterials[Settings[__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161")]][getgenv().CheckPlaceId2]
				or NameWorldMaterials[Settings[__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161")]][getgenv().CheckPlaceId3]
				or NameWorldMaterials[Settings[__MskDecode("\136\154\161\154\152\169\085\130\150\169\154\167\158\150\161")]][getgenv().CheckPlaceId]
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(f)
			return
		end
	end
	if V == nil and HasQuest() then
		-- FIX: dang co quest -> farm DUNG mob trong quest cho toi khi hoan thanh, len level cung khong doi quest/mob
		f = GetCurrentQuestMob()
		if not f then
			-- chua doc duoc ten mob tu quest (UI chua kip load) -> doi, khong farm bay mob theo level
			task.wait(0.2)
			return
		end
	else
		f = V or (GetNameDoubleQuest()) or (GetLevelQuestMob and GetLevelQuestMob()) or ""
	end
	if getgenv().DebugFarmLevel then
		print((__MskDecode("\144\123\150\167\162\130\154\169\157\164\153\146\085\125\150\168\134\170\154\168\169\114\090\168\085\155\114\090\168")):format(tostring(HasQuest()), tostring(f)))
	end
	if not HasQuest() and typeof(f) == __MskDecode("\168\169\167\158\163\156") then
		TakeQuestLevel()
	else
		if
			Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\144\128\150\169\150\160\170\167\158\100\119\164\163\154\100\137\174\167\150\163\169\146")]
			and t.Data.Level.Value >= C
			and not HasQuest()
		then
			QuestBoneAndkatakuri(H, J)
			return
		end
		if not Settings[__MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161")] and Settings[__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162")] == __MskDecode("\123\150\167\162\085\137\174\167\150\163\169\085\164\155\085\169\157\154\085\136\160\158\154\168") then
			if CheckNameBoss(__MskDecode("\137\174\167\150\163\169\085\164\155\085\169\157\154\085\136\160\158\154\168")) then
				V = CheckNameBoss(__MskDecode("\137\174\167\150\163\169\085\164\155\085\169\157\154\085\136\160\158\154\168"))
				repeat
					task.wait()
					sizepart(V)
					if
						game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible
						and (Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\134\170\154\168\169")] or Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\121\167\150\152\164\085\134\170\154\168\169")])
					then
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					elseif Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
					UsedualFlock()
					ClickM1(V)
				until not IsMobAlive(V) or not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")] or not StackFarm
				return
			else
				local V = workspace:FindFirstChild(__MskDecode("\130\150\165"), true)
					and (workspace.Map:FindFirstChild(__MskDecode("\137\158\160\158\132\170\169\165\164\168\169"), true))
					and (workspace.Map.TikiOutpost:FindFirstChild(__MskDecode("\126\168\161\150\163\153\130\164\153\154\161"), true))
				if V then
					local Y, H, C, J =
						V:FindFirstChild(__MskDecode("\122\174\154\102"), true),
						V:FindFirstChild(__MskDecode("\122\174\154\103"), true),
						V:FindFirstChild(__MskDecode("\122\174\154\104"), true),
						V:FindFirstChild(__MskDecode("\122\174\154\105"), true)
					if
						Y
						and H
						and C
						and J
						and Y.Transparency == 0
						and H.Transparency == 0
						and C.Transparency == 0
						and J.Transparency == 0
					then
						local V = DetectModelDestroyTyrant()
						if V then
							if t:DistanceFromCharacter(V.WorldPivot.Position) > 10 then
								toTarget(V.WorldPivot)
							elseif CheckItemInventory(__MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167")) then
								if not NameWeapon(__MskDecode("\124\170\163")) or NameWeapon(__MskDecode("\124\170\163")) ~= __MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167") then
									game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
										:InvokeServer(unpack({ [1] = __MskDecode("\129\164\150\153\126\169\154\162"), [2] = __MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167") }))
								else
									equiptool(NameWeapon(__MskDecode("\124\170\163")))
									getgenv().ClickWorldPos(V.WorldPivot.Position)
								end
							else
								getgenv().AimPos = V.WorldPivot
								AutoAllSkill()
							end
						end
						return
					end
				end
			end
		end
		if
			not Settings[__MskDecode("\123\150\167\162\085\130\150\169\154\167\158\150\161")]
			and Settings[__MskDecode("\136\154\161\154\152\169\085\130\154\169\157\164\153\085\123\150\167\162")] == __MskDecode("\123\150\167\162\085\128\150\169\150\160\170\167\158")
			and not Settings[__MskDecode("\126\156\163\164\167\154\085\118\169\169\150\152\160\085\128\150\169\150\160\170\167\158")]
		then
			if CheckNameBoss(__MskDecode("\120\150\160\154\085\133\167\158\163\152\154")) then
				local V = CheckNameBoss(__MskDecode("\120\150\160\154\085\133\167\158\163\152\154"))

				-- ===== THÊM: bay tới cổng -> delay 1.5s -> check Y > 4000 mới farm boss, chưa thì bay lại cổng =====
				local mirror = workspace.Map:FindFirstChild(__MskDecode("\120\150\160\154\129\164\150\155"))
					and workspace.Map.CakeLoaf:FindFirstChild(__MskDecode("\119\158\156\130\158\167\167\164\167"))
					and workspace.Map.CakeLoaf.BigMirror:FindFirstChild(__MskDecode("\130\150\158\163"))
				local root = t.Character and t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))

				if mirror and root and root.Position.Y <= 4000 then
					repeat
						-- bay tới cổng
						repeat
							task.wait()
							root = t.Character and t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
							if not root then
								break
							end
							toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0)) -- toTarget tự bay tới cổng như cũ
						until (mirror.Position - root.Position).Magnitude <= 20
							or root.Position.Y > 4000
							or not IsMobAlive(V)
							or not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")]
							or not StackFarm
						task.wait(1.5) -- delay sau khi tới cổng
						root = t.Character and t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
					-- check sau delay: Y chưa > 4000 thì lặp lại bay vào cổng
					until not root
						or root.Position.Y > 4000
						or not IsMobAlive(V)
						or not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")]
						or not StackFarm
				end
				-- ===== HẾT PHẦN THÊM =====

				repeat
					task.wait()
					sizepart(V)
					if
						game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible
						and (Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\134\170\154\168\169")] or Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\121\167\150\152\164\085\134\170\154\168\169")])
					then
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					elseif Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
					UsedualFlock()
					ClickM1(V)
				until not IsMobAlive(V) or not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")] or not StackFarm
				return
			else
				spawn(function()
					if Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\128\150\169\150\160\170\167\158")] then
						SpecialHop(__MskDecode("\120\150\160\154\085\133\167\158\163\152\154"))
					end
				end)
			end
		end
		local V = DetectMob(f)
		if not V then
			if typeof(f) == __MskDecode("\169\150\151\161\154") then
				if #N >= #f then
					N = {}
					return
				end
				local Y = DetectNameTablePart(f)
				local H = DetectPartSpawnMob(Y)
				if H then
					table.insert(N, Y)
					repeat
						task.wait()
						toTarget(H.CFrame * CFrame.new(0, 60, 0))
					until (H.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(f))
						or not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")]
						or not StackFarm
					wait(1)
				end
			else
				local Y = DetectPartSpawnMob(f, true)
				if Y then
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
					repeat
						task.wait()
						toTarget(Y.CFrame * CFrame.new(0, 60, 0))
					until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(f))
						or not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")]
						or not StackFarm
					wait(1)
				else
					DeleteIgnoredMobSpawn()
				end
			end
		else
			repeat
				task.wait()
				sizepart(V)
				BringMob(V)
				FarmMastery(V)
				ClickM1(V)
				if
					game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible
					and (Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\134\170\154\168\169")] or Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\121\167\150\152\164\085\134\170\154\168\169")])
				then
					toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				elseif Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
					toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit, 0))
				else
					toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
			until not IsMobAlive(V) or not Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")] or not StackFarm
			if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
				getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
			end
		end
	end
end
spawn(function()
	while task.wait() do
		local f, f = pcall(function()
			if Settings[__MskDecode("\136\169\150\167\169\085\123\150\167\162")] and StackFarm then
				FarmMethod()
			end
		end)
		if f then
			print(f)
		end
	end
end)
stackFarmMain = Main.CreatePage({ Page_Name = __MskDecode("\136\169\150\152\160\085\123\150\167\162\158\163\156"), Page_Title = __MskDecode("\136\169\150\152\160\085\123\150\167\162\158\163\156") })
AutoWorldSection = stackFarmMain.CreateSection(__MskDecode("\118\170\169\164\085\140\164\167\161\153"))
AutoWorldSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153"), f)
	end
)
AutoWorldSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\137\157\158\167\153\085\140\164\167\161\153"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\137\157\158\167\153\085\140\164\167\161\153")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\170\169\164\085\137\157\158\167\153\085\140\164\167\161\153"), f)
	end
)
getgenv().GetTime = nil
NotiGetTime = true
function timeToSeconds(f)
	local V, Y, H = f:match(__MskDecode("\147\093\090\153\096\094\111\093\090\153\096\094\111\093\090\153\096\094\089"))
	if not V then
		Y, H = f:match(__MskDecode("\147\093\090\153\096\094\111\093\090\153\096\094\089"))
		V = 0
	end
	return tonumber(V) * 3600 + tonumber(Y) * 60 + tonumber(H)
end
function secondsToTime(f)
	local V, Y, H = math.floor(f / 3600), math.floor(f % 3600 / 60), f % 60
	return string.format(__MskDecode("\090\153\111\090\101\103\153\111\090\101\103\153"), V, Y, H)
end
function DetectPresent()
	for f, f in t.Backpack:GetChildren() do
		if string.find(f.Name, __MskDecode("\125\164\161\158\153\150\174\085\124\158\155\169")) then
			return f
		end
	end
	for f, f in t.Character:GetChildren() do
		if string.find(f.Name, __MskDecode("\125\164\161\158\153\150\174\085\124\158\155\169")) then
			return f
		end
	end
end
function DetectPresentStore()
	for f, f in t.Backpack:GetChildren() do
		if string.find(f.Name, __MskDecode("\125\164\161\158\153\150\174\085\124\158\155\169")) and not f:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
			return f
		end
	end
	for f, f in t.Character:GetChildren() do
		if string.find(f.Name, __MskDecode("\125\164\161\158\153\150\174\085\124\158\155\169")) and not f:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
			return f
		end
	end
end
function GetCountDownTime()
	if not getgenv().GetTime and not game.workspace:FindFirstChild(__MskDecode("\120\164\170\163\169\153\164\172\163")) then
		return __MskDecode("\124\164\085\124\154\169\085\137\158\162\154")
	end
	if workspace:FindFirstChild(__MskDecode("\120\164\170\163\169\153\164\172\163")) and (workspace.Countdown.SurfaceGui.TextLabel.Text:find(__MskDecode("\136\137\118\135\137"))) then
		return 0
	end
	local f = workspace:FindFirstChild(__MskDecode("\120\164\170\163\169\153\164\172\163")) and workspace.Countdown.SurfaceGui.TextLabel.Text
		or (secondsToTime(getgenv().GetTime))
	if tonumber(f:split(__MskDecode("\111"))[1]) == 0 then
		return tonumber(f:split(__MskDecode("\111"))[2])
	else
		return 55
	end
end
function getGift()
	if not workspace._WorldOrigin:FindFirstChild(__MskDecode("\133\167\154\168\154\163\169")) then
		return
	end
	for f, f in pairs(workspace._WorldOrigin:GetChildren()) do
		if
			f.Name == __MskDecode("\133\167\154\168\154\163\169")
			and (f:FindFirstChild(__MskDecode("\125\158\156\157\161\158\156\157\169")))
			and (f:FindFirstChild(__MskDecode("\119\164\173")))
			and (f.Box:FindFirstChild(__MskDecode("\133\167\164\173\158\162\158\169\174\133\167\164\162\165\169")))
		then
			return f
		end
	end
end
StackDevilFruitSection = stackFarmMain.CreateSection(__MskDecode("\121\154\171\158\161\085\123\167\170\158\169"))
StackDevilFruitSection.CreateToggle(
	{
		Title = "Collect Chest When Server Spawn\10God's Chalice or Fist of Darkness",
		Desc = nil,
		Default = Settings[__MskDecode("\120\164\161\161\154\152\169\085\120\157\154\168\169\085\140\157\154\163\085\136\154\167\171\154\167\085\136\165\150\172\163\085\124\164\153\092\168\085\120\157\150\161\158\152\154\085\164\167\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")] or false,
	},
	function(f)
		SaveSettings(__MskDecode("\120\164\161\161\154\152\169\085\120\157\154\168\169\085\140\157\154\163\085\136\154\167\171\154\167\085\136\165\150\172\163\085\124\164\153\092\168\085\120\157\150\161\158\152\154\085\164\167\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168"), f)
	end
)
StackDevilFruitSection.CreateToggle(
	{ Title = __MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169"), Desc = nil, Default = Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169")] or false },
	function(f)
		SaveSettings(__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169"), f)
	end
)
StackDevilFruitSection.CreateToggle(
	{
		Title = __MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146"),
		Desc = nil,
		Default = Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146")] or false,
	},
	function(f)
		SaveSettings(__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146"), f)
	end
)
EventGameSection = stackFarmMain.CreateSection(__MskDecode("\122\171\154\163\169\085\124\150\162\154"))
EventGameSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174"), f)
	end
)
EventGameSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153"), f)
	end
)
BossRipIndraSection = stackFarmMain.CreateSection(__MskDecode("\119\164\168\168\085\135\158\165\085\126\163\153\167\150"))
BossRipIndraSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167"), f)
	end
)
BossRipIndraSection.CreateToggle(
	{
		Title = __MskDecode("\125\164\165\085\136\154\167\171\154\167\085\122\161\158\169\154\085\125\170\163\169\154\167\087"),
		Desc = __MskDecode("\125\164\165\085\158\155\085\170\085\157\150\171\154\085\124\164\153\085\152\157\150\161\158\152\154\085\150\163\153\085\169\154\161\154\165\164\167\169\085\158\163\085\168\150\155\154\175\164\163\154"),
		Default = Settings[__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\122\161\158\169\154\085\125\170\163\169\154\167")] or false,
	},
	function(f)
		SaveSettings(__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\122\161\158\169\154\085\125\170\163\169\154\167"), f)
	end
)
BossRipIndraSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158"), f)
	end
)
BossRipIndraSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150"), f)
	end
)
BossRipIndraSection.CreateToggle(
	{ Title = __MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150"), Desc = nil, Default = Settings[__MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150"), f)
	end
)
BossSoulReaperSection = stackFarmMain.CreateSection(__MskDecode("\119\164\168\168\085\136\164\170\161\085\135\154\150\165\154\167"))
BossSoulReaperSection.CreateToggle(
	{ Title = __MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167"), Desc = nil, Default = Settings[__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167"), f)
	end
)
BossSoulReaperSection.CreateToggle(
	{ Title = __MskDecode("\136\170\162\162\164\163\085\136\164\170\161\085\135\154\150\165\154\167"), Desc = nil, Default = Settings[__MskDecode("\136\170\162\162\164\163\085\136\164\170\161\085\135\154\150\165\154\167")] or false },
	function(f)
		if f and not Settings[__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167\085\133\161\175"), ShowTime = 5 })
		end
		SaveSettings(__MskDecode("\136\170\162\162\164\163\085\136\164\170\161\085\135\154\150\165\154\167"), f)
	end
)
BossDoughKingSection = stackFarmMain.CreateSection(__MskDecode("\119\164\168\168\085\121\164\170\156\157\085\128\158\163\156"))
BossDoughKingSection.CreateToggle(
	{ Title = __MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156"), Desc = nil, Default = Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156"), f)
	end
)
BossDoughKingSection.CreateToggle(
	{ Title = __MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156"), Desc = nil, Default = Settings[__MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156")] or false },
	function(f)
		if f and not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156\085\133\161\175"), ShowTime = 5 })
		end
		if f then
			spawn(function()
				while Settings[__MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156")] and (task.wait()) do
					if DetectItemPlr(__MskDecode("\136\172\154\154\169\085\120\157\150\161\158\152\154")) then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\120\150\160\154\133\167\158\163\152\154\136\165\150\172\163\154\167"))
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156"), f)
	end
)
BossDoughKingSection.CreateToggle(
	{ Title = __MskDecode("\125\164\165\085\123\158\163\153\085\121\164\170\156\157\085\128\158\163\156"), Desc = nil, Default = Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\121\164\170\156\157\085\128\158\163\156")] or false },
	function(f)
		if f and not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156\085\133\161\175"), ShowTime = 5 })
		end
		SaveSettings(__MskDecode("\125\164\165\085\123\158\163\153\085\121\164\170\156\157\085\128\158\163\156"), f)
	end
)
BossDarkbeardSection = stackFarmMain.CreateSection(__MskDecode("\119\164\168\168\085\121\150\167\160\151\154\150\167\153"))
BossDarkbeardSection.CreateToggle(
	{ Title = __MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153"), Desc = nil, Default = Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")] or false },
	function(f)
		SaveSettings(__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153"), f)
	end
)
BossDarkbeardSection.CreateToggle(
	{ Title = __MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153"), Desc = nil, Default = Settings[__MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153")] or false },
	function(f)
		if f and not Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153\085\133\161\175"), ShowTime = 5 })
		end
		SaveSettings(__MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153"), f)
	end
)
BossDarkbeardSection.CreateToggle(
	{ Title = __MskDecode("\125\164\165\085\123\158\163\153\085\121\150\167\160\151\154\150\167\153"), Desc = nil, Default = Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\121\150\167\160\151\154\150\167\153")] or false },
	function(f)
		if f and not Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153\085\133\161\175"), ShowTime = 5 })
		end
		SaveSettings(__MskDecode("\125\164\165\085\123\158\163\153\085\121\150\167\160\151\154\150\167\153"), f)
	end
)
function GetPathFruit()
	local f, V, Y = next, game.Workspace:GetChildren()
	for H, H in f, V, Y do
		if (H:IsA(__MskDecode("\137\164\164\161")) or (H:IsA(__MskDecode("\130\164\153\154\161")))) and (string.find(H.Name, __MskDecode("\123\167\170\158\169"))) and (H:FindFirstChild(__MskDecode("\125\150\163\153\161\154"))) then
			return H
		end
	end
end
function GetPirateRaid(f)
	for V, V in ipairs(((function() if f then return game.ReplicatedStorage else return game.workspace.Enemies end end)()):GetChildren()) do
		if
			V:IsA(__MskDecode("\130\164\153\154\161"))
			and V.Name ~= __MskDecode("\132\163\158\103")
			and not string.find(V.Name, __MskDecode("\119\164\168\168"))
			and not string.find(V.Name, __MskDecode("\123\167\158\154\163\153"))
			and not string.find(V.Name, __MskDecode("\140\167\150\158\169\157"))
			and V.Name ~= __MskDecode("\167\158\165\148\158\163\153\167\150\085\137\167\170\154\085\123\164\167\162")
			and (IsMobAlive(V))
			and (V.HumanoidRootPart.Position - Vector3.new(-5543, 313, -2964)).magnitude < 1000
		then
			return V
		end
	end
end
function DetectButtons()
	local f, V, Y = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].Summoner.Circle:GetChildren()
	for H, H in f, V, Y do
		if H:IsA(__MskDecode("\133\150\167\169")) and H.Part.BrickColor.Name ~= __MskDecode("\129\158\162\154\085\156\167\154\154\163") then
			return H
		end
	end
end
local f = { __MskDecode("\140\158\163\169\154\167\085\136\160\174"), __MskDecode("\133\170\167\154\085\135\154\153"), __MskDecode("\136\163\164\172\085\140\157\158\169\154") }
function IsMisisngLegHaki(V)
	V = V and {}
	local Y
	for H, H in pairs(CommF:InvokeServer(__MskDecode("\156\154\169\120\164\161\164\167\168"))) do
		if table.find(f, H.HiddenName) and not H.Unlocked then
			if V then
				table.insert(V, H.HiddenName)
			else
				Y = (function() if not Y then return H.HiddenName else return Y .. __MskDecode("\097\085") .. H.HiddenName end end)()
			end
		end
	end
	if V then
		return V
	end
	return Y
end
function TouchPadHaki()
	local f = DetectButtons()
	if f then
		if f.BrickColor.Name == __MskDecode("\125\164\169\085\165\158\163\160") then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
				:FindFirstChild(__MskDecode("\135\123\100\123\167\170\158\169\120\170\168\169\164\162\158\175\154\167\135\123"))
				:InvokeServer(unpack({ [1] = { StorageName = __MskDecode("\140\158\163\169\154\167\085\136\160\174"), Type = __MskDecode("\118\170\167\150\136\160\158\163"), Context = __MskDecode("\122\166\170\158\165") } }))
			toTarget(f.CFrame)
			wait(2)
		elseif f.BrickColor.Name == __MskDecode("\135\154\150\161\161\174\085\167\154\153") then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
				:FindFirstChild(__MskDecode("\135\123\100\123\167\170\158\169\120\170\168\169\164\162\158\175\154\167\135\123"))
				:InvokeServer(unpack({ [1] = { StorageName = __MskDecode("\133\170\167\154\085\135\154\153"), Type = __MskDecode("\118\170\167\150\136\160\158\163"), Context = __MskDecode("\122\166\170\158\165") } }))
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\150\152\169\158\171\150\169\154\120\164\161\164\167"), __MskDecode("\133\170\167\154\085\135\154\153"))
			toTarget(f.CFrame)
			wait(2)
		elseif f.BrickColor.Name == __MskDecode("\132\174\168\169\154\167") then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
				:FindFirstChild(__MskDecode("\135\123\100\123\167\170\158\169\120\170\168\169\164\162\158\175\154\167\135\123"))
				:InvokeServer(unpack({ [1] = { StorageName = __MskDecode("\136\163\164\172\085\140\157\158\169\154"), Type = __MskDecode("\118\170\167\150\136\160\158\163"), Context = __MskDecode("\122\166\170\158\165") } }))
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\150\152\169\158\171\150\169\154\120\164\161\164\167"), __MskDecode("\136\163\164\172\085\140\157\158\169\154"))
			toTarget(f.CFrame)
			wait(2)
		end
	end
end
getgenv().CheckCountItem = function(f, V)
	local Y, H, C = next, B()
	for J, J in Y, H, C do
		if J.Name == f and J.Count and J.Count >= V then
			return true
		end
	end
	return false
end
function getbackpack()
	mybackpack = {}
	local f, V, Y = next, game.Players.LocalPlayer.Backpack:GetChildren()
	for H, H in f, V, Y do
		if H:IsA(__MskDecode("\137\164\164\161")) and (table.find(whitelistedfruit, H.Name)) then
			table.insert(mybackpack, H.Name)
		end
	end
	f, Y, V = next, game.Players.LocalPlayer.Character:GetChildren()
	for H, H in f, Y, V do
		if H:IsA(__MskDecode("\137\164\164\161")) and (table.find(whitelistedfruit, H.Name)) then
			table.insert(mybackpack, H.Name)
		end
	end
	return mybackpack
end
function CheckFruitplr()
	local f
	for V, V in pairs(t.Backpack:GetChildren()) do
		f = (function() if string.find(V.Name, __MskDecode("\123\167\170\158\169")) then return V.Name else return f end end)()
	end
	for V, V in pairs(t.Character:GetChildren()) do
		f = (function() if string.find(V.Name, __MskDecode("\123\167\170\158\169")) then return V.Name else return f end end)()
	end
	return f
end
function TakeFruitInventory(f)
	local V, Y, H = next, B()
	local C, J = 1 / 0
	for F, F in V, Y, H do
		if F.Type == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
			if not f then
				for f, V in pairs(getgenv().tablefruitausea3) do
					if F.Name == f then
						if tonumber(V) < tonumber(C) then
							C, J = V, f
						end
					end
				end
			elseif not getgenv().tablefruitausea3[F.Name] then
				return F.Name
			end
		end
	end
	return J
end
cframethangdaubuoiredhead = CFrame.new(
	-1926.78772,
	12.1678171,
	1739.80884,
	0.956294656,
	-0.0,
	-0.292404652,
	0,
	1,
	-0.0,
	0.292404652,
	0,
	0.956294656
)
function StopThirdSea()
	if game.PlaceId == getgenv().CheckPlaceId2 and t.Data.Level.Value >= 1500 then
		if game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\119\150\167\169\158\161\164")) == 3 then
			if game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\102")) ~= 0 then
				if #getbackpack() >= 1 then
					return true
				elseif not CheckFruitplr() and (TakeFruitInventory()) then
					StopStoreFruit = true
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\129\164\150\153\123\167\170\158\169"), TakeFruitInventory())
				end
			elseif not game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\157\154\152\160")) then
				if CheckNameBoss(__MskDecode("\121\164\163\085\136\172\150\163")) then
					return true
				end
			elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\157\154\152\160")) == 0 then
				return true
			end
		else
			return true
		end
	end
end
function checkplatebarito()
	return ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate1.BrickColor
			== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\102") or ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate2.BrickColor
				== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\103") or ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate3.BrickColor
					== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\104") or ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate4.BrickColor
						== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\105") or ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate5.BrickColor
							== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\106") or ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate6.BrickColor
								== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\107") or ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate7.BrickColor
									== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\108") or ((game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates.Plate8.BrickColor
										== BrickColor.new(__MskDecode("\136\150\163\153\085\174\154\161\161\164\172"))) and __MskDecode("\133\161\150\169\154\109") or nil))))))))
end
function AutoQuestBarito()
	if game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\119\150\167\169\158\161\164")) == 0 then
		if
			QuestHas(__MskDecode("\136\172\150\163\085\133\158\167\150\169\154\168"))
			and (QuestHas(__MskDecode("\106\101")))
			and HasQuest()
		then
			local f, V = __MskDecode("\136\172\150\163\085\133\158\167\150\169\154"), DetectMob(__MskDecode("\136\172\150\163\085\133\158\167\150\169\154"))
			if not V then
				if typeof(f) == __MskDecode("\169\150\151\161\154") then
					if #N >= 11 then
						N = {}
						return
					end
					local Y = DetectPartSpawnMob(DetectNameTablePart(f))
					if Y then
						table.insert(N, DetectNameTablePart(f))
						repeat
							wait()
							toTarget(Y.CFrame * CFrame.new(0, 60, 0))
						until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100 or (DetectMob(f))
						wait(1)
					end
				else
					local Y = DetectPartSpawnMob(f, true)
					if Y then
						Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
						repeat
							wait()
							toTarget(Y.CFrame * CFrame.new(0, 60, 0))
						until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100 or (DetectMob(f))
						wait(1)
					else
						DeleteIgnoredMobSpawn()
					end
				end
			else
				repeat
					task.wait()
					sizepart(V)
					BringMob(V)
					UsedualFlock()
					ClickM1(V)
					if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
				until not IsMobAlive(V)
			end
		elseif
			(t.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude
			> 8
		then
			toTarget(CFrame.new(-456.28952, 73.0200958, 299.895966))
		else
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
				:InvokeServer(unpack({ [1] = __MskDecode("\136\169\150\167\169\134\170\154\168\169"), [2] = __MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169"), [3] = 1 }))
		end
	elseif game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\119\150\167\169\158\161\164")) == 1 then
		local f = CheckNameBoss(__MskDecode("\127\154\167\154\162\174"))
		if f then
			repeat
				task.wait()
				sizepart(f)
				UsedualFlock()
				ClickM1(f)
				if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
					toTarget(f.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
			until not IsMobAlive(f)
		end
	elseif game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\119\150\167\169\158\161\164")) == 2 then
		repeat
			task.wait()
			if (t.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude > 100 then
				toTarget(CFrame.new(-1835.65, 10.4325, 1679.75))
			else
				t.Character.HumanoidRootPart.CFrame =
					game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates[checkplatebarito()].CFrame
				task.wait()
				firetouchinterest(
					game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates[checkplatebarito()],
					game.Players.LocalPlayer.Character.HumanoidRootPart,
					0
				)
				firetouchinterest(
					game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.Dressrosa.BartiloPlates[checkplatebarito()],
					game.Players.LocalPlayer.Character.HumanoidRootPart,
					1
				)
			end
		until game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\119\150\167\169\158\161\164")) == 3
	end
end
function SeaThird()
	if
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\102")) == 0
		and game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\157\154\152\160")) == 1
		and game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\143\164\170")) == 0
	then
		game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\137\167\150\171\154\161\143\164\170"))
	end
	if game.PlaceId == getgenv().CheckPlaceId2 and t.Data.Level.Value >= 1500 then
		if game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\150\167\169\158\161\164\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\119\150\167\169\158\161\164")) == 3 then
			if game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\102")) ~= 0 then
				if #getbackpack() >= 1 then
					toTarget(CFrame.new(-339.79840087891, 331.86065673828, 643.83178710938))
					if
						(
							Vector3.new(-339.79840087891, 331.86065673828, 643.83178710938)
							- t.Character.HumanoidRootPart.Position
						).Magnitude <= 5
					then
						if game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\102")) ~= 1 then
							local f, V, Y = next, getbackpack()
							for H, H in f, V, Y do
								t.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild(H))
							end
							game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\102"))
							game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\103"))
							game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\104"))
						end
					end
				elseif not CheckFruitplr() and (TakeFruitInventory()) then
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\129\164\150\153\123\167\170\158\169"), TakeFruitInventory())
				end
			elseif
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\137\150\161\160\137\167\154\171\164\167"), __MskDecode("\102")) == 0
				and game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\157\154\152\160")) == 1
				and game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\143\164\170")) == 0
			then
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\137\167\150\171\154\161\143\164\170"))
			elseif not game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\157\154\152\160")) then
				if CheckNameBoss(__MskDecode("\121\164\163\085\136\172\150\163")) then
					local f = CheckNameBoss(__MskDecode("\121\164\163\085\136\172\150\163"))
					repeat
						task.wait()
						sizepart(f)
						if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
							toTarget(f.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
						UsedualFlock()
						ClickM1(f)
					until not f or not f.Parent or f.Humanoid.Health == 0
				end
			elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\157\154\152\160")) == 0 then
				if
					(t.Character.HumanoidRootPart.Position - game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.IndraIsland.Part.Position).Magnitude
					> 1000
				then
					toTarget(cframethangdaubuoiredhead)
					if (cframethangdaubuoiredhead.p - t.Character.HumanoidRootPart.Position).Magnitude <= 5 then
						game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\143\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\119\154\156\158\163"))
					end
				else
					local f, V, Y = next, workspace.Enemies:GetChildren()
					for H, H in f, V, Y do
						if
							H.Name == __MskDecode("\167\158\165\148\158\163\153\167\150")
							and (H:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
							and (H:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153")))
							and H.Humanoid.Health > 0
						then
							if
								(H.HumanoidRootPart.Position - t.Character.HumanoidRootPart.Position).Magnitude > 300
							then
								toTarget(H.HumanoidRootPart.CFrame)
							else
								repeat
									task.wait()
									sizepart(H)
									if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
										toTarget(H.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
									else
										toTarget(H.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
									end
									ClickM1(H)
									UsedualFlock()
								until not workspace.Enemies:FindFirstChild(__MskDecode("\167\158\165\148\158\163\153\167\150"))
							end
						end
					end
				end
			end
		else
			AutoQuestBarito()
		end
	end
end
local f = 0
function PathFindChest()
	local V, Y, H = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154"))._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
	for C, C in V, Y, H do
		if C:IsA(__MskDecode("\130\164\153\154\161")) and (C:FindFirstChild(__MskDecode("\133\150\167\169"))) and not C:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
			return C
		end
	end
end
function GetNearestChest()
	local V, Y, H = next, game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\148\120\157\154\168\169\137\150\156\156\154\153"))
	local C, J, F = 1 / 0
	for q, c in V, Y, H do
		if not c:GetAttribute(__MskDecode("\126\168\121\158\168\150\151\161\154\153")) and not c:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
			q = t:DistanceFromCharacter(c.Position)
			if q < C then
				C, J, F = q, i, c
			end
		end
	end
	return F
end
getgenv().DetectRaidCastle = false
getgenv().ValueCollectChestSpawnGod = 0
task.spawn(function()
	while task.wait() do
		local V, V = pcall(function()
			if Settings[__MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153")] then
				if game.PlaceId == getgenv().CheckPlaceId3 and t.Data.Level.Value >= 700 then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153"))
					if
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\121\167\154\168\168\167\164\168\150\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\121\167\154\168\168\167\164\168\150")) ~= 0
					then
						if game.Workspace.Map.Ice.Door.CanCollide then
							if not t.Character:FindFirstChild(__MskDecode("\128\154\174")) and not t.Backpack:FindFirstChild(__MskDecode("\128\154\174")) then
								if
									(
										CFrame.new(4852.2895507813, 5.651451587677, 718.53070068359).Position
										- t.Character.HumanoidRootPart.Position
									).magnitude < 5
								then
									game.ReplicatedStorage.Remotes.CommF_:InvokeServer(
										__MskDecode("\121\167\154\168\168\167\164\168\150\134\170\154\168\169\133\167\164\156\167\154\168\168"),
										__MskDecode("\121\154\169\154\152\169\158\171\154")
									)
									equiptool(__MskDecode("\128\154\174"))
								else
									toTarget(CFrame.new(4852.2895507813, 5.651451587677, 718.53070068359))
								end
							else
								equiptool(__MskDecode("\128\154\174"))
								if t.Character:FindFirstChild(__MskDecode("\128\154\174")) then
									toTarget(game.Workspace.Map.Ice.Door.CFrame)
								end
							end
						elseif CheckNameBoss(__MskDecode("\126\152\154\085\118\153\162\158\167\150\161")) then
							local Y = CheckNameBoss(__MskDecode("\126\152\154\085\118\153\162\158\167\150\161"))
							repeat
								task.wait()
								sizepart(Y)
								if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
									toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
								else
									toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
								end
								ClickM1(Y)
								UsedualFlock()
							until not Y or not Y.Parent or Y.Humanoid.Health == 0 or not Settings[__MskDecode("\118\170\169\164\085\131\154\172\085\140\164\167\161\153")]
						end
					else
						game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150"))
					end
					return
				end
			end
			if
				Settings[__MskDecode("\120\164\161\161\154\152\169\085\120\157\154\168\169\085\140\157\154\163\085\136\154\167\171\154\167\085\136\165\150\172\163\085\124\164\153\092\168\085\120\157\150\161\158\152\154\085\164\167\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")]
				and getgenv().GoCollectChest
			then
				StackFarm = false
				StackFarmOther = false
				BananaOwner(__MskDecode("\120\164\161\161\154\152\169\085\120\157\154\168\169\085\140\157\154\163\085\136\154\167\171\154\167\085\136\165\150\172\163\085\124\164\153\092\168\085\120\157\150\161\158\152\154\085\164\167\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168"))
				if getgenv().ValueCollectChestSpawnGod >= 10 then
					getgenv().GoCollectChest = false
					getgenv().ValueCollectChestSpawnGod = 0
				end
				local Y = GetNearestChest()
				if Y then
					getgenv().ValueCollectChestSpawnGod = getgenv().ValueCollectChestSpawnGod + 1
					local H
					repeat
						task.wait()
						if
							(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Y.Position).Magnitude <= 5
						then
							if not H then
								H = (tick())
							elseif tick() - H >= 5 then
								Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
								wait(0.1)
							end
							if not Settings[__MskDecode("\138\168\154\085\130\154\169\157\164\153\085\137\154\161\154\165\164\167\169")] then
								game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, __MskDecode("\136\165\150\152\154"), false, game)
								wait()
								game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, __MskDecode("\136\165\150\152\154"), false, game)
							end
							TweenManager.CancelCurrent()
						end
						if Settings[__MskDecode("\138\168\154\085\130\154\169\157\164\153\085\137\154\161\154\165\164\167\169")] then
							t.Character.HumanoidRootPart.CFrame = Y.CFrame
							TweenManager.CancelCurrent()
						else
							toTarget(Y.CFrame, true)
						end
					until not Y
						or not Y.Parent
						or not Settings[__MskDecode("\120\164\161\161\154\152\169\085\120\157\154\168\169\085\140\157\154\163\085\136\154\167\171\154\167\085\136\165\150\172\163\085\124\164\153\092\168\085\120\157\150\161\158\152\154\085\164\167\085\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")]
						or (Y:GetAttribute(__MskDecode("\126\168\121\158\168\150\151\161\154\153")))
						or (Y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")))
						or not Y:FindFirstChild(__MskDecode("\137\164\170\152\157\126\163\169\154\167\154\168\169"))
					return
				else
					local Y = PathFindChest()
					if Y then
						toTarget(Y.Part.CFrame)
						if
							(Y.Part.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
							or (GetNearestChest())
						then
							Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
						end
					else
						for Y, Y in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154"))._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
							if Y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
								Y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")):Destroy()
							end
						end
					end
				end
			end
			if game.PlaceId == getgenv().CheckPlaceId2 and Settings[__MskDecode("\118\170\169\164\085\137\157\158\167\153\085\140\164\167\161\153")] then
				if StopThirdSea() then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\170\169\164\085\137\157\158\167\153\085\140\164\167\161\153"))
					SeaThird()
					return
				end
			end
			if Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")] then
				local Y = CheckNameBoss(__MskDecode("\121\150\167\160\151\154\150\167\153"))
				if Y then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153"))
					repeat
						task.wait()
						sizepart(Y)
						if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
						ClickM1(Y)
						UsedualFlock()
					until not IsMobAlive(Y) or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")]
					return
				else
					if Settings[__MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153")] and (DetectItemPlr(__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168"))) then
						StackFarm = false
						StackFarmOther = false
						BananaOwner(__MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153"))
						if
							(
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.DarkbeardArena.Summoner.Detection.Position
								- t.Character.HumanoidRootPart.Position
							).Magnitude <= 5
						then
							equiptool(__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168"))
							firetouchinterest(
								game.Players.LocalPlayer.Character[__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")].Handle,
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.DarkbeardArena.Summoner.Detection,
								0
							)
							firetouchinterest(
								game.Players.LocalPlayer.Character[__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")].Handle,
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.DarkbeardArena.Summoner.Detection,
								1
							)
							firetouchinterest(
								t.Character.HumanoidRootPart,
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.DarkbeardArena.Summoner.Detection,
								0
							)
							firetouchinterest(
								t.Character.HumanoidRootPart,
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.DarkbeardArena.Summoner.Detection,
								1
							)
						else
							toTarget(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.DarkbeardArena.Summoner.Detection.CFrame)
						end
						return
					end
					spawn(function()
						if Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\121\150\167\160\151\154\150\167\153")] then
							SpecialHop(__MskDecode("\121\150\167\160\151\154\150\167\153"))
						end
					end)
				end
			end
			if Settings[__MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150")] then
				local Y = CheckNameBoss(__MskDecode("\167\158\165\148\158\163\153\167\150\085\137\167\170\154\085\123\164\167\162"))
				if Y then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150"))
					repeat
						task.wait()
						sizepart(Y)
						if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
						ClickM1(Y)
						UsedualFlock()
					until not IsMobAlive(Y) or not Settings[__MskDecode("\118\169\169\150\152\160\085\135\158\165\085\126\163\153\167\150")]
					return
				end
			end
			if Settings[__MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158")] and Settings[__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150")] then
				if DetectItemPlr(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154")) then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158"))
					if
						not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\119\164\150\169\085\120\150\168\169\161\154"))
						or not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].Summoner.Circle
							:FindFirstChildOfClass(__MskDecode("\133\150\167\169"))
					then
						toTarget(CFrame.new(-5500, 314, -2855))
						return
					end
					if DetectButtons() then
						TouchPadHaki()
						return
					elseif not DetectButtons() then
						equiptool(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154"))
						toTarget(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].Summoner.Detection.CFrame)
						return
					end
				end
			elseif Settings[__MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158")] then
				StackFarm = false
				StackFarmOther = false
				BananaOwner(__MskDecode("\118\170\169\164\085\137\164\170\152\157\085\133\150\153\085\125\150\160\158"))
				if
					not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\119\164\150\169\085\120\150\168\169\161\154"))
					or not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].Summoner.Circle:FindFirstChildOfClass(__MskDecode("\133\150\167\169"))
				then
					toTarget(CFrame.new(-5500, 314, -2855))
					return
				end
				if DetectButtons() then
					TouchPadHaki()
				end
				return
			elseif Settings[__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150")] and (DetectItemPlr(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154"))) then
				StackFarm = false
				StackFarmOther = false
				BananaOwner(__MskDecode("\118\170\169\164\085\136\170\162\162\164\163\085\135\158\165\085\126\163\153\167\150"))
				if
					not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\119\164\150\169\085\120\150\168\169\161\154"))
					or not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].Summoner.Circle:FindFirstChildOfClass(__MskDecode("\133\150\167\169"))
				then
					toTarget(CFrame.new(-5500, 314, -2855))
					return
				end
				equiptool(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154"))
				toTarget(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].Summoner.Detection.CFrame)
				return
			end
			if Settings[__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167")] then
				local Y = CheckNameBoss(__MskDecode("\136\164\170\161\085\135\154\150\165\154\167"))
				if Y then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167"))
					repeat
						task.wait()
						sizepart(Y)
						if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
						ClickM1(Y)
						UsedualFlock()
					until not IsMobAlive(Y) or not Settings[__MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167")]
					return
				else
					StackFarm = false
					StackFarmOther = false
					BananaOwner(Settings[__MskDecode("\136\170\162\162\164\163\085\136\164\170\161\085\135\154\150\165\154\167")] and __MskDecode("\136\170\162\162\164\163\085\136\164\170\161\085\135\154\150\165\154\167") or __MskDecode("\118\169\169\150\152\160\085\136\164\170\161\085\135\154\150\165\154\167"))
					if Settings[__MskDecode("\136\170\162\162\164\163\085\136\164\170\161\085\135\154\150\165\154\167")] and (DetectItemPlr(__MskDecode("\125\150\161\161\164\172\085\122\168\168\154\163\152\154"))) then
						if
							not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\125\150\170\163\169\154\153\085\120\150\168\169\161\154"))
							or not game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\125\150\170\163\169\154\153\085\120\150\168\169\161\154")].Summoner
								:FindFirstChild(__MskDecode("\121\154\169\154\152\169\158\164\163"))
						then
							toTarget((CFrame.new(-9513.466796875, 142.09776306152344, 5528.83740234375)))
							return
						end
						if
							(
								t.Character.HumanoidRootPart.Position
								- game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\125\150\170\163\169\154\153\085\120\150\168\169\161\154")].Summoner.Detection.Position
							).Magnitude > 8
						then
							toTarget(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\125\150\170\163\169\154\153\085\120\150\168\169\161\154")].Summoner.Detection.CFrame)
						else
							equiptool(__MskDecode("\125\150\161\161\164\172\085\122\168\168\154\163\152\154"), true)
						end
						return
					end
				end
			end
			if Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")] then
				local Y = CheckNameBoss(__MskDecode("\121\164\170\156\157\085\128\158\163\156"))
				if Y then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156"))
					repeat
						task.wait()
						sizepart(Y)
						if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
						ClickM1(Y)
						UsedualFlock()
					until not IsMobAlive(Y) or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
					return
				else
					spawn(function()
						if Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\121\164\170\156\157\085\128\158\163\156")] then
							SpecialHop(__MskDecode("\121\164\170\156\157\085\128\158\163\156"))
						end
					end)
					if Settings[__MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156")] then
						if not DetectItemPlr(__MskDecode("\136\172\154\154\169\085\120\157\150\161\158\152\154")) then
							if
								game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\136\172\154\154\169\120\157\150\161\158\152\154\131\165\152"))
								== __MskDecode("\140\157\154\167\154\085\150\167\154\085\169\157\154\085\158\169\154\162\168\116")
							then
								if not CheckCountItem(__MskDecode("\120\164\163\159\170\167\154\153\085\120\164\152\164\150"), 10) then
									StackFarm = false
									StackFarmOther = false
									BananaOwner(__MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156"))
									if not DetectMob(P) then
										if typeof(P) == __MskDecode("\169\150\151\161\154") then
											if #N >= #P then
												N = {}
												return
											end
											local Y = DetectPartSpawnMob(DetectNameTablePart(P))
											if Y then
												table.insert(N, DetectNameTablePart(P))
												repeat
													wait()
													toTarget(Y.CFrame * CFrame.new(0, 60, 0))
												until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude
														<= 100
													or (DetectMob(P))
													or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
												wait(1)
											end
										else
											local Y = DetectPartSpawnMob(P, true)
											if Y then
												Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
												repeat
													wait()
													toTarget(Y.CFrame * CFrame.new(0, 60, 0))
												until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude
														<= 100
													or (DetectMob(P))
													or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
												wait(1)
											else
												DeleteIgnoredMobSpawn()
											end
										end
									else
										local Y = DetectMob(P)
										repeat
											task.wait()
											sizepart(Y)
											BringMob(Y)
											UsedualFlock()
											ClickM1(Y)
											if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
												toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
											else
												toTarget(Y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
											end
										until not Y
											or not Y.Parent
											or Y.Humanoid.Health == 0
											or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
									end
								elseif not DetectItemPlr(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154")) then
									local P = DetectEliteHunter()
									if P then
										StackFarm = false
										StackFarmOther = false
										BananaOwner(__MskDecode("\136\170\162\162\164\163\085\121\164\170\156\157\085\128\158\163\156"))
										if not EnsureEliteQuest(P.Name) then
											task.wait()
										else
											repeat
												task.wait()
												sizepart(P)
												if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
													toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
												else
													toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
												end
												ClickM1(P)
												UsedualFlock()
											until not P
												or not P.Parent
												or P.Humanoid.Health == 0
												or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
										end
										return
									else
										A.CreateNoti({
											Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"),
											Desc = __MskDecode("\140\150\158\169\158\163\156\085\122\161\158\169\154\085\125\170\163\169\154\167"),
											ShowTime = 5,
										})
										wait(5)
									end
								end
							end
						elseif not DetectMob(y) then
							if typeof(y) == __MskDecode("\169\150\151\161\154") then
								if #N >= #y then
									N = {}
									return
								end
								local P = DetectPartSpawnMob(DetectNameTablePart(y))
								if P then
									table.insert(N, DetectNameTablePart(y))
									repeat
										wait()
										toTarget(P.CFrame * CFrame.new(0, 60, 0))
									until (P.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
										or (DetectMob(y))
										or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
									wait(1)
								end
							else
								local P = DetectPartSpawnMob(y, true)
								if P then
									Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), P).Name = __MskDecode("\126\156\163\164\167\154\153")
									repeat
										wait()
										toTarget(P.CFrame * CFrame.new(0, 60, 0))
									until (P.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
										or (DetectMob(y))
										or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
									wait(1)
								else
									DeleteIgnoredMobSpawn()
								end
							end
						else
							local P = DetectMob(y)
							repeat
								task.wait()
								sizepart(P)
								BringMob(P)
								UsedualFlock()
								ClickM1(P)
								if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
									toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
								else
									toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
								end
							until not P or not P.Parent or P.Humanoid.Health == 0 or not Settings[__MskDecode("\118\169\169\150\152\160\085\121\164\170\156\157\085\128\158\163\156")]
						end
					end
				end
			end
			if Settings[__MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167")] then
				local y = DetectEliteHunter()
				if y then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167"))
					if not EnsureEliteQuest(y.Name) then
						task.wait()
					else
						repeat
							task.wait()
							sizepart(y)
							if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
								toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
							else
								toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
							end
							ClickM1(y)
							UsedualFlock()
						until not IsMobAlive(y) or not Settings[__MskDecode("\118\170\169\164\085\122\161\158\169\154\085\125\170\163\169\154\167")]
						if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
							getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
						end
					end
					return
				elseif Settings[__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\122\161\158\169\154\085\125\170\163\169\154\167")] then
					if not DetectItemPlr(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154")) then
						HopServer()
					else
						toTarget(CFrame.new(-12463.8740234375, 374.9144592285156, -7523.77392578125))
					end
				end
			end
			if Settings[__MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174")] then
				CoreBoss = CheckNameBoss(__MskDecode("\120\164\167\154"))
				if CoreBoss then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174"))
					repeat
						task.wait()
						toTarget(CoreBoss.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0))
						ClickM1(CoreBoss)
						UsedualFlock()
					until not IsMobAlive(CoreBoss) or not Settings[__MskDecode("\118\170\169\164\085\123\150\152\169\164\167\174")]
					return
				end
			end
			if Settings[__MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153")] then
				local y = GetPirateRaid() or (GetPirateRaid(true))
				if y then
					getgenv().DetectRaidCastle = true
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153"))
					local P = Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") and (CFrame.new(-7, 20, 0))
						or (CFrame.new(7, 20, 0))
					repeat
						task.wait()
						UsedualFlock()
						sizepart(y)
						ClickM1(y)
						toTarget(y.HumanoidRootPart.CFrame * P)
					until not IsMobAlive(y) or not Settings[__MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153")]
				elseif getgenv().DetectRaidCastle then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\118\170\169\164\085\133\158\167\150\169\154\085\135\150\158\153"))
					local y, P = os.clock(), false
					repeat
						task.wait()
						P = (function() if GetPirateRaid() or (GetPirateRaid(true)) then return true else return P end end)()
					until os.clock() - y >= 10 or P
					if not P then
						getgenv().DetectRaidCastle = false
					end
				end
			end
			if Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169")] then
				local y = GetPathFruit()
				if y then
					StackFarm = false
					StackFarmOther = false
					BananaOwner(__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169"))
					if (y.Handle.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 5 then
						getgenv().noclip = false
						game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, __MskDecode("\136\165\150\152\154"), false, game)
						wait()
						game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, __MskDecode("\136\165\150\152\154"), false, game)
					else
						toTarget(y.Handle.CFrame, true)
					end
					return
				elseif Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\137\164\085\123\167\170\158\169\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146")] then
					HopServer()
					wait(5)
				end
			end
			if not StackFarm then
				StackFarm = true
			end
			if not StackFarmOther then
				StackFarmOther = true
			end
		end)
		if V then
			print(V)
		end
	end
end)
FarmotherMain = Main.CreatePage({ Page_Name = __MskDecode("\123\150\167\162\158\163\156\085\132\169\157\154\167"), Page_Title = __MskDecode("\123\150\167\162\158\163\156\085\132\169\157\154\167") })
-- ===== Secret Quest (39 hidden quests) - thay thế Event Easter =====

-- ========== SHIMS (map Vxeze -> BananaCat) ==========
do
	localPlayer = t or game.Players.LocalPlayer

	-- Movement
	ToTarget = ToTarget or toTarget or getgenv().toTarget or function(cf)
		if type(toTarget) == __MskDecode("\155\170\163\152\169\158\164\163") then
			return toTarget(cf)
		end
		if type(getgenv().BackupTween) == __MskDecode("\155\170\163\152\169\158\164\163") then
			return getgenv().BackupTween(cf)
		end
	end

	-- Combat
	SizePart = SizePart or sizepart
	if type(getgenv().ClickM1) == __MskDecode("\155\170\163\152\169\158\164\163") then
		ClickM1 = getgenv().ClickM1
	end
	EquipTool = EquipTool or equiptool
	if type(UsedualFlock) ~= __MskDecode("\155\170\163\152\169\158\164\163") and type(getgenv().UsedualFlock) == __MskDecode("\155\170\163\152\169\158\164\163") then
		UsedualFlock = getgenv().UsedualFlock
	end

	-- Sea 1 gate (BananaCat: CheckPlaceId3 = Sea1)
	Place_Id = Place_Id or {}
	Place_Id.sea1 = Place_Id.sea1 or function()
		return game.PlaceId == (getgenv().CheckPlaceId3 or 2753915549)
			or game.PlaceId == 2753915549
			or game.PlaceId == 85211729168715
	end
	Place_Id.sea2 = Place_Id.sea2 or function()
		return game.PlaceId == (getgenv().CheckPlaceId2 or 4442272183)
	end
	Place_Id.sea3 = Place_Id.sea3 or function()
		return game.PlaceId == (getgenv().CheckPlaceId or 7449423635)
	end

	-- Notify
	VxezeNotify = VxezeNotify or function(title, desc, kind, extra)
		local text = tostring(title or "")
		if desc and tostring(desc) ~= "" then
			text = text .. __MskDecode("\111\085") .. tostring(desc)
		end
		if A and A.CreateNoti then
			pcall(function()
				A.CreateNoti({ Title = __MskDecode("\119\150\163\150\163\150\120\150\169\085\098\085\136\154\152\167\154\169\085\134\170\154\168\169"), Desc = text, ShowTime = (extra and extra.Duration) or 5 })
			end)
		else
			pcall(function()
				require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Notification)
					.new(__MskDecode("\113\120\164\161\164\167\114\142\154\161\161\164\172\115") .. text .. __MskDecode("\113\120\164\161\164\167\114\100\115"))
					:Display()
			end)
		end
	end

	-- Inventory list (BananaCat uses local B() in some scopes; rebuild if missing)
	if type(GetInventoryItems) ~= __MskDecode("\155\170\163\152\169\158\164\163") then
		GetInventoryItems = function()
			local ok, list = pcall(function()
				local IRS = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):WaitForChild(__MskDecode("\126\169\154\162\135\154\165\161\158\152\150\169\158\164\163\136\154\167\171\158\152\154")))
				local IC = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):WaitForChild(__MskDecode("\126\169\154\162\120\164\163\155\158\156")))
				local out = {}
				local keys = IRS.KEYS
				for _, item in IRS:GetItems(keys.QUANTITY) do
					if item.Value and item.Value > 0 then
						local ok2, cfg = pcall(function()
							return IC.match(item.ItemId):unwrap()
						end)
						if ok2 and cfg and cfg.Display then
							local cat = cfg.Display.Category
							local storage = cfg.Index and cfg.Index.StorageKey
							local name = (cat == __MskDecode("\119\161\164\173\085\123\167\170\158\169")) and (storage or cfg.Display.Name)
								or (cfg.Display.Name or storage or (__MskDecode("\126\169\154\162\126\153\148") .. item.ItemId))
							local mastery = IRS:ReadItem(keys.MASTERY, item.ItemId, item.NetworkedUID) or 0
							table.insert(out, {
								Name = name,
								Type = cat,
								Count = item.Value,
								Mastery = mastery,
								ItemId = item.ItemId,
								UID = item.NetworkedUID,
							})
						end
					end
				end
				return out
			end)
			return ok and list or {}
		end
	end

	-- Tween helpers
	StopTweenNow = StopTweenNow or function()
		pcall(function()
			if TweenManager and TweenManager.CancelCurrent then
				TweenManager.CancelCurrent()
			elseif TweenManager and TweenManager.CancelTweenOnly then
				TweenManager.CancelTweenOnly()
			end
		end)
	end

	ReleaseTweenPhysics = ReleaseTweenPhysics or function()
		pcall(function()
			local c = localPlayer.Character
			local hrp = c and c:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
			if hrp then
				hrp.Anchored = false
				local ff = hrp:FindFirstChild(__MskDecode("\123\161\164\150\169\123\164\167\152\154"))
				if ff and not Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] then
					ff:Destroy()
				end
			end
		end)
	end

	-- Soft require / gate helper used by original toggle
	EnforceGate = EnforceGate or function(_, name, ok, msg)
		if not ok then
			SaveSettings(name, false)
			VxezeNotify(name, msg or __MskDecode("\120\150\163\163\164\169\085\154\163\150\151\161\154"), __MskDecode("\172\150\167\163\158\163\156"))
			return false
		end
		return true
	end

	-- Log helper
	VxezeLog = VxezeLog or function(a, b)
		print(__MskDecode("\144\136\154\152\167\154\169\134\170\154\168\169\146"), tostring(a), tostring(b))
	end

	-- ReplicatedStorage alias if missing
	ReplicatedStorage = ReplicatedStorage or game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))

	-- Helper thiếu trong BananaCat (lấy từ Vxeze)
	VirtualInputManager = VirtualInputManager or game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167"))
	NoclipChanged = NoclipChanged or setmetatable({}, { __mode = __MskDecode("\160") })

	FormatMagnetTime = FormatMagnetTime or function(n)
		n = math.floor(tonumber(n) or 0)
		return string.format(__MskDecode("\090\101\103\153\111\090\101\103\153"), math.floor(n / 60), n % 60)
	end

	SeaOnly = SeaOnly or function(label, title, seas)
		local cur = Place_Id.sea1() and 1 or Place_Id.sea2() and 2 or Place_Id.sea3() and 3 or 0
		for _, s in ipairs(seas) do
			if s == cur then
				return true
			end
		end
		local names = {}
		for _, s in ipairs(seas) do
			table.insert(names, __MskDecode("\136\154\150\085") .. s)
		end
		if label and label.SetText then
			label.SetText(title .. __MskDecode("\085\111\085\131\164\169\085\158\163\085") .. (cur > 0 and (__MskDecode("\136\154\150\085") .. cur) or __MskDecode("\138\163\160\163\164\172\163")) .. __MskDecode("\097\085\156\164\085\169\164\085") .. table.concat(names, __MskDecode("\085\164\167\085")))
		end
		return false
	end
end

-- ========== UI: đầu tab Farming Other ==========

HiddenEventSection = FarmotherMain.CreateSection(__MskDecode("\136\154\152\167\154\169\085\134\170\154\168\169"))
StatusHiddenProgress = HiddenEventSection.CreateLabel({ Title = __MskDecode("\136\154\152\167\154\169\085\134\170\154\168\169\085\111\085\101\100\104\110\085\134\170\154\168\169\168") })
StatusHiddenQuest = HiddenEventSection.CreateLabel({ Title = __MskDecode("\137\158\169\161\154\085\134\170\154\168\169\085\111\085\099\099\099") })
StatusHiddenStep = HiddenEventSection.CreateLabel({ Title = __MskDecode("\121\164\158\163\156\085\134\170\154\168\169\085\111\085\131\164\163\154") })
StatusHiddenBoss = HiddenEventSection.CreateLabel({ Title = __MskDecode("\137\158\169\161\154\085\118\172\150\160\154\163\154\153\085\119\164\168\168\085\111\085\131\164\163\154") })


	HiddenEvent = {
		progress = {},
		checked = 0,
		current = nil,
		step = __MskDecode("\126\153\161\154"),
		handlers = {},
		skipped = {},
		lastNotify = {},
	}

	GetHiddenProgress = function(arg)
		local flag

		if arg then
			flag = arg
		else
			local checked = HiddenEvent.checked
			flag = os.clock() - checked > 15
		end

		if flag then
			HiddenEvent.checked = os.clock()

			local ok, result = pcall(function()
				return ReplicatedStorage.Modules.Net[__MskDecode("\135\123\100\135\154\166\170\154\168\169\119\164\163\170\168\130\164\162\154\163\169\135\154\165\161\158\152\150\169\158\164\163")]:InvokeServer({ Type = __MskDecode("\124\154\169\130\164\162\154\163\169\133\167\164\156\167\154\168\168") })
			end)

			if ok and type(result) == __MskDecode("\169\150\151\161\154") and type(result.Data) == __MskDecode("\169\150\151\161\154") then
				ReportHiddenDone(HiddenEvent.progress, result.Data)
				HiddenEvent.progress = result.Data
			end
		end

		return HiddenEvent.progress
	end

	ReportHiddenDone = function(arg, arg2)
		local done = 0

		for k, v6 in pairs(arg2) do
			if type(v6) == __MskDecode("\169\150\151\161\154") and v6.Completed then
				done = done + (1)
				local flag = type(arg) == __MskDecode("\169\150\151\161\154") and arg[k]

				if type(flag) == __MskDecode("\169\150\151\161\154") and not flag.Completed then
					HiddenNotify((tostring(k):match(__MskDecode("\093\144\147\100\146\096\094\089")) or tostring(k)) .. __MskDecode("\085\152\164\162\165\161\154\169\154\153"), __MskDecode("\153\164\163\154") .. tostring(k), __MskDecode("\167\154\172\150\167\153"), { SubContent = done .. __MskDecode("\100\104\110\085\168\154\152\167\154\169\085\166\170\154\168\169\168"), Duration = 8 })
				end
			end
		end

		HiddenEvent.done = done
	end

	HiddenNotify = function(arg, key, arg2, arg3)
		key = key or arg
		if os.clock() - (HiddenEvent.lastNotify[key] or 0) < 20 then
			return
		end
		HiddenEvent.lastNotify[key] = os.clock()
		local tbl9 = arg3 or {}
		tbl9.Key = key
		VxezeNotify(__MskDecode("\125\158\153\153\154\163\085\122\171\154\163\169"), arg, arg2 or __MskDecode("\158\163\155\164"), tbl9)
	end

	SetHiddenStep = function(step)
		if step ~= HiddenEvent.step then
			local stepShape = tostring(step):gsub(__MskDecode("\090\153\096"), __MskDecode("\088"))

			if stepShape ~= HiddenEvent.stepShape then
				HiddenEvent.stepShape = stepShape
				VxezeLog(__MskDecode("\125\158\153\153\154\163"), step)
			end
		end

		HiddenEvent.step = step
	end

	HiddenModules = setmetatable({}, { __index = function(arg, arg2)
		local handlers = {
			Controller = function()
				return require(ReplicatedStorage.Controllers.BonusMomentsController)
			end,
			Guide = function()
				return require(ReplicatedStorage.BonusMomentsGuide)
			end,
			Map = function()
				return require(ReplicatedStorage.Definitions.Map)
			end,
			NpcList = function()
				return require(ReplicatedStorage.NPCManager.NPCList)
			end,
			Dialogues = function()
				return require(ReplicatedStorage.DialoguesList)
			end,
			RegisterAttack = function()
				return ReplicatedStorage.Modules.Net:WaitForChild(__MskDecode("\135\122\100\135\154\156\158\168\169\154\167\118\169\169\150\152\160"))
			end,
			RegisterHit = function()
				return require(ReplicatedStorage.Modules.Net):RemoteEvent(__MskDecode("\135\154\156\158\168\169\154\167\125\158\169"), true)
			end,
		}

		local v6 = handlers[arg2] and handlers[arg2]()
		rawset(arg, arg2, v6)
		return v6
	end })

	GetHiddenIsland = function(arg)
		HiddenEvent.islands = HiddenEvent.islands or {}

		if HiddenEvent.islands[arg] == nil then
			local v6 = HiddenModules.Map.findCurrentMap()
			local v7 = pairs
			local islands = v6 and v6.Islands or {}

			for _, island in v7(islands) do
				if island.Index.Key == arg then
					HiddenEvent.islands[arg] = island
				end
			end
		end

		return HiddenEvent.islands[arg]
	end

	GetHiddenMoment = function(arg)
		return HiddenModules.Controller:GetLoadedMoments()[arg]
	end

	HiddenRelease = function()
		local anchored = HiddenEvent.anchored

		if anchored and anchored.Parent then
			anchored.Anchored = false
		end

		HiddenEvent.anchored = nil
	end

	HiddenMove = function(arg)
		HiddenRelease()

		if Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] then
			ToTarget(arg)
		end
	end

	HiddenGoTo = function(arg, arg2)
		if localPlayer:DistanceFromCharacter(arg) <= (arg2 or 8) then
			return true
		end
		HiddenMove(CFrame.new(arg))
		return false
	end

	HiddenGoToIsland = function(arg)
		local v6 = GetHiddenIsland(arg)
		if not v6 then
			return
		end
		SetHiddenStep(__MskDecode("\137\167\150\171\154\161\085\169\164\085") .. arg)
		local position = v6.TeleportPoints[1].Position
		local v7 = nil

		for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
			if child.Name == v6.Reference.Location then
				local magnitude = (child.Position - v6.World.Position).Magnitude

				if not v7 or magnitude < v7 then
					position = child.Position
					v7 = magnitude
				end
			end
		end

		return HiddenGoTo(position + Vector3.new(0, 30, 0), 150)
	end

	HiddenHold = function(arg)
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
		if not humanoidRootPart then
			return
		end

		if (humanoidRootPart.Position - arg.Position).Magnitude > 3 then
			HiddenMove(arg)
			return
		end

		if HiddenEvent.anchored ~= humanoidRootPart then
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
			humanoidRootPart.Anchored = true
			HiddenEvent.anchored = humanoidRootPart
		end

		HiddenEvent.holdTime = tick()
		TweenHoldUntil = tick() + 1
	end

	SweepHiddenTrigger = function(arg, arg2, arg3)
		HiddenRelease()
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
		character = character and character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		if not humanoidRootPart or not character then
			return
		end
		HiddenEvent.walking = true
		local floatForce = humanoidRootPart:FindFirstChild(__MskDecode("\123\161\164\150\169\123\164\167\152\154"))
		local maxForce = floatForce and floatForce.MaxForce

		if floatForce then
			floatForce.MaxForce = Vector3.zero
		end

		for k in pairs(NoclipChanged) do
			if k.Parent then
				k.CanCollide = true
			end
		end

		table.clear(NoclipChanged)
		humanoidRootPart.CFrame = CFrame.new(arg2)
		humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
		task.wait(0.4)
		character:MoveTo(arg3)
		local now = tick()

		while true do local __brk = false repeat 
			task.wait(0.1)
			tbl3.LastCall = tick()
			TweenHoldUntil = tick() + 1
			if not ((humanoidRootPart.Position - arg3).Magnitude < 6 or tick() - now > 6 or not humanoidRootPart.Parent) then
				break
			end
			__brk = true break
		until true if __brk then break end end

		if floatForce and floatForce.Parent then
			floatForce.MaxForce = maxForce
		end

		HiddenEvent.walking = false
	end

	HiddenDialoguePriority = {
		__MskDecode("\163\164\169\085\169\157\158\168\085\169\158\162\154"),
		__MskDecode("\157\154\161\165\085\157\150\168\150\163"),
		__MskDecode("\167\154\169\170\167\163\085\169\157\154\085\157\150\169"),
		__MskDecode("\174\164\170\092\167\154\085\172\154\161\152\164\162\154"),
		__MskDecode("\157\150\163\153\085\164\171\154\167"),
		__MskDecode("\152\161\150\158\162"),
		__MskDecode("\167\154\172\150\167\153"),
		__MskDecode("\158\092\161\161\085\156\154\169\085\158\169"),
		__MskDecode("\150\152\152\154\165\169"),
		__MskDecode("\161\154\169\092\168\085\156\164"),
		__MskDecode("\168\169\150\167\169"),
		__MskDecode("\174\154\168"),
		__MskDecode("\168\170\167\154"),
		__MskDecode("\164\160\150\174"),
		__MskDecode("\156\164\085\164\163"),
		__MskDecode("\152\164\163\169\158\163\170\154"),
		__MskDecode("\168\164\085\156\164\085\156\154\169\085\158\169\085\151\150\152\160"),
	}

	HiddenDialogueAvoid = {
		__MskDecode("\172\150\161\160\085\150\172\150\174"),
		__MskDecode("\161\154\150\171\154"),
		__MskDecode("\163\154\171\154\167\162\158\163\153"),
		__MskDecode("\163\154\171\154\167\085\162\158\163\153"),
		__MskDecode("\163\164\169\085\163\164\172"),
		__MskDecode("\162\150\174\151\154\085\161\150\169\154\167"),
		__MskDecode("\163\164\085\169\157\150\163\160\168"),
		__MskDecode("\163\164\097\085"),
		__MskDecode("\152\150\163\152\154\161"),
		__MskDecode("\168\160\158\165"),
		__MskDecode("\151\174\154"),
		__MskDecode("\156\164\164\153\151\174\154"),
		__MskDecode("\155\164\167\156\154\169\085\158\169"),
		__MskDecode("\158\092\161\161\085\165\150\168\168"),
		__MskDecode("\153\154\152\161\158\163\154"),
		__MskDecode("\166\170\158\169"),
		__MskDecode("\154\173\158\169"),
		__MskDecode("\168\169\164\165"),
	}

	PickHiddenDialogue = function(arg)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		if not DialogueController.Active then
			return false
		end
		local ok, result = pcall(DialogueController.getActiveDialogue)
		ok = ok and result and result._pageStack and result._pageStack[#result._pageStack]
		if not ok then
			return false
		end
		local options2 = ok._options or {}
		if #options2 == 0 then
			pcall(DialogueController.advance)
			return false
		end
		local v6 = ipairs
		arg = arg or {}

		for _, v7 in v6(arg) do
			for _, v8 in ipairs(options2) do
				if string.find(string.lower(type(v8._text) == __MskDecode("\169\150\151\161\154") and table.concat(v8._text, __MskDecode("\085")) or tostring(v8._text)), string.lower(v7), 1, true) then
					pcall(DialogueController.select, v8)
					return true
				end
			end
		end

		return false
	end

	AutoHiddenDialogue = function()
		if tick() < (HiddenEvent.talking or 0) then
			HiddenEvent.strayDialogue = nil
			return
		end

		if PickHiddenDialogue(HiddenDialoguePriority) then
			HiddenEvent.strayDialogue = nil
			return
		end
		local DialogueController = require(ReplicatedStorage.DialogueController)
		local ok, result = pcall(DialogueController.getActiveDialogue)
		local pageStack = DialogueController.Active and ok and result and result._pageStack and result._pageStack[#result._pageStack]

		if pageStack then
			pageStack = #(pageStack._options or {}) > 0
		end

		if pageStack then
			pageStack = tick() > (HiddenEvent.dialogueBusy or 0)
		end

		if pageStack then
			HiddenEvent.strayDialogue = HiddenEvent.strayDialogue or tick()
			local strayDialogue = HiddenEvent.strayDialogue

			if tick() - strayDialogue > 1.5 then
				HiddenEvent.strayDialogue = nil
				pcall(DialogueController.close)
			end
		else
			HiddenEvent.strayDialogue = nil
		end
	end

	HiddenDialogueLoop = function()
		while Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] do
			pcall(AutoHiddenDialogue)
			task.wait(0.4)
		end
	end

	HiddenMaterialMobs = {
		[__MskDecode("\142\154\169\158\085\123\170\167")] = { mobs = { __MskDecode("\136\163\164\172\085\119\150\163\153\158\169"), __MskDecode("\136\163\164\172\162\150\163") }, center = Vector3.new(1350, 60, -1300) },
		Leather = { mobs = { __MskDecode("\119\167\170\169\154"), __MskDecode("\133\158\167\150\169\154") }, center = Vector3.new(-1436, 28, 4357) },
		[__MskDecode("\136\152\167\150\165\085\130\154\169\150\161")] = { mobs = { __MskDecode("\119\167\170\169\154"), __MskDecode("\133\158\167\150\169\154") }, center = Vector3.new(-1436, 28, 4357) },
		[__MskDecode("\130\150\156\162\150\085\132\167\154")] = { mobs = { __MskDecode("\130\158\161\158\169\150\167\174\085\136\164\161\153\158\154\167"), __MskDecode("\130\158\161\158\169\150\167\174\085\136\165\174") }, center = Vector3.new(-5300, 20, 8500) },
		[__MskDecode("\118\163\156\154\161\085\140\158\163\156\168")] = { mobs = { __MskDecode("\135\164\174\150\161\085\136\164\161\153\158\154\167"), __MskDecode("\135\164\174\150\161\085\136\166\170\150\153") }, center = Vector3.new(-7030, 5545, 1120) },
		[__MskDecode("\123\158\168\157\085\137\150\158\161")] = { mobs = { __MskDecode("\123\158\168\157\162\150\163\085\140\150\167\167\158\164\167"), __MskDecode("\123\158\168\157\162\150\163\085\120\164\162\162\150\163\153\164") }, center = Vector3.new(61000, 23, 1300) },
	}

	CountHiddenMaterial = function(arg)
		local v6, v7, v8 = ipairs(GetInventoryItems() or {})
		local n = 0

		for _, v9 in v6, v7, v8 do
			if tostring(v9.Name) == arg then
				n = tonumber(v9.Count) or tonumber(v9.Amount) or 1
			end
		end

		return n
	end

	FarmHiddenMaterial = function(arg, arg2)
		local v6 = HiddenMaterialMobs[arg]
		if not v6 then
			return
		end
		arg2 = arg2 or 1
		local now = tick()
		local now2 = tick()
		local str2

		while true do local __brk = false repeat 
			local v7 = FindHiddenEnemy(v6.mobs, v6.center, 1500)

			if not v7 then
				HiddenGoTo(v6.center, 120)
				str2 = __MskDecode("\129\164\164\160\085\155\164\167\085") .. v6.mobs[1] .. __MskDecode("\085\169\164\085\155\150\167\162\085") .. arg
				task.wait(0.2)
			else
				str2 = __MskDecode("\123\150\167\162\085") .. arg .. __MskDecode("\085\155\167\164\162\085") .. v7.Name
				HiddenEvent.stallGrace = tick() + 20
				SizePart(v7)
				BringMob(v7)
				UsedualFlock()
				HiddenMove(GetHiddenFarmCFrame(v7))
				getgenv().ClickM1(v7, true)
				task.wait()
			end

			local flag

			if tick() - now2 > 4 then
				local now3 = tick()

				if not (arg2 <= CountHiddenMaterial(arg)) then
					now2 = now3
					flag = tick() - now > 45 or not Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")]

					if flag then
						__brk = true break
					else
						break
					end
				end
			else
				flag = tick() - now > 45 or not Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")]

				if flag then
					__brk = true break
				else
					break
				end
			end

			__brk = true break
		until true if __brk then break end end

		return str2
	end

	FindHiddenWaterSpot = function()
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
		if not humanoidRootPart then
			return
		end
		local GetWaterHeightAtLocation = require(ReplicatedStorage.Util.GetWaterHeightAtLocation)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { localPlayer.Character, workspace.Characters, workspace.Enemies }

		local function fn(arg)
			local ok, result = pcall(GetWaterHeightAtLocation, arg)
			return ok and tonumber(result)
		end

		local function fn2(arg, arg2)
			local hit = workspace:Raycast(Vector3.new(arg.X, arg2 + 200, arg.Z), Vector3.new(0, -500, 0), raycastParams)
			return hit and hit.Position or nil
		end

		for i_ = 15, 400, 15 do
			for i_2 = 0, 11 do
				local v6 = math.rad(i_2 * 30)
				local sin = math.sin
				local vector = Vector3.new(math.cos(v6), 0, sin(v6))
				local n = humanoidRootPart.Position + vector * i_
				local v7 = fn(n)

				if v7 then
					local v8 = fn2(n, v7)

					if v8 and v8.Y >= v7 - 1 then
						local n3 = n + vector * 14
						local v9 = fn(n3)
						local v10 = v9 and fn2(n3, v9)
						if v9 and (not v10 or v10.Y < v9 - 2) then
							return Vector3.new(v8.X, v8.Y + 3, v8.Z), Vector3.new(n3.X, v9, n3.Z)
						end
					end
				end
			end
		end
	end

	TalkFishermanDialogue = function(arg, arg2, arg3)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		HiddenEvent.dialogueBusy = tick() + (arg3 or 20) + 4
		pcall(DialogueController.close)
		task.wait(0.4)
		local fisherman = HiddenModules.NpcList.List.Fisherman
		if not fisherman then
			return false
		end
		local ok, result = pcall(fisherman.DialogueCallback)
		if not ok or not result then
			return false
		end
		task.spawn(pcall, DialogueController.start, result)
		local now = tick()
		local n = 1

		while true do local __brk = false repeat 
			task.wait(0.4)
			local ok2, result2 = pcall(DialogueController.getActiveDialogue)
			local pageStack = ok2 and result2 and result2._pageStack and result2._pageStack[#result2._pageStack]

			if pageStack then
				local options2 = pageStack._options or {}

				if #options2 == 0 then
					pcall(DialogueController.advance)
				else
					local v6 = nil

					for _, v7 in ipairs(options2) do
						local v8 = string.lower(type(v7._text) == __MskDecode("\169\150\151\161\154") and table.concat(v7._text, __MskDecode("\085")) or tostring(v7._text))
						local v9 = ipairs
						local tbl9 = arg or {}

						for _, v10 in v9(tbl9) do
							if not v6 and string.find(v8, string.lower(v10), 1, true) then
								v6 = v7
							end
						end
					end

					pcall(DialogueController.select, v6 or options2[1])
					n = n + (1)
				end
			end

			local flag = arg2 and arg2() or n > 6

			if not flag then
				flag = tick() - now > (arg3 or 15)
			end

			if not flag then
				break
			end
			__brk = true break
		until true if __brk then break end end

		task.wait(0.5)
		pcall(DialogueController.close)
		return arg2 and arg2() or true
	end

	GoToFisherman = function()
		local fisherman = workspace.NPCs:FindFirstChild(__MskDecode("\123\158\168\157\154\167\162\150\163"))
		fisherman = fisherman and fisherman:GetPivot().Position or Vector3.new(1065, 6, -1083)
		if localPlayer:DistanceFromCharacter(fisherman) <= 12 then
			return true
		end

		if Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] then
			return HiddenSettle(fisherman + Vector3.new(0, 1.5, 4), 10)
		end
		ToTarget(CFrame.new(fisherman + Vector3.new(0, 1.5, 4)))
		return false
	end

	CountFishingBait = function(arg)
		local v6 = ipairs
		local tbl9 = GetInventoryItems() or {}

		for _, v7 in v6(tbl9) do
			if tostring(v7.Name) == arg then
				return tonumber(v7.Count) or tonumber(v7.Amount) or 1
			end
		end

		return 0
	end

	BuyHiddenFishingGear = function(arg)
		local selectBait = arg or Settings[__MskDecode("\136\154\161\154\152\169\085\119\150\158\169")] or __MskDecode("\119\150\168\158\152\085\119\150\158\169")
		if DetectRod() and CountFishingBait(selectBait) > 0 then
			return true
		end

		if not GoToFisherman() then
			return false
		end

		if tick() - (HiddenEvent.rodAsked or 0) < 20 then
			return DetectRod() ~= nil
		end
		HiddenEvent.rodAsked = tick()

		if not DetectRod() then
			TalkFishermanDialogue({ __MskDecode("\137\157\150\163\160\168") }, function()
				return DetectRod() ~= nil
			end, 15)
		end

		if DetectRod() and CountFishingBait(selectBait) <= 0 then
			local v6 = CountFishingBait(selectBait)

			TalkFishermanDialogue({ __MskDecode("\119\150\158\169"), selectBait, __MskDecode("\120\167\150\155\169"), __MskDecode("\119\170\174"), __MskDecode("\120\164\163\155\158\167\162"), __MskDecode("\142\154\168") }, function()
				return CountFishingBait(selectBait) > v6
			end, 20)
		end

		return DetectRod() ~= nil
	end

	RunHiddenFishing = function()
		if not DetectRod() then
			if not BuyHiddenFishingGear() then
				HiddenNotify(__MskDecode("\124\154\169\169\158\163\156\085\150\085\123\158\168\157\158\163\156\085\135\164\153\085\155\167\164\162\085\169\157\154\085\123\158\168\157\154\167\162\150\163\085\155\164\167\085\120\157\154\155\092\168\085\128\158\168\168"), __MskDecode("\152\157\154\155\167\164\153"), __MskDecode("\168\169\150\167\169"))
				return __MskDecode("\124\154\169\085\150\085\123\158\168\157\158\163\156\085\135\164\153\085\155\167\164\162\085\169\157\154\085\123\158\168\157\154\167\162\150\163")
			end
			DetectRod()
		end

		local selectBait = Settings[__MskDecode("\136\154\161\154\152\169\085\119\150\158\169")] or __MskDecode("\119\150\168\158\152\085\119\150\158\169")
		local fishingData = localPlayer.Data:FindFirstChild(__MskDecode("\123\158\168\157\158\163\156\121\150\169\150"))
		fishingData = fishingData and fishingData:GetAttribute(__MskDecode("\136\154\161\154\152\169\154\153\119\150\158\169"))

		if not fishingData or fishingData == __MskDecode("\131\164\163\154") then
			if CountFishingBait(selectBait) > 0 then
				CommF:InvokeServer(__MskDecode("\129\164\150\153\126\169\154\162"), selectBait, { __MskDecode("\138\168\150\151\161\154\168") })
				task.wait(0.5)
			elseif not BuyHiddenFishingGear(selectBait) then
				return __MskDecode("\119\170\174\085\155\158\168\157\158\163\156\085\151\150\158\169\085\155\167\164\162\085\169\157\154\085\123\158\168\157\154\167\162\150\163")
			end
		end

		local fishSpot = HiddenEvent.fishSpot

		if fishSpot then
			fishSpot = tick() - (HiddenEvent.fishSpotAt or 0) > 120
		end

		if fishSpot then
			HiddenEvent.fishSpot = nil
		end

		if not HiddenEvent.fishSpot then
			local v6 = HiddenEvent
			local v7 = HiddenEvent
			local v8, v9 = FindHiddenWaterSpot()
			v6.fishSpot = v8
			v7.fishWater = v9
			HiddenEvent.fishSpotAt = tick()
		end

		local fishSpot2 = HiddenEvent.fishSpot
		if not fishSpot2 then
			return __MskDecode("\129\164\164\160\158\163\156\085\155\164\167\085\150\085\168\157\164\167\154\085\169\164\085\155\158\168\157\085\155\167\164\162")
		end

		if localPlayer:DistanceFromCharacter(fishSpot2) > 10 then
			HiddenMove(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
			return __MskDecode("\124\164\085\169\164\085\169\157\154\085\168\157\164\167\154\085\169\164\085\155\158\168\157")
		end
		HiddenHold(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
		pcall(RunFishingCycle)
		task.wait(0.4)
		return __MskDecode("\123\158\168\157\158\163\156\085\150\169\085\169\157\154\085\168\157\164\167\154\085\155\164\167\085\120\157\154\155\092\168\085\128\158\168\168")
	end

	GetHiddenFishCount = function()
		local tbl9 = {}

		for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
			tbl9[child.Name] = true
		end

		local v6, v7, v8 = ipairs(GetInventoryItems() or {})
		local n = 0

		for _, v9 in v6, v7, v8 do
			if tbl9[tostring(v9.Name)] then
				n = n + (tonumber(v9.Count) or 1)
			end
		end

		return n
	end

	PrepareHiddenChef = function(arg)
		if arg[__MskDecode("\136\154\150\102\100\133\158\167\150\169\154\085\139\158\161\161\150\156\154\100\120\157\154\155\092\168\085\128\158\168\168")] == true then
			return
		end

		if CountHiddenMaterial(__MskDecode("\142\154\169\158\085\123\170\167")) < 1 then
			HiddenEvent.current = __MskDecode("\120\157\154\155\092\168\085\128\158\168\168")
			HiddenEvent.prepUntil = tick() + 60
			SetHiddenStep(FarmHiddenMaterial(__MskDecode("\142\154\169\158\085\123\170\167"), 1) or __MskDecode("\123\150\167\162\085\142\154\169\158\085\123\170\167\085\155\164\167\085\120\157\154\155\092\168\085\128\158\168\168"))
			return true
		end

		if GetHiddenFishCount() < 1 then
			HiddenEvent.current = __MskDecode("\120\157\154\155\092\168\085\128\158\168\168")
			HiddenEvent.prepUntil = tick() + 60
			SetHiddenStep(RunHiddenFishing() or __MskDecode("\123\158\168\157\158\163\156\085\155\164\167\085\120\157\154\155\092\168\085\128\158\168\168"))
			return true
		end

		HiddenEvent.prepUntil = nil
	end

	GatherChefIngredients = function()
		local text = HiddenEvent.chefMissing and HiddenEvent.chefMissing.text or ""
		local v6 = string.lower(text)

		for k in pairs(HiddenMaterialMobs) do
			if string.find(text, k, 1, true) and CountHiddenMaterial(k) < 1 then
				local v7 = FarmHiddenMaterial(k)
				if v7 then
					return v7
				end
			end
		end

		local flag = string.find(v6, __MskDecode("\155\158\168\157"), 1, true) ~= nil

		if not flag then
			for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
				if string.find(text, child.Name, 1, true) then
					flag = true
					break
				end
			end
		end

		if flag then
			local v7 = RunHiddenFishing()
			if v7 then
				return v7
			end
		end

		if string.find(v6, __MskDecode("\162\150\169\154\167\158\150\161"), 1, true) or string.find(v6, __MskDecode("\158\163\156\167\154\153\158\154\163\169"), 1, true) then
			for k in pairs(HiddenMaterialMobs) do
				if CountHiddenMaterial(k) > 0 then
					return
				end
			end

			local v7 = FarmHiddenMaterial(__MskDecode("\142\154\169\158\085\123\170\167"), 1)
			if v7 then
				return v7
			end
		end
	end

	ResetHiddenMomentFlag = function(arg, arg2, arg3)
		for _, v6 in pairs(getgc()) do
			if type(v6) == __MskDecode("\155\170\163\152\169\158\164\163") and islclosure(v6) and debug.info(v6, __MskDecode("\163")) == arg2 and string.find(tostring(debug.info(v6, __MskDecode("\168"))), arg, 1, true) then
				local ok, result = pcall(debug.getupvalues, v6)

				if ok and type(result[arg3]) == __MskDecode("\151\164\164\161\154\150\163") then
					pcall(debug.setupvalue, v6, arg3, false)
				end
			end
		end
	end

	TalkHiddenQuestNpc = function(arg, arg2)
		pcall(function()
			local v6 = HiddenModules.NpcList.List[arg].DialogueCallback()

			if type(v6) == __MskDecode("\169\150\151\161\154") and type(v6.Get) == __MskDecode("\155\170\163\152\169\158\164\163") then
				v6:Get()
			end
		end)

		task.wait(0.6)
		local v6 = GetHiddenDialogueKey(arg)

		if v6 then
			pcall(HiddenModules.Guide.interactQuestGiver, v6)
		end

		return RunHiddenDialogue(arg2, 10)
	end

	RunHiddenDialogue = function(arg, arg2)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		local now = tick()
		HiddenEvent.dialogueBusy = tick() + (arg2 or 12) + 2
		local flag = false

		while true do local __brk = false repeat 
			task.wait(0.3)
			HiddenEvent.stallGrace = tick() + 20

			if PickHiddenDialogue(arg) then
				flag = true
			end

			local flag2 = flag and not DialogueController.Active

			if not flag2 then
				flag2 = tick() - now > (arg2 or 12)
			end

			if not flag2 then
				break
			end
			__brk = true break
		until true if __brk then break end end

		if flag and DialogueController.Active then
			task.wait(1)
			pcall(DialogueController.close)
		end

		return flag
	end

	HiddenSettle = function(arg, arg2)
		if not HiddenGoTo(arg, arg2) then
			HiddenEvent.arrived = nil
			return false
		end
		HiddenHold(CFrame.new(arg))
		HiddenEvent.arrived = HiddenEvent.arrived or tick()

		if not game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):HasTag(localPlayer, __MskDecode("\137\154\161\154\165\164\167\169\158\163\156")) then
			HiddenEvent.teleportTag = nil
		else
			HiddenEvent.teleportTag = HiddenEvent.teleportTag or tick()
		end

		local arrived = HiddenEvent.arrived
		local flag = tick() - arrived > 1.5

		if flag then
			flag = not HiddenEvent.teleportTag

			if not flag then
				local teleportTag = HiddenEvent.teleportTag
				flag = tick() - teleportTag > 6
			end
		end

		return flag
	end

	ListenHiddenMoment = function(arg, arg2)
		return ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg3, arg4, ...)
			if arg3 == arg then
				arg2(arg4, ...)
			end
		end)
	end

	HitHiddenPart = function(arg)
		if localPlayer:DistanceFromCharacter(arg.Position) > 12 then
			HiddenMove(arg.CFrame * CFrame.new(0, 0, 6))
			return
		end
		HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
		EquipHiddenWeapon(__MskDecode("\130\154\161\154\154"))

		if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
			HiddenEvent.lastHit = os.clock()
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(arg)
		end
	end

	IsHiddenEnemyMine = function(arg)
		local attribute = arg:GetAttribute(__MskDecode("\129\164\152\150\161\122\163\154\162\174"))
		if attribute and attribute ~= localPlayer.Name then
			return false
		end
		local num = tonumber(arg:GetAttribute(__MskDecode("\119\164\168\168\122\163\156\150\156\154\153\140\158\169\157")))
		if num and num ~= localPlayer.UserId and not arg:GetAttribute(__MskDecode("\119\164\168\168\126\163\153\158\152\150\169\164\167\118\172\150\160\154\163\154\153")) then
			return false
		end
		return true
	end

	IsHiddenTarget = function(arg)
		local humanoid = arg and arg.Parent and arg:FindFirstChildWhichIsA(__MskDecode("\125\170\162\150\163\164\158\153"))
		return humanoid ~= nil and humanoid.Health > 0 and arg:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) ~= nil and IsHiddenEnemyMine(arg)
	end

	FindHiddenEnemyNear = function(arg, arg2)
		local huge = math.huge
		local v6 = nil

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - arg).Magnitude <= arg2 then
				local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

				if v7 < huge then
					huge = v7
					v6 = child
				end
			end
		end

		return v6
	end

	FindHiddenEnemy = function(arg, arg2, arg3)
		local huge = math.huge
		local v6 = nil

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if table.find(arg, child.Name) and IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
				local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

				if v7 < huge then
					huge = v7
					v6 = child
				end
			end
		end

		return v6
	end

	HiddenDodge = { untilTime = 0, target = nil, animations = {}, connection = nil, watching = false }
	IsHiddenDodging = function()return HiddenDodge.target~=nil and tick()<HiddenDodge.untilTime;end
	TriggerHiddenDodge = function(c)if HiddenDodge.target then HiddenDodge.untilTime=math.max(HiddenDodge.untilTime,tick()+math.clamp(c,0.3,8));end;end

	IsHiddenBoss = function(arg)
		if arg:GetAttribute(__MskDecode("\119\164\168\168\126\163\153\158\152\150\169\164\167\118\172\150\160\154\163\154\153")) then
			return true
		end
		local v6 = ipairs
		local tbl9 = HiddenQuests or {}

		for _, v7 in v6(tbl9) do
			if v7.BossNames and table.find(v7.BossNames, arg.Name) then
				return true
			end
		end

		return false
	end

	OnHiddenEnemyAnimation = function(c)if c.Looped then return;end;local n,L=c.Animation and c.Animation.AnimationId or"",tick();local U=HiddenDodge.animations[n];if not U or L-U.since>20 then U={count=0,since=L};HiddenDodge.animations[n]=U;end;U.count=U.count+1;if U.count>4 then return;end;task.wait(0.05);if c.IsPlaying and c.Length>=0.9 then TriggerHiddenDodge(c.Length/math.max(c.Speed,0.1)+0.3);end;end
	OnHiddenEnemySkill = function(n)if not HiddenDodge.target then return;end;if not n:IsA(__MskDecode("\119\164\153\174\124\174\167\164"))and not n:IsA(__MskDecode("\119\164\153\174\133\164\168\158\169\158\164\163"))and not string.find(n.Name,__MskDecode("\128\158\119\161\150\168\169"),1,true)then return;end;local L=n.Parent;while L and L.Parent~=workspace.Enemies do L=L.Parent;end;local U=L and(L:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")));if not U or L~=HiddenDodge.target and  localPlayer :DistanceFromCharacter(U.Position)>70 then return;end;L=tick();TriggerHiddenDodge(1);while n.Parent and HiddenDodge.target and tick()-L<8 do TriggerHiddenDodge(0.5);task.wait(0.2);end;end

	WatchHiddenEnemy = function(target)
		if HiddenDodge.target == target then
			return
		end
		StopHiddenDodge()
		HiddenDodge.target = target
		local humanoid = target:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))

		if humanoid then
			humanoid = humanoid:FindFirstChildOfClass(__MskDecode("\118\163\158\162\150\169\164\167")) or humanoid
		end

		if humanoid then
			HiddenDodge.connection = humanoid.AnimationPlayed:Connect(OnHiddenEnemyAnimation)
		end

		if not HiddenDodge.watching then
			HiddenDodge.watching = true
			workspace.Enemies.DescendantAdded:Connect(OnHiddenEnemySkill)
		end
	end

	StopHiddenDodge = function()
		if HiddenDodge.connection then
			HiddenDodge.connection:Disconnect()
			HiddenDodge.connection = nil
		end

		table.clear(HiddenDodge.animations)
		HiddenDodge.target = nil
		HiddenDodge.untilTime = 0
	end

	GetHiddenFarmCFrame = function(c)local n,L=c.HumanoidRootPart,Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")]==__MskDecode("\119\161\164\173\085\123\167\170\158\169");local U=HiddenEvent.farmHeight or L and(getgenv().YPosFruit or 20)or 20;return n.CFrame*CFrame.new(L and-7 or 7,(function() if IsHiddenDodging() then return U+(IsHiddenBoss(c)and 40 or 25) else return U end end)(),0);end

	KillHiddenEnemy = function(fighting)
		local now = tick()
		local v6 = IsHiddenBoss(fighting)
		local n = v6 and 180 or 45
		HiddenEvent.fighting = fighting
		WatchHiddenEnemy(fighting)

		while true do local __brk = false repeat 
			task.wait()

			if not fighting:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
				__brk = true break
			else
				SizePart(fighting)

				if not v6 then
					BringMob(fighting)
				end

				UsedualFlock()
				local humanoidRootPart = fighting:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))

				if humanoidRootPart then
					local cFrame = humanoidRootPart.CFrame
					getgenv().AimPos = cFrame
				end

				HiddenMove(GetHiddenFarmCFrame(fighting))
				getgenv().ClickM1(fighting, true)
				if not (not IsHiddenTarget(fighting) or not Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] or tick() - now > n) then
					break
				end
				__brk = true break
			end
		until true if __brk then break end end

		HiddenEvent.fighting = nil
		StopHiddenDodge()
	end

	GetHiddenDialogueKey = function(arg)
		local v6 = HiddenModules.NpcList.List[arg]
		local tbl9 = {}
		local fn = nil

		fn = function(arg2, arg3)
			if type(arg2) ~= __MskDecode("\155\170\163\152\169\158\164\163") or tbl9[arg2] or arg3 > 3 then
				return nil
			end
			tbl9[arg2] = true
			local ok, result = pcall(debug.getconstants, arg2)
			local v7 = ipairs
			local tbl10 = ok and result or {}

			for _, v8 in v7(tbl10) do
				if type(v8) == __MskDecode("\168\169\167\158\163\156") and rawget(HiddenModules.Dialogues, v8) ~= nil then
					return v8
				end
			end

			local ok2, result2 = pcall(debug.getupvalues, arg2)
			local v8 = pairs
			result2 = ok2 and result2 or {}

			for _, v9 in v8(result2) do
				local flag = fn(v9, arg3 + 1) or type(v9) == __MskDecode("\169\150\151\161\154") and fn(rawget(v9, __MskDecode("\164\167\158\156\158\163\150\161")), arg3 + 1)
				if flag then
					return flag
				end
			end
		end

		return fn(v6 and v6.DialogueCallback, 0)
	end

	FindHiddenNpc = function(arg, arg2)
		for _, v6 in ipairs({ workspace.NPCs, ReplicatedStorage.NPCs }) do
			for _, child in ipairs(v6:GetChildren()) do
				if child:IsA(__MskDecode("\130\164\153\154\161")) and (child:GetPivot().Position - arg).Magnitude <= arg2 then
					return child
				end
			end
		end
	end

	ClaimHiddenReward = function()
		local v6 = HiddenModules.Guide.getRewardTracker()
		local target = v6 and v6.Options and v6.Options.Target
		HiddenEvent.rewardSeen = HiddenEvent.rewardSeen or {}

		if typeof(target) == __MskDecode("\139\154\152\169\164\167\104") then
			HiddenEvent.rewardSeen[tostring(target)] = { position = target, time = tick() }
		end

		local rewardLock = HiddenEvent.rewardLock
		local v7 = rewardLock and HiddenEvent.rewardSeen[tostring(rewardLock)]
		local flag = not v7
		local flag2

		if flag then
			flag2 = flag
		else
			local time_ = v7.time
			flag2 = tick() - time_ > 8
		end

		if not flag2 then
			flag2 = tick() < (HiddenEvent.skipped[__MskDecode("\135\154\172\150\167\153\111") .. tostring(rewardLock)] or 0)
		end

		if flag2 then
			local v8 = nil
			rewardLock = nil

			for k, v9 in pairs(HiddenEvent.rewardSeen) do
				local v10 = localPlayer:DistanceFromCharacter(v9.position)
				local time_ = v9.time
				local flag3 = tick() - time_ <= 8

				if flag3 then
					flag3 = tick() >= (HiddenEvent.skipped[__MskDecode("\135\154\172\150\167\153\111") .. k] or 0)
				end

				if flag3 and (not v8 or v10 < v8) then
					rewardLock = v9.position
					v8 = v10
				end
			end

			HiddenEvent.rewardLock = rewardLock
		end

		if typeof(rewardLock) ~= __MskDecode("\139\154\152\169\164\167\104") then
			return false
		end
		local reward = tostring(rewardLock)
		local v8 = FindHiddenNpc(rewardLock, 15)
		HiddenEvent.current = __MskDecode("\120\161\150\158\162\085\135\154\172\150\167\153")
		SetHiddenStep(__MskDecode("\137\150\161\160\085\169\164\085") .. (v8 and v8.Name or __MskDecode("\169\157\154\085\166\170\154\168\169\085\156\158\171\154\167")) .. __MskDecode("\085\155\164\167\085\167\154\172\150\167\153"))
		if not v8 then
			HiddenGoTo(rewardLock + Vector3.new(0, 5, 0), 20)
			return true
		end

		if HiddenSettle(rewardLock + Vector3.new(0, 1.5, 4), 10) then
			HiddenEvent.dialogueBusy = tick() + 12

			pcall(function()
				local v9 = HiddenModules.NpcList.List[v8.Name].DialogueCallback()

				if type(v9) == __MskDecode("\169\150\151\161\154") and type(v9.Get) == __MskDecode("\155\170\163\152\169\158\164\163") then
					v9:Get()
				end
			end)

			task.wait(1)
			local v9 = HiddenModules.Guide.getRewardTracker()
			local v10 = GetHiddenDialogueKey(v8.Name)

			if v10 and v9 and v9.Options and v9.Options.Target == rewardLock then
				HiddenModules.Guide.interactQuestGiver(v10)
			end

			HiddenEvent.checked = 0
			HiddenEvent.rewardSeen[tostring(rewardLock)] = nil
			HiddenEvent.rewardLock = nil
			local flag3 = false

			for i_ = 1, 8 do
				task.wait(0.5)
				local v11 = HiddenModules.Guide.getRewardTracker()
				flag3 = flag3 or v11 and v11.Options and v11.Options.Target == rewardLock
			end

			if flag3 then
				HiddenEvent.skipped[__MskDecode("\135\154\172\150\167\153\111") .. reward] = tick() + 300
				HiddenNotify(__MskDecode("\120\164\170\161\153\085\163\164\169\085\152\161\150\158\162\085\169\157\154\085\167\154\172\150\167\153\085\155\167\164\162\085") .. v8.Name .. __MskDecode("\097\085\167\154\169\167\174\085\161\150\169\154\167"), nil, __MskDecode("\172\150\167\163\158\163\156"))
			else
				HiddenNotify(__MskDecode("\120\161\150\158\162\154\153\085\167\154\172\150\167\153\085\155\167\164\162\085") .. v8.Name, nil, __MskDecode("\167\154\172\150\167\153"))
			end
		end

		return true
	end

	EquipHiddenWeapon = function(arg)
		local character = localPlayer.Character
		local v6 = NameWeapon(arg, true)
		local flag = not v6

		if flag then
			flag = os.clock() - (HiddenEvent.loadedWeapon or 0) > 5
		end

		if flag then
			HiddenEvent.loadedWeapon = os.clock()

			for _, v7 in ipairs(GetInventoryItems()) do
				if v7.Type == arg then
					CommF:InvokeServer(__MskDecode("\129\164\150\153\126\169\154\162"), v7.Name)
					task.wait(0.5)
					v6 = NameWeapon(arg, true)
					break
				end
			end
		end

		local flag2 = not v6 and arg == __MskDecode("\124\170\163")

		if flag2 then
			flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
		end

		if flag2 then
			HiddenEvent.boughtGun = os.clock()
			VxezeNotify(__MskDecode("\125\158\153\153\154\163\085\122\171\154\163\169"), __MskDecode("\131\164\085\156\170\163\085\158\163\085\151\150\152\160\165\150\152\160\085\164\167\085\158\163\171\154\163\169\164\167\174\097\085\151\170\174\158\163\156\085\150\085\136\161\158\163\156\168\157\164\169\085\155\164\167\085\169\157\154\085\166\170\154\168\169"), __MskDecode("\158\163\155\164"), { Key = __MskDecode("\157\158\153\153\154\163\151\170\174\156\170\163") })

			pcall(function()
				CommF:InvokeServer(__MskDecode("\119\170\174\126\169\154\162"), __MskDecode("\136\161\158\163\156\168\157\164\169"))
			end)

			task.wait(1)

			for _, v7 in ipairs(GetInventoryItems()) do
				if v7.Type == __MskDecode("\124\170\163") then
					CommF:InvokeServer(__MskDecode("\129\164\150\153\126\169\154\162"), v7.Name)
					task.wait(0.5)
					break
				end
			end

			v6 = NameWeapon(arg, true)
		end

		if v6 and v6.Parent ~= character then
			character.Humanoid:EquipTool(v6)
		end

		return v6
	end

	GetHiddenState = function(arg, arg2)
		HiddenEvent.states = HiddenEvent.states or {}
		local tbl9 = HiddenEvent.states[arg]

		if not tbl9 then
			tbl9 = {}
			HiddenEvent.states[arg] = tbl9

			ListenHiddenMoment(arg, function(arg3, ...)
				local v6 = tbl9
				local v7 = table.pack(...)
				local v8 = arg2
				v7.n = 3 + v7.n - 1
				table.move(v7, 1, v7.n, 3, v7)
				v7[1] = v6
				v7[2] = arg3
				v8(table.unpack(v7, 1, v7.n))
			end)
		end

		return tbl9
	end

	FindTaggedPartNear = function(arg, arg2)
		for _, v6 in ipairs(game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174"))) do
			if (v6.Position - arg).Magnitude <= arg2 then
				return v6
			end
		end
	end

	GetPrisonLocation = function(arg)
		local bonusMomentLocations = workspace.Map.Prison:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"), true)
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(arg, true)
		return bonusMomentLocations and bonusMomentLocations:GetPivot().Position
	end

	FindHiddenEnemyMatch = function(arg, arg2, arg3)
		local huge = math.huge
		local v6 = nil

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
				for _, v7 in ipairs(arg) do
					if string.find(child.Name, v7, 1, true) then
						local v8 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

						if v8 < huge then
							huge = v8
							v6 = child
						end

						break
					end
				end
			end
		end

		return v6
	end

	FindHiddenPromptNear = function(arg, arg2, arg3)
		local v6, v7, v8 = ipairs(arg)
		local v9 = nil
		local v10 = nil

		for _, v11 in v6, v7, v8 do
			for _, descendant in ipairs(v11:GetDescendants()) do
				if descendant:IsA(__MskDecode("\133\167\164\173\158\162\158\169\174\133\167\164\162\165\169")) and descendant.Enabled then
					local parent = descendant.Parent
					local worldPosition = parent:IsA(__MskDecode("\118\169\169\150\152\157\162\154\163\169")) and parent.WorldPosition or parent:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and parent.Position or parent:IsA(__MskDecode("\130\164\153\154\161")) and parent:GetPivot().Position
					local magnitude = worldPosition and (worldPosition - arg2).Magnitude

					if magnitude and magnitude <= arg3 and (not v9 or magnitude < v9) then
						v9 = magnitude
						v10 = descendant
					end
				end
			end
		end

		return v10
	end

	HoldHiddenPrompt = function(arg)
		if not pcall(function()
			arg:InputHoldBegin()
			task.wait(arg.HoldDuration + 0.35)
			arg:InputHoldEnd()
		end) and fireproximityprompt then
			pcall(fireproximityprompt, arg, arg.HoldDuration + 0.35)
		end
	end

	FindTaggedPartIn = function(arg)
		if not arg then
			return nil
		end
		local v6 = nil
		local v7 = nil

		for _, v8 in ipairs(game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174"))) do
			if v8:IsDescendantOf(arg) then
				local v9 = localPlayer:DistanceFromCharacter(v8.Position)

				if not v6 or v9 < v6 then
					v6 = v9
					v7 = v8
				end
			end
		end

		return v7
	end

	GetNpcPosition = function(arg)
		local v6 = workspace.NPCs:FindFirstChild(arg) or ReplicatedStorage.NPCs:FindFirstChild(arg)
		if v6 then
			return v6:GetPivot().Position
		end
		local v7 = require(ReplicatedStorage.NPCManager).getNPCsByName(arg)[1]
		local instance = v7 and v7._modelState and v7._modelState._instance
		return instance and instance:GetPivot().Position
	end

	HoistHiddenFlag = function(arg, arg2)
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		local tbl9 = {}
		local flag = false

		local v6 = ListenHiddenMoment(__MskDecode("\123\164\167\169\167\154\168\168\085\123\161\150\156\165\164\161\154"), function(arg3, arg4, arg5, arg6)
			if arg3 == __MskDecode("\136\157\154\161\161") and typeof(arg4) == __MskDecode("\139\154\152\169\164\167\104") then
				table.insert(tbl9, { position = arg4, time = tick() + (arg5 or 1.4), radius = arg6 or 9 })
			elseif arg3 == __MskDecode("\120\164\162\165\161\154\169\154\153") then
				flag = true
			end
		end)

		arg:FireServer(__MskDecode("\125\164\158\168\169"))
		local now = tick()
		local v7 = arg2

		while Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] and not flag and tick() - now < 100 and humanoidRootPart.Parent do
			task.wait(0.05)
			local flag2 = false

			for _, v8 in ipairs(tbl9) do
				local vector = Vector3.new(v7.X - v8.position.X, 0, v7.Z - v8.position.Z)

				if not flag2 then
					local n = v8.time + 0.5
					flag2 = tick() < n and vector.Magnitude < v8.radius + 4
				end
			end

			if flag2 then
				local v8 = nil

				for i_ = 0, 330, 30 do
					for _, v9 in ipairs({ 2, 7, 12, 15 }) do
						local n = arg2 + Vector3.new(math.cos(math.rad(i_)) * v9, 0, math.sin(math.rad(i_)) * v9)
						local v10, v11, v12 = ipairs(tbl9)
						local huge = math.huge

						for _, v13 in v10, v11, v12 do
							local n3 = v13.time + 0.5

							if tick() < n3 then
								local radius = v13.radius
								huge = math.min(huge, Vector3.new(n.X - v13.position.X, 0, n.Z - v13.position.Z).Magnitude - radius)
							end
						end

						if not v8 or huge > v8 then
							v8 = huge
							v7 = n
						end
					end
				end
			end

			if (humanoidRootPart.Position - v7).Magnitude > 1.5 then
				humanoidRootPart.CFrame = CFrame.new(v7)
			end

			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

			for i_ = #tbl9, 1, -1 do
				if tbl9[i_].time + 1.5 < tick() then
					table.remove(tbl9, i_)
				end
			end
		end

		v6:Disconnect()
		HiddenEvent.checked = 0
	end

	TalkHiddenNpc = function(arg, arg2)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		HiddenEvent.talking = tick() + 25

		local function fn()
			local v6 = DialogueController.getActiveDialogue()
			return v6 and v6._pageStack[#v6._pageStack]
		end

		pcall(DialogueController.close)
		task.wait(0.3)
		task.spawn(pcall, DialogueController.start, HiddenModules.NpcList.List[arg].DialogueCallback())
		local now = tick()
		local n = 0

		while true do local __brk = false repeat 
			if tick() - now < 20 and n < #arg2 then
				task.wait(0.4)
				local v6 = fn()

				if v6 then
					local options2 = v6._options or {}

					if #options2 == 0 then
						pcall(DialogueController.advance)
						break
					else
						local v7 = nil

						for _, v8 in ipairs(options2) do
							if table.concat(v8._text or {}, __MskDecode("\085")) == arg2[n + 1] then
								v7 = v8
							end
						end

						if v7 then
							n = n + (1)
							DialogueController.select(v7)
							task.wait(1)
							break
						end
					end
				else
					break
				end
			end

			__brk = true break
		until true if __brk then break end end

		task.wait(1)
		pcall(DialogueController.close)
		return n == #arg2
	end

	RunHiddenTempleIntel = function(arg)
		local v6 = GetHiddenState(__MskDecode("\137\154\162\165\161\154\085\126\163\169\154\161"), function(arg2, arg3, arg4, arg5)
			if arg3 == __MskDecode("\135\154\171\154\150\161") then
				arg2.revealed = tick()
				arg2.solved = arg5 == true
			elseif arg3 == __MskDecode("\136\169\164\167\162") then
				arg2.storm = arg4 == true
			elseif arg3 == __MskDecode("\120\161\154\150\167") or arg3 == __MskDecode("\121\167\164\165\165\154\153") then
				arg2.storm = false
				arg2.solved = false
				arg2.carrying = false
			end
		end)

		if not rawget(arg, __MskDecode("\125\158\153\153\154\163\124\170\150\167\153")) then
			local fireServer = arg.FireServer
			arg.HiddenGuard = true

			arg.FireServer = function(arg2, arg3, ...)
				if arg3 == __MskDecode("\136\169\167\170\152\160") then
					return
				end
				local v7 = table.pack(...)
				local v8 = fireServer
				v7.n = 3 + v7.n - 1
				table.move(v7, 1, v7.n, 3, v7)
				v7[1] = arg2
				v7[2] = arg3
				return v8(table.unpack(v7, 1, v7.n))
			end
		end

		if v6.carrying or v6.storm then
			local v7 = GetNpcPosition(__MskDecode("\136\160\174\085\134\170\154\168\169\085\124\158\171\154\167\085\103"))

			if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
				TalkHiddenNpc(__MskDecode("\136\160\174\085\134\170\154\168\169\085\124\158\171\154\167\085\103"), { __MskDecode("\137\157\154\085\164\161\153\085\169\154\162\165\161\154"), __MskDecode("\125\150\163\153\085\164\171\154\167\085\169\157\154\085\126\163\169\154\161") })
				HiddenEvent.checked = 0
				v6.carrying = false
			end

			return __MskDecode("\119\167\158\163\156\085\169\157\154\085\126\163\169\154\161\085\151\150\152\160\085\169\164\085\136\160\174\085\134\170\154\168\169\085\124\158\171\154\167\085\103")
		end

		local flag = not v6.revealed

		if not flag then
			local revealed = v6.revealed
			flag = tick() - revealed > 6
		end

		if flag then
			if HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
				local arrived = HiddenEvent.arrived

				if tick() - arrived > 9 then
					HiddenEvent.arrived = nil
					local v7 = GetNpcPosition(__MskDecode("\136\160\174\085\134\170\154\168\169\085\124\158\171\154\167\085\103"))
					local now = tick()

					while Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] and tick() - now < 60 do
						task.wait(0.3)
						if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
							TalkHiddenNpc(__MskDecode("\136\160\174\085\134\170\154\168\169\085\124\158\171\154\167\085\103"), { __MskDecode("\137\157\154\085\164\161\153\085\169\154\162\165\161\154"), __MskDecode("\126\092\161\161\085\156\154\169\085\158\169") })
							return __MskDecode("\118\152\152\154\165\169\085\137\157\154\085\164\161\153\085\169\154\162\165\161\154\085\166\170\154\168\169")
						end
					end

					return __MskDecode("\118\152\152\154\165\169\085\137\157\154\085\164\161\153\085\169\154\162\165\161\154\085\166\170\154\168\169")
				end
			end

			return __MskDecode("\122\163\169\154\167\085\169\157\154\085\164\161\153\085\169\154\162\165\161\154")
		end

		if not HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
			HiddenEvent.stallGrace = tick() + 5
			return __MskDecode("\124\164\085\151\150\152\160\085\158\163\169\164\085\169\157\154\085\164\161\153\085\169\154\162\165\161\154")
		end

		if not v6.solved then
			arg:FireServer(__MskDecode("\136\164\161\171\154\153"))
			task.wait(2)
			return __MskDecode("\137\170\167\163\085\169\157\154\085\152\164\158\161\168")
		end

		if arg:InvokeServer(__MskDecode("\137\150\160\154\126\163\169\154\161")) == true then
			v6.carrying = true
			HiddenNotify(__MskDecode("\137\164\164\160\085\169\157\154\085\126\163\169\154\161\097\085\167\170\163\163\158\163\156\085\151\150\152\160"), nil, __MskDecode("\155\164\170\163\153"))
		end

		return __MskDecode("\137\150\160\154\085\169\157\154\085\126\163\169\154\161")
	end

	RunHiddenLookout = function(arg)
		local response = arg:InvokeServer(__MskDecode("\136\169\150\167\169\118\169\169\154\162\165\169"))
		if type(response) ~= __MskDecode("\169\150\151\161\154") or type(response.Token) ~= __MskDecode("\168\169\167\158\163\156") or type(response.Manifest) ~= __MskDecode("\169\150\151\161\154") then
			return __MskDecode("\120\150\165\169\150\158\163\085\158\168\085\163\164\169\085\167\154\150\153\174\085\155\164\167\085\161\164\164\160\164\170\169\085\153\170\169\174"), true
		end
		local response2

		while Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] do repeat 
			local str2 = __MskDecode("\100\105\111\085\172\150\169\152\157\158\163\156\085") .. #response.Manifest .. __MskDecode("\085\168\157\158\165\168")
			SetHiddenStep(__MskDecode("\129\164\164\160\164\170\169\085\167\164\170\163\153\085") .. tostring(response.Round) .. str2)
			local now = tick()

			while true do local __brk = false repeat 
				response2 = arg:InvokeServer(__MskDecode("\132\151\168\154\167\171\150\169\158\164\163\123\158\163\158\168\157\154\153"), response.Token)
				local v6 = nil

				if type(response2) ~= __MskDecode("\169\150\151\161\154") then
					response2 = v6
					__brk = true break
				else
					if response2.Ready == false then
						task.wait(math.clamp(tonumber(response2.RetryAfter) or 1, 0.2, 5))
						response2 = nil
						if not (tick() - now > 120) then
							break
						end
					end

					__brk = true break
				end
			until true if __brk then break end end

			if not response2 then
				arg:InvokeServer(__MskDecode("\118\151\164\167\169\118\169\169\154\162\165\169"), response.Token)
				return __MskDecode("\129\164\164\160\164\170\169\085\164\151\168\154\167\171\150\169\158\164\163\085\155\150\158\161\154\153\097\085\167\154\169\167\174\158\163\156"), true
			end
			local n = 0

			for _, v6 in ipairs(response.Manifest) do
				if v6.Boat == response2.TargetBoat and v6.FlagColor == response2.TargetFlagColor then
					n = n + (1)
				end
			end

			local response3 = arg:InvokeServer(__MskDecode("\136\170\151\162\158\169\118\163\168\172\154\167"), response.Token, n)
			if type(response3) ~= __MskDecode("\169\150\151\161\154") then
				return __MskDecode("\129\164\164\160\164\170\169\085\150\163\168\172\154\167\085\172\150\168\085\167\154\159\154\152\169\154\153"), true
			end

			if response3.Correct ~= true then
				if type(response3.FinaleToken) == __MskDecode("\168\169\167\158\163\156") then
					arg:InvokeServer(__MskDecode("\123\158\163\158\168\157\123\158\163\150\161\154"), response3.FinaleToken)
				end

				HiddenNotify(__MskDecode("\129\164\164\160\164\170\169\085\162\158\168\152\164\170\163\169\154\153\085\093") .. n .. __MskDecode("\085") .. tostring(response2.TargetFlagColor) .. __MskDecode("\085") .. tostring(response2.TargetBoat) .. __MskDecode("\094\097\085\167\154\169\167\174\158\163\156"), nil, __MskDecode("\172\150\167\163\158\163\156"))
				return __MskDecode("\129\164\164\160\164\170\169\085\162\158\168\152\164\170\163\169\097\085\167\154\169\167\174\158\163\156")
			end

			if type(response3.NextRound) == __MskDecode("\169\150\151\161\154") and type(response3.NextRound.Token) == __MskDecode("\168\169\167\158\163\156") then
				response = response3.NextRound
				task.wait(1.25)
				break
			end

			if type(response3.FinaleToken) == __MskDecode("\168\169\167\158\163\156") then
				arg:InvokeServer(__MskDecode("\123\158\163\158\168\157\123\158\163\150\161\154"), response3.FinaleToken)
			end

			HiddenModules.Guide.interactQuestGiver(__MskDecode("\137\167\150\171\154\161\121\167\154\168\168\167\164\168\150"))
			HiddenEvent.checked = 0
			HiddenNotify(__MskDecode("\129\164\164\160\164\170\169\085\153\170\169\174\085\152\164\162\165\161\154\169\154"), nil, __MskDecode("\168\170\152\152\154\168\168"))
			return __MskDecode("\129\164\164\160\164\170\169\085\153\170\169\174\085\152\164\162\165\161\154\169\154")
		until true end

		return __MskDecode("\129\164\164\160\164\170\169\085\168\169\164\165\165\154\153")
	end

	BuildHiddenSnowman = function(arg)
		if not HiddenSettle(Vector3.new(1300, 60, -1450), 40) then
			return __MskDecode("\124\164\085\169\164\085\169\157\154\085\123\167\164\175\154\163\085\139\158\161\161\150\156\154\085\168\166\170\150\167\154")
		end
		local tbl9 = {}
		local flag = false

		local Snowman = ListenHiddenMoment(__MskDecode("\136\163\164\172\162\150\163"), function(arg2, arg3)
			if arg2 == __MskDecode("\136\154\169\170\165") and type(arg3) == __MskDecode("\169\150\151\161\154") then
				for k, v6 in pairs(arg3) do
					tbl9[k] = v6
				end
			elseif arg2 == __MskDecode("\118\161\158\171\154") then
				flag = true
			end
		end)

		arg:FireServer(__MskDecode("\126\163\158\169"))
		task.wait(3)
		if not next(tbl9) then
			Snowman:Disconnect()
			return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\168\163\164\172\085\165\158\161\154\168\085\164\163\085\123\167\164\175\154\163\085\139\158\161\161\150\156\154"), true
		end
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		local snowmanBallRemote = ReplicatedStorage.Remotes.SnowmanBallRemote
		local snowmanStackRemote = ReplicatedStorage.Remotes.SnowmanStackRemote
		local tbl10 = {}
		local tbl11 = {}
		HiddenEvent.snowSequence = (HiddenEvent.snowSequence or 0) + 1000

		local function fn()
			local v6 = HiddenEvent
			v6.snowSequence = v6.snowSequence + 1
			local tbl12 = {}

			for _, v7 in ipairs(tbl10) do
				table.insert(tbl12, { i = v7.i, c = v7.c, d = v7.d })
			end

			snowmanBallRemote:FireServer(HiddenEvent.snowSequence, tbl12)
		end

		local function fn2(arg2)
			local now = tick()
			HiddenEvent.arrived = nil

			while Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] and tick() - now < 60 do
				task.wait(0.1)
				fn()
				if HiddenSettle(arg2, 8) then
					return true
				end
			end
		end

		local n = 0
		local cframe = nil

		for k, v6 in pairs(tbl9) do local __brk = false repeat 
			if not (not Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] or not fn2(v6.Position + Vector3.new(0, 3, 0))) then
				SetHiddenStep(__MskDecode("\135\164\161\161\085\168\163\164\172\151\150\161\161\085") .. n + 1 .. __MskDecode("\100\104"))
				arg:FireServer(__MskDecode("\124\167\150\151\136\163\164\172\151\150\161\161"), k)
				n = n + (1)
				local tbl12 = { i = n, c = humanoidRootPart.CFrame, d = 5 }
				table.insert(tbl10, tbl12)
				local n3 = humanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
				local vector = n3.Magnitude < 0.1 and Vector3.new(0, 0, -1) or n3.Unit

				for i_ = 3.5, 315, 3.5 do
					task.wait(0.066666666666666666)
					tbl12.d = math.clamp(i_ / 300, 0, 1) * 10 + 5
					tbl12.c = CFrame.new(humanoidRootPart.Position + vector * (tbl12.d / 2 + 2.5))
					fn()
				end

				if not cframe then
					cframe = CFrame.new(tbl12.c.Position - Vector3.new(0, tbl12.d / 2, 0))
				else
					SetHiddenStep(__MskDecode("\136\169\150\152\160\085\168\163\164\172\151\150\161\161\085") .. n .. __MskDecode("\100\104"))
					fn2(cframe.Position + Vector3.new(0, 3, 12))
					tbl12.c = CFrame.new(cframe.Position + Vector3.new(0, 7.5, 0))
					fn()
					task.wait(0.2)
					table.insert(tbl11, 15)

					if #tbl11 == 1 then
						table.insert(tbl11, 15)
					end

					tbl10 = {}
					fn()
					snowmanStackRemote:FireServer(tbl11, cframe)
				end

				task.wait(1)
				break
			end

			__brk = true break
		until true if __brk then break end end

		local now = tick()

		while true do local __brk = false repeat 
			task.wait(0.5)
			if not (flag or tick() - now > 8) then
				break
			end
			__brk = true break
		until true if __brk then break end end

		Snowman:Disconnect()

		if flag then
			task.wait(2)
			arg:FireServer(__MskDecode("\123\158\163\158\168\157\154\153"))
			HiddenEvent.checked = 0
			HiddenNotify(__MskDecode("\136\163\164\172\162\150\163\085\158\168\085\150\161\158\171\154\085\150\156\150\158\163"), nil, __MskDecode("\155\164\170\163\153"))
			return __MskDecode("\136\163\164\172\162\150\163\085\151\170\158\161\169")
		end

		tbl10 = {}
		fn()
		return __MskDecode("\136\163\164\172\162\150\163\085\155\150\158\161\154\153\097\085\167\154\169\167\174\158\163\156"), true
	end

	FaceHiddenTarget = function(arg)
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, Vector3.new(arg.X, humanoidRootPart.Position.Y, arg.Z))
		workspace.CurrentCamera.CFrame = CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 2, 0), arg)
	end

	GetHiddenFruitM1 = function()
		local v6 = NameWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169"))
		local character = localPlayer.Character

		if v6 then
			v6 = character and character:FindFirstChild(v6) or localPlayer.Backpack:FindFirstChild(v6)
		end

		return v6
	end

	NotifyHiddenFruitM1 = function(arg)
		if os.clock() - (HiddenEvent.fruitNotified or -300) < 300 then
			return
		end
		HiddenEvent.fruitNotified = os.clock()
		local value = localPlayer.Data.DevilFruit.Value
		VxezeNotify(__MskDecode("\125\158\153\153\154\163\085\122\171\154\163\169"), (value == "" and __MskDecode("\142\164\170\085\157\150\171\154\085\163\164\085\119\161\164\173\085\123\167\170\158\169") or value .. __MskDecode("\085\157\150\168\085\163\164\085\130\102\085\150\169\169\150\152\160")) .. __MskDecode("\097\085\165\161\154\150\168\154\085\154\150\169\085\150\085\119\161\164\173\085\123\167\170\158\169\085\169\157\150\169\085\157\150\168\085\130\102\085\093\161\154\155\169\085\152\161\158\152\160\094\085\155\164\167\085") .. arg, __MskDecode("\172\150\167\163\158\163\156"), { Duration = 10 })
	end

	FindHiddenFruitTool = function()
		for _, v6 in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
			for _, child in ipairs(v6:GetChildren()) do
				if child:IsA(__MskDecode("\137\164\164\161")) and child:FindFirstChild(__MskDecode("\122\150\169\135\154\162\164\169\154")) then
					return child
				end
			end
		end
	end

	EnsureHiddenFruit = function(arg)
		if GetHiddenFruitM1() then
			return true
		end

		if localPlayer.Data.DevilFruit.Value ~= "" then
			return false, __MskDecode("\174\164\170\167\085\154\150\169\154\163\085\155\167\170\158\169\085\157\150\168\085\163\164\085\130\102\085\150\169\169\150\152\160")
		end
		local v6 = FindHiddenFruitTool()

		if not v6 then
			local v7 = TakeFruitInventory()
			if not v7 then
				return false, __MskDecode("\163\164\085\119\161\164\173\085\123\167\170\158\169\085\158\163\085\151\150\152\160\165\150\152\160\085\164\167\085\158\163\171\154\163\169\164\167\174\097\085\168\160\158\165\165\158\163\156\085\169\157\158\168\085\166\170\154\168\169")
			end
			VxezeNotify(__MskDecode("\125\158\153\153\154\163\085\122\171\154\163\169"), __MskDecode("\129\164\150\153\158\163\156\085") .. v7 .. __MskDecode("\085\155\167\164\162\085\158\163\171\154\163\169\164\167\174\085\169\164\085\154\150\169\085\155\164\167\085") .. tostring(arg), __MskDecode("\158\163\155\164"), { Key = __MskDecode("\157\158\153\153\154\163\161\164\150\153\155\167\170\158\169") })
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\129\164\150\153\123\167\170\158\169"), v7)
			local now = tick()

			while true do local __brk = false repeat 
				task.wait(0.3)
				v6 = FindHiddenFruitTool()
				if not (v6 or tick() - now > 4) then
					break
				end
				__brk = true break
			until true if __brk then break end end

			if not v6 then
				return false, __MskDecode("\152\164\170\161\153\085\163\164\169\085\161\164\150\153\085\150\085\119\161\164\173\085\123\167\170\158\169\085\155\167\164\162\085\158\163\171\154\163\169\164\167\174\097\085\168\160\158\165\165\158\163\156\085\169\157\158\168\085\166\170\154\168\169")
			end
		end

		pcall(function()
			localPlayer.Character.Humanoid:EquipTool(v6)
		end)

		task.wait(0.4)
		local eatRemote = v6:FindFirstChild(__MskDecode("\122\150\169\135\154\162\164\169\154"))

		if eatRemote then
			pcall(function()
				eatRemote:InvokeServer(__MskDecode("\122\150\169"))
			end)
		end

		local now = tick()

		while true do local __brk = false repeat 
			task.wait(0.3)
			if not (localPlayer.Data.DevilFruit.Value ~= "" or tick() - now > 4) then
				break
			end
			__brk = true break
		until true if __brk then break end end

		if localPlayer.Data.DevilFruit.Value == "" then
			return false, __MskDecode("\152\164\170\161\153\085\163\164\169\085\154\150\169\085\169\157\154\085\119\161\164\173\085\123\167\170\158\169\097\085\168\160\158\165\165\158\163\156\085\169\157\158\168\085\166\170\154\168\169")
		end
		VxezeNotify(__MskDecode("\125\158\153\153\154\163\085\122\171\154\163\169"), __MskDecode("\118\169\154\085") .. tostring(localPlayer.Data.DevilFruit.Value) .. __MskDecode("\085\155\164\167\085") .. tostring(arg), __MskDecode("\168\170\152\152\154\168\168"), { Key = __MskDecode("\157\158\153\153\154\163\150\169\154\155\167\170\158\169") })
		task.wait(1.5)
		if not GetHiddenFruitM1() then
			return false, __MskDecode("\169\157\154\085\154\150\169\154\163\085\155\167\170\158\169\085\157\150\168\085\163\164\085\130\102\085\150\169\169\150\152\160")
		end
		return true
	end

	UseHiddenSkillAt = function(arg)
		if not EquipHiddenWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169")) then
			return false
		end
		local skills = localPlayer.PlayerGui.Main:FindFirstChild(__MskDecode("\136\160\158\161\161\168"))
		skills = skills and skills:FindFirstChild(localPlayer.Data.DevilFruit.Value)
		local v6 = nil

		for _, v7 in ipairs({ __MskDecode("\143"), __MskDecode("\141"), __MskDecode("\120"), __MskDecode("\139"), __MskDecode("\123") }) do
			local v8 = skills and skills:FindFirstChild(v7)
			local title = v8 and v8:FindFirstChild(__MskDecode("\137\158\169\161\154"))
			local cooldown = v8 and v8:FindFirstChild(__MskDecode("\120\164\164\161\153\164\172\163"))
			if v8 and (not title or not title:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) or title.TextColor3.R > 0.9) and (not cooldown or cooldown.Size.X.Scale <= 0) then
				v6 = v7
				break
			end
		end

		if not skills then
			HiddenEvent.skillIndex = (HiddenEvent.skillIndex or 0) % 4 + 1
			v6 = ({ __MskDecode("\143"), __MskDecode("\141"), __MskDecode("\120"), __MskDecode("\139") })[HiddenEvent.skillIndex]
		end

		if not v6 then
			task.wait(0.5)
			return true
		end
		FaceHiddenTarget(arg.Position)

		pcall(function()
			VirtualInputManager:SendKeyEvent(true, v6, false, game)
		end)

		task.wait(0.1)

		pcall(function()
			VirtualInputManager:SendKeyEvent(false, v6, false, game)
		end)

		task.wait(1.5)
		return true
	end

	ShootHiddenGunAt = function(arg)
		local Gun = EquipHiddenWeapon(__MskDecode("\124\170\163"))
		local flag = not Gun
		local flag2

		if flag then
			flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
		else
			flag2 = flag
		end

		if flag2 then
			HiddenEvent.boughtGun = os.clock()
			CommF:InvokeServer(__MskDecode("\119\170\174\126\169\154\162"), __MskDecode("\136\161\158\163\156\168\157\164\169"))
			return false
		end

		if flag then
			return false
		end
		FaceHiddenTarget(arg.Position)
		task.wait(0.1)
		local v6 = workspace.CurrentCamera:WorldToViewportPoint(arg.Position)
		local v7 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]

		if type(v7) == __MskDecode("\155\170\163\152\169\158\164\163") and debug.info(v7, __MskDecode("\163")) == __MskDecode("\168\157\164\164\169\124\170\163") and Gun.Parent == localPlayer.Character then
			local guiInset = game:GetService(__MskDecode("\124\170\158\136\154\167\171\158\152\154")):GetGuiInset()

			pcall(v7, Gun, {
				UserInputType = Enum.UserInputType.Touch,
				Position = Vector3.new(v6.X - guiInset.X, v6.Y - guiInset.Y, 0),
			})
		else
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
			end)

			task.wait(0.05)

			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
			end)
		end

		task.wait(1.2)
		return true
	end

	GetHiddenRaidHint = function()
		local flag = not HiddenEvent.hint

		if not flag then
			local time_ = HiddenEvent.hint.time
			flag = tick() - time_ > 20
		end

		if flag then
			local ok, result = pcall(function()
				return ReplicatedStorage.Modules.Net[__MskDecode("\135\123\100\135\154\166\170\154\168\169\131\154\173\169\135\150\158\153\125\158\163\169")]:InvokeServer()
			end)

			HiddenEvent.hint = { time = tick(), data = ok and type(result) == __MskDecode("\169\150\151\161\154") and result or {} }

			if HiddenEvent.hint.data.Island and tonumber(HiddenEvent.hint.data.Seconds) then
				HiddenEvent.expectedBoss = {
					key = os.date(__MskDecode("\086\090\142\090\162\090\153\090\125"), os.time() + tonumber(HiddenEvent.hint.data.Seconds) + 5),
					hint = HiddenEvent.hint.data,
				}
			end
		end

		local expectedBoss = HiddenEvent.expectedBoss
		if not HiddenEvent.hint.data.Island and expectedBoss and expectedBoss.key == os.date(__MskDecode("\086\090\142\090\162\090\153\090\125")) and os.date(__MskDecode("\086\095\169")).min < 8 then
			return { Island = expectedBoss.hint.Island, Boss = expectedBoss.hint.Boss, State = __MskDecode("\137\167\158\156\156\154\167\154\153"), Seconds = 0 }
		end
		return HiddenEvent.hint.data
	end

	FindHiddenBoss = function(arg, arg2)
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			local position = child:GetPivot().Position

			if IsHiddenTarget(child) and ((position - arg2).Magnitude < 1500 or localPlayer:DistanceFromCharacter(position) < 1500) then
				for _, v6 in ipairs(arg) do
					if string.find(child.Name, v6, 1, true) then
						return child
					end
				end
			end
		end
	end

	GetChargedClouds = function()
		return GetHiddenState(__MskDecode("\122\161\154\152\169\167\158\152\085\123\158\156\157\169\158\163\156\085\137\154\150\152\157\154\167"), function(arg, arg2, arg3, arg4)
			if arg2 == __MskDecode("\120\157\150\167\156\154") and typeof(arg3) == __MskDecode("\126\163\168\169\150\163\152\154") then
				arg[arg3] = arg[arg3] or {}

				if typeof(arg4) == __MskDecode("\126\163\168\169\150\163\152\154") and not table.find(arg[arg3], arg4) then
					table.insert(arg[arg3], arg4)
				end
			elseif arg2 == __MskDecode("\136\165\161\158\169") and typeof(arg3) == __MskDecode("\126\163\168\169\150\163\152\154") and type(arg4) == __MskDecode("\169\150\151\161\154") then
				arg[arg3] = arg[arg3] or {}

				for _, v6 in ipairs(arg4) do
					table.insert(arg[arg3], v6)
				end
			elseif arg2 == __MskDecode("\119\167\154\150\160") and typeof(arg3) == __MskDecode("\126\163\168\169\150\163\152\154") then
				arg[arg3] = nil
			end
		end)
	end

	HitChargedCloud = function()
		for k, v6 in pairs(GetChargedClouds()) do
			local M1HitRegistry = nil

			for _, v7 in ipairs(v6) do
				if v7.Parent and v7:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) then
					M1HitRegistry = v7
					break
				else
					M1HitRegistry = nil
				end
			end

			M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) and k
			if M1HitRegistry then
				HitHiddenPart(M1HitRegistry)
				return true
			end
			GetChargedClouds()[k] = nil
		end
	end

	PlayHiddenBellTune = function(arg, arg2)
		for i_, note in ipairs(arg.notes) do
			local str2 = tostring(note)
			local n = arg.start + (i_ - 1) * arg.beat
			local v6 = workspace
			local n3 = n + arg.good

			if v6:GetServerTimeNow() <= n3 then
				if str2 == __MskDecode("\123\167\170\158\169") and not GetHiddenFruitM1() then
					pcall(EnsureHiddenFruit, __MskDecode("\122\152\157\164\154\168\085\137\157\167\164\170\156\157\085\169\157\154\085\120\161\164\170\153\168"))
				end

				local v7 = EquipHiddenWeapon(str2 == __MskDecode("\123\167\170\158\169") and __MskDecode("\119\161\164\173\085\123\167\170\158\169") or str2)

				while true do local __brk = false repeat 
					task.wait()

					if v7 and v7.Parent ~= localPlayer.Character then
						pcall(localPlayer.Character.Humanoid.EquipTool, localPlayer.Character.Humanoid, v7)
					end

					if not (workspace:GetServerTimeNow() >= n - 0.08 or not Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")]) then
						break
					end
					__brk = true break
				until true if __brk then break end end

				FaceHiddenTarget(arg2.Position)

				if str2 == __MskDecode("\124\170\163") and v7 then
					local v8 = workspace.CurrentCamera:WorldToViewportPoint(arg2.Position)
					local v9 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]

					if type(v9) == __MskDecode("\155\170\163\152\169\158\164\163") and v7.Parent == localPlayer.Character then
						local guiInset = game:GetService(__MskDecode("\124\170\158\136\154\167\171\158\152\154")):GetGuiInset()

						pcall(v9, v7, {
							UserInputType = Enum.UserInputType.Touch,
							Position = Vector3.new(v8.X - guiInset.X, v8.Y - guiInset.Y, 0),
						})
					else
						pcall(function()
							VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, true, game, 0)
						end)

						pcall(function()
							VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, false, game, 0)
						end)
					end
				elseif str2 == __MskDecode("\123\167\170\158\169") and v7 then
					pcall(function()
						VirtualInputManager:SendKeyEvent(true, __MskDecode("\143"), false, game)
					end)

					pcall(function()
						VirtualInputManager:SendKeyEvent(false, __MskDecode("\143"), false, game)
					end)
				elseif str2 == __MskDecode("\123\167\170\158\169") then
					NotifyHiddenFruitM1(__MskDecode("\122\152\157\164\154\168\085\137\157\167\164\170\156\157\085\169\157\154\085\120\161\164\170\153\168"))
				end

				if str2 ~= __MskDecode("\124\170\163") then
					HiddenModules.RegisterAttack:FireServer(0.3)
					HiddenModules.RegisterHit:FireServer(arg2)
				end
			end
		end

		HiddenEvent.bellQuiet = tick() + 6
		task.wait(1)
	end

	FindHiddenRaidShip = function(arg)
		local v6 = nil
		local v7

		local function fn(arg2)
			for _, child in ipairs(arg2:GetChildren()) do
				if child:IsA(__MskDecode("\130\164\153\154\161")) and child ~= workspace.Map then
					local v8 = string.lower(child.Name)

					if string.find(v8, __MskDecode("\168\157\158\165"), 1, true) or string.find(v8, __MskDecode("\151\167\158\156\150\153\154"), 1, true) or string.find(v8, __MskDecode("\156\150\161\161\154\164\163"), 1, true) or string.find(v8, __MskDecode("\151\164\150\169"), 1, true) then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)

						if ok then
							local magnitude = (result - arg).Magnitude

							if magnitude < 2500 and (not v7 or magnitude < v7) then
								v6 = child
								v7 = magnitude
							end
						end
					end
				end
			end
		end

		fn(workspace)
		fn(workspace.Map)
		fn(workspace.Enemies)
		return v6
	end

	ListHiddenRaidShips = function(arg)
		local tbl9 = {}

		local function fn(arg2)
			for _, child in ipairs(arg2:GetChildren()) do
				if child:IsA(__MskDecode("\130\164\153\154\161")) and child ~= workspace.Map then
					local v6 = string.lower(child.Name)

					if string.find(v6, __MskDecode("\151\167\158\156\150\153\154"), 1, true) or string.find(v6, __MskDecode("\168\157\158\165"), 1, true) or string.find(v6, __MskDecode("\156\150\161\161\154\164\163"), 1, true) then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)

						if ok and (result - arg).Magnitude < 3000 then
							table.insert(tbl9, { model = child, pos = result, dist = (result - arg).Magnitude })
						end
					end
				end
			end
		end

		fn(workspace.Enemies)
		fn(workspace)
		fn(workspace.Map)

		table.sort(tbl9, function(arg2, arg3)
			return arg2.dist < arg3.dist
		end)

		return tbl9
	end

	ListenHiddenRaidChat = function()
		if HiddenEvent.raidChat then
			return
		end
		local tbl9 = {}

		for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
			if (descendant:IsA(__MskDecode("\135\154\162\164\169\154\122\171\154\163\169")) or descendant:IsA(__MskDecode("\138\163\167\154\161\158\150\151\161\154\135\154\162\164\169\154\122\171\154\163\169"))) and string.find(descendant.Name, __MskDecode("\120\157\150\169"), 1, true) then
				table.insert(tbl9, descendant)
			end
		end

		if #tbl9 == 0 then
			return
		end
		HiddenEvent.raidChat = true

		local function fn(...)
			local str2 = ""

			local function fn2(arg)
				if type(arg) == __MskDecode("\168\169\167\158\163\156") then
					str2 = str2 .. (__MskDecode("\085") .. arg)
				elseif type(arg) == __MskDecode("\169\150\151\161\154") then
					for _, v6 in pairs(arg) do
						if type(v6) == __MskDecode("\168\169\167\158\163\156") then
							str2 = str2 .. (__MskDecode("\085") .. v6)
						end
					end
				end
			end

			for _, v6 in ipairs({ ... }) do
				fn2(v6)
			end

			str2 = string.lower(str2)

			if string.find(str2, __MskDecode("\165\158\167\150\169\154\085\168\150\158\161\168"), 1, true) or string.find(str2, __MskDecode("\155\161\154\154\169\085\172\158\161\161\085\151\154"), 1, true) or string.find(str2, __MskDecode("\161\164\164\160\164\170\169\168\085\157\150\171\154\085\168\165\164\169\169\154\153"), 1, true) then
				HiddenEvent.raidWarn = tick()
				HiddenNotify(__MskDecode("\133\158\167\150\169\154\085\155\161\154\154\169\085\168\165\164\169\169\154\153\097\085\162\150\163\163\158\163\156\085\169\157\154\085\155\164\167\169\167\154\168\168\085\152\150\163\163\164\163\168"), __MskDecode("\167\150\158\153\172\150\167\163") .. math.floor(tick() / 60), __MskDecode("\155\164\170\163\153"))
			end
		end

		for _, v6 in ipairs(tbl9) do
			v6.OnClientEvent:Connect(fn)
		end
	end

	GetCannonAimState = function(arg)
		if HiddenEvent.cannonState and HiddenEvent.cannonState.seat == arg then
			return HiddenEvent.cannonState
		end

		if tick() - (HiddenEvent.cannonScanAt or 0) < 3 then
			return nil
		end
		HiddenEvent.cannonScanAt = tick()

		for _, v6 in pairs(getgc(true)) do
			if type(v6) == __MskDecode("\169\150\151\161\154") and rawget(v6, __MskDecode("\169\150\167\156\154\169\142\150\172")) ~= nil and rawget(v6, __MskDecode("\168\154\150\169")) == arg then
				HiddenEvent.cannonState = v6
				return v6
			end
		end
	end

	SetCannonAim = function(arg, arg2)
		local center = arg.center
		local position = arg.seat.Position
		local vector = Vector3.new(arg2.X - center.X, 0, arg2.Z - center.Z)
		if vector.Magnitude < 40 then
			return
		end
		local vector2 = Vector3.new(arg2.X - position.X, 0, arg2.Z - position.Z)
		local restForward = vector2.Magnitude <= 0.01 and arg.restForward or vector2.Unit
		local n = math.clamp(arg2.Y - position.Y, -300, 60)
		local n3 = position + restForward * math.clamp(vector2.Magnitude, 8, 700) + Vector3.new(0, n, 0)
		local restForward2 = arg.restForward
		local targetYaw = (math.atan2(vector.Unit.X, vector.Unit.Z) - math.atan2(restForward2.X, restForward2.Z) + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931
		local n4 = math.max(Vector3.new(n3.X - position.X, 0, n3.Z - position.Z).Magnitude, 8) / 180
		local targetPitch = math.clamp(math.atan2((n3.Y - position.Y + 2.25 + 0.5 * workspace.Gravity * n4 * n4) / n4, 180), 0, 1.1344640137963142)
		arg.targetYaw = targetYaw
		arg.targetPitch = targetPitch
		arg.yaw = targetYaw
		arg.pitch = targetPitch
		arg.yawVel = 0
		local model = arg.model
		local parent

		if model then
			parent = model
		else
			parent = arg.seat and arg.seat.Parent
		end

		local remotes = ReplicatedStorage:FindFirstChild(__MskDecode("\135\154\162\164\169\154\168"))
		remotes = remotes and remotes:FindFirstChild(__MskDecode("\130\150\167\158\163\154\119\170\168\169\154\167\118\158\162"))
		local flag = parent and remotes

		if flag then
			flag = tick() - (HiddenEvent.cannonRelay or 0) > 0.05
		end

		if flag then
			HiddenEvent.cannonRelay = tick()

			pcall(function()
				remotes:FireServer(parent, targetYaw, targetPitch)
			end)
		end
	end

	AimHiddenCannon = function(cannonTarget)
		local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
		local humanoid = localPlayer.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		local seatPart = humanoid and humanoid.SeatPart

		if not seatPart or seatPart.Parent.Name ~= __MskDecode("\130\150\167\158\163\154\119\170\168\169\154\167\120\150\163\163\164\163") then
			local v6 = ipairs
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
			local v7 = nil
			seatPart = nil

			for _, bonusMomentLocation in v6(bonusMomentLocations) do
				local seat = bonusMomentLocation.Name == __MskDecode("\130\150\167\158\163\154\119\170\168\169\154\167\120\150\163\163\164\163") and bonusMomentLocation:FindFirstChild(__MskDecode("\136\154\150\169"))
				local flag

				if seat then
					flag = not seat.Occupant or seat.Occupant.Parent == localPlayer.Character
				else
					flag = seat
				end

				if flag then
					local magnitude = (seat.Position - cannonTarget).Magnitude

					if not v7 or magnitude < v7 then
						v7 = magnitude
						seatPart = seat
					end
				end
			end

			if not seatPart then
				return false
			end

			if localPlayer:DistanceFromCharacter(seatPart.Position) > 10 then
				HiddenMove(seatPart.CFrame * CFrame.new(0, 4, 0))
				return true
			end
			HiddenRelease()
			TweenManager.CancelTweenOnly()
			localPlayer.Character.HumanoidRootPart.CFrame = seatPart.CFrame * CFrame.new(0, 2, 0)
			task.wait(0.2)
			seatPart:Sit(humanoid)
			task.wait(0.6)
			HiddenEvent.cannonState = nil
		end

		local v6 = GetCannonAimState(seatPart)
		if not v6 then
			return false
		end
		HiddenEvent.cannonTarget = cannonTarget

		if not HiddenEvent.cannonLoop then
			HiddenEvent.cannonLoop = game:GetService(__MskDecode("\135\170\163\136\154\167\171\158\152\154")).RenderStepped:Connect(function(...) end)
		end

		pcall(SetCannonAim, v6, cannonTarget)
		task.wait(0.2)
		return true
	end

	FireHiddenCannon = function(arg)
		local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
		local v6 = ipairs
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
		local v7 = nil
		local v8 = nil

		for _, bonusMomentLocation in v6(bonusMomentLocations) do
			local seat = bonusMomentLocation.Name == __MskDecode("\130\150\167\158\163\154\119\170\168\169\154\167\120\150\163\163\164\163") and bonusMomentLocation:FindFirstChild(__MskDecode("\136\154\150\169"))

			if seat and (not seat.Occupant or seat.Occupant.Parent == localPlayer.Character) then
				local magnitude = (seat.Position - arg).Magnitude

				if not v7 or magnitude < v7 then
					v7 = magnitude
					v8 = seat
				end
			end
		end

		if not v8 then
			return false
		end
		local humanoid = localPlayer.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))

		if humanoid.SeatPart ~= v8 then
			if localPlayer:DistanceFromCharacter(v8.Position) > 8 then
				HiddenMove(v8.CFrame * CFrame.new(0, 3, 0))
				return true
			end
			HiddenRelease()
			TweenManager.CancelTweenOnly()
			localPlayer.Character.HumanoidRootPart.CFrame = v8.CFrame * CFrame.new(0, 2, 0)
			task.wait(0.2)
			v8:Sit(humanoid)
			task.wait(0.5)
		end

		local currentCamera = workspace.CurrentCamera
		currentCamera.CFrame = CFrame.lookAt(v8.Position + Vector3.new(0, 12, 0) + (v8.Position - arg).Unit * 10, arg)
		task.wait(0.1)
		local v9, v10 = currentCamera:WorldToViewportPoint(arg)

		if v10 then
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, true, game, 0)
			end)

			task.wait(0.05)

			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, false, game, 0)
			end)
		end

		task.wait(0.6)
		return true
	end

	ShootHiddenCannon = function(arg)
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
		humanoid = humanoid and humanoid.SeatPart
		if not humanoid or humanoid.Parent.Name ~= __MskDecode("\130\150\167\158\163\154\119\170\168\169\154\167\120\150\163\163\164\163") then
			return false
		end

		if tick() - (HiddenEvent.cannonShot or 0) < 1.2 then
			return true
		end
		local currentCamera = workspace.CurrentCamera
		local v6, v7 = currentCamera:WorldToViewportPoint(arg)

		if not v7 then
			currentCamera.CFrame = CFrame.lookAt(humanoid.Position + Vector3.new(0, 10, 0) + (humanoid.Position - arg).Unit * 8, arg)
			task.wait(0.12)
			v6, v7 = currentCamera:WorldToViewportPoint(arg)
		end

		if not v7 then
			return false
		end
		HiddenEvent.cannonShot = tick()

		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
		end)

		task.wait(0.06)

		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
		end)

		return true
	end

	LeaveHiddenCannon = function()
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))

		if humanoid and humanoid.SeatPart and humanoid.SeatPart.Parent.Name == __MskDecode("\130\150\167\158\163\154\119\170\168\169\154\167\120\150\163\163\164\163") then
			humanoid.Sit = false
			humanoid.Jump = true
		end
	end

	AttackHiddenSpot = function(arg)
		if localPlayer:DistanceFromCharacter(arg.Position) > 10 then
			HiddenMove(arg.CFrame * CFrame.new(0, 4, 4))
			return
		end
		HiddenHold(arg.CFrame * CFrame.new(0, 4, 4))
		EquipHiddenWeapon(__MskDecode("\130\154\161\154\154"))

		if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
			HiddenEvent.lastHit = os.clock()
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(arg)
		end
	end

	RunMagmaOreCave = function()
		local magmaCave = workspace.Map:FindFirstChild(__MskDecode("\130\150\156\162\150\120\150\171\154"))
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
		if not magmaCave or not humanoidRootPart then
			return
		end
		local bonusMomentLocations = magmaCave:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChildWhichIsA(__MskDecode("\119\150\168\154\133\150\167\169"))
		if not bonusMomentLocations or (humanoidRootPart.Position - bonusMomentLocations.Position).Magnitude > 1500 then
			return
		end

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if child.Name == __MskDecode("\130\150\156\162\150\085\121\167\158\161\161") and IsHiddenTarget(child) then
				KillHiddenEnemy(child)
				HiddenEvent.checked = 0
				return __MskDecode("\121\154\168\169\167\164\174\085\169\157\154\085\130\150\156\162\150\085\121\167\158\161\161")
			end
		end
	end

	FindAwakenedBoss = function(arg, arg2)
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if child:GetAttribute(__MskDecode("\119\164\168\168\126\163\153\158\152\150\169\164\167\118\172\150\160\154\163\154\153")) and IsHiddenTarget(child) then
				local flag = true

				if arg2 then
					flag = false

					for _, v6 in ipairs(arg2) do
						if string.find(child.Name, v6, 1, true) then
							flag = true
						end
					end
				end

				if flag and (not arg or (child:GetPivot().Position - arg).Magnitude < 3000) then
					return child
				end
			end
		end
	end

	HitHiddenTriggers = function(arg, arg2)
		local v6 = nil
		local v7 = nil

		for _, v8 in ipairs(arg) do
			local descendants = v8 and v8:GetDescendants() or {}
			table.insert(descendants, v8)

			for _, descendant in ipairs(descendants) do
				if descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and descendant:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) and (arg2 or descendant.Transparency < 1) then
					local v9 = localPlayer:DistanceFromCharacter(descendant.Position)

					if not v6 or v9 < v6 then
						v6 = v9
						v7 = descendant
					end
				end
			end
		end

		if v7 then
			HitHiddenPart(v7)
			return true
		end
	end

	GetHiddenBossHour = function()
		local v6 = os.date(__MskDecode("\086\090\142\090\162\090\153\090\125"))

		if not HiddenEvent.bossHour or HiddenEvent.bossHour.key ~= v6 then
			HiddenEvent.bossHour = { key = v6, checked = {}, active = nil }
			local expectedBoss = HiddenEvent.expectedBoss

			if expectedBoss and expectedBoss.key == v6 then
				for _, v7 in ipairs(HiddenQuests) do
					if v7.BossNames and not IsHiddenBossHinted(expectedBoss.hint, v7.HintIsland, v7.BossNames) then
						HiddenEvent.bossHour.checked[v7.Name] = true
					end
				end
			end
		end

		return HiddenEvent.bossHour
	end

	IsHiddenBossHinted = function(arg, arg2, arg3)
		if not arg.Island then
			return false
		end

		if table.find(arg3, arg.Boss) then
			return true
		end

		for _, v6 in ipairs(HiddenQuests) do
			if v6.BossNames and table.find(v6.BossNames, arg.Boss) then
				return false
			end
		end

		return arg.Island == arg2
	end

	IsHiddenHourUseful = function(arg)
		local v6 = GetHiddenRaidHint()
		if not v6 or not v6.Island or not v6.Boss then
			return true
		end

		for _, v7 in ipairs(HiddenQuests) do repeat 
			if arg[__MskDecode("\136\154\150\102\100") .. v7.Island .. __MskDecode("\100") .. v7.Name] ~= true then
				if v7.BossNames then
					if IsHiddenBossHinted(v6, v7.HintIsland or v7.Island, v7.BossNames) then
						return true
					end
					break
				end

				if v6.Island == (v7.HintIsland or v7.Island) then
					return true
				end
			end
		until true end

		return false
	end

	ListHiddenServers = function()
		local tbl9 = {}

		local ok, result = pcall(function()
			return ReplicatedStorage.__ServerBrowser:InvokeServer(1)
		end)

		if ok and type(result) == __MskDecode("\169\150\151\161\154") then
			for k in pairs(result) do
				if type(k) == __MskDecode("\168\169\167\158\163\156") then
					tbl9[k] = true
				end
			end
		end

		return tbl9
	end

	QueueHiddenReload = function()
		-- Không queue_on_teleport lần 2 (tránh script chạy 2 lần sau teleport / load nhầm BF-VxezeHub.lua).
		-- Việc tự chạy lại sau hop đã do toggle "Auto Load Script" của Banana đảm nhiệm.
		return true
	end

	HopHiddenServer = function()
		HiddenEvent.hopped = HiddenEvent.hopped or {}
		QueueHiddenReload()
		local v6 = ListHiddenServers()

		for i_ = 1, 2 do
			for k in pairs(v6) do
				if k ~= game.JobId and not HiddenEvent.hopped[k] then
					HiddenEvent.hopped[k] = true
					HiddenNotify(__MskDecode("\121\154\150\153\085\151\164\168\168\085\157\164\170\167\097\085\168\172\158\169\152\157\158\163\156\085\168\154\167\171\154\167"), __MskDecode("\157\164\165") .. k, __MskDecode("\169\167\150\171\154\161"))

					local function fn()
						ReplicatedStorage.__ServerBrowser:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), k)
					end

					pcall(fn)
					return true
				end
			end

			HiddenEvent.hopped = {}
		end

		return false
	end

	RunChefsKiss = function(arg)
		local chefMissing = HiddenEvent.chefMissing
		local flag

		if chefMissing then
			local time_ = HiddenEvent.chefMissing.time
			flag = tick() - time_ < 300
		else
			flag = chefMissing
		end

		if flag then
			local v6 = GatherChefIngredients(arg)
			if v6 then
				return v6
			end
			HiddenEvent.chefMissing = nil
			HiddenEvent.cooked = 0
		end

		local cauldronMoment = workspace.Map.Pirate:FindFirstChild(__MskDecode("\120\150\170\161\153\167\164\163\148\130\164\162\154\163\169"))

		if cauldronMoment then
			cauldronMoment = cauldronMoment:FindFirstChild(__MskDecode("\120\150\170\161\153\167\164\163")) or cauldronMoment:FindFirstChildWhichIsA(__MskDecode("\119\150\168\154\133\150\167\169"), true)
		end

		local flag2 = not cauldronMoment

		if not flag2 then
			flag2 = tick() - (HiddenEvent.cooked or 0) <= 15
		end

		if flag2 then
			return
		end

		if not HiddenSettle(cauldronMoment:GetPivot().Position + Vector3.new(0, 3, 6), 10) then
			return __MskDecode("\124\164\085\169\164\085\169\157\154\085\169\150\171\154\167\163\085\152\150\170\161\153\167\164\163")
		end
		HiddenEvent.cooked = tick()
		local response = arg:InvokeServer(__MskDecode("\132\165\154\163\120\150\170\161\153\167\164\163"))
		if type(response) ~= __MskDecode("\169\150\151\161\154") then
			return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\152\150\170\161\153\167\164\163\085\169\164\085\164\165\154\163")
		end
		local tbl9 = {}
		local v6 = ipairs
		local slots = response.Slots or {}

		for _, slot in v6(slots) do
			if not response.Placed[slot] then
				local v7 = pairs
				local owned = response.Owned and response.Owned[slot] or {}
				local flag3 = nil

				for k, v8 in v7(owned) do
					if not (v8 > 0) then
						flag3 = nil
					else
						local response2 = arg:InvokeServer(__MskDecode("\126\163\168\154\167\169"), k)

						if type(response2) == __MskDecode("\169\150\151\161\154") then
							flag3 = true
							response = response2
							break
						else
							flag3 = nil
						end
					end
				end

				if not flag3 then
					table.insert(tbl9, tostring(response.Examples and response.Examples[slot] and response.Examples[slot][1] or slot))
				end
			end
		end

		if #tbl9 > 0 then
			arg:FireServer(__MskDecode("\120\161\164\168\154\120\150\170\161\153\167\164\163"))
			HiddenNotify(__MskDecode("\120\157\154\155\092\168\085\128\158\168\168\085\163\154\154\153\168\111\085") .. table.concat(tbl9, __MskDecode("\097\085")), __MskDecode("\152\157\154\155\162\158\168\168\158\163\156"), __MskDecode("\172\150\167\163\158\163\156"))
			HiddenEvent.chefMissing = { time = tick(), text = __MskDecode("\120\157\154\155\092\168\085\128\158\168\168\085\163\154\154\153\168\085") .. table.concat(tbl9, __MskDecode("\097\085")), needs = response.Slots }
			return HiddenEvent.chefMissing.text, true
		end

		local response2 = arg:InvokeServer(__MskDecode("\120\164\164\160"))
		arg:FireServer(__MskDecode("\120\161\164\168\154\120\150\170\161\153\167\164\163"))
		HiddenEvent.awakened = HiddenEvent.awakened or {}

		if response2 == __MskDecode("\120\164\164\160\154\153") then
			HiddenEvent.awakened[__MskDecode("\120\157\154\155\092\168\085\128\158\168\168")] = tick()
			HiddenNotify(__MskDecode("\120\157\154\155\092\168\085\128\158\168\168\111\085\167\154\152\158\165\154\085\152\164\164\160\154\153\097\085\169\157\154\085\120\157\154\155\085\158\168\085\150\172\150\160\154\163\158\163\156"), __MskDecode("\152\157\154\155\152\164\164\160\154\153"), __MskDecode("\168\170\152\152\154\168\168"))
		end

		return __MskDecode("\120\164\164\160\085\169\157\154\085\120\157\154\155\092\168\085\167\154\152\158\165\154")
	end

	CreateBossQuest = function(arg, active, arg2, arg3, arg4, arg5)
		return {
			Island = arg,
			Name = active,
			HintIsland = arg2,
			BossNames = arg3,
			RetryDelay = 300,
			Precheck = function(arg6)
				local v6 = GetHiddenBossHour()
				local flag = IsHiddenBossHinted(arg6, arg2, arg3) or v6.active == active
				local flag2

				if flag then
					flag2 = flag
				else
					flag2 = tick() - ((HiddenEvent.announced or {})[active] or 0) < 400
				end

				if flag2 then
					return true
				end

				if v6.active then
					return false, __MskDecode("\150\172\150\160\154\163\154\153\085\151\164\168\168\085\158\168\085\164\163\085") .. tostring(v6.active) .. __MskDecode("\085\169\157\158\168\085\157\164\170\167")
				end
				return false, __MskDecode("\172\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\141\141\111\106\101\085\151\164\168\168\085\157\158\163\169")
			end,
			Run = function(arg6)
				local v6 = GetHiddenIsland(arg)
				local position = v6 and v6.World.Position or localPlayer.Character:GetPivot().Position
				FindHiddenBoss(arg3, position)
				HiddenEvent.awakened = HiddenEvent.awakened or {}
				local v7 = FindAwakenedBoss(position, arg3)

				if v7 then
					GetHiddenBossHour().active = active
					HiddenEvent.bossFight = { quest = active, time = tick() }
					KillHiddenEnemy(v7)
					HiddenEvent.checked = 0
					return __MskDecode("\121\154\155\154\150\169\085\169\157\154\085\150\172\150\160\154\163\154\153\085") .. v7.Name
				end

				local v8 = GetHiddenBossHour()
				local v9 = GetHiddenRaidHint()
				local v10 = IsHiddenBossHinted(v9, arg2, arg3)

				if arg6.Active and not v10 and os.date(__MskDecode("\086\095\169")).min >= 12 then
					v8.checked[active] = true
					v8.active = nil
					return arg3[1] .. __MskDecode("\085\172\158\163\153\164\172\085\165\150\168\168\154\153\085\169\157\158\168\085\157\164\170\167\097\085\172\150\158\169\085\155\164\167\085\141\141\111\106\101\085\157\158\163\169"), true
				end

				if arg6.Active then
					v8.active = active

					if arg4 then
						local v11, v12 = arg4(arg6)
						if v11 then
							return v11, v12
						end
					end

					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085") .. arg3[1] .. __MskDecode("\085\169\164\085\150\172\150\160\154\163")
				end

				if v8.active == active then
					v8.active = nil
				end

				if v10 then
					local num = tonumber(v9.Seconds)
					local flag = arg5

					if arg5 then
						flag = v9.State == __MskDecode("\137\167\158\156\156\154\167\154\153")

						if not flag then
							flag = (num or math.huge) <= 0
						end
					end

					if flag then
						local v11, v12 = arg5(arg6)
						if v11 then
							return v11, v12
						end
					end

					return arg3[1] .. __MskDecode("\085\168\169\158\167\168\085\164\163\085") .. arg .. (num and __MskDecode("\085\158\163\085\179") .. FormatMagnetTime(num) or __MskDecode("\085\168\164\164\163")), (num or 0) > 180
				end

				v8.checked[active] = true
				return __MskDecode("\131\164\085\150\172\150\160\154\163\154\153\085") .. arg3[1] .. __MskDecode("\085\169\157\158\168\085\157\164\170\167"), true
			end,
		}
	end

	do
		local tbl9 = {}

		local Jungle = CreateBossQuest(__MskDecode("\127\170\163\156\161\154"), __MskDecode("\119\150\163\150\163\150\085\137\167\154\154"), __MskDecode("\127\170\163\156\161\154"), { __MskDecode("\124\164\167\158\161\161\150\085\128\158\163\156") }, function()
			local v6 = GetHiddenState(__MskDecode("\119\150\163\150\163\150\085\137\167\154\154"), function(arg, arg2, arg3)
				if arg2 == __MskDecode("\118\171\150\158\161\150\151\158\161\158\169\174") then
					arg.tree = typeof(arg3) == __MskDecode("\126\163\168\169\150\163\152\154") and arg3 or nil
				elseif arg2 == __MskDecode("\135\154\168\154\169") or arg2 == __MskDecode("\123\158\163\150\161\154") then
					arg.tree = nil
				end
			end)

			if HitHiddenTriggers({ v6.tree and v6.tree.Parent and v6.tree or workspace.Map.Jungle:FindFirstChild(__MskDecode("\119\150\163\150\163\150\137\167\154\154\168")) }) then
				return __MskDecode("\136\157\150\160\154\085\169\157\154\085\151\150\163\150\163\150\085\169\167\154\154")
			end
		end)

		local v6 = CreateBossQuest(__MskDecode("\123\167\164\175\154\163\085\139\158\161\161\150\156\154"), __MskDecode("\123\167\164\175\154\163\085\121\154\155\154\163\168\154"), __MskDecode("\123\167\164\175\154\163\085\139\158\161\161\150\156\154"), { __MskDecode("\142\154\169\158") }, function()
			local bonusMomentLocations = workspace.Map.Ice:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
			local v6 = ipairs
			local descendants = bonusMomentLocations and bonusMomentLocations:GetDescendants() or {}
			local v7 = nil
			local v8 = nil

			for _, descendant in v6(descendants) do
				local attribute = descendant:GetAttribute(__MskDecode("\123\167\164\175\154\163\121\154\155\154\163\168\154\135\164\152\160\133\167\154\168\154\163\169"))
				local isBasePart = descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and descendant or descendant:IsA(__MskDecode("\130\164\153\154\161")) and (descendant.PrimaryPart or descendant:FindFirstChildWhichIsA(__MskDecode("\119\150\168\154\133\150\167\169"), true))

				if attribute ~= nil and attribute ~= false and isBasePart then
					local v9 = localPlayer:DistanceFromCharacter(isBasePart.Position)

					if not v7 or v9 < v7 then
						v7 = v9
						v8 = isBasePart
					end
				end
			end

			if v8 then
				AttackHiddenSpot(v8)
				return __MskDecode("\119\167\154\150\160\085\169\157\154\085\152\170\167\168\154\153\085\158\152\154\085\167\164\152\160\168")
			end

			if HitHiddenTriggers({ bonusMomentLocations }) then
				return __MskDecode("\119\167\154\150\160\085\169\157\154\085\152\170\167\168\154\153\085\158\152\154\085\167\164\152\160\168")
			end
			local bossFight = HiddenEvent.bossFight
			local flag = bossFight and bossFight.quest == __MskDecode("\123\167\164\175\154\163\085\121\154\155\154\163\168\154")

			if flag then
				local time_ = bossFight.time
				flag = tick() - time_ < 240
			end

			if flag then
				local position = GetHiddenIsland(__MskDecode("\123\167\164\175\154\163\085\139\158\161\161\150\156\154"))
				position = position and position.World.Position

				for _, child in ipairs(workspace.NPCs:GetChildren()) do
					if string.find(string.lower(child.Name), __MskDecode("\171\158\161\161\150\156\154\167"), 1, true) and position and (child:GetPivot().Position - position).Magnitude < 900 then
						if not HiddenSettle(child:GetPivot().Position + Vector3.new(0, 2, 4), 8) then
							return __MskDecode("\124\164\085\169\164\085") .. child.Name
						end
						TalkHiddenQuestNpc(child.Name, { __MskDecode("\142\154\169\158"), __MskDecode("\169\157\150\163\160"), __MskDecode("\167\154\172\150\167\153"), __MskDecode("\153\164\163\154") })
						HiddenEvent.bossFight = nil
						return __MskDecode("\135\154\165\164\167\169\085\169\157\154\085\142\154\169\158\085\169\164\085") .. child.Name
					end
				end
			end
		end)

		local v7 = CreateBossQuest(__MskDecode("\130\150\156\162\150\085\139\158\161\161\150\156\154"), __MskDecode("\132\163\154\085\129\150\168\169\085\122\167\170\165\169\158\164\163"), __MskDecode("\130\150\156\162\150\085\139\158\161\161\150\156\154"), { __MskDecode("\130\150\156\162\150\085\118\153\162\158\167\150\161"), __MskDecode("\130\150\156\162\150\085\124\154\163\154\167\150\161") }, function(arg)
			local v7 = GetHiddenState(__MskDecode("\132\163\154\085\129\150\168\169\085\122\167\170\165\169\158\164\163"), function(arg2, arg3, spots)
				if arg3 == __MskDecode("\136\154\169\170\165") and type(spots) == __MskDecode("\169\150\151\161\154") then
					arg2.spots = spots
					arg2.destroyed = {}
				elseif arg3 == __MskDecode("\121\154\168\169\167\164\174\154\153") and arg2.destroyed then
					arg2.destroyed[spots] = true
				end
			end)

			if not v7.spots then
				if tick() - (v7.asked or 0) > 5 then
					v7.asked = tick()
					arg:FireServer(__MskDecode("\126\163\158\169"))
				end

				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\161\150\171\150\085\155\158\168\168\170\167\154\168")
			end

			local bonusMomentLocations = workspace.Map.Magma:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
			local v8 = nil
			local v9 = nil

			for k, spot in pairs(v7.spots) do
				if not v7.destroyed[k] then
					local v10 = localPlayer:DistanceFromCharacter(spot.Position)

					if not v8 or v10 < v8 then
						v8 = v10
						v9 = spot
					end
				end
			end

			if not v9 then
				return
			end

			if v8 > 10 then
				HiddenMove(v9 * CFrame.new(0, 4, 3))
				return __MskDecode("\124\164\085\169\164\085\169\157\154\085\163\154\173\169\085\161\150\171\150\085\155\158\168\168\170\167\154")
			end
			local v10 = ipairs
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
			local v11 = nil
			local v12 = nil

			for _, bonusMomentLocation in v10(bonusMomentLocations) do
				if bonusMomentLocation.Name == __MskDecode("\139\164\161\152\150\163\164\085\123\158\168\168\170\167\154") and bonusMomentLocation:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
					local magnitude = (bonusMomentLocation.Position - v9.Position).Magnitude

					if not v11 or magnitude < v11 then
						v11 = magnitude
						v12 = bonusMomentLocation
					end
				end
			end

			HiddenHold(v9 * CFrame.new(0, 4, 3))
			EquipHiddenWeapon(__MskDecode("\130\154\161\154\154"))
			HiddenModules.RegisterAttack:FireServer(0.3)
			local v13 = nil
			local v14 = nil

			for _, child in ipairs(workspace:GetChildren()) do
				if child.Name == __MskDecode("\130\150\156\162\150\123\158\168\168\170\167\154") and child:IsA(__MskDecode("\130\164\153\154\161")) then
					local ok, result = pcall(child.GetPivot, child)
					ok = ok and (result.Position - v9.Position).Magnitude

					if ok and (not v13 or ok < v13) then
						v13 = ok
						v14 = child
					end
				end
			end

			if v14 and v13 < 25 then
				local flag = false

				for _, descendant in ipairs(v14:GetDescendants()) do
					if descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
						HiddenModules.RegisterHit:FireServer(descendant)
						flag = true
					end
				end

				if not flag then
					HiddenModules.RegisterHit:FireServer(v14)
				end
			elseif v12 then
				HiddenModules.RegisterHit:FireServer(v12)
			end

			pcall(getgenv().ClickM1)
			task.wait(0.35)
			return __MskDecode("\119\167\154\150\160\085\169\157\154\085\161\150\171\150\085\155\158\168\168\170\167\154\168")
		end)

		local Fountain = CreateBossQuest(__MskDecode("\123\164\170\163\169\150\158\163"), __MskDecode("\123\164\170\163\169\150\158\163\085\140\158\167\154\085\135\154\165\150\158\167"), __MskDecode("\123\164\170\163\169\150\158\163\085\120\158\169\174"), { __MskDecode("\120\174\151\164\167\156") }, function()
			if HitHiddenTriggers({ workspace._WorldOrigin:FindFirstChild(__MskDecode("\123\164\170\163\169\150\158\163\140\158\167\154\131\164\153\154\168")) }, true) then
				return __MskDecode("\135\154\165\150\158\167\085\169\157\154\085\168\165\150\167\160\158\163\156\085\172\158\167\154\168")
			end
		end)

		local v8 = CreateBossQuest(__MskDecode("\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168"), __MskDecode("\123\164\167\169\167\154\168\168\085\138\163\153\154\167\085\123\158\167\154"), __MskDecode("\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168"), { __MskDecode("\139\158\152\154\085\118\153\162\158\167\150\161") }, function()
			local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(__MskDecode("\130\150\158\163\119\150\168\154"))
			if not bonusMomentLocations then
				return
			end
			local y = nil
			local v8 = nil

			for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
				if descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and descendant.Transparency < 1 and (descendant:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) or descendant.Name:find(__MskDecode("\137\150\167\156\154\169"))) then
					if not y or descendant.Position.Y > y then
						y = descendant.Position.Y
						v8 = descendant
					end
				end
			end

			local boundingBox, v9 = bonusMomentLocations:GetBoundingBox()
			if FireHiddenCannon(v8 and v8.Position or boundingBox.Position + Vector3.new(0, v9.Y / 4, 0)) then
				return __MskDecode("\136\157\154\161\161\085\169\157\154\085\155\164\167\169\167\154\168\168\085\151\170\158\161\153\158\163\156\085\172\158\169\157\085\169\157\154\085\152\150\163\163\164\163")
			end
		end)

		local SkyArea2 = CreateBossQuest(__MskDecode("\136\160\174\118\167\154\150\103"), __MskDecode("\137\157\154\085\137\174\167\150\163\169\085\118\172\150\160\154\163\168"), __MskDecode("\138\165\165\154\167\085\136\160\174\161\150\163\153\168"), { __MskDecode("\140\174\168\165\154\167"), __MskDecode("\136\160\174\085\140\150\167\161\164\167\153"), __MskDecode("\137\174\167\150\163\169") }, function()
			local skyArea2 = workspace.Map:FindFirstChild(__MskDecode("\136\160\174\118\167\154\150\103"))
			local v9 = HitHiddenTriggers
			local tbl10 = {}
			local tyrantClouds = skyArea2 and skyArea2:FindFirstChild(__MskDecode("\137\174\167\150\163\169\120\161\164\170\153\168"))
			skyArea2 = skyArea2 and skyArea2:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
			tbl10[1] = tyrantClouds
			tbl10[2] = skyArea2
			if v9(tbl10) then
				return __MskDecode("\119\167\154\150\160\085\169\157\154\085\153\150\167\160\085\152\161\164\170\153\168")
			end
		end)

		local SkyArea22 = CreateBossQuest(__MskDecode("\136\160\174\118\167\154\150\103"), __MskDecode("\122\152\157\164\154\168\085\137\157\167\164\170\156\157\085\169\157\154\085\120\161\164\170\153\168"), __MskDecode("\138\165\165\154\167\085\136\160\174\161\150\163\153\168"), { __MskDecode("\137\157\170\163\153\154\167\085\124\164\153"), __MskDecode("\129\158\156\157\169\163\158\163\156\085\124\164\153") }, function()
			local v9 = GetHiddenState(__MskDecode("\122\152\157\164\154\168\085\137\157\167\164\170\156\157\085\169\157\154\085\120\161\164\170\153\168"), function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
				if arg2 == __MskDecode("\129\158\168\169\154\163") and type(arg3) == __MskDecode("\169\150\151\161\154") and type(arg4) == __MskDecode("\163\170\162\151\154\167") and type(arg5) == __MskDecode("\163\170\162\151\154\167") then
					arg.round = { notes = arg3, start = arg4, beat = arg5, good = tonumber(arg7) or 0.7 }
					arg.listen = tick()
				elseif arg2 == __MskDecode("\123\158\163\150\161\154") or arg2 == __MskDecode("\140\158\169\163\154\168\168") or arg2 == __MskDecode("\136\154\169\118\152\169\158\171\154") then
					arg.round = nil
				end
			end)

			local goldenBell = workspace.Map:FindFirstChild(__MskDecode("\136\160\174\118\167\154\150\103")) and workspace.Map.SkyArea2:FindFirstChild(__MskDecode("\124\164\161\153\154\163\085\119\154\161\161"))

			if goldenBell then
				goldenBell = goldenBell:FindFirstChild(__MskDecode("\119\154\161\161"), true) or goldenBell:FindFirstChildWhichIsA(__MskDecode("\119\150\168\154\133\150\167\169"), true)
			end

			if not goldenBell then
				return
			end

			if not HiddenSettle(goldenBell.Position + Vector3.new(0, 2, 7), 10) then
				return __MskDecode("\124\164\085\169\164\085\169\157\154\085\124\164\161\153\154\163\085\119\154\161\161")
			end
			local round = v9.round
			local flag

			if round then
				local n = round.start + #round.notes * round.beat
				flag = workspace:GetServerTimeNow() < n
			else
				flag = round
			end

			if flag then
				v9.round = nil
				PlayHiddenBellTune(round, goldenBell)
				return __MskDecode("\133\161\150\174\085\169\157\154\085\151\154\161\161\085\169\170\163\154\085\093") .. #round.notes .. __MskDecode("\085\163\164\169\154\168\094")
			end

			local flag2 = tick() < (HiddenEvent.bellQuiet or 0)

			if not flag2 then
				flag2 = tick() - (v9.listen or 0) < 12
			end

			if flag2 then
				return __MskDecode("\129\158\168\169\154\163\085\169\164\085\169\157\154\085\151\154\161\161")
			end
			EquipHiddenWeapon(__MskDecode("\130\154\161\154\154"))
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(goldenBell)
			task.wait(1)
			return __MskDecode("\135\158\163\156\085\169\157\154\085\124\164\161\153\154\163\085\119\154\161\161")
		end)

		local v9 = CreateBossQuest(__MskDecode("\138\163\153\154\167\172\150\169\154\167\085\120\158\169\174"), __MskDecode("\133\154\150\167\161\085\164\155\085\169\157\154\085\121\154\154\165"), __MskDecode("\138\163\153\154\167\172\150\169\154\167\085\120\158\169\174"), { __MskDecode("\123\158\168\157\162\150\163\085\129\164\167\153") }, function(arg)
			if not HiddenEvent.clamListener then
				HiddenEvent.clamListener = ListenHiddenMoment(__MskDecode("\133\154\150\167\161\085\164\155\085\169\157\154\085\121\154\154\165"), function(arg2, arg3)
					if arg2 == __MskDecode("\120\161\150\162\135\154\168\165\150\172\163\154\153") and HiddenEvent.openedClams then
						HiddenEvent.openedClams[arg3] = nil
					elseif arg2 == __MskDecode("\136\154\169\118\152\169\158\171\154") or arg2 == __MskDecode("\129\164\150\153\154\153") then
						HiddenEvent.openedClams = {}
					end
				end)
			end

			HiddenEvent.openedClams = HiddenEvent.openedClams or {}
			if os.date(__MskDecode("\086\095\169")).min >= 45 then
				return __MskDecode("\136\150\171\158\163\156\085\169\157\154\085\152\161\150\162\168\085\155\164\167\085\169\157\154\085\141\141\111\101\101\085\123\158\168\157\162\150\163\085\129\164\167\153\085\172\158\163\153\164\172"), true
			end
			local position = localPlayer.Character:GetPivot().Position

			for _, child in ipairs(workspace.Enemies:GetChildren()) do
				if IsHiddenTarget(child) and string.find(child.Name, __MskDecode("\130\158\162\158\152")) and (child:GetPivot().Position - position).Magnitude < 300 then
					KillHiddenEnemy(child)
					return __MskDecode("\121\154\155\154\150\169\085\169\157\154\085\162\158\162\158\152\085\152\161\150\162")
				end
			end

			local v9 = nil
			local v10 = nil

			for _, v11 in ipairs(game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\133\154\150\167\161\120\161\150\162"))) do
				local isBasePart = v11:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and v11 or v11:FindFirstChildWhichIsA(__MskDecode("\119\150\168\154\133\150\167\169"), true)

				if isBasePart and v11:IsDescendantOf(workspace) and not HiddenEvent.openedClams[v11] then
					local v12 = localPlayer:DistanceFromCharacter(isBasePart.Position)

					if not v9 or v12 < v9 then
						v9 = v12
						v10 = v11
					end
				end
			end

			if not v10 then
				local v11 = FindHiddenBoss({ __MskDecode("\123\158\168\157\162\150\163\085\129\164\167\153") }, position)
				if v11 then
					KillHiddenEnemy(v11)
					return __MskDecode("\121\154\155\154\150\169\085\123\158\168\157\162\150\163\085\129\164\167\153\085\172\157\158\161\154\085\169\157\154\085\152\161\150\162\168\085\167\154\155\158\161\161")
				end
				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\152\161\150\162\168\085\169\164\085\167\154\150\165\165\154\150\167"), true
			end

			if HiddenSettle((v10:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and v10 or v10:FindFirstChildWhichIsA(__MskDecode("\119\150\168\154\133\150\167\169"), true)).CFrame * Vector3.new(0, 0, -3.5) + Vector3.new(0, 2, 0), 9) then
				local response = arg:InvokeServer(__MskDecode("\132\165\154\163\120\161\150\162"), v10)
				HiddenEvent.openedClams[v10] = tick()
				HiddenEvent.arrived = nil

				if response == __MskDecode("\119\161\150\152\160") then
					task.wait(1.5)

					for i_ = 1, 5 do
						if arg:InvokeServer(__MskDecode("\120\161\150\158\162\133\154\150\167\161")) == true then
							HiddenEvent.awakened[__MskDecode("\133\154\150\167\161\085\164\155\085\169\157\154\085\121\154\154\165")] = tick()
							HiddenNotify(__MskDecode("\123\164\170\163\153\085\169\157\154\085\151\161\150\152\160\085\165\154\150\167\161\097\085\169\157\154\085\123\158\168\157\162\150\163\085\129\164\167\153\085\150\172\150\160\154\163\168"), nil, __MskDecode("\155\164\170\163\153"))
							break
						else
							task.wait(1)
						end
					end
				end
			end

			return __MskDecode("\136\154\150\167\152\157\085\169\157\154\085\152\161\150\162\168\085\155\164\167\085\169\157\154\085\151\161\150\152\160\085\165\154\150\167\161")
		end)

		local v10 = CreateBossQuest(__MskDecode("\133\158\167\150\169\154\085\139\158\161\161\150\156\154"), __MskDecode("\120\157\154\155\092\168\085\128\158\168\168"), __MskDecode("\133\158\167\150\169\154\085\139\158\161\161\150\156\154"), { __MskDecode("\120\157\154\155") }, RunChefsKiss, RunChefsKiss)

		local Prison = CreateBossQuest(__MskDecode("\133\167\158\168\164\163"), __MskDecode("\129\154\171\154\167\085\127\150\158\161\151\167\154\150\160"), __MskDecode("\133\167\158\168\164\163"), { __MskDecode("\140\150\167\153\154\163") }, function(arg)
			local bonusMomentLocations = workspace.Map.Prison:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"), true)
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(__MskDecode("\129\154\171\154\167\168"))
			if not bonusMomentLocations then
				return
			end
			local tbl10 = {}

			for _, child in ipairs(bonusMomentLocations:GetChildren()) do
				local lever = child:FindFirstChild(__MskDecode("\129\154\171\154\167"))

				if lever then
					table.insert(tbl10, lever)
				end
			end

			table.sort(tbl10, function(arg2, arg3)
				if math.abs(arg2.Position.X - arg3.Position.X) <= 0.001 then
					return arg2.Position.Z < arg3.Position.Z
				end
				return arg2.Position.X < arg3.Position.X
			end)

			local leverPuzzle = HiddenEvent.leverPuzzle or { known = {}, pulled = 0, wrong = {} }
			HiddenEvent.leverPuzzle = leverPuzzle
			local v11

			if leverPuzzle.pulled < #leverPuzzle.known then
				v11 = leverPuzzle.known[leverPuzzle.pulled + 1]
			else
				local tbl11 = { 2, 3, 4, 1 }

				for i_ = 1, #tbl10 do
					if not table.find(tbl11, i_) then
						table.insert(tbl11, i_)
					end
				end

				v11 = tbl11[#leverPuzzle.known + 1]
				local flag = v11 and v11 <= #tbl10 and not table.find(leverPuzzle.known, v11) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. __MskDecode("\111") .. v11]
				local v12 = nil

				if not flag then
					v11 = v12
				end

				for _, v13 in ipairs(tbl11) do local __brk = false repeat 
					if not v11 then
						if v13 <= #tbl10 and not table.find(leverPuzzle.known, v13) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. __MskDecode("\111") .. v13] then
							v11 = v13
						end

						break
					end

					__brk = true break
				until true if __brk then break end end
			end

			if not v11 then
				HiddenEvent.leverPuzzle = nil
				return
			end
			local vector = Vector3.zero

			for _, v12 in ipairs(tbl10) do
				vector = vector + (v12.Position / #tbl10)
			end

			HiddenEvent.stallGrace = tick() + 5

			if HiddenSettle(vector + Vector3.new(0, 3, 8), 12) then
				local response = arg:InvokeServer(__MskDecode("\133\170\161\161"), v11)
				local result = type(response) == __MskDecode("\169\150\151\161\154") and response.Result or response

				if result == __MskDecode("\118\152\152\154\165\169\154\153") then
					if leverPuzzle.pulled == #leverPuzzle.known then
						table.insert(leverPuzzle.known, v11)
					end

					leverPuzzle.pulled = leverPuzzle.pulled + 1
				elseif result == __MskDecode("\136\164\161\171\154\153") then
					HiddenEvent.leverPuzzle = nil
				elseif result == __MskDecode("\135\154\168\154\169") then
					if leverPuzzle.pulled == #leverPuzzle.known then
						leverPuzzle.wrong[#leverPuzzle.known + 1 .. __MskDecode("\111") .. v11] = true
					end

					leverPuzzle.pulled = 0
				end

				task.wait(0.4)
			end

			return __MskDecode("\136\164\161\171\154\085\169\157\154\085\161\154\171\154\167\085\165\170\175\175\161\154\085\093") .. #leverPuzzle.known .. __MskDecode("\100") .. #tbl10 .. __MskDecode("\094")
		end)

		tbl9[1] = Jungle
		tbl9[2] = v6
		tbl9[3] = v7
		tbl9[4] = Fountain
		tbl9[5] = v8
		tbl9[6] = SkyArea2
		tbl9[7] = SkyArea22
		tbl9[8] = v9
		tbl9[9] = v10
		tbl9[10] = Prison

		tbl9[11] = {
			Island = __MskDecode("\133\167\158\168\164\163"),
			Name = __MskDecode("\122\168\152\150\165\154\085\155\167\164\162\085\118\161\152\150\169\167\150\175"),
			Run = function(arg)
				local prisoners = arg.MiscData and arg.MiscData.Prisoners
				prisoners = type(prisoners) == __MskDecode("\169\150\151\161\154") and prisoners or {}
				local prisonerKey = HiddenEvent.prisonerKey
				local v11 = prisonerKey and prisoners[prisonerKey]

				if not v11 or typeof(v11.Model) ~= __MskDecode("\126\163\168\169\150\163\152\154") or not v11.Model.Parent then
					local v12 = nil
					prisonerKey = nil
					v11 = nil

					for k, prisoner in pairs(prisoners) do
						local model = prisoner.Model

						if typeof(model) == __MskDecode("\126\163\168\169\150\163\152\154") and model.Parent then
							local v13 = localPlayer:DistanceFromCharacter(model:GetPivot().Position)

							if not v12 or v13 < v12 then
								v12 = v13
								prisonerKey = k
								v11 = prisoner
							end
						end
					end

					HiddenEvent.prisonerKey = prisonerKey
				end

				if not v11 then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\165\167\158\168\164\163\154\167\168\085\169\164\085\154\168\152\150\165\154"), true
				end
				local model = v11.Model
				local flag = HiddenEvent.provoked == model

				if flag then
					flag = tick() - (HiddenEvent.provokedAt or 0) > 25
				end

				if flag then
					HiddenEvent.provoked = nil
				end

				if HiddenEvent.provoked ~= model then
					local n = model:GetPivot() * CFrame.new(0, 1.5, 6)

					if localPlayer:DistanceFromCharacter(model:GetPivot().Position) > 12 then
						HiddenMove(n)
					else
						HiddenHold(n)
						HiddenEvent.provokeTry = HiddenEvent.provokeTry or {}

						if tick() - (HiddenEvent.provokeTry[prisonerKey] or 0) > 1.5 then
							HiddenEvent.provokeTry[prisonerKey] = tick()
							arg:InvokeServer(__MskDecode("\133\167\164\171\164\160\154"), prisonerKey)
							local v12 = HiddenEvent
							local v13 = HiddenEvent
							local now = tick()
							v12.provoked = model
							v13.provokedAt = now
						end
					end

					return __MskDecode("\120\164\163\155\167\164\163\169\085\169\157\154\085\154\168\152\150\165\158\163\156\085\165\167\158\168\164\163\154\167\085\093") .. tostring(prisonerKey) .. __MskDecode("\094")
				end

				HiddenEvent.stallGrace = tick() + 5
				local humanoidRootPart = model:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) or model.PrimaryPart

				if humanoidRootPart then
					HitHiddenPart(humanoidRootPart)

					if model:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153")) then
						SizePart(model)
						pcall(BringMob, model)
						UsedualFlock()
						local cFrame = humanoidRootPart.CFrame
						getgenv().AimPos = cFrame
						HiddenMove(GetHiddenFarmCFrame(model))
						getgenv().ClickM1(model, true)
					end
				end

				return __MskDecode("\120\150\169\152\157\085\169\157\154\085\165\167\158\168\164\163\154\167\085\093") .. tostring(prisonerKey) .. __MskDecode("\094")
			end,
		}

		tbl9[12] = {
			Island = __MskDecode("\133\167\158\168\164\163"),
			Name = __MskDecode("\121\164\163\085\130\154\156\150\161\164"),
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\121\164\163\085\130\154\156\150\161\164"), function(arg2, arg3, stage)
					if arg3 == __MskDecode("\136\169\150\156\154") then
						arg2.stage = stage
					elseif arg3 == __MskDecode("\124\150\169\154\138\163\161\164\152\160\154\153") then
						arg2.gateOpen = true
					end
				end)

				if tick() - (v11.initialized or 0) > 30 then
					v11.initialized = tick()
					arg:FireServer(__MskDecode("\126\163\158\169"))
					task.wait(1)
				end

				local v12 = FindHiddenEnemyMatch({ __MskDecode("\130\154\156\150\161\164\085\124\170\150\167\153"), __MskDecode("\119\164\170\163\152\154\167") }, Vector3.new(5277, 5, 743), 900)
				if v12 then
					KillHiddenEnemy(v12)
					return __MskDecode("\121\154\155\154\150\169\085") .. v12.Name
				end
				local SharkCape = GetPrisonLocation(__MskDecode("\136\157\150\167\160\120\150\165\154"))

				if SharkCape and v11.gateOpen then
					if HiddenSettle(SharkCape + Vector3.new(0, 1.5, 3), 8) then
						arg:FireServer(__MskDecode("\119\164\170\163\152\154\167\135\154\150\153\174"))
						local v13 = FindHiddenPromptNear({ workspace.Map.Prison, workspace._WorldOrigin }, SharkCape, 25)

						if v13 then
							HoldHiddenPrompt(v13)
						end

						if arg:InvokeServer(__MskDecode("\137\150\160\154\120\150\165\154")) == true then
							arg:InvokeServer(__MskDecode("\120\161\150\158\162\120\150\165\154"))
							HiddenEvent.checked = 0
						end

						task.wait(1)
					end

					return __MskDecode("\125\164\161\153\085\169\164\085\168\169\154\150\161\085\121\164\163\085\130\154\156\150\161\164\092\168\085\152\164\150\169")
				end

				local MegaloGate = GetPrisonLocation(__MskDecode("\130\154\156\150\161\164\124\150\169\154"))

				if MegaloGate and not v11.gateOpen then
					local Key = GetPrisonLocation(__MskDecode("\128\154\174"))

					if Key and not v11.hasKey then
						if HiddenSettle(Key + Vector3.new(0, 3, 3), 8) then
							v11.hasKey = arg:InvokeServer(__MskDecode("\137\150\160\154\128\154\174")) == true
							task.wait(1)
						end

						return __MskDecode("\123\158\163\153\085\169\157\154\085\152\154\161\161\085\160\154\174")
					end

					if HiddenSettle(MegaloGate + Vector3.new(0, 3, 4), 8) then
						v11.gateOpen = arg:InvokeServer(__MskDecode("\138\163\161\164\152\160")) == true
						task.wait(1)
					end

					return __MskDecode("\138\163\161\164\152\160\085\169\157\154\085\169\164\172\154\167\085\156\150\169\154")
				end

				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\121\164\163\085\130\154\156\150\161\164\092\168\085\169\164\172\154\167"), true
			end,
		}

		tbl9[13] = {
			Island = __MskDecode("\130\150\156\162\150\085\139\158\161\161\150\156\154"),
			Name = __MskDecode("\130\150\156\162\150\085\132\167\154\085\122\173\169\167\150\152\169\158\164\163"),
			RetryDelay = 600,
			NoMoment = function()
				return RunMagmaOreCave()
			end,
			Run = function(arg)
				local v11 = RunMagmaOreCave()
				if v11 then
					return v11
				end
				local magmaOreExtraction = HiddenEvent.announced and HiddenEvent.announced[__MskDecode("\130\150\156\162\150\085\132\167\154\085\122\173\169\167\150\152\169\158\164\163")]
				local flag = not arg.Active

				if flag then
					flag = not (magmaOreExtraction and tick() - magmaOreExtraction < 900)
				end

				if flag then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\153\167\158\161\161\158\163\156\085\150\169\085\130\150\156\162\150\085\139\158\161\161\150\156\154"), true
				end
				local backArea = workspace.Map.Magma:FindFirstChild(__MskDecode("\119\150\152\160\118\167\154\150"))
				backArea = backArea and backArea:FindFirstChild(__MskDecode("\122\161\154\171\150\169\164\167"))
				backArea = backArea and backArea:FindFirstChild(__MskDecode("\133\150\167\169"))
				if not backArea then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\153\167\158\161\161\158\163\156\085\150\169\085\130\150\156\162\150\085\139\158\161\161\150\156\154"), true
				end
				local humanoidRootPart = localPlayer.Character.HumanoidRootPart

				if HiddenGoTo(backArea.Position + Vector3.new(0, 4, 0), 6) then
					HiddenHold(CFrame.new(backArea.Position + Vector3.new(0, 4, 0)))
					pcall(firetouchinterest, humanoidRootPart, backArea, 0)
					task.wait(0.2)
					pcall(firetouchinterest, humanoidRootPart, backArea, 1)
					task.wait(3)
				end

				return __MskDecode("\137\150\160\154\085\169\157\154\085\162\158\163\154\085\154\161\154\171\150\169\164\167")
			end,
		}

		tbl9[14] = {
			Island = __MskDecode("\123\167\164\175\154\163\085\139\158\161\161\150\156\154"),
			Name = __MskDecode("\136\163\164\172\162\150\163"),
			Run = function(arg)
				return BuildHiddenSnowman(arg)
			end,
		}

		tbl9[15] = {
			Island = __MskDecode("\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168"),
			Name = __MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168"),
			RetryDelay = 300,
			Run = function(arg)
				ListenHiddenRaidChat()

				local v11 = GetHiddenState(__MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168"), function(arg2, arg3)
					if arg3 == __MskDecode("\135\150\158\153\136\169\150\167\169") then
						arg2.raid = tick()
						arg2.failed = nil
					elseif arg3 == __MskDecode("\123\150\158\161\154\153") then
						arg2.raid = nil
						arg2.failed = tick()
					end
				end)

				local position = workspace.Map.MarineBase:GetPivot().Position
				local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(__MskDecode("\133\158\167\150\169\154\136\157\158\165\148\136\165\150\172\163"))
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations.Position or position
				local v12 = ListHiddenRaidShips(bonusMomentLocations)
				local battlePlans = (HiddenEvent.announced or {})[__MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168")]
				local raidWarn = HiddenEvent.raidWarn

				if raidWarn then
					local raidWarn2 = HiddenEvent.raidWarn
					raidWarn = tick() - raidWarn2 < 900
				end

				raidWarn = raidWarn or battlePlans and tick() - battlePlans < 900
				local raid = v11.raid

				if raid then
					local raid2 = v11.raid
					raid = tick() - raid2 < 900
				end

				if not arg.Active and not raid and not raidWarn and #v12 == 0 then
					LeaveHiddenCannon()
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\165\158\167\150\169\154\168\085\169\164\085\167\150\158\153\085\169\157\154\085\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168"), true
				end
				HiddenEvent.stallGrace = tick() + 60
				local v13 = v12[1]

				if v13 and v13.model.Parent then
					local model = v13.model
					if not AimHiddenCannon(v13.pos) then
						return __MskDecode("\119\164\150\167\153\158\163\156\085\169\157\154\085\155\164\167\169\167\154\168\168\085\152\150\163\163\164\163")
					end

					if ShootHiddenCannon(v13.pos) then
						return __MskDecode("\136\157\154\161\161\158\163\156\085") .. model.Name .. __MskDecode("\085\093") .. #v12 .. __MskDecode("\085\168\157\158\165\168\085\161\154\155\169\094")
					end
					return __MskDecode("\118\158\162\158\163\156\085\169\157\154\085\152\150\163\163\164\163\085\150\169\085") .. model.Name
				end

				if AimHiddenCannon(bonusMomentLocations + Vector3.new(0, 20, 0)) then
					return __MskDecode("\130\150\163\163\158\163\156\085\169\157\154\085\152\150\163\163\164\163\097\085\172\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\165\158\167\150\169\154\085\155\161\154\154\169")
				end
				return __MskDecode("\124\164\085\169\164\085\169\157\154\085\155\164\167\169\167\154\168\168\085\152\150\163\163\164\163")
			end,
		}

		tbl9[16] = {
			Island = __MskDecode("\120\164\161\164\168\168\154\170\162"),
			Name = __MskDecode("\120\167\164\172\153\085\123\150\171\164\167\158\169\154"),
			RetryDelay = 600,
			Run = function()
				local v11 = GetHiddenState(__MskDecode("\120\167\164\172\153\085\123\150\171\164\167\158\169\154"), function(arg, arg2, target, fill)
					if arg2 == __MskDecode("\136\157\164\172\137\150\167\156\154\169") then
						arg.target = target
					elseif arg2 == __MskDecode("\125\158\169") then
						arg.fill = fill
					elseif arg2 == __MskDecode("\136\154\169\118\152\169\158\171\154") then
						arg.active = target == true
					end
				end)

				local target = v11.target or workspace:FindFirstChild(__MskDecode("\135\158\163\156"))
				local v12 = ipairs
				local descendants = target and target.Parent and target:GetDescendants() or {}
				local v13 = nil

				for _, descendant in v12(descendants) do
					if descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and descendant:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) then
						v13 = descendant
						break
					else
						v13 = nil
					end
				end

				if not v13 then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\150\085\120\164\161\164\168\168\154\170\162\085\169\150\167\156\154\169"), true
				end
				HitHiddenPart(v13)
				if v11.active then
					return __MskDecode("\120\167\164\172\153\085\168\157\164\172\111\085") .. math.floor((tonumber(v11.fill) or 0) * 100) .. __MskDecode("\090")
				end
				return __MskDecode("\125\158\169\085\169\157\154\085\167\158\163\156\085\169\164\085\168\169\150\167\169\085\169\157\154\085\168\157\164\172")
			end,
		}

		tbl9[17] = {
			Island = __MskDecode("\136\160\174\118\167\154\150\103"),
			Name = __MskDecode("\137\154\162\165\161\154\085\126\163\169\154\161"),
			Run = function(arg)
				return RunHiddenTempleIntel(arg)
			end,
		}

		tbl9[18] = {
			Island = __MskDecode("\133\158\167\150\169\154\085\139\158\161\161\150\156\154"),
			Name = __MskDecode("\137\150\171\154\167\163\085\119\167\150\172\161"),
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\137\150\171\154\167\163\085\119\167\150\172\161"), function(arg2, arg3, arg4)
					if arg3 == __MskDecode("\136\154\169\118\171\150\158\161\150\151\161\154") then
						arg2.available = arg4 == true
					elseif arg3 == __MskDecode("\119\167\154\150\152\157\136\169\150\167\169") then
						arg2.stage = __MskDecode("\151\167\154\150\152\157")
					elseif arg3 == __MskDecode("\121\164\164\167\168\119\170\167\168\169") then
						arg2.stage = __MskDecode("\158\163\168\158\153\154")
					elseif arg3 == __MskDecode("\123\158\156\157\169\136\169\150\167\169") then
						arg2.stage = __MskDecode("\155\158\156\157\169")
					elseif arg3 == __MskDecode("\124\150\163\156\138\165\136\169\150\167\169") then
						arg2.stage = __MskDecode("\156\150\163\156")
					elseif arg3 == __MskDecode("\119\167\150\172\161\154\167\168\121\154\155\154\150\169\154\153") then
						arg2.stage = __MskDecode("\153\154\155\154\150\169\154\153")
					elseif arg3 == __MskDecode("\135\154\168\154\169\133\167\164\156\167\154\168\168") then
						arg2.stage = nil
						arg2.sent = {}
					end
				end)

				local tavernNEW = workspace.Map.Pirate:FindFirstChild(__MskDecode("\137\150\171\154\167\163\131\122\140"), true)
				tavernNEW = tavernNEW and tavernNEW:FindFirstChild(__MskDecode("\137\150\171\154\167\163\121\164\164\167"), true)
				local position = tavernNEW and tavernNEW:GetPivot().Position or Vector3.new(-1121, 14, 4121)

				if v11.stage == __MskDecode("\153\154\155\154\150\169\154\153") then
					local tavernOwner = workspace.Terrain:FindFirstChild(__MskDecode("\137\150\171\154\167\163\085\132\172\163\154\167"))

					if HiddenSettle(tavernOwner and (tavernOwner:GetPivot() * CFrame.new(0, 0, -4)).Position or position, 6) then
						arg:FireServer(__MskDecode("\120\161\150\158\162\135\154\172\150\167\153"))
						arg:FireServer(__MskDecode("\122\173\158\169\137\150\171\154\167\163"))
						HiddenEvent.checked = 0
						task.wait(1.5)
					end

					return __MskDecode("\137\150\160\154\085\169\157\154\085\151\167\154\172\085\155\167\164\162\085\169\157\154\085\119\150\167\169\154\163\153\154\167")
				end

				v11.sent = v11.sent or {}

				if v11.stage and not v11.sent[v11.stage] then
					v11.sent[v11.stage] = true

					if v11.stage == __MskDecode("\156\150\163\156") then
						arg:FireServer(__MskDecode("\119\154\156\158\163\124\150\163\156\138\165"))
					elseif v11.stage == __MskDecode("\155\158\156\157\169") or v11.stage == __MskDecode("\158\163\168\158\153\154") then
						arg:FireServer(__MskDecode("\119\154\156\158\163\123\158\156\157\169"))
					elseif v11.stage == __MskDecode("\151\167\154\150\152\157") then
						arg:FireServer(__MskDecode("\137\150\160\154\119\167\154\150\152\157\136\165\164\169"))
						task.wait(0.6)
						arg:FireServer(__MskDecode("\121\164\164\167\168\128\158\152\160\154\153"))
					end

					task.wait(1)
					return __MskDecode("\136\169\150\167\169\085\169\157\154\085\169\150\171\154\167\163\085\151\167\150\172\161\085\093") .. v11.stage .. __MskDecode("\094")
				end

				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 120 and string.find(child.Name, __MskDecode("\137\150\171\154\167\163")) then
						KillHiddenEnemy(child)
						return __MskDecode("\119\154\150\169\085\170\165\085\169\157\154\085\169\150\171\154\167\163\085\165\170\163\160\168")
					end
				end

				if v11.stage == __MskDecode("\156\150\163\156") or v11.stage == __MskDecode("\155\158\156\157\169") or v11.stage == __MskDecode("\158\163\168\158\153\154") or v11.stage == __MskDecode("\151\167\154\150\152\157") then
					if tick() - (v11.resent or 0) > 15 then
						v11.resent = tick()
						v11.sent[v11.stage] = nil
					end

					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\151\167\150\172\161\154\167\168")
				end

				if not v11.available and not arg.Active then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\169\150\171\154\167\163\085\151\167\150\172\161\085\093\168\169\167\150\163\156\154\085\172\158\163\153\168\094"), true
				end

				if HiddenSettle(position + Vector3.new(0, 3, 6), 10) then
					arg:FireServer(__MskDecode("\119\167\154\150\152\157"))
					task.wait(2)
				end

				return __MskDecode("\119\167\154\150\152\157\085\169\157\154\085\168\157\150\160\158\163\156\085\169\150\171\154\167\163\085\153\164\164\167")
			end,
		}

		tbl9[19] = {
			Island = __MskDecode("\123\164\170\163\169\150\158\163"),
			Name = __MskDecode("\136\154\172\154\167\085\124\150\163\156\168"),
			RetryDelay = 600,
			Precheck = function()
				local clockTime = game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).ClockTime
				if clockTime >= 18 or clockTime < 6 then
					return true
				end
				return false, __MskDecode("\172\150\158\169\158\163\156\085\155\164\167\085\163\158\156\157\169\085\169\158\162\154")
			end,
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\136\154\172\154\167\085\124\150\163\156\168"), function(arg2, arg3, arg4)
					if arg3 == __MskDecode("\137\167\154\150\168\170\167\154\135\154\150\153\174") and typeof(arg4) == __MskDecode("\120\123\167\150\162\154") then
						arg2.chest = arg4.Position
					end
				end)

				if v11.chest then
					if HiddenSettle(v11.chest + Vector3.new(0, 3, 0), 5) then
						if arg:InvokeServer(__MskDecode("\120\161\150\158\162\137\167\154\150\168\170\167\154")) == true then
							v11.chest = nil
							HiddenEvent.checked = 0
						end

						task.wait(1)
					end

					return __MskDecode("\120\161\150\158\162\085\169\157\154\085\156\150\163\156\092\168\085\169\167\154\150\168\170\167\154")
				end

				local sewerSystem = workspace.Map:FindFirstChild(__MskDecode("\136\154\172\154\167\136\174\168\169\154\162"))

				if sewerSystem and (localPlayer:GetAttribute(__MskDecode("\120\170\167\167\154\163\169\129\164\152\150\169\158\164\163")) == __MskDecode("\136\154\172\154\167\168") or localPlayer.Character:GetPivot().Position.Y < -300) then
					local position = localPlayer.Character:GetPivot().Position

					for _, child in ipairs(workspace.Enemies:GetChildren()) do
						if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 700 then
							KillHiddenEnemy(child)
							return __MskDecode("\123\158\156\157\169\085\130\154\156\150\161\164\092\168\085\168\154\172\154\167\085\156\150\163\156")
						end
					end

					if HitHiddenTriggers({ sewerSystem:FindFirstChild(__MskDecode("\119\167\154\150\160\150\151\161\154\140\150\161\161\168"), true) }) then
						return __MskDecode("\119\167\154\150\160\085\169\157\167\164\170\156\157\085\169\157\154\085\168\154\172\154\167\085\172\150\161\161\168")
					end
					local sewerEnemyRooms = sewerSystem:FindFirstChild(__MskDecode("\136\154\172\154\167\122\163\154\162\174\135\164\164\162\168"), true)
					HiddenEvent.sewerRoom = (HiddenEvent.sewerRoom or 0) % math.max(#(sewerEnemyRooms and sewerEnemyRooms:GetChildren() or {}), 1) + 1
					local v12

					if sewerEnemyRooms then
						local sewerRoom = HiddenEvent.sewerRoom
						v12 = sewerEnemyRooms:GetChildren()[sewerRoom]
					else
						v12 = sewerEnemyRooms
					end

					if v12 then
						HiddenGoTo(v12:GetPivot().Position + Vector3.new(0, 5, 0), 20)
						task.wait(2)
					end

					return __MskDecode("\136\154\150\167\152\157\085\169\157\154\085\168\154\172\154\167\168")
				end

				local cranes = workspace.Map.Fountain:FindFirstChild(__MskDecode("\120\167\150\163\154\168"))
				local sewerEntrancePrompt = cranes and cranes:FindFirstChild(__MskDecode("\136\154\172\154\167\122\163\169\167\150\163\152\154\133\167\164\162\165\169"), true)
				cranes = cranes and cranes:FindFirstChild(__MskDecode("\120\167\150\163\154\119\164\163\170\168"))
				local sewerEntrance = workspace.Map.Fountain:FindFirstChild(__MskDecode("\136\154\172\154\167\122\163\169\167\150\163\152\154"))

				if cranes and sewerEntrance and cranes:GetAttribute(__MskDecode("\136\154\172\154\167\122\163\169\167\150\163\152\154\129\158\155\169\154\153")) then
					HiddenMove(CFrame.new(sewerEntrance.Position + Vector3.new(0, 1, 0)))
					local humanoidRootPart = localPlayer.Character.HumanoidRootPart

					pcall(function()
						firetouchinterest(humanoidRootPart, sewerEntrance, 0)
						firetouchinterest(humanoidRootPart, sewerEntrance, 1)
					end)

					task.wait(8)
					return __MskDecode("\121\167\164\165\085\158\163\169\164\085\169\157\154\085\168\154\172\154\167\085\154\163\169\167\150\163\152\154")
				end

				if sewerEntrancePrompt and sewerEntrancePrompt.Enabled then
					if HiddenSettle(sewerEntrancePrompt.Parent.WorldPosition + Vector3.new(0, 3, 0), 6) then
						HoldHiddenPrompt(sewerEntrancePrompt)
						local now = tick()

						while true do local __brk = false repeat 
							task.wait(0.3)
							if not (cranes and cranes:GetAttribute(__MskDecode("\136\154\172\154\167\122\163\169\167\150\163\152\154\129\158\155\169\154\153")) or tick() - now > 5) then
								break
							end
							__brk = true break
						until true if __brk then break end end

						task.wait(2.6)
					end

					return __MskDecode("\129\158\155\169\085\169\157\154\085\152\167\150\163\154\085\164\171\154\167\085\169\157\154\085\168\154\172\154\167")
				end

				return __MskDecode("\137\157\154\085\168\154\172\154\167\168\085\164\163\161\174\085\164\165\154\163\085\150\169\085\163\158\156\157\169"), true
			end,
		}

		tbl9[20] = {
			Island = __MskDecode("\127\170\163\156\161\154"),
			Name = __MskDecode("\137\157\154\085\137\157\158\154\171\158\163\156\085\130\164\163\160\154\174"),
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\137\157\154\085\137\157\158\154\171\158\163\156\085\130\164\163\160\154\174"), function(arg2, arg3, footprints, arg4)
					if arg3 == __MskDecode("\123\164\164\169\165\167\158\163\169\168") then
						footprints = type(footprints) == __MskDecode("\169\150\151\161\154") and footprints or nil
						arg2.footprints = footprints
					elseif arg3 == __MskDecode("\125\150\169\136\169\150\169\154") then
						arg2.ownsHat = footprints == true

						if arg2.ownsHat then
							arg2.pickup = nil
						end
					elseif arg3 == __MskDecode("\125\150\169\121\167\164\165\165\154\153") then
						local position = typeof(footprints) == __MskDecode("\120\123\167\150\162\154") and footprints.Position
						local flag

						if position then
							flag = position
						else
							flag = typeof(footprints) == __MskDecode("\139\154\152\169\164\167\104") and footprints
						end

						arg2.pickup = flag or typeof(arg4) == __MskDecode("\120\123\167\150\162\154") and arg4.Position or typeof(arg4) == __MskDecode("\139\154\152\169\164\167\104") and arg4 or nil
						arg2.dropped = tick()
					elseif arg3 == __MskDecode("\120\161\154\150\167\125\150\169\133\158\152\160\170\165") then
						arg2.pickup = nil
					elseif arg3 == __MskDecode("\130\164\163\160\154\174\123\150\161\161\158\163\156") then
						arg2.monkey = typeof(footprints) == __MskDecode("\126\163\168\169\150\163\152\154") and footprints or arg2.monkey
						arg2.landed = tick()
					elseif arg3 == __MskDecode("\130\164\163\160\154\174\129\150\163\153\154\153") then
						arg2.landed = tick()
					elseif arg3 == __MskDecode("\130\164\163\160\154\174\135\154\169\167\154\150\169") or arg3 == __MskDecode("\130\164\163\160\154\174\121\154\155\154\150\169\154\153") then
						arg2.landed = nil
					end
				end)

				local flag = not v11.landed and not v11.pickup

				if flag then
					flag = tick() - (v11.initialized or 0) > 30
				end

				if flag then
					v11.initialized = tick()
					arg:FireServer(__MskDecode("\126\163\158\169\158\150\161\158\175\154"))
					task.wait(1)
				end

				if v11.ownsHat or localPlayer.Backpack:FindFirstChild(__MskDecode("\118\153\171\154\163\169\170\167\154\167\092\168\085\125\150\169")) or localPlayer.Character:FindFirstChild(__MskDecode("\118\153\171\154\163\169\170\167\154\167\092\168\085\125\150\169")) then
					v11.pickup = nil

					if HiddenSettle((GetNpcPosition(__MskDecode("\118\153\171\154\163\169\170\167\154\167")) or Vector3.new(-1680, 48, 175)) + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer(__MskDecode("\135\154\169\170\167\163\125\150\169"))
						task.wait(1)

						if not arg.Completed then
							pcall(TalkHiddenNpc, __MskDecode("\118\153\171\154\163\169\170\167\154\167"), { __MskDecode("\135\154\169\170\167\163\085\169\157\154\085\157\150\169"), __MskDecode("\142\164\170\092\167\154\085\172\154\161\152\164\162\154\099") })
						end

						HiddenEvent.checked = 0
						task.wait(1.5)
					end

					return __MskDecode("\135\154\169\170\167\163\085\169\157\154\085\157\150\169\085\169\164\085\169\157\154\085\118\153\171\154\163\169\170\167\154\167")
				end

				local adventurerSHat = workspace._WorldOrigin:FindFirstChild(__MskDecode("\118\153\171\154\163\169\170\167\154\167\092\168\085\125\150\169"))
				local handle = adventurerSHat and adventurerSHat:FindFirstChild(__MskDecode("\125\150\163\153\161\154"))

				if handle then
					v11.pickup = v11.pickup or handle.Position
				end

				if v11.pickup then
					local position = handle and handle.Position or v11.pickup

					if HiddenGoTo(position + Vector3.new(0, 2, 0), 8) then
						HiddenHold(CFrame.new(position + Vector3.new(0, 2, 0)))
						handle = handle and handle:FindFirstChildOfClass(__MskDecode("\133\167\164\173\158\162\158\169\174\133\167\164\162\165\169"))

						if handle and handle.Enabled then
							pcall(fireproximityprompt, handle)
						else
							arg:FireServer(__MskDecode("\120\161\150\158\162\125\150\169"))
						end

						task.wait(1)
					end

					local flag2 = not adventurerSHat

					if flag2 then
						flag2 = tick() - (v11.dropped or 0) > 20
					end

					if flag2 then
						v11.pickup = nil
					end

					return __MskDecode("\133\158\152\160\085\170\165\085\169\157\154\085\118\153\171\154\163\169\170\167\154\167\092\168\085\125\150\169")
				end

				local v12 = nil

				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					local flag2 = child.Name == __MskDecode("\130\164\163\160\154\174")

					if flag2 then
						local name_ = localPlayer.Name
						flag2 = child:GetAttribute(__MskDecode("\129\164\152\150\161\122\163\154\162\174")) == name_
					end

					if flag2 then
						v12 = child
						break
					else
						v12 = nil
					end
				end

				local humanoidRootPart = v12 and v12:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))

				if humanoidRootPart and v11.landed then
					HiddenEvent.stallGrace = tick() + 5

					if HiddenGoTo(humanoidRootPart.Position + Vector3.new(0, 2, 4), 12) then
						HiddenHold(humanoidRootPart.CFrame * CFrame.new(0, 2, 4))
						EquipHiddenWeapon(__MskDecode("\130\154\161\154\154"))

						if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
							HiddenEvent.lastHit = os.clock()
							HiddenModules.RegisterAttack:FireServer(0.3)
							HiddenModules.RegisterHit:FireServer(humanoidRootPart, { { v12, humanoidRootPart } })
						end
					end

					return __MskDecode("\120\150\169\152\157\085\169\157\154\085\169\157\158\154\171\158\163\156\085\162\164\163\160\154\174")
				end

				if not v11.footprints then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\162\164\163\160\154\174\085\169\164\085\168\169\154\150\161\085\169\157\154\085\157\150\169"), true
				end
				local vector = Vector3.zero
				local n = 0

				for _, footprint in pairs(v11.footprints) do
					if typeof(footprint) == __MskDecode("\120\123\167\150\162\154") then
						vector = vector + (footprint.Position)
						n = n + (1)
					end
				end

				local position = n > 0 and vector / n or localPlayer.Character:GetPivot().Position
				local v13 = nil
				local v14 = nil

				for _, v15 in ipairs(game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\139\150\161\158\153\130\164\163\160\154\174\137\167\154\154"))) do
					local magnitude = (v15:GetPivot().Position - position).Magnitude

					if not v13 or magnitude < v13 then
						v13 = magnitude
						v14 = v15
					end
				end

				local v15 = ipairs
				local descendants = v14 and v14:GetDescendants() or {}
				local v16 = nil

				for _, descendant in v15(descendants) do
					if descendant.Name == __MskDecode("\129\154\150\171\154\168") and descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and descendant:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) then
						if not v16 or (descendant.Position - position).Magnitude < (v16.Position - position).Magnitude then
							v16 = descendant
						end
					end
				end

				if v16 then
					if HiddenGoTo(v16.Position + Vector3.new(0, 0, 6), 10) then
						HiddenHold(CFrame.new(v16.Position + Vector3.new(0, 0, 6)))
						HitHiddenPart(v16)
					end

					return __MskDecode("\123\164\161\161\164\172\085\169\157\154\085\155\164\164\169\165\167\158\163\169\168\085\150\163\153\085\168\157\150\160\154\085\169\157\154\085\169\167\154\154")
				end

				if v14 and HitHiddenTriggers({ v14 }) then
					return __MskDecode("\123\164\161\161\164\172\085\169\157\154\085\155\164\164\169\165\167\158\163\169\168\085\150\163\153\085\168\157\150\160\154\085\169\157\154\085\169\167\154\154")
				end
				return __MskDecode("\123\164\161\161\164\172\085\169\157\154\085\162\164\163\160\154\174\085\155\164\164\169\165\167\158\163\169\168"), true
			end,
		}

		tbl9[21] = {
			Island = __MskDecode("\138\163\153\154\167\172\150\169\154\167\085\120\158\169\174"),
			Name = __MskDecode("\123\158\168\157\162\150\163\085\128\150\167\150\169\154"),
			Run = function(arg)
				if arg:InvokeServer(__MskDecode("\126\163\158\169\158\150\161\158\175\154")) == true then
					arg:InvokeServer(__MskDecode("\120\164\162\165\161\154\169\154"))
					HiddenEvent.checked = 0
					task.wait(2)
					return __MskDecode("\119\154\163\153\085\169\157\154\085\161\158\156\157\169\085\155\164\167\085\169\157\154\085\140\150\169\154\167\085\128\170\163\156\085\123\170\085\137\154\150\152\157\154\167")
				end

				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\168\154\150\161\154\153\085\153\164\164\167"), true
			end,
		}

		tbl9[22] = {
			Island = __MskDecode("\138\163\153\154\167\172\150\169\154\167\085\120\158\169\174"),
			Name = __MskDecode("\119\154\174\164\163\153\085\169\157\154\085\119\170\151\151\161\154"),
			Run = function(arg)
				local v11 = FindHiddenEnemy({ __MskDecode("\122\171\158\161\085\140\167\150\158\169\157") }, Vector3.new(61696, 532, -1420), 400)
				if v11 then
					KillHiddenEnemy(v11)
					return __MskDecode("\120\161\154\150\167\085\169\157\154\085\154\171\158\161\085\155\167\164\162\085\169\157\154\085\152\150\171\154\167\163")
				end
				local v12 = game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\120\170\167\168\154\153\120\157\154\168\169"))[1]

				if v12 then
					local isBasePart = v12:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and v12 or v12:FindFirstChildWhichIsA(__MskDecode("\119\150\168\154\133\150\167\169"), true)

					if isBasePart and HiddenSettle(isBasePart.Position + Vector3.new(0, 3, 0), 9) then
						arg:InvokeServer(__MskDecode("\132\165\154\163\120\157\154\168\169"))
						HiddenEvent.checked = 0
						task.wait(2)
					end

					return __MskDecode("\132\165\154\163\085\169\157\154\085\152\170\167\168\154\153\085\152\157\154\168\169")
				end

				HiddenGoTo(Vector3.new(61696, 532, -1420), 30)
				return __MskDecode("\135\158\153\154\085\169\157\154\085\151\170\151\151\161\154\085\169\164\085\169\157\154\085\152\150\171\154\167\163"), localPlayer:DistanceFromCharacter(Vector3.new(61696, 532, -1420)) < 40
			end,
		}

		tbl9[23] = {
			Island = __MskDecode("\130\150\156\162\150\085\139\158\161\161\150\156\154"),
			Name = __MskDecode("\122\171\158\161\085\136\161\158\162\154\168"),
			Run = function()
				local bonusMomentLocations = workspace.Map.Magma:FindFirstChild(__MskDecode("\119\164\163\170\168\130\164\162\154\163\169\148\129\164\152\150\169\158\164\163\168"))
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(__MskDecode("\136\161\158\162\154\124\154\174\168\154\167"))
				if not bonusMomentLocations then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\168\161\158\162\154\085\156\154\174\168\154\167"), true
				end
				local position = bonusMomentLocations:GetPivot().Position
				local v11 = nil

				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if string.find(child.Name, __MskDecode("\136\161\158\162\154")) and IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 400 then
						v11 = child
						break
					else
						v11 = nil
					end
				end

				if v11 then
					KillHiddenEnemy(v11)
					return __MskDecode("\121\154\155\154\150\169\085\169\157\154\085\122\171\158\161\085\136\161\158\162\154\168")
				end
				local tbl10 = {}

				for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
					if descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and descendant:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) then
						table.insert(tbl10, descendant)
					end
				end

				if #tbl10 == 0 then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\168\161\158\162\154\085\156\154\174\168\154\167"), true
				end

				table.sort(tbl10, function(arg, arg2)
					return localPlayer:DistanceFromCharacter(arg.Position) < localPlayer:DistanceFromCharacter(arg2.Position)
				end)

				HitHiddenPart(tbl10[1])
				return __MskDecode("\136\162\150\168\157\085\169\157\154\085\168\169\167\150\163\156\154\085\156\154\174\168\154\167")
			end,
		}

		tbl9[24] = {
			Island = __MskDecode("\136\160\174"),
			Name = __MskDecode("\138\163\154\173\165\154\152\169\154\153\085\124\170\154\168\169"),
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\138\163\154\173\165\154\152\169\154\153\085\124\170\154\168\169"), function(arg2, arg3)
					if arg3 == __MskDecode("\120\161\154\150\167\154\153") then
						arg2.cleared = true
					elseif arg3 == __MskDecode("\139\150\170\161\169\124\170\150\167\153\168") or arg3 == __MskDecode("\118\167\152\157\132\165\154\163") then
						arg2.guards = true
					elseif arg3 == __MskDecode("\118\162\151\170\168\157\120\161\154\150\167\154\153") then
						arg2.ambushCleared = true
					elseif arg3 == __MskDecode("\139\150\170\161\169\132\165\154\163\154\153") then
						arg2.vaultOpened = true
					elseif arg3 == __MskDecode("\121\164\164\167\136\154\150\161\154\153") or arg3 == __MskDecode("\132\152\152\170\165\150\163\169\168") then
						arg2.cleared = nil
						arg2.guards = nil
						arg2.ambushCleared = nil
						arg2.vaultOpened = nil
					end
				end)

				local skyCastle = workspace.Map.Sky:FindFirstChild(__MskDecode("\136\160\174\120\150\168\169\161\154"))
				if not skyCastle or not arg.Active then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\168\169\167\150\163\156\154\167\168\085\150\169\085\169\157\154\085\152\150\168\169\161\154"), true
				end
				local skyInterior = skyCastle:FindFirstChild(__MskDecode("\136\160\174\126\163\169\154\167\158\164\167"))
				local vault = skyInterior and skyInterior:FindFirstChild(__MskDecode("\139\150\170\161\169"))

				if v11.vaultOpened then
					local angelicVaultChest = workspace:FindFirstChild(__MskDecode("\118\163\156\154\161\158\152\139\150\170\161\169\120\157\154\168\169"))
					angelicVaultChest = angelicVaultChest and angelicVaultChest:GetPivot().Position or vault and vault:GetPivot().Position

					if angelicVaultChest and HiddenSettle(angelicVaultChest + Vector3.new(0, 3, 5), 10) then
						arg:InvokeServer(__MskDecode("\137\150\160\154\120\157\154\168\169"))
						HiddenEvent.checked = 0
						task.wait(1.5)
					end

					return __MskDecode("\137\150\160\154\085\169\157\154\085\171\150\170\161\169\085\169\167\154\150\168\170\167\154")
				end

				local position = skyCastle:GetPivot().Position

				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 350 then
						KillHiddenEnemy(child)
						return __MskDecode("\120\161\154\150\167\085\164\170\169\085\169\157\154\085\152\150\168\169\161\154\085\158\163\169\167\170\153\154\167\168")
					end
				end

				if v11.code and v11.ambushCleared and vault then
					if HiddenSettle(vault:GetPivot().Position + Vector3.new(0, 3, 6), 12) then
						arg:InvokeServer(__MskDecode("\139\150\170\161\169\120\164\153\154\168"))
						arg:InvokeServer(__MskDecode("\137\167\174\120\164\153\154"), v11.code)
						task.wait(1.5)
					end

					return __MskDecode("\132\165\154\163\085\169\157\154\085\118\163\156\154\161\158\152\085\139\150\170\161\169\085\093") .. v11.code .. __MskDecode("\094")
				end

				skyInterior = skyInterior and skyInterior:FindFirstChild(__MskDecode("\129\154\169\169\154\167"))

				if skyInterior and not v11.code then
					if HiddenSettle(skyInterior.Position + Vector3.new(0, 3, 3), 8) then
						local response = arg:InvokeServer(__MskDecode("\135\154\150\153\129\154\169\169\154\167"))
						v11.code = type(response) == __MskDecode("\168\169\167\158\163\156") and response or nil
						task.wait(1)
					end

					return __MskDecode("\135\154\150\153\085\169\157\154\085\152\167\170\162\165\161\154\153\085\161\154\169\169\154\167")
				end

				if v11.code and not v11.guards then
					arg:FireServer(__MskDecode("\120\170\169\168\152\154\163\154\121\164\163\154"))
					arg:FireServer(__MskDecode("\124\170\150\167\153\168\132\170\169"))
					task.wait(2)
					return __MskDecode("\140\150\158\169\085\155\164\167\085\169\157\154\085\171\150\170\161\169\085\156\170\150\167\153\168")
				end

				local secretDoor = skyCastle:FindFirstChild(__MskDecode("\136\154\152\167\154\169\121\164\164\167"))

				if secretDoor and v11.cleared then
					local n = 0
					local v12 = nil

					for _, descendant in ipairs(secretDoor:GetDescendants()) do
						if descendant:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and descendant.Size.X * descendant.Size.Y * descendant.Size.Z > n then
							n = descendant.Size.X * descendant.Size.Y * descendant.Size.Z
							v12 = descendant
						end
					end

					if v12 and HiddenSettle(v12.Position + Vector3.new(0, 0, 4), 10) then
						arg:FireServer(__MskDecode("\119\167\154\150\160\121\164\164\167"))
						task.wait(1.5)
					end

					return __MskDecode("\119\167\154\150\160\085\169\157\154\085\168\154\152\167\154\169\085\153\164\164\167")
				end

				HiddenGoTo(position + Vector3.new(0, 20, 0), 60)
				return __MskDecode("\136\154\150\167\152\157\085\169\157\154\085\152\150\168\169\161\154"), true
			end,
		}

		tbl9[25] = {
			Island = __MskDecode("\136\160\174"),
			Name = __MskDecode("\137\157\154\085\120\161\164\172\163\092\168\085\127\154\172\154\161\168"),
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\137\157\154\085\120\161\164\172\163\092\168\085\127\154\172\154\161\168"), function(arg2, arg3, arg4, arg5)
					if arg3 == __MskDecode("\120\161\164\170\153\136\169\167\170\152\160") then
						arg2.chest = typeof(arg5) == __MskDecode("\120\123\167\150\162\154") and arg5.Position or nil
						arg2.provoked = nil
						arg2.ready = nil
					elseif arg3 == __MskDecode("\135\154\168\169\164\167\154") then
						arg2.chest = typeof(arg4) == __MskDecode("\120\123\167\150\162\154") and arg4.Position or arg2.chest
					elseif arg3 == __MskDecode("\120\157\154\168\169\135\154\150\153\174") then
						arg2.ready = typeof(arg4) == __MskDecode("\120\123\167\150\162\154") and arg4.Position or nil
					elseif arg3 == __MskDecode("\135\154\168\154\169") or arg3 == __MskDecode("\136\154\169\170\165") then
						arg2.chest = nil
						arg2.ready = nil
						arg2.provoked = nil
					end
				end)

				if v11.ready then
					if HiddenGoTo(v11.ready + Vector3.new(0, 3, 0), 4) then
						arg:FireServer(__MskDecode("\120\164\161\161\154\152\169"))
						v11.ready = nil
						HiddenEvent.checked = 0
						task.wait(1)
					end

					return __MskDecode("\120\164\161\161\154\152\169\085\169\157\154\085\136\160\174\161\150\163\153\168\085\169\167\154\150\168\170\167\154")
				end

				for _, v12 in ipairs(game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\120\161\164\172\163\127\154\172\154\161\168\124\170\150\167\153"))) do
					local name_ = localPlayer.Name
					if v12:GetAttribute(__MskDecode("\129\164\152\150\161\122\163\154\162\174")) == name_ and IsHiddenTarget(v12) then
						KillHiddenEnemy(v12)
						return __MskDecode("\121\154\155\154\150\169\085\169\157\154\085\136\160\174\085\119\150\163\153\158\169\168")
					end
				end

				if v11.chest and localPlayer:DistanceFromCharacter(v11.chest) <= 25 then
					if workspace:FindFirstChild(__MskDecode("\120\161\164\172\163\127\154\172\154\161\168\129\164\152\160\154\153\120\157\154\168\169")) or workspace:FindFirstChild(__MskDecode("\120\161\164\172\163\127\154\172\154\161\168\120\157\154\168\169")) then
						v11.missing = nil
					else
						v11.missing = v11.missing or tick()
						local missing = v11.missing

						if tick() - missing > 8 then
							v11.chest = nil
							v11.missing = nil
							v11.provoked = nil
						end
					end
				end

				if v11.chest then
					local flag = HiddenSettle(v11.chest + Vector3.new(0, 3, 6), 12)

					if flag then
						flag = tick() - (v11.provoked or 0) > 15
					end

					if flag then
						v11.provoked = tick()
						arg:FireServer(__MskDecode("\133\167\164\171\164\160\154"))
						task.wait(1)
						arg:FireServer(__MskDecode("\119\154\156\158\163\123\158\156\157\169"))
					end

					return __MskDecode("\120\161\150\158\162\085\169\157\154\085\152\157\150\158\163\154\153\085\152\157\154\168\169")
				end

				if not arg.Active then
					return __MskDecode("\137\157\154\085\169\167\154\150\168\170\167\154\085\152\161\164\170\153\168\085\150\167\154\085\166\170\158\154\169"), true
				end
				local persistentParts = workspace._WorldOrigin:FindFirstChild(__MskDecode("\133\154\167\168\158\168\169\154\163\169\133\150\167\169\168"))
				local v12 = FindTaggedPartIn(persistentParts and persistentParts:FindFirstChild(__MskDecode("\120\161\164\172\163\127\154\172\154\161\168\120\161\164\170\153\168")))
				if v12 then
					HitHiddenPart(v12)
					return __MskDecode("\119\167\154\150\160\085\169\157\154\085\169\167\154\150\168\170\167\154\085\152\161\164\170\153")
				end
				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\169\167\154\150\168\170\167\154\085\152\161\164\170\153"), true
			end,
		}

		tbl9[26] = {
			Island = __MskDecode("\136\160\174"),
			Name = __MskDecode("\122\161\154\152\169\167\158\152\085\123\158\156\157\169\158\163\156\085\137\154\150\152\157\154\167"),
			Run = function()
				local v11 = GetChargedClouds()
				local electro = HiddenEvent.electro
				local flag = not electro
				local flag2

				if flag then
					flag2 = flag
				else
					local time_ = electro.time
					flag2 = tick() - time_ > 5
				end

				if flag2 then
					electro = { time = tick(), state = CommF:InvokeServer(__MskDecode("\122\161\154\152\169\167\164\134\170\154\168\169\136\169\150\169\154")) }
					HiddenEvent.electro = electro
				end

				local vector = GetNpcPosition(__MskDecode("\130\150\153\085\136\152\158\154\163\169\158\168\169")) or Vector3.new(-4628.9, 12, -355.7)

				if electro.state == 4 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						if CommF:InvokeServer(__MskDecode("\121\154\161\158\171\154\167\129\158\156\157\169\163\158\163\156\119\164\161\169")) ~= 1 then
							CommF:InvokeServer(__MskDecode("\119\170\174\122\161\154\152\169\167\164"))
						end

						HiddenEvent.electro = nil
						HiddenEvent.checked = 0
						task.wait(1.5)
					end

					return __MskDecode("\119\167\158\163\156\085\169\157\154\085\129\158\156\157\169\163\158\163\156\085\119\164\161\169\085\169\164\085\169\157\154\085\130\150\153\085\136\152\158\154\163\169\158\168\169")
				end

				if electro.state ~= 1 and electro.state ~= 2 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						CommF:InvokeServer(__MskDecode("\118\152\152\154\165\169\122\161\154\152\169\167\164\134\170\154\168\169"))
						HiddenEvent.electro = nil
						task.wait(1)
					end

					return __MskDecode("\118\168\160\085\169\157\154\085\130\150\153\085\136\152\158\154\163\169\158\168\169\085\150\151\164\170\169\085\122\161\154\152\169\167\158\152")
				end

				for k, v12 in pairs(v11) do
					local M1HitRegistry = nil

					for _, v13 in ipairs(v12) do
						if v13.Parent and v13:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) then
							M1HitRegistry = v13
							break
						else
							M1HitRegistry = nil
						end
					end

					M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) and k

					if M1HitRegistry then
						HitHiddenPart(M1HitRegistry)
						HiddenEvent.electro.time = tick() - 4
						return __MskDecode("\136\169\167\158\160\154\085\169\157\154\085\152\157\150\167\156\154\153\085\168\169\164\167\162\085\152\161\164\170\153")
					end

					v11[k] = nil
				end

				HiddenGoTo(Vector3.new(-5025, 820, -640), 200)
				return __MskDecode("\129\164\164\160\085\155\164\167\085\150\085\152\157\150\167\156\154\153\085\168\169\164\167\162\085\152\161\164\170\153"), true
			end,
		}

		tbl9[27] = {
			Island = __MskDecode("\123\164\170\163\169\150\158\163"),
			Name = __MskDecode("\123\164\170\163\169\150\158\163\085\133\158\165\154\085\135\154\165\150\158\167"),
			Run = function(arg)
				local fountainPipeRepairState = arg.MiscData._fountainPipeRepairState
				local fountainPipeNodes = workspace._WorldOrigin:FindFirstChild(__MskDecode("\123\164\170\163\169\150\158\163\133\158\165\154\131\164\153\154\168"))
				if not fountainPipeRepairState or not fountainPipeNodes or not fountainPipeRepairState.pipes then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\155\164\170\163\169\150\158\163\085\165\158\165\154\168"), true
				end

				if not fountainPipeRepairState.fullyRepaired then
					for _, child in ipairs(fountainPipeNodes:GetChildren()) do
						local attribute = child:GetAttribute(__MskDecode("\123\164\170\163\169\150\158\163\133\158\165\154\135\154\165\150\158\167\126\153"))
						local v11 = attribute and fountainPipeRepairState.pipes[attribute]
						if v11 and v11.currentSteps ~= 0 then
							HitHiddenPart(child)
							return __MskDecode("\135\164\169\150\169\154\085") .. attribute .. __MskDecode("\085\093") .. fountainPipeRepairState.repairedCount .. __MskDecode("\100") .. fountainPipeRepairState.totalPipes .. __MskDecode("\094")
						end
					end

					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\172\150\169\154\167\085\169\164\085\155\161\164\172"), true
				end

				local boat = fountainPipeRepairState.boat
				boat = boat and boat:FindFirstChild(__MskDecode("\123\150\160\154\139\154\157\158\152\161\154\136\154\150\169"))

				if boat and HiddenSettle(boat.Position + Vector3.new(0, 3, 0), 5) then
					arg:InvokeServer(__MskDecode("\137\170\167\163\126\163"))
					HiddenEvent.checked = 0
					task.wait(3)
				end

				return __MskDecode("\129\150\170\163\152\157\085\169\157\154\085\168\169\170\152\160\085\168\157\158\165")
			end,
		}

		tbl9[28] = {
			Island = __MskDecode("\120\164\161\164\168\168\154\170\162"),
			Name = __MskDecode("\128\158\163\156\092\168\085\118\165\165\167\154\163\169\158\152\154"),
			Run = function(arg)
				local vector = GetNpcPosition(__MskDecode("\120\164\161\164\168\168\154\170\162\085\122\162\165\154\167\164\167")) or Vector3.new(-1846.5, 90, -3333.6)
				local kingSApprentice = workspace:FindFirstChild(__MskDecode("\128\158\163\156\092\168\085\118\165\165\167\154\163\169\158\152\154"))

				if arg.Progress == 1 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer(__MskDecode("\135\154\165\164\167\169"))
						task.wait(1.5)
						HiddenEvent.checked = 0
					end

					return __MskDecode("\135\154\165\164\167\169\085\169\164\085\169\157\154\085\122\162\165\154\167\164\167")
				end

				local v11 = kingSApprentice and FindHiddenEnemy({ __MskDecode("\124\161\150\153\158\150\169\164\167"), __MskDecode("\138\165\156\167\150\153\154\153\085\124\161\150\153\158\150\169\164\167"), __MskDecode("\136\170\165\167\154\162\154\085\124\161\150\153\158\150\169\164\167") }, kingSApprentice.StartMatchHitbox.Position, 250)
				if v11 then
					KillHiddenEnemy(v11)
					return __MskDecode("\121\154\155\154\150\169\085\169\157\154\085\156\161\150\153\158\150\169\164\167\085\172\150\171\154\168")
				end

				if not arg.Active then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer(__MskDecode("\126\163\169\154\167\150\152\169"))
						task.wait(1.5)
					end

					return __MskDecode("\118\152\152\154\165\169\085\169\157\154\085\122\162\165\154\167\164\167\092\168\085\152\157\150\161\161\154\163\156\154")
				end

				if kingSApprentice and HiddenSettle(kingSApprentice.StartMatchHitbox.Position + Vector3.new(0, 3, 0), 6) then
					if tick() - (HiddenEvent.matchStarted or 0) > 20 then
						HiddenEvent.matchStarted = tick()
						arg:FireServer(__MskDecode("\136\169\150\167\169\130\150\169\152\157"))
					end
				end

				return __MskDecode("\136\169\154\165\085\158\163\169\164\085\169\157\154\085\150\167\154\163\150")
			end,
		}

		tbl9[29] = {
			Island = __MskDecode("\120\164\161\164\168\168\154\170\162"),
			Name = __MskDecode("\129\154\156\154\163\153\150\167\174\085\120\167\154\150\169\164\167\085\136\169\150\169\170\154\168"),
			RetryDelay = 1800,
			Precheck = function()
				if not GetHiddenFruitM1() then
					local v11, v12 = EnsureHiddenFruit(__MskDecode("\129\154\156\154\163\153\150\167\174\085\120\167\154\150\169\164\167\085\136\169\150\169\170\154\168"))
					if not v11 then
						NotifyHiddenFruitM1(__MskDecode("\129\154\156\154\163\153\150\167\174\085\120\167\154\150\169\164\167\085\136\169\150\169\170\154\168"))
						return false, v12 or __MskDecode("\163\154\154\153\168\085\150\163\085\154\150\169\154\163\085\119\161\164\173\085\123\167\170\158\169\085\172\158\169\157\085\130\102\085\155\164\167\085\169\157\154\085\123\167\170\158\169\085\168\169\150\169\170\154")
					end
				end

				return true
			end,
			Run = function()
				local podiumModels = workspace.Map.Colosseum:FindFirstChild(__MskDecode("\133\164\153\158\170\162\130\164\153\154\161\168"))
				if not podiumModels then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\168\169\150\169\170\154\168"), true
				end

				local v11 = GetHiddenState(__MskDecode("\129\154\156\154\163\153\150\167\174\085\120\167\154\150\169\164\167\085\136\169\150\169\170\154\168"), function(arg, arg2, arg3)
					if typeof(arg3) == __MskDecode("\126\163\168\169\150\163\152\154") then
						arg3 = arg3.Name
					end

					if arg2 == __MskDecode("\133\164\153\158\170\162\129\158\169") then
						arg[arg3] = true
					elseif arg2 == __MskDecode("\133\164\153\158\170\162\125\158\169") then
						arg.seen = arg.seen or {}
						arg.seen[arg3] = (arg.seen[arg3] or 0) + 1
					elseif arg2 == __MskDecode("\133\164\153\158\170\162\140\167\164\163\156") or arg2 == __MskDecode("\129\164\150\153\154\153") or arg2 == __MskDecode("\120\164\162\165\161\154\169\154\153") then
						for _, v11 in ipairs({ __MskDecode("\130\154\161\154\154"), __MskDecode("\136\172\164\167\153"), __MskDecode("\123\167\170\158\169"), __MskDecode("\124\170\163") }) do
							arg[v11] = nil
						end

						arg.seen = nil
						arg.tries = nil
					end
				end)

				for _, v12 in ipairs({ __MskDecode("\136\172\164\167\153"), __MskDecode("\123\167\170\158\169"), __MskDecode("\130\154\161\154\154"), __MskDecode("\124\170\163") }) do
					local podiumTouchBox = podiumModels:FindFirstChild(v12)
					podiumTouchBox = podiumTouchBox and podiumTouchBox:FindFirstChild(__MskDecode("\133\164\153\158\170\162\137\164\170\152\157\119\164\173"))

					if podiumTouchBox and not v11[v12] then
						if localPlayer:DistanceFromCharacter(podiumTouchBox.Position) > 12 then
							HiddenMove(podiumTouchBox.CFrame * CFrame.new(0, 3, 9))
						else
							if not HiddenSettle((podiumTouchBox.CFrame * CFrame.new(0, 3, 6)).Position, 10) then
								return __MskDecode("\124\164\085\169\164\085\169\157\154\085") .. v12 .. __MskDecode("\085\168\169\150\169\170\154")
							end

							if v12 == __MskDecode("\123\167\170\158\169") then
								if not GetHiddenFruitM1() then
									EnsureHiddenFruit(__MskDecode("\169\157\154\085\123\167\170\158\169\085\168\169\150\169\170\154"))
								end

								if not GetHiddenFruitM1() or not EquipHiddenWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169")) then
									NotifyHiddenFruitM1(__MskDecode("\169\157\154\085\123\167\170\158\169\085\168\169\150\169\170\154"))
									HiddenEvent.skipped[__MskDecode("\129\154\156\154\163\153\150\167\174\085\120\167\154\150\169\164\167\085\136\169\150\169\170\154\168")] = tick() + 1800
									return __MskDecode("\131\154\154\153\085\150\085\119\161\164\173\085\123\167\170\158\169\085\172\158\169\157\085\130\102\085\155\164\167\085\169\157\154\085\123\167\170\158\169\085\168\169\150\169\170\154"), true
								end

								UseHiddenSkillAt(podiumTouchBox)
							elseif v12 == __MskDecode("\124\170\163") then
								if not ShootHiddenGunAt(podiumTouchBox) then
									return __MskDecode("\124\154\169\169\158\163\156\085\150\085\156\170\163\085\155\164\167\085\169\157\154\085\124\170\163\085\168\169\150\169\170\154")
								end
							else
								if not EquipHiddenWeapon(v12) then
									return __MskDecode("\131\154\154\153\085\150\085") .. v12 .. __MskDecode("\085\172\154\150\165\164\163"), true
								end

								if os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
									HiddenEvent.lastHit = os.clock()
									HiddenModules.RegisterAttack:FireServer(0.3)
									HiddenModules.RegisterHit:FireServer(podiumTouchBox)
									v11.tries = v11.tries or {}
									v11.tries[v12] = (v11.tries[v12] or 0) + 1
									local flag = v11.tries[v12] >= 10

									if flag then
										flag = not (v11.seen and v11.seen[v12])
									end

									if flag then
										v11[v12] = true
									end
								end
							end
						end

						return __MskDecode("\133\164\172\154\167\085\169\157\154\085") .. v12 .. __MskDecode("\085\168\169\150\169\170\154")
					end
				end

				HiddenEvent.checked = 0
				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\168\169\150\169\170\154\168\085\169\164\085\150\163\168\172\154\167"), true
			end,
		}

		tbl9[30] = {
			Island = __MskDecode("\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168"),
			Name = __MskDecode("\123\164\167\169\167\154\168\168\085\123\161\150\156\165\164\161\154"),
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\123\164\167\169\167\154\168\168\085\123\161\150\156\165\164\161\154"), function(arg2, arg3, arg4, arg5, arg6, arg7)
					if arg3 == __MskDecode("\136\154\169\170\165") then
						arg2.flag = typeof(arg4) == __MskDecode("\120\123\167\150\162\154") and arg4.Position or arg2.flag
						arg2.rope = typeof(arg5) == __MskDecode("\120\123\167\150\162\154") and arg5.Position or arg2.rope
						arg2.hasRope = arg7 == true
						arg2.time = tick()
					elseif arg3 == __MskDecode("\136\169\150\167\169\154\153") then
						arg2.rope = typeof(arg4) == __MskDecode("\120\123\167\150\162\154") and arg4.Position or arg2.rope
					elseif arg3 == __MskDecode("\135\164\165\154\137\150\160\154\163") then
						arg2.hasRope = true
					end
				end)

				local flag = not v11.time

				if not flag then
					local time_ = v11.time
					flag = tick() - time_ > 20
				end

				if flag then
					v11.time = tick()
					arg:FireServer(__MskDecode("\126\163\158\169"))
					task.wait(1.5)
					return __MskDecode("\120\157\154\152\160\085\169\157\154\085\155\161\150\156\165\164\161\154")
				end

				if v11.hasRope and v11.flag then
					if HiddenSettle(v11.flag + Vector3.new(0, 3, 0), 3) then
						SetHiddenStep(__MskDecode("\135\150\158\168\154\085\169\157\154\085\155\161\150\156\085\150\163\153\085\153\164\153\156\154\085\169\157\154\085\152\150\163\163\164\163\168"))
						HoistHiddenFlag(arg, v11.flag + Vector3.new(0, 3, 0))
						v11.time = nil
					end

					return __MskDecode("\135\150\158\168\154\085\169\157\154\085\155\161\150\156\085\150\163\153\085\153\164\153\156\154\085\169\157\154\085\152\150\163\163\164\163\168")
				end

				if not arg.Active or not v11.rope then
					local Parlus = GetNpcPosition(__MskDecode("\133\150\167\161\170\168"))

					if Parlus and HiddenSettle(Parlus + Vector3.new(0, 1.5, 3), 8) then
						arg:FireServer(__MskDecode("\136\169\150\167\169"))
						task.wait(1.5)
					end

					return __MskDecode("\137\150\161\160\085\169\164\085\133\150\167\161\170\168")
				end

				if HiddenSettle(v11.rope + Vector3.new(0, 3, 0), 6) then
					arg:FireServer(__MskDecode("\137\150\160\154\135\164\165\154"))
					task.wait(1.5)
					v11.time = nil
				end

				return __MskDecode("\137\150\160\154\085\169\157\154\085\157\158\153\153\154\163\085\167\164\165\154")
			end,
		}

		tbl9[31] = {
			Island = __MskDecode("\123\167\164\175\154\163\085\139\158\161\161\150\156\154"),
			Name = __MskDecode("\119\167\154\150\160\158\163\156\085\169\157\154\085\126\152\154"),
			Run = function()
				local iceberg = workspace:FindFirstChild(__MskDecode("\126\152\154\151\154\167\156"))
				iceberg = iceberg and iceberg:FindFirstChild(__MskDecode("\126\152\154\135\164\152\160"))
				if not iceberg then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\155\167\164\175\154\163\085\169\154\150\152\157\154\167"), true
				end
				HitHiddenPart(iceberg)
				return __MskDecode("\119\167\154\150\160\085\169\157\154\085\158\152\154\085\150\167\164\170\163\153\085\169\157\154\085\118\151\158\161\158\169\174\085\137\154\150\152\157\154\167")
			end,
		}

		tbl9[32] = {
			Island = __MskDecode("\130\158\153\153\161\154\085\137\164\172\163"),
			Name = __MskDecode("\122\150\167\161\174\085\118\152\152\154\168\168"),
			RetryDelay = 600,
			Run = function(arg)
				local earlyAccess = HiddenEvent.earlyAccess
				local flag = not earlyAccess

				if not flag then
					local time_ = earlyAccess.time
					flag = tick() - time_ > 8
				end

				if flag then
					earlyAccess = {
						time = tick(),
						available = arg:InvokeServer(__MskDecode("\126\168\118\171\150\158\161\150\151\161\154")) == true,
						stage = arg:InvokeServer(__MskDecode("\124\154\169\136\169\150\169\154")),
					}

					HiddenEvent.earlyAccess = earlyAccess
				end

				local n = tonumber(earlyAccess.stage) or 0

				local function fn(arg2, ...)
					if not HiddenSettle(arg2, 8) then
						return
					end

					for _, v11 in ipairs({ ... }) do
						local response, v12 = arg:InvokeServer(v11)

						if type(v12) == __MskDecode("\163\170\162\151\154\167") then
							earlyAccess.stage = v12
						end

						task.wait(0.5)
					end

					earlyAccess.time = 0
				end

				local robotmegaSuperfan = workspace.NPCs:FindFirstChild(__MskDecode("\167\164\151\164\169\162\154\156\150\085\168\170\165\154\167\155\150\163"))
				robotmegaSuperfan = robotmegaSuperfan and robotmegaSuperfan:GetPivot().Position + Vector3.new(0, 1.5, 3) or Vector3.new(-1044.5, 26, 1683)

				if n == 0 then
					if not earlyAccess.available then
						return __MskDecode("\121\154\171\119\167\164\168\085\150\167\154\085\163\164\169\085\171\158\168\158\169\158\163\156\085\130\158\153\153\161\154\085\137\164\172\163\085\163\164\172"), true
					end
					fn(robotmegaSuperfan, __MskDecode("\126\163\169\154\167\150\152\169\134\170\154\168\169\124\158\171\154\167"), __MskDecode("\118\152\152\154\165\169\134\170\154\168\169"))
					return __MskDecode("\137\150\161\160\085\169\164\085\167\164\151\164\169\162\154\156\150\085\168\170\165\154\167\155\150\163")
				end

				if n == 1 then
					local earlyAccessBonusMomentAssets = workspace._WorldOrigin:FindFirstChild(__MskDecode("\122\150\167\161\174\118\152\152\154\168\168\119\164\163\170\168\130\164\162\154\163\169\118\168\168\154\169\168"))
					earlyAccessBonusMomentAssets = earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets:FindFirstChild(__MskDecode("\128\154\174\136\165\164\169"))
					fn(earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets.Position + Vector3.new(0, 3, 0) or Vector3.new(-1052, 13, 1781), __MskDecode("\120\164\161\161\154\152\169\128\154\174"))
					return __MskDecode("\123\158\163\153\085\169\157\154\085\135\154\150\167\085\121\164\164\167\085\128\154\174")
				end

				if n == 2 then
					fn(Vector3.new(-1091.8, 14, 1806), __MskDecode("\126\163\169\154\167\150\152\169\130\150\163\168\158\164\163\121\164\164\167"))
					return __MskDecode("\132\165\154\163\085\169\157\154\085\167\154\150\167\085\153\164\164\167")
				end

				if n == 3 then
					HiddenEvent.infiltration = HiddenEvent.infiltration or tick()
					local infiltration = HiddenEvent.infiltration

					if tick() - infiltration > 9 then
						HiddenEvent.infiltration = nil
						fn(localPlayer.Character:GetPivot().Position, __MskDecode("\123\158\163\158\168\157\126\163\155\158\161\169\167\150\169\158\164\163"))
					end

					return __MskDecode("\136\163\154\150\160\085\158\163\169\164\085\169\157\154\085\153\154\171\085\167\164\164\162")
				end

				if n == 4 then
					fn(robotmegaSuperfan, __MskDecode("\126\163\169\154\167\150\152\169\134\170\154\168\169\124\158\171\154\167"), __MskDecode("\120\161\150\158\162\135\154\172\150\167\153"))
					return __MskDecode("\135\154\165\164\167\169\085\169\164\085\167\164\151\164\169\162\154\156\150\085\168\170\165\154\167\155\150\163")
				end
				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\122\150\167\161\174\085\118\152\152\154\168\168"), true
			end,
		}

		tbl9[33] = {
			Island = __MskDecode("\130\158\153\153\161\154\085\137\164\172\163"),
			Name = __MskDecode("\129\164\164\160\164\170\169"),
			RetryDelay = 1200,
			Run = function(arg)
				local lookout = HiddenEvent.lookout
				local flag = not lookout

				if not flag then
					local time_ = lookout.time
					flag = tick() - time_ > 10
				end

				if flag then
					local response = arg:InvokeServer(__MskDecode("\124\154\169\133\167\164\156\167\154\168\168"))
					lookout = { time = tick(), progress = type(response) == __MskDecode("\169\150\151\161\154") and response or nil }
					HiddenEvent.lookout = lookout
				end

				local progress = lookout.progress
				if not progress then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\122\173\165\154\167\158\154\163\152\154\153\085\120\150\165\169\150\158\163"), true
				end

				if progress.Unlocked then
					local experiencedCaptain = workspace.NPCs:FindFirstChild(__MskDecode("\122\173\165\154\167\158\154\163\152\154\153\085\120\150\165\169\150\158\163"))
					if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
						HiddenEvent.lookout = nil
						return RunHiddenLookout(arg)
					end
					return __MskDecode("\124\164\085\169\164\085\169\157\154\085\122\173\165\154\167\158\154\163\152\154\153\085\120\150\165\169\150\158\163\085\155\164\167\085\161\164\164\160\164\170\169\085\153\170\169\174")
				end

				if (progress.SecondsRemaining or 0) > 0 then
					local time_ = lookout.time
					-- còn lại = giây server báo - thời gian đã trôi qua kể từ lúc hỏi
					local n = progress.SecondsRemaining - (tick() - time_)

					if n > 0 then
						-- nhớ giờ Captain sẵn sàng để quay lại làm ngay khi tới giờ
						HiddenEvent.readyAt = HiddenEvent.readyAt or {}
						HiddenEvent.readyAt.Lookout = tick() + n
					end

					-- chưa tới giờ => skip để làm quest khác (không đứng chờ)
					return __MskDecode("\120\150\165\169\150\158\163\085\163\154\154\153\168\085\169\158\162\154\085\093") .. FormatMagnetTime(math.max(0, n)) .. __MskDecode("\094"), n > 0
				end

				local experiencedCaptain = workspace.NPCs:FindFirstChild(__MskDecode("\122\173\165\154\167\158\154\163\152\154\153\085\120\150\165\169\150\158\163"))

				if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
					arg:InvokeServer(__MskDecode("\118\153\171\150\163\152\154\126\163\169\167\164\153\170\152\169\158\164\163"))
					HiddenEvent.lookout = nil
					task.wait(1)
				end

				return __MskDecode("\137\150\161\160\085\169\164\085\122\173\165\154\167\158\154\163\152\154\153\085\120\150\165\169\150\158\163\085\093") .. (progress.IntroVisits or 0) .. __MskDecode("\100\104\094")
			end,
		}

		tbl9[34] = {
			Island = __MskDecode("\130\158\153\153\161\154\085\137\164\172\163"),
			Name = __MskDecode("\141\085\130\150\167\160\168\085\137\157\154\085\136\165\164\169"),
			Run = function(arg)
				local v11 = GetHiddenState(__MskDecode("\141\085\130\150\167\160\168\085\137\157\154\085\136\165\164\169"), function(arg2, arg3, stage, arg4, arg5, arg6, arg7)
					if arg3 == __MskDecode("\136\169\150\169\154") then
						arg2.stage = stage
						arg2.target = typeof(arg4) == __MskDecode("\120\123\167\150\162\154") and arg4.Position or nil
						arg2.piece = typeof(arg7) == __MskDecode("\120\123\167\150\162\154") and arg7.Position or nil
					elseif arg3 == __MskDecode("\136\154\169\170\165") or arg3 == __MskDecode("\130\150\165\121\167\164\165\165\154\153") then
						stage = arg3 == __MskDecode("\136\154\169\170\165") and stage or arg4
						arg2.pickup = typeof(stage) == __MskDecode("\120\123\167\150\162\154") and stage.Position or arg2.pickup
					end
				end)

				local flag = not v11.stage

				if not flag then
					flag = tick() - (v11.initialized or 0) > 60
				end

				if flag then
					v11.initialized = tick()
					arg:FireServer(__MskDecode("\126\163\158\169\158\150\161\158\175\154"))
					task.wait(1.5)
					return __MskDecode("\135\154\150\153\085\169\167\154\150\168\170\167\154\085\162\150\165\085\168\169\150\169\154")
				end

				if v11.stage == __MskDecode("\137\167\154\154") then
					local v12 = FindTaggedPartIn(workspace.Map:FindFirstChild(__MskDecode("\137\164\172\163")))

					if v12 then
						HitHiddenPart(v12)
					end

					return __MskDecode("\136\157\150\160\154\085\169\157\154\085\169\167\154\154\085\155\164\167\085\169\157\154\085\162\150\165")
				end

				if v11.stage == __MskDecode("\133\158\152\160\170\165") and v11.pickup then
					if HiddenSettle(v11.pickup + Vector3.new(0, 2, 0), 6) then
						arg:FireServer(__MskDecode("\133\158\152\160\170\165\130\150\165"))
						task.wait(1.5)
					end

					return __MskDecode("\133\158\152\160\085\170\165\085\137\167\154\150\168\170\167\154\085\130\150\165")
				end

				if v11.stage == __MskDecode("\130\150\165") and v11.piece then
					if HiddenSettle(v11.piece + Vector3.new(0, 2, 0), 6) then
						arg:FireServer(__MskDecode("\120\164\161\161\154\152\169\120\157\154\152\160\165\164\158\163\169"))
						task.wait(1.5)
					end

					return __MskDecode("\120\164\161\161\154\152\169\085\151\167\164\160\154\163\085\162\150\165\085\165\158\154\152\154")
				end

				if v11.stage == __MskDecode("\121\158\156") and v11.target then
					local v12 = FindTaggedPartNear(v11.target, 4)

					if v12 then
						HitHiddenPart(v12)
					else
						HiddenGoTo(v11.target + Vector3.new(0, 3, 5), 6)
					end

					return __MskDecode("\121\158\156\085\150\169\085\169\157\154\085\141")
				end

				if v11.stage == __MskDecode("\120\157\154\168\169") then
					local persistentParts = workspace._WorldOrigin:FindFirstChild(__MskDecode("\133\154\167\168\158\168\169\154\163\169\133\150\167\169\168"))
					persistentParts = persistentParts and persistentParts:FindFirstChild(__MskDecode("\119\170\167\158\154\153\085\137\167\154\150\168\170\167\154"))
					local openPrompt = persistentParts and persistentParts:FindFirstChild(__MskDecode("\132\165\154\163\133\167\164\162\165\169"), true)

					if openPrompt and HiddenSettle(openPrompt.Parent.Position + Vector3.new(0, 2, 3), 6) then
						fireproximityprompt(openPrompt)
						task.wait(1.5)
					end

					return __MskDecode("\132\165\154\163\085\119\170\167\158\154\153\085\137\167\154\150\168\170\167\154")
				end

				if v11.stage == __MskDecode("\122\163\154\162\158\154\168") then
					local v12 = FindHiddenEnemy({ __MskDecode("\121\154\168\154\167\169\085\136\160\154\161\154\169\164\163") }, v11.target or localPlayer.Character:GetPivot().Position, 300)

					if v12 then
						KillHiddenEnemy(v12)
					end

					return __MskDecode("\121\154\155\154\150\169\085\169\167\154\150\168\170\167\154\085\156\170\150\167\153\168")
				end

				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\167\154\150\168\170\167\154"), true
			end,
		}

		tbl9[35] = {
			Island = __MskDecode("\133\158\167\150\169\154\085\139\158\161\161\150\156\154"),
			Name = __MskDecode("\140\158\163\153\162\158\161\161\085\130\150\158\163\169\154\163\150\163\152\154"),
			Run = function()
				local windmillRig = workspace.Map.Pirate:FindFirstChild(__MskDecode("\140\158\163\153\162\158\161\161\135\158\156"))
				windmillRig = windmillRig and windmillRig:FindFirstChild(__MskDecode("\140\158\163\153\162\158\161\161\148\167\158\156"))
				if not windmillRig then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\172\158\163\153\162\158\161\161"), true
				end

				if not EquipHiddenWeapon(__MskDecode("\136\172\164\167\153")) then
					return __MskDecode("\131\154\154\153\085\150\085\168\172\164\167\153\085\169\164\085\152\170\169\085\169\157\154\085\167\164\165\154\168"), true
				end

				if not HiddenEvent.windmill then
					HiddenEvent.windmill = { cut = {} }

					HiddenEvent.windmill.connection = ListenHiddenMoment(__MskDecode("\140\158\163\153\162\158\161\161\085\130\150\158\163\169\154\163\150\163\152\154"), function(arg, arg2)
						if arg == __MskDecode("\135\164\165\154\120\170\169") then
							HiddenEvent.windmill.cut[arg2] = true
						end
					end)
				end

				for i_ = 1, 5 do
					local v11 = windmillRig:FindFirstChild(__MskDecode("\135\164\165\154") .. i_ .. __MskDecode("\118"))

					if v11 and not HiddenEvent.windmill.cut[__MskDecode("\135\164\165\154") .. i_] and v11.Transparency < 1 then
						if localPlayer:DistanceFromCharacter(v11.Position) > 12 then
							HiddenMove(v11.CFrame * CFrame.new(0, 0, 5))
						elseif os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
							HiddenEvent.lastHit = os.clock()
							HiddenModules.RegisterAttack:FireServer(0.3)
							HiddenModules.RegisterHit:FireServer(v11)
						end

						return __MskDecode("\120\170\169\085\172\158\163\153\162\158\161\161\085\167\164\165\154\085") .. i_ .. __MskDecode("\100\106")
					end
				end

				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\172\158\163\153\162\158\161\161\085\169\164\085\168\165\158\163"), true
			end,
		}

		tbl9[36] = {
			Island = __MskDecode("\127\170\163\156\161\154"),
			Name = __MskDecode("\143\158\165\161\158\163\154\085\135\154\165\150\158\167"),
			Run = function(arg)
				local zipline = HiddenEvent.zipline
				local flag = not zipline

				if not flag then
					local time_ = zipline.time
					flag = tick() - time_ > 30
				end

				if flag then
					local v11 = nil

					v11 = ListenHiddenMoment(__MskDecode("\143\158\165\161\158\163\154\085\135\154\165\150\158\167"), function(arg2, arg3, arg4, arg5, arg6, arg7, arg8)
						if arg2 == __MskDecode("\136\154\169\170\165") and typeof(arg3) == __MskDecode("\120\123\167\150\162\154") then
							HiddenEvent.zipline = { time = tick(), pickup = arg3.Position, target = arg7, source = arg8 }
							v11:Disconnect()
						end
					end)

					arg:FireServer(__MskDecode("\126\163\158\169\158\150\161\158\175\154"))
					task.wait(2)

					if v11.Connected then
						v11:Disconnect()
					end

					return __MskDecode("\129\164\152\150\169\154\085\156\167\150\165\165\161\158\163\156\085\157\164\164\160")
				end

				local character = localPlayer.Character
				local grapplingHook = character:FindFirstChild(__MskDecode("\124\167\150\165\165\161\158\163\156\085\125\164\164\160")) or localPlayer.Backpack:FindFirstChild(__MskDecode("\124\167\150\165\165\161\158\163\156\085\125\164\164\160"))

				if not grapplingHook then
					if HiddenSettle(zipline.pickup + Vector3.new(0, 2, 0), 6) then
						arg:FireServer(__MskDecode("\133\158\152\160\170\165\137\164\164\161"))
						task.wait(1.5)
					end

					return __MskDecode("\133\158\152\160\085\170\165\085\156\167\150\165\165\161\158\163\156\085\157\164\164\160")
				end

				if HiddenSettle(zipline.source + Vector3.new(0, 4, 0), 6) then
					if grapplingHook.Parent ~= character then
						character.Humanoid:EquipTool(grapplingHook)
						task.wait(0.5)
					end

					local position = character.HumanoidRootPart.Position
					local target = zipline.target
					local v11 = require(ReplicatedStorage.Util.Trajectory).getArcAim(position, target)
					arg:InvokeServer(__MskDecode("\137\157\167\164\172"), __MskDecode("\124\167\150\165\165\161\158\163\156\085\125\164\164\160"), v11)
					HiddenEvent.checked = 0
					task.wait(2)
				end

				return __MskDecode("\137\157\167\164\172\085\157\164\164\160\085\169\164\085\169\157\154\085\175\158\165\161\158\163\154")
			end,
		}

		tbl9[37] = {
			Island = __MskDecode("\121\154\168\154\167\169"),
			Name = __MskDecode("\118\167\152\157\150\154\164\161\164\156\158\168\169\092\168\085\137\150\151\161\154\169"),
			Run = function()
				local archaeologistSTablet = workspace:FindFirstChild(__MskDecode("\118\167\152\157\150\154\164\161\164\156\158\168\169\092\168\085\137\150\151\161\154\169"))
				if not archaeologistSTablet then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\150\151\161\154\169"), true
				end

				for _, child in ipairs(archaeologistSTablet.Pillars:GetChildren()) do
					local attribute = child:GetAttribute(__MskDecode("\131\170\162\125\158\169\168")) or 0
					if attribute < 3 then
						HitHiddenPart(child:FindFirstChild(__MskDecode("\136\150\163\153\129\150\174\154\167") .. attribute + 1) or child.SandLayer3)
						return __MskDecode("\120\161\154\150\167\085\168\150\163\153\085") .. child.Name .. __MskDecode("\085\093") .. attribute .. __MskDecode("\100\104\094")
					end
				end

				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\152\164\162\165\161\154\169\158\164\163"), true
			end,
		}

		tbl9[38] = {
			Island = __MskDecode("\121\154\168\154\167\169"),
			Name = __MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163"),
			RetryDelay = 600,
			Run = function(arg)
				local hasan = workspace.NPCs:FindFirstChild(__MskDecode("\125\150\168\150\163"))
				local position = hasan and hasan:GetPivot().Position or Vector3.new(1308, 23, 4492)

				if (arg.Progress or 0) >= 1 then
					hasan = hasan and HiddenSettle(position + Vector3.new(0, 1.5, 4), 10)

					if hasan then
						arg:FireServer(__MskDecode("\126\163\169\154\167\150\152\169"))
						HiddenEvent.checked = 0
						task.wait(1.5)
					end

					return __MskDecode("\137\150\161\160\085\169\164\085\125\150\168\150\163")
				end

				local v11 = FindHiddenEnemy({ __MskDecode("\121\154\168\154\167\169\085\136\160\154\161\154\169\164\163") }, Vector3.new(1300, 15, 4460), 250)

				if v11 then
					HiddenEvent.farmHeight = 25
					KillHiddenEnemy(v11)
					HiddenEvent.farmHeight = nil
					HiddenEvent.hasanTries = 0
					HiddenEvent.waveStarted = tick()
					return __MskDecode("\128\158\161\161\085\121\154\168\154\167\169\085\136\160\154\161\154\169\164\163")
				end

				local rescueHasan = workspace:FindFirstChild(__MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163"))
				rescueHasan = rescueHasan and rescueHasan:FindFirstChild(__MskDecode("\120\170\169\168\152\154\163\154\137\167\158\156\156\154\167"))
				if not rescueHasan then
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\169\157\154\085\165\174\167\150\162\158\153\085\168\152\154\163\154"), true
				end

				if tick() - (HiddenEvent.hasanHelped or 0) < 90 then
					HiddenEvent.stallGrace = tick() + 20
					return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\125\150\168\150\163\092\168\085\168\160\154\161\154\169\164\163\168\085\169\164\085\152\164\162\154\085\164\170\169\085\164\155\085\169\157\154\085\152\164\155\155\158\163\168")
				end
				local flag = (HiddenEvent.hasanTries or 0) >= 2
				local flag2

				if flag then
					flag2 = (HiddenEvent.hasanTries or 0) < 4
				else
					flag2 = flag
				end

				if flag2 and hasan then
					if HiddenSettle(position + Vector3.new(0, 1.5, 4), 10) then
						arg:FireServer(__MskDecode("\126\163\169\154\167\150\152\169"))
						HiddenEvent.checked = 0
						HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
						task.wait(1.5)
					end

					return __MskDecode("\137\150\161\160\085\169\164\085\125\150\168\150\163\085\169\164\085\152\161\150\158\162\085\169\157\154\085\167\154\172\150\167\153")
				end

				if (HiddenEvent.hasanTries or 0) >= 4 then
					HiddenEvent.hasanTries = 0
					HiddenEvent.skipped[__MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163")] = tick() + 600
					HiddenEvent.waiting[__MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163")] = __MskDecode("\125\150\168\150\163\092\168\085\158\163\169\167\164\085\153\158\153\085\163\164\169\085\168\169\150\167\169")
					HiddenEvent.current = nil
					return __MskDecode("\125\150\168\150\163\092\168\085\158\163\169\167\164\085\153\158\153\085\163\164\169\085\168\169\150\167\169\097\085\169\167\174\158\163\156\085\150\156\150\158\163\085\161\150\169\154\167"), true
				end

				if not HiddenEvent.hasanEntering then
					if not HiddenSettle(rescueHasan.Position + Vector3.new(0, 5, 38), 8) then
						return __MskDecode("\124\164\085\169\164\085\169\157\154\085\165\174\167\150\162\158\153\085\154\163\169\167\150\163\152\154")
					end
					HiddenRelease()
					StopTweenNow()
					task.wait(1.5)
					HiddenEvent.hasanEntering = tick()
					localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(rescueHasan.Position + Vector3.new(0, 4, 0))
				end

				HiddenEvent.stallGrace = tick() + 30
				local v12 = RunHiddenDialogue({ __MskDecode("\125\154\161\165\085\125\150\168\150\163") }, 14)
				HiddenEvent.hasanEntering = nil

				if v12 then
					HiddenEvent.hasanHelped = tick()
					HiddenEvent.hasanTries = 0
					return __MskDecode("\125\154\161\165\085\125\150\168\150\163")
				end

				HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
				return __MskDecode("\140\150\161\160\085\158\163\169\164\085\169\157\154\085\165\174\167\150\162\158\153\085\150\156\150\158\163")
			end,
		}

		tbl9[39] = {
			Island = __MskDecode("\121\154\168\154\167\169"),
			Name = __MskDecode("\133\167\158\152\160\161\174\085\125\150\167\171\154\168\169"),
			Requires = __MskDecode("\136\154\150\102\100\121\154\168\154\167\169\100\135\154\168\152\170\154\085\125\150\168\150\163"),
			RetryDelay = 900,
			Run = function(arg)
				local desertMerchant = workspace.NPCs:FindFirstChild(__MskDecode("\121\154\168\154\167\169\085\130\154\167\152\157\150\163\169"))
				local flag = arg:InvokeServer(__MskDecode("\137\170\167\163\126\163\135\154\150\153\174")) == true

				if flag or not HiddenEvent.cactusStarted then
					if desertMerchant and HiddenSettle(desertMerchant:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
						local response = arg:InvokeServer(__MskDecode("\126\163\169\154\167\150\152\169"))
						HiddenEvent.cactusStarted = response == __MskDecode("\136\169\150\167\169\134\170\154\168\169") or response == __MskDecode("\126\163\133\167\164\156\167\154\168\168")
						if response == __MskDecode("\138\163\150\171\150\158\161\150\151\161\154") then
							return __MskDecode("\120\150\152\169\158\085\163\164\169\085\151\161\164\164\162\158\163\156\085\174\154\169"), true
						end
					end

					return flag and __MskDecode("\137\170\167\163\085\158\163\085\120\150\152\169\170\168\085\133\154\169\150\161\168") or __MskDecode("\137\150\161\160\085\169\164\085\121\154\168\154\167\169\085\130\154\167\152\157\150\163\169")
				end

				local huge = math.huge
				local v11 = nil

				for _, child in ipairs(workspace.Map.Desert.Cacti:GetChildren()) do
					local trunk = child:FindFirstChild(__MskDecode("\137\167\170\163\160"))

					if trunk and trunk:HasTag(__MskDecode("\130\102\125\158\169\135\154\156\158\168\169\167\174")) then
						local v12 = localPlayer:DistanceFromCharacter(trunk.Position)

						if v12 < huge then
							huge = v12
							v11 = trunk
						end
					end
				end

				if v11 then
					HitHiddenPart(v11)
					return __MskDecode("\125\150\167\171\154\168\169\085\152\150\152\169\170\168")
				end
				return __MskDecode("\140\150\158\169\158\163\156\085\155\164\167\085\152\150\152\169\158"), true
			end,
		}

		HiddenQuests = tbl9
	end

	HiddenAnnouncements = {
		{ __MskDecode("\165\158\167\150\169\154\085\168\150\158\161\168"), __MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168") },
		{ __MskDecode("\153\167\158\161\161\158\163\156"), __MskDecode("\130\150\156\162\150\085\132\167\154\085\122\173\169\167\150\152\169\158\164\163") },
		{ __MskDecode("\151\150\163\150\163\150\168"), __MskDecode("\119\150\163\150\163\150\085\137\167\154\154") },
		{ __MskDecode("\152\170\167\158\164\170\168\085\168\162\154\161\161"), __MskDecode("\120\157\154\155\092\168\085\128\158\168\168") },
		{ __MskDecode("\167\170\162\151\161\158\163\156\085\154\152\157\164\154\168"), __MskDecode("\132\163\154\085\129\150\168\169\085\122\167\170\165\169\158\164\163") },
		{ __MskDecode("\153\150\167\160\085\154\163\154\167\156\174"), __MskDecode("\123\167\164\175\154\163\085\121\154\155\154\163\168\154") },
		{ __MskDecode("\150\161\150\167\162\085\157\150\168\085\168\164\170\163\153\154\153"), __MskDecode("\123\164\167\169\167\154\168\168\085\138\163\153\154\167\085\123\158\167\154") },
		{ __MskDecode("\151\154\161\161\085\168\157\158\162\162\154\167\168"), __MskDecode("\122\152\157\164\154\168\085\137\157\167\164\170\156\157\085\169\157\154\085\120\161\164\170\153\168") },
		{ __MskDecode("\168\160\174\161\150\163\153\085\152\150\168\169\161\154"), __MskDecode("\138\163\154\173\165\154\152\169\154\153\085\124\170\154\168\169") },
		{ __MskDecode("\168\154\172\154\167"), __MskDecode("\136\154\172\154\167\085\124\150\163\156\168") },
		{ __MskDecode("\152\161\164\170\153\168"), __MskDecode("\137\157\154\085\120\161\164\172\163\092\168\085\127\154\172\154\161\168") },
		{ __MskDecode("\152\154\161\161"), __MskDecode("\129\154\171\154\167\085\127\150\158\161\151\167\154\150\160") },
		{ __MskDecode("\169\150\171\154\167\163"), __MskDecode("\137\150\171\154\167\163\085\119\167\150\172\161") },
		{ __MskDecode("\168\163\164\172\085\157\154\150\171\158\161\174"), __MskDecode("\136\163\164\172\162\150\163") },
		{ __MskDecode("\168\169\150\163\153\168\085\150\167\154\085\155\158\161\161\158\163\156"), __MskDecode("\120\167\164\172\153\085\123\150\171\164\167\158\169\154") },
		{ __MskDecode("\152\167\164\172\153\085\172\150\163\169\168\085\150\085\168\157\164\172"), __MskDecode("\120\167\164\172\153\085\123\150\171\164\167\158\169\154") },
		{ __MskDecode("\168\169\164\167\162\085\151\167\154\172\168"), __MskDecode("\137\157\154\085\137\174\167\150\163\169\085\118\172\150\160\154\163\168") },
		{ __MskDecode("\158\163\171\150\153\154\153\085\168\160\174\161\150\163\153\168"), __MskDecode("\138\163\154\173\165\154\152\169\154\153\085\124\170\154\168\169") },
		{ __MskDecode("\172\150\169\154\167\085\158\168\085\168\169\158\167\167\158\163\156"), __MskDecode("\133\154\150\167\161\085\164\155\085\169\157\154\085\121\154\154\165") },
		{ __MskDecode("\155\158\168\157\162\150\163\085\161\164\167\153\085\157\150\168\085\167\158\168\154\163"), __MskDecode("\133\154\150\167\161\085\164\155\085\169\157\154\085\121\154\154\165") },
		{ __MskDecode("\159\170\163\160\174\150\167\153"), __MskDecode("\123\164\170\163\169\150\158\163\085\140\158\167\154\085\135\154\165\150\158\167") },
		{ __MskDecode("\162\150\156\163\154\169\158\175\154\153"), __MskDecode("\123\164\170\163\169\150\158\163\085\140\158\167\154\085\135\154\165\150\158\167") },
		{ __MskDecode("\162\158\161\158\169\150\167\174\085\172\154\150\165\164\163\167\174"), __MskDecode("\123\164\167\169\167\154\168\168\085\138\163\153\154\167\085\123\158\167\154") },
		{ __MskDecode("\161\164\170\153\085\153\167\158\161\161\158\163\156"), __MskDecode("\130\150\156\162\150\085\132\167\154\085\122\173\169\167\150\152\169\158\164\163") },
		{ __MskDecode("\164\171\154\167\155\161\164\172\158\163\156\085\172\158\169\157\085\151\150\163\150\163\150\168"), __MskDecode("\119\150\163\150\163\150\085\137\167\154\154") },
		{ __MskDecode("\165\158\167\150\169\154\085\168\150\158\161\168"), __MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168") },
		{ __MskDecode("\155\161\154\154\169\085\172\158\161\161\085\151\154"), __MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168") },
		{ __MskDecode("\161\164\164\160\164\170\169\168\085\157\150\171\154\085\168\165\164\169\169\154\153"), __MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168") },
		{ __MskDecode("\167\164\150\167\085\164\155\085\154\173\152\158\169\154\162\154\163\169"), __MskDecode("\120\167\164\172\153\085\123\150\171\164\167\158\169\154") },
		{ __MskDecode("\161\158\156\157\169\085\164\155\085\150\085\155\170\161\161\085\162\164\164\163"), __MskDecode("\136\154\172\154\167\085\124\150\163\156\168") },
		{ __MskDecode("\168\154\152\167\154\169\085\152\161\164\170\153"), __MskDecode("\137\157\154\085\120\161\164\172\163\092\168\085\127\154\172\154\161\168") },
		{ __MskDecode("\168\160\174\161\150\163\153\168\085\152\150\168\169\161\154"), __MskDecode("\138\163\154\173\165\154\152\169\154\153\085\124\170\154\168\169") },
	}

	HiddenAnnounceDriven = {}

	for _, v6 in ipairs(HiddenAnnouncements) do
		HiddenAnnounceDriven[v6[2]] = true
	end

	HiddenRemoteChecks = {
		[__MskDecode("\120\167\164\172\153\085\123\150\171\164\167\158\169\154")] = function()
			return workspace:FindFirstChild(__MskDecode("\135\158\163\156")) ~= nil
		end,
		[__MskDecode("\118\167\152\157\150\154\164\161\164\156\158\168\169\092\168\085\137\150\151\161\154\169")] = function()
			return workspace:FindFirstChild(__MskDecode("\118\167\152\157\150\154\164\161\164\156\158\168\169\092\168\085\137\150\151\161\154\169")) ~= nil
		end,
		[__MskDecode("\119\167\154\150\160\158\163\156\085\169\157\154\085\126\152\154")] = function()
			local iceberg = workspace:FindFirstChild(__MskDecode("\126\152\154\151\154\167\156"))
			return iceberg ~= nil and iceberg:FindFirstChild(__MskDecode("\126\152\154\135\164\152\160")) ~= nil
		end,
		[__MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163")] = function()
			local rescueHasan = workspace:FindFirstChild(__MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163"))
			return rescueHasan ~= nil and rescueHasan:FindFirstChild(__MskDecode("\120\170\169\168\152\154\163\154\137\167\158\156\156\154\167")) ~= nil
		end,
		[__MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168")] = function()
			local v6 = GetHiddenIsland(__MskDecode("\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168"))
			return v6 ~= nil and #ListHiddenRaidShips(v6.World.Position) > 0
		end,
	}

	for _, v6 in ipairs(HiddenQuests) do
		if v6.BossNames and not HiddenRemoteChecks[v6.Name] then
			local bossNames = v6.BossNames

			HiddenRemoteChecks[v6.Name] = function()
				return FindAwakenedBoss(nil, bossNames) ~= nil
			end
		end
	end

	SweepHiddenRemote = function(arg)
		if tick() - (HiddenEvent.remoteSweep or 0) < 5 then
			return
		end
		HiddenEvent.remoteSweep = tick()
		HiddenEvent.remoteSeen = HiddenEvent.remoteSeen or {}

		for _, v6 in ipairs(HiddenQuests) do
			local v7 = HiddenRemoteChecks[v6.Name]

			if v7 and arg[__MskDecode("\136\154\150\102\100") .. v6.Island .. __MskDecode("\100") .. v6.Name] ~= true then
				local ok, result = pcall(v7)

				if ok and result then
					if not HiddenEvent.remoteSeen[v6.Name] then
						HiddenEvent.remoteSeen[v6.Name] = true
						HiddenEvent.skipped[v6.Name] = nil
						HiddenEvent.announced = HiddenEvent.announced or {}
						HiddenEvent.announced[v6.Name] = tick()
						HiddenNotify(v6.Name .. __MskDecode("\085\158\168\085\170\165\085\093\168\154\154\163\085\155\167\164\162\085\150\155\150\167\094\097\085\157\154\150\153\158\163\156\085\169\157\154\167\154"), v6.Name .. __MskDecode("\167\154\162\164\169\154"), __MskDecode("\155\164\170\163\153"))
					end
				else
					HiddenEvent.remoteSeen[v6.Name] = nil
				end
			end
		end
	end

	HiddenPresenceQuests = {
		[__MskDecode("\119\150\169\169\161\154\085\133\161\150\163\168")] = __MskDecode("\130\150\167\158\163\154\085\123\164\167\169\167\154\168\168"),
		[__MskDecode("\130\150\156\162\150\085\132\167\154\085\122\173\169\167\150\152\169\158\164\163")] = __MskDecode("\130\150\156\162\150\085\139\158\161\161\150\156\154"),
		[__MskDecode("\120\167\164\172\153\085\123\150\171\164\167\158\169\154")] = __MskDecode("\120\164\161\164\168\168\154\170\162"),
		[__MskDecode("\138\163\154\173\165\154\152\169\154\153\085\124\170\154\168\169")] = __MskDecode("\136\160\174"),
		[__MskDecode("\137\157\154\085\120\161\164\172\163\092\168\085\127\154\172\154\161\168")] = __MskDecode("\136\160\174"),
		Snowman = __MskDecode("\123\167\164\175\154\163\085\139\158\161\161\150\156\154"),
		[__MskDecode("\133\167\158\152\160\161\174\085\125\150\167\171\154\168\169")] = __MskDecode("\121\154\168\154\167\169"),
		[__MskDecode("\137\157\154\085\137\157\158\154\171\158\163\156\085\130\164\163\160\154\174")] = __MskDecode("\127\170\163\156\161\154"),
		[__MskDecode("\137\150\171\154\167\163\085\119\167\150\172\161")] = __MskDecode("\133\158\167\150\169\154\085\139\158\161\161\150\156\154"),
		[__MskDecode("\136\154\172\154\167\085\124\150\163\156\168")] = __MskDecode("\123\164\170\163\169\150\158\163"),
	}

	NearestHiddenSpawn = function(arg)
		local playerSpawns = workspace._WorldOrigin:FindFirstChild(__MskDecode("\133\161\150\174\154\167\136\165\150\172\163\168"))
		local v6, v7, v8 = ipairs(playerSpawns and playerSpawns:GetDescendants() or {})
		local v9 = nil
		local v10 = nil

		for _, v11 in v6, v7, v8 do
			if v11:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
				local magnitude = (v11.Position - arg).Magnitude

				if not v9 or magnitude < v9 then
					v9 = magnitude
					v10 = v11
				end
			end
		end

		return v10 and v10.Position + Vector3.new(0, 4, 0), v9
	end

	PickHiddenParkSpot = function(arg)
		local tbl9 = {}

		for _, v6 in ipairs(HiddenQuests) do
			local island = HiddenPresenceQuests[v6.Name] and v6.Island

			if island and arg[__MskDecode("\136\154\150\102\100") .. v6.Island .. __MskDecode("\100") .. v6.Name] ~= true and (not v6.Requires or arg[v6.Requires] == true) and not table.find(tbl9, island) then
				table.insert(tbl9, island)
			end
		end

		local park = HiddenEvent.park
		local flag

		if park then
			flag = not table.find(tbl9, park.island)

			if not flag then
				local since = park.since
				flag = tick() - since > 900
			end
		else
			flag = park
		end

		if flag then
			local n = (table.find(tbl9, park.island) or 0) % math.max(#tbl9, 1) + 1
			park = tbl9[n] and { island = tbl9[n], since = tick() } or nil
		elseif not park and #tbl9 > 0 then
			park = { island = tbl9[1], since = tick() }
		end

		HiddenEvent.park = park

		if park then
			local v6 = GetHiddenIsland(park.island)

			if v6 then
				local v7, v8 = NearestHiddenSpawn(v6.World.Position)
				if v7 and v8 < 2500 then
					return v7
				end
				return v6.TeleportPoints[1].Position + Vector3.new(0, 4, 0)
			end
		end

		return NearestHiddenSpawn(localPlayer.Character:GetPivot().Position) or Vector3.new(-826, 30, 1613)
	end

	HiddenSkipFile = __MskDecode("\139\173\154\175\154\085\125\170\151\100\157\158\153\153\154\163\148\168\160\158\165\099\159\168\164\163")

	SaveHiddenSkip = function()
		if type(writefile) ~= __MskDecode("\155\170\163\152\169\158\164\163") then
			return
		end
		local tbl9 = { user = localPlayer.UserId, skips = {} }

		for k, v6 in pairs(HiddenEvent.skipped) do
			if type(k) == __MskDecode("\168\169\167\158\163\156") and not k:find(__MskDecode("\147\135\154\172\150\167\153\111")) and v6 > tick() then
				local floor = math.floor
				tbl9.skips[k] = os.time() + floor(v6 - tick())
			end
		end

		pcall(function()
			writefile(HiddenSkipFile, game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONEncode(tbl9))
		end)
	end

	LoadHiddenSkip = function()
		if HiddenEvent.skipLoaded then
			return
		end
		HiddenEvent.skipLoaded = true

		pcall(function()
			if type(isfile) == __MskDecode("\155\170\163\152\169\158\164\163") and isfile(HiddenSkipFile) then
				local data = game:GetService(__MskDecode("\125\169\169\165\136\154\167\171\158\152\154")):JSONDecode(readfile(HiddenSkipFile))

				if data.user == localPlayer.UserId then
					local v6 = pairs
					local skips = data.skips or {}

					for k, skip in v6(skips) do
						local n = skip - os.time()

						if n > 0 and not HiddenEvent.skipped[k] then
							HiddenEvent.skipped[k] = tick() + n
						end
					end
				end
			end
		end)
	end

	HiddenRetryDelay = function(arg)
		local readyAt = HiddenEvent.readyAt and HiddenEvent.readyAt[arg.Name]
		if readyAt then
			-- biết chính xác bao giờ làm được -> chỉ skip tới lúc đó
			return math.max(readyAt - tick(), 5)
		end
		local retryOverride = HiddenEvent.retryOverride and HiddenEvent.retryOverride[arg.Name]
		if retryOverride then
			HiddenEvent.retryOverride[arg.Name] = nil
			return math.max(retryOverride, 120)
		end
		local retryDelay = arg.RetryDelay or 420
		if HiddenAnnounceDriven[arg.Name] then
			return math.max(retryDelay, 3600)
		end
		return retryDelay
	end

	OnHiddenAnnouncement = function(arg)
		local v6 = string.lower(tostring(arg))

		for _, v7 in ipairs(HiddenAnnouncements) do
			if string.find(v6, v7[1], 1, true) then
				HiddenEvent.announced = HiddenEvent.announced or {}
				HiddenEvent.announced[v7[2]] = tick()
				HiddenEvent.skipped[v7[2]] = nil
			end
		end
	end

	WatchHiddenAnnouncements = function()
		if HiddenEvent.watching then
			return
		end
		HiddenEvent.watching = true
		HiddenEvent.momentEvent = {}

		ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg)
			HiddenEvent.momentEvent[tostring(arg)] = tick()
		end)

		local notifications = localPlayer.PlayerGui:WaitForChild(__MskDecode("\131\164\169\158\155\158\152\150\169\158\164\163\168"), 10)

		if notifications then
			notifications.DescendantAdded:Connect(function(descendant)
				if descendant:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161")) then
					task.wait(0.1)
					OnHiddenAnnouncement(descendant.Text)
				end
			end)
		end

		pcall(function()
			game:GetService(__MskDecode("\137\154\173\169\120\157\150\169\136\154\167\171\158\152\154")).MessageReceived:Connect(function(arg)
				if not arg.TextSource then
					OnHiddenAnnouncement(arg.Text)
				end
			end)
		end)
	end

	CheckHiddenStall = function()
		local current = HiddenEvent.current
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
		if not current or not humanoidRootPart then
			HiddenEvent.stall = nil
			return
		end
		local stall = HiddenEvent.stall
		local position = humanoidRootPart.Position
		local parent = not stall or stall.quest ~= current or stall.step ~= HiddenEvent.step or (position - stall.position).Magnitude > 25 or HiddenEvent.fighting and HiddenEvent.fighting.Parent

		if not parent then
			parent = tick() < (HiddenEvent.stallGrace or 0)
		end

		local flag

		if parent then
			flag = parent
		else
			flag = tick() - (HiddenEvent.momentEvent and HiddenEvent.momentEvent[current] or 0) < 20
		end

		local flag2

		if flag then
			flag2 = flag
		else
			flag2 = tick() - (HiddenEvent.announced and HiddenEvent.announced[current] or 0) < 420
		end

		if flag2 then
			HiddenEvent.stall = { quest = current, step = HiddenEvent.step, position = position, time = tick() }
			return
		end

		if os.date(__MskDecode("\086\095\169")).min < 8 and string.find(tostring(HiddenEvent.step), __MskDecode("\150\172\150\160\154\163"), 1, true) then
			return
		end
		local time_ = stall.time
		if tick() - time_ < 60 then
			return
		end
		HiddenEvent.stall = nil
		HiddenEvent.skipped[current] = tick() + 120
		HiddenEvent.current = nil
		HiddenEvent.arrived = nil
		HiddenEvent.islandArrived = nil
		HiddenEvent.waitingSince = nil
		LeaveHiddenCannon()
		pcall(require(ReplicatedStorage.DialogueController).close)
		HiddenNotify(current .. " got stuck on \"" .. tostring(stall.step) .. "\", trying another quest", current .. __MskDecode("\168\169\150\161\161"), __MskDecode("\172\150\167\163\158\163\156"))
	end

	-- Quest đang bị skip (chờ) mà đã làm được => gỡ skip + đẩy lên đầu hàng đợi
	HiddenWakeBoost = function(name)
		HiddenEvent.readyBoost = HiddenEvent.readyBoost or {}
		return tick() < (HiddenEvent.readyBoost[name] or 0)
	end

	WakeHiddenQuests = function(progress, hint)
		HiddenEvent.waiting = HiddenEvent.waiting or {}
		HiddenEvent.readyBoost = HiddenEvent.readyBoost or {}
		HiddenEvent.readyAt = HiddenEvent.readyAt or {}
		HiddenEvent.wokeMoment = HiddenEvent.wokeMoment or {}
		HiddenEvent.wakeCheck = HiddenEvent.wakeCheck or {}

		local function wake(quest, why)
			if HiddenEvent.current == quest.Name then
				return
			end
			HiddenEvent.skipped[quest.Name] = nil
			HiddenEvent.readyAt[quest.Name] = nil
			HiddenEvent.readyBoost[quest.Name] = tick() + 300
			HiddenEvent.wakeCheck[quest.Name] = tick() + 60
			HiddenNotify(quest.Name .. __MskDecode("\085\158\168\085\167\154\150\153\174\085\093") .. why .. __MskDecode("\094\097\085\156\164\158\163\156\085\151\150\152\160"), quest.Name .. __MskDecode("\172\150\160\154"), __MskDecode("\155\164\170\163\153"))
		end

		for _, quest in ipairs(HiddenQuests) do
			local name = quest.Name
			local key = __MskDecode("\136\154\150\102\100") .. quest.Island .. __MskDecode("\100") .. name
			local skipped = (HiddenEvent.skipped[name] or 0) > tick()
			local blocked = HiddenEvent.waiting[name] ~= nil or HiddenEvent.readyAt[name] ~= nil

			if progress[key] ~= true and skipped and blocked and tick() >= (HiddenEvent.wakeCheck[name] or 0) then
				-- (a) tới giờ hẹn (vd Lookout: Captain hết cooldown)
				local readyAt = HiddenEvent.readyAt[name]
				if readyAt and tick() >= readyAt then
					wake(quest, __MskDecode("\169\158\162\154\167\085\153\164\163\154"))
				else
					-- (b) moment của quest vừa load
					local moment = GetHiddenMoment(name)
					local up = moment and (not quest.HintIsland or moment.Active)
					if up and HiddenEvent.wokeMoment[name] ~= moment then
						HiddenEvent.wokeMoment[name] = moment
						wake(quest, __MskDecode("\166\170\154\168\169\085\150\165\165\154\150\167\154\153"))
					elseif not up then
						HiddenEvent.wokeMoment[name] = nil
						-- (c) điều kiện Precheck đã thoả (đêm, boss hint, ...)
						if quest.Precheck and not readyAt and tick() >= (HiddenEvent.precheckAt and HiddenEvent.precheckAt[name] or 0) then
							HiddenEvent.precheckAt = HiddenEvent.precheckAt or {}
							HiddenEvent.precheckAt[name] = tick() + 10
							local ok, pass = pcall(quest.Precheck, hint)
							if ok and pass == true then
								wake(quest, __MskDecode("\152\164\163\153\158\169\158\164\163\168\085\162\154\169"))
							end
						end
					end
				end
			end
		end
	end

	AutoHiddenEvent = function()
		WatchHiddenAnnouncements()
		LoadHiddenSkip()
		local v6 = GetHiddenProgress()
		SweepHiddenRemote(v6)
		if ClaimHiddenReward() then
			return
		end
		local v7 = GetHiddenRaidHint()
		local flag = v7.State == __MskDecode("\118\167\162\158\163\156") or v7.State == __MskDecode("\118\167\162\154\153") or v7.State == __MskDecode("\137\167\158\156\156\154\167\154\153")

		if not flag then
			flag = (tonumber(v7.Seconds) or math.huge) < 300
		end

		local flag2 = v7.State ~= __MskDecode("\137\167\158\156\156\154\167\154\153")

		if flag2 then
			flag2 = (tonumber(v7.Seconds) or 0) > 180
		end

		pcall(WakeHiddenQuests, v6, v7)

		local tbl9 = {}
		local tbl10 = {}
		local tbl11 = {}

		for k, v8 in pairs(v6) do
			local flag3 = v8 == true and string.match(k, __MskDecode("\147\136\154\150\102\100\093\144\147\100\146\096\094\100"))

			if flag3 then
				tbl11[flag3] = (tbl11[flag3] or 0) + 1
			end
		end

		for _, v8 in ipairs(HiddenQuests) do
			local active = GetHiddenMoment(v8.Name)
			local flag3 = v8.Name == __MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163") and active

			if flag3 then
				flag3 = tick() - (HiddenEvent.hasanHelped or 0) < 150
			end

			if flag3 then
				tbl10[v8] = -2
				HiddenEvent.skipped[v8.Name] = nil
			else
				local hintIsland = v8.HintIsland
				local readyBoost = HiddenWakeBoost(v8.Name)

				if hintIsland then
					active = active and active.Active

					if active then
						local name_ = v8.Name
						hintIsland = not GetHiddenBossHour().checked[name_]
					else
						hintIsland = active
					end

					hintIsland = hintIsland or flag and not flag2 and IsHiddenBossHinted(v7, v8.HintIsland, v8.BossNames)
				end

				if readyBoost then
					-- quest vừa hết chờ: ưu tiên làm trước (sau Rescue Hasan)
					tbl10[v8] = -1.5
				elseif hintIsland then
					tbl10[v8] = -1
					HiddenEvent.skipped[v8.Name] = nil
				elseif tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) < 600 then
					tbl10[v8] = -0.5
				elseif v8.Name == HiddenEvent.current then
					tbl10[v8] = 0
				else
					local n = GetHiddenIsland(v8.Island)
					n = n and localPlayer:DistanceFromCharacter(n.World.Position) or 1000000

					if v8.Island == HiddenEvent.currentIsland then
						n = n * (0.0001)
					end

					tbl10[v8] = 1 + math.max(n - (tbl11[v8.Island] or 0) * 4000, 0)
				end
			end

			table.insert(tbl9, v8)
		end

		table.sort(tbl9, function(arg, arg2)
			return tbl10[arg] < tbl10[arg2]
		end)

		HiddenEvent.waiting = HiddenEvent.waiting or {}
		local n = 0

		for _, v8 in ipairs(tbl9) do repeat 
			local str2 = __MskDecode("\136\154\150\102\100") .. v8.Island .. __MskDecode("\100") .. v8.Name

			if v6[str2] ~= true then
				n = n + (1)
			end

			local flag3 = v6[str2] ~= true and (not v8.Requires or v6[v8.Requires] == true)

			if flag3 then
				flag3 = tick() >= (HiddenEvent.skipped[v8.Name] or 0)
			end

			if flag3 then
				flag3 = not (tick() < (HiddenEvent.prepUntil or 0) and tbl10[v8] >= 1)
			end

			if flag3 then
				local v9 = GetHiddenMoment(v8.Name)
				local v10 = HiddenRemoteChecks[v8.Name]
				local flag4 = v10 and HiddenPresenceQuests[v8.Name] and not v8.HintIsland and not v9

				if flag4 then
					flag4 = tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) > 900
				end

				if flag4 then
					local flag5 = v8.Name == __MskDecode("\135\154\168\152\170\154\085\125\150\168\150\163")

					if flag5 then
						flag5 = tick() - (HiddenEvent.hasanHelped or 0) < 150
					end

					flag4 = not flag5
				end

				local flag5 = true
				local awakenedBossQuests = nil

				if flag4 then
					local ok, result = pcall(v10)
					ok = ok and not result
					awakenedBossQuests = nil

					if ok then
						flag5 = false
						awakenedBossQuests = __MskDecode("\163\164\169\085\170\165\085\174\154\169\085\093\152\157\154\152\160\154\153\085\155\167\164\162\085\150\155\150\167\094")
					end
				end

				if flag5 and v8.Precheck and (not v9 or v8.HintIsland and not v9.Active) then
					flag5, awakenedBossQuests = v8.Precheck(v7)
				end

				if not flag5 then
					if HiddenEvent.waiting[v8.Name] ~= awakenedBossQuests then
						if v8.HintIsland then
							HiddenNotify(__MskDecode("\118\172\150\160\154\163\154\153\085\151\164\168\168\085\166\170\154\168\169\168\111\085") .. awakenedBossQuests, __MskDecode("\151\164\168\168\157\158\163\169"), __MskDecode("\155\164\170\163\153"))
						else
							HiddenNotify(v8.Name .. __MskDecode("\111\085") .. awakenedBossQuests, v8.Name .. awakenedBossQuests)
						end
					end

					HiddenEvent.waiting[v8.Name] = awakenedBossQuests
					HiddenEvent.skipped[v8.Name] = tick() + 30
					break
				end

				if HiddenEvent.current ~= v8.Name then
					HiddenEvent.current = v8.Name
					HiddenEvent.currentIsland = v8.Island
					HiddenEvent.waitingSince = nil
					HiddenEvent.arrived = nil
					HiddenEvent.islandArrived = nil
					HiddenNotify(__MskDecode("\136\169\150\167\169\085") .. v8.Name .. __MskDecode("\085\093") .. v8.Island .. __MskDecode("\094"), v8.Name, __MskDecode("\168\169\150\167\169"))
				end

				HiddenEvent.idleSince = nil
				local flag6 = not v9

				if flag6 and v8.BossNames then
					for _, child in ipairs(workspace.Enemies:GetChildren()) do
						if child:GetAttribute(__MskDecode("\119\164\168\168\126\163\153\158\152\150\169\164\167\118\172\150\160\154\163\154\153")) and IsHiddenTarget(child) then
							for _, bossName in ipairs(v8.BossNames) do
								if string.find(child.Name, bossName, 1, true) and localPlayer:DistanceFromCharacter(child:GetPivot().Position) < 2500 then
									SetHiddenStep(__MskDecode("\121\154\155\154\150\169\085\169\157\154\085\150\172\150\160\154\163\154\153\085") .. child.Name)
									KillHiddenEnemy(child)
									HiddenEvent.checked = 0
									return
								end
							end
						end
					end
				end

				if flag6 and v8.NoMoment then
					local v11 = v8.NoMoment()
					if v11 then
						SetHiddenStep(v11)
						return
					end
				end

				if flag6 then
					if HiddenGoToIsland(v8.Island) then
						HiddenEvent.islandArrived = HiddenEvent.islandArrived or tick()
						local islandArrived = HiddenEvent.islandArrived

						if tick() - islandArrived > 8 then
							HiddenEvent.islandArrived = nil

							if v8.HintIsland then
								local name_ = v8.Name
								GetHiddenBossHour().checked[name_] = true
							end

							HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
							SaveHiddenSkip()
							HiddenEvent.waiting[v8.Name] = v8.Name .. __MskDecode("\085\158\168\085\163\164\169\085\157\150\165\165\154\163\158\163\156\085\164\163\085") .. v8.Island
							HiddenEvent.current = nil
							HiddenNotify(HiddenEvent.waiting[v8.Name] .. __MskDecode("\085\174\154\169\097\085\152\157\154\152\160\158\163\156\085\150\156\150\158\163\085\161\150\169\154\167"), v8.Name .. __MskDecode("\163\164\169\161\164\150\153\154\153"), __MskDecode("\172\150\167\163\158\163\156"))
						end
					else
						HiddenEvent.islandArrived = nil
					end

					return
				end

				HiddenEvent.islandArrived = nil
				local v11, v12 = v8.Run(v9)
				SetHiddenStep(v11 or __MskDecode("\140\164\167\160\158\163\156"))

				if v12 then
					HiddenEvent.waitingSince = HiddenEvent.waitingSince or tick()
					local announced = HiddenEvent.announced and HiddenEvent.announced[v8.Name]
					local waitingSince = HiddenEvent.waitingSince
					local n3 = tick() - waitingSince
					announced = announced and tick() - announced < 420

					if announced then
						announced = v9 and v9.Active and 420 or 60
					end

					if (announced or 6) < n3 then
						HiddenEvent.waiting[v8.Name] = v11
						HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
						SaveHiddenSkip()
						HiddenEvent.current = nil
						local name_ = v8.Name
						HiddenNotify(v8.Name .. __MskDecode("\111\085") .. tostring(v11) .. __MskDecode("\097\085\168\172\158\169\152\157\158\163\156\085\169\164\085\150\163\164\169\157\154\167\085\166\170\154\168\169"), name_ .. tostring(v11), __MskDecode("\172\150\167\163\158\163\156"))
					end
				else
					HiddenEvent.waiting[v8.Name] = nil
					HiddenEvent.waitingSince = nil
					if HiddenEvent.readyAt then
						HiddenEvent.readyAt[v8.Name] = nil
					end
				end

				return
			end
		until true end

		HiddenEvent.current = nil

		if n == 0 then
			SetHiddenStep(__MskDecode("\118\161\161\085\104\110\085\168\154\152\167\154\169\168\085\150\167\154\085\152\164\162\165\161\154\169\154"))
			SaveSettings(__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169"), false)

			if getgenv().ToggleSecretQuest and getgenv().ToggleSecretQuest.SetStage then
				getgenv().ToggleSecretQuest:SetStage(false)
			end

			HiddenNotify(__MskDecode("\118\161\161\085\104\110\085\168\154\152\167\154\169\085\166\170\154\168\169\168\085\150\167\154\085\153\164\163\154\097\085\169\170\167\163\158\163\156\085\164\155\155"), __MskDecode("\168\154\152\167\154\169\150\161\161\153\164\163\154"), __MskDecode("\168\170\152\152\154\168\168"))
			return
		end

		HiddenEvent.idleSince = HiddenEvent.idleSince or tick()

		if tick() - (HiddenEvent.idleNotified or 0) > 300 then
			HiddenEvent.idleNotified = tick()
			HiddenNotify(__MskDecode("\131\164\085\168\154\152\167\154\169\085\166\170\154\168\169\085\158\168\085\150\171\150\158\161\150\151\161\154\085\167\158\156\157\169\085\163\164\172\085\093") .. n .. __MskDecode("\085\161\154\155\169\094\097\085\152\157\154\152\160\158\163\156\085\150\156\150\158\163\085\168\164\164\163"), __MskDecode("\158\153\161\154"), __MskDecode("\172\150\167\163\158\163\156"))
		end

		local tbl12 = {}

		for k in pairs(HiddenEvent.waiting) do
			local str2 = nil

			for _, v8 in ipairs(HiddenQuests) do
				if v8.Name == k then
					str2 = __MskDecode("\136\154\150\102\100") .. v8.Island .. __MskDecode("\100") .. v8.Name
				end
			end

			if str2 and v6[str2] ~= true then
				table.insert(tbl12, k)
			end
		end

		local v8 = nil

		for _, v9 in pairs(HiddenEvent.skipped) do
			if v9 > tick() and (not v8 or v9 < v8) then
				v8 = v9
			end
		end

		if PrepareHiddenChef(v6) then
			return
		end
		local min = os.date(__MskDecode("\086\095\169")).min
		local flag3 = Settings[__MskDecode("\125\158\153\153\154\163\085\125\164\165\085\121\154\150\153\085\125\164\170\167")] ~= false and min >= 50 and min <= 58

		if flag3 then
			flag3 = tick() - (HiddenEvent.hopAt or 0) > 100
		end

		if flag3 and not IsHiddenHourUseful(v6) then
			HiddenEvent.hopAt = tick()
			if HopHiddenServer() then
				SetHiddenStep(__MskDecode("\131\154\173\169\085\150\172\150\160\154\163\154\153\085\151\164\168\168\085\158\168\085\163\164\169\085\163\154\154\153\154\153\085\157\154\167\154\097\085\168\172\158\169\152\157\158\163\156\085\168\154\167\171\154\167"))
				return
			end
		end

		local park = HiddenEvent.park
		local flag4 = Settings[__MskDecode("\125\158\153\153\154\163\085\125\164\165\085\121\154\150\153\085\125\164\170\167")] ~= false and park
		local flag5

		if flag4 then
			flag5 = tick() - (HiddenEvent.idleSince or tick()) > 1200
		else
			flag5 = flag4
		end

		flag5 = flag5 and min >= 5 and min < 45

		if flag5 then
			flag5 = tick() - (HiddenEvent.hopAt or 0) > 1200
		end

		if flag5 then
			HiddenEvent.hopAt = tick()
			if HopHiddenServer() then
				SetHiddenStep(__MskDecode("\131\164\169\157\158\163\156\085\169\167\158\156\156\154\167\154\153\085\164\163\085") .. park.island .. __MskDecode("\085\155\164\167\085\103\101\085\162\158\163\097\085\168\172\158\169\152\157\158\163\156\085\168\154\167\171\154\167"))
				return
			end
		end

		if localPlayer.Character and localPlayer.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) then
			local v9 = PickHiddenParkSpot(v6)
			HiddenEvent.idlePark = v9

			if HiddenGoTo(v9, 60) then
				HiddenHold(CFrame.new(v9))
			end
		end

		SetHiddenStep(__MskDecode("\140\150\158\169\158\163\156\085") .. n .. __MskDecode("\085\166\170\154\168\169\168") .. (v8 and __MskDecode("\085\093\163\154\173\169\085\152\157\154\152\160\085\158\163\085") .. math.ceil(v8 - tick()) .. __MskDecode("\168\094") or "") .. __MskDecode("\111\085") .. table.concat(tbl12, __MskDecode("\097\085")))
	end

	task.spawn(function()
		while task.wait(1) do
			pcall(function()
				if not SeaOnly(StatusHiddenQuest, __MskDecode("\137\158\169\161\154\085\134\170\154\168\169"), { 1 }) then
					SeaOnly(StatusHiddenStep, __MskDecode("\121\164\158\163\156\085\134\170\154\168\169"), { 1 })
					SeaOnly(StatusHiddenBoss, __MskDecode("\137\158\169\161\154\085\118\172\150\160\154\163\154\153\085\119\164\168\168"), { 1 })
					return
				end

				local v6 = GetHiddenProgress()
				local n = 0
				local doneCount = 0

				for _, v7 in pairs(v6) do
					n = n + (1)
					doneCount = doneCount + (v7 == true and 1 or 0)
				end

				if HiddenEvent.doneCount ~= doneCount then
					HiddenEvent.doneCount = doneCount
					HiddenEvent.doneAt = tick()
				end

				StatusHiddenProgress.SetText(string.format(__MskDecode("\136\154\152\167\154\169\085\134\170\154\168\169\085\111\085\090\153\100\104\110\085\134\170\154\168\169\168"), doneCount))
				StatusHiddenQuest.SetText(__MskDecode("\137\158\169\161\154\085\134\170\154\168\169\085\111\085") .. (HiddenEvent.current or __MskDecode("\131\164\163\154")))
				StatusHiddenStep.SetText(__MskDecode("\121\164\158\163\156\085\134\170\154\168\169\085\111\085") .. (Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] and HiddenEvent.step or __MskDecode("\131\164\163\154")))

				if Place_Id.sea1() then
					local v7 = GetHiddenRaidHint()
					local setText = StatusHiddenBoss.SetText
					local boss = v7.Boss

					if boss then
						boss = v7.Boss .. __MskDecode("\085\164\163\085") .. tostring(v7.Island) .. __MskDecode("\085\158\163\085") .. FormatMagnetTime(tonumber(v7.Seconds) or 0)
					end

					setText(__MskDecode("\137\158\169\161\154\085\118\172\150\160\154\163\154\153\085\119\164\168\168\085\111\085") .. (boss or __MskDecode("\131\164\163\154")))
				end
			end)
		end
	end)


-- ========== BananaCat UI toggles ==========
HiddenEventSection.CreateToggle({
	Title = __MskDecode("\125\164\165\085\136\154\167\171\154\167\085\123\164\167\085\136\154\152\167\154\169\085\134\170\154\168\169"),
	Desc = __MskDecode("\125\164\165\085\160\157\158\085\160\157\248\233\163\156\085\152\248\232\085\166\170\154\168\169\085\100\085\156\158\022\240\210\085\152\157\022\239\244\169"),
	Default = Settings[__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\123\164\167\085\136\154\152\167\154\169\085\134\170\154\168\169")] or false,
}, function(v)
	SaveSettings(__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\123\164\167\085\136\154\152\167\154\169\085\134\170\154\168\169"), v)
end)

-- Mirror Vxeze setting key used inside AutoHiddenEvent hop logic
if Settings[__MskDecode("\125\158\153\153\154\163\085\125\164\165\085\121\154\150\153\085\125\164\170\167")] == nil then
	Settings[__MskDecode("\125\158\153\153\154\163\085\125\164\165\085\121\154\150\153\085\125\164\170\167")] = true
end

HiddenEventSection.CreateToggle({
	Title = __MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169"),
	Desc = __MskDecode("\118\170\169\164\085\152\164\162\165\161\154\169\154\085\104\110\085\136\154\150\085\102\085\168\154\152\167\154\169\085\166\170\154\168\169\168\085\093\125\158\153\153\154\163\085\122\171\154\163\169\094"),
	Default = Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] or false,
}, function(arg)
	if arg and not Place_Id.sea1() then
		SaveSettings(__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169"), false)
		VxezeNotify(__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169"), __MskDecode("\132\163\161\174\085\172\164\167\160\168\085\158\163\085\136\154\150\085\102"), __MskDecode("\172\150\167\163\158\163\156"))
		if getgenv().ToggleSecretQuest and getgenv().ToggleSecretQuest.SetStage then
			pcall(function()
				getgenv().ToggleSecretQuest:SetStage(false)
			end)
		end
		return
	end

	SaveSettings(__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169"), arg)
	getgenv().ToggleSecretQuest = {
		SetStage = function(_, on)
			SaveSettings(__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169"), on and true or false)
		end,
	}

	if not arg then
		HiddenEvent.running = false
		pcall(HiddenRelease)
		pcall(function()
			TweenManager.CancelCurrent() -- tat toggle -> dung fly
		end)
		return
	end

	if HiddenEvent.running then
		return
	end
	HiddenEvent.running = true

	task.spawn(function()
		pcall(function()
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\125\150\160\158"), __MskDecode("\124\154\165\165\164"))
		end)
	end)

	if type(HiddenDialogueLoop) == __MskDecode("\155\170\163\152\169\158\164\163") then
		task.spawn(HiddenDialogueLoop)
	end

	task.spawn(function()
		while Settings[__MskDecode("\118\170\169\164\085\136\154\152\167\154\169\085\134\170\154\168\169")] and task.wait(0.15) do
			local ok, result
			-- Tôn trọng StackFarmOther của BananaCat (ưu tiên chuỗi farm khác)
			local stackOk = (StackFarmOther ~= false) and (getgenv().StackFarmOther ~= false)
			if stackOk then
				ok, result = pcall(AutoHiddenEvent)
			else
				SetHiddenStep(__MskDecode("\133\150\170\168\154\153\085\172\157\158\161\154\085\150\163\164\169\157\154\167\085\155\154\150\169\170\167\154\085\158\168\085\167\170\163\163\158\163\156"))
				ok = true
				result = nil
			end

			if not ok then
				print(__MskDecode("\144\136\154\152\167\154\169\134\170\154\168\169\146"), result)
				HiddenEvent.lastError = tostring(result)
				HiddenEvent.errors = (HiddenEvent.errors or 0) + 1
				if HiddenEvent.errors % 20 == 1 then
					HiddenNotify(__MskDecode("\122\167\167\164\167\111\085") .. tostring(result):sub(1, 120), __MskDecode("\154\167\167\164\167"), __MskDecode("\154\167\167\164\167"))
				end
			end

			pcall(function()
				if CheckHiddenStall then
					CheckHiddenStall()
				end
			end)

			local anchored = HiddenEvent.anchored
			if anchored then
				anchored = tick() - (HiddenEvent.holdTime or 0) > 0.6
			end
			if anchored and HiddenRelease then
				HiddenRelease()
			end

			local str2 = tostring(HiddenEvent.step or "")
			if str2:find(__MskDecode("\147\140\150\158\169\158\163\156")) or str2:find(__MskDecode("\085\168\169\158\167\168\085\164\163\085")) or str2 == __MskDecode("\126\153\161\154") then
				task.wait(0.6)
			end
		end

		pcall(function()
			if HiddenRelease then
				HiddenRelease()
			end
		end)
		HiddenEvent.running = false
	end)
end)

print(__MskDecode("\144\119\150\163\150\163\150\120\150\169\146\085\136\154\152\167\154\169\085\134\170\154\168\169\085\093\104\110\094\085\162\164\153\170\161\154\085\161\164\150\153\154\153\085\023\181\201\085\168\154\152\169\158\164\163\085\022\240\212\085\249\198\022\239\220\170\085\123\150\167\162\158\163\156\085\132\169\157\154\167"))
FishingSection = FarmotherMain.CreateSection(__MskDecode("\123\158\168\157\158\163\156"))
FishingSection.CreateToggle(
	{ Title = __MskDecode("\120\157\150\163\156\154\085\136\158\175\154\085\135\154\154\161"), Desc = nil, Default = Settings[__MskDecode("\120\157\150\163\156\154\085\136\158\175\154\085\135\154\154\161")] or false },
	function(V)
		if V then
			spawn(function()
				while Settings[__MskDecode("\120\157\150\163\156\154\085\136\158\175\154\085\135\154\154\161")] and (task.wait()) do
					pcall(function()
						if game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui:FindFirstChild(__MskDecode("\123\158\168\157\158\163\156\148\135\154\154\161\158\163\156")) then
							game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Fishing_Reeling.Minigame.Container.ReelZone.Size =
								UDim2.new(0.98, 0, 0.13, 0)
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\120\157\150\163\156\154\085\136\158\175\154\085\135\154\154\161"), V)
	end
)
FishingSection.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\136\161\150\165\085\119\150\169\169\161\154"),
		Desc = "There\226\128\153s still a chance of a misclick",
		Default = Settings[__MskDecode("\118\170\169\164\085\136\161\150\165\085\119\150\169\169\161\154")] or false,
	},
	function(V)
		if V then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\136\161\150\165\085\119\150\169\169\161\154")] and (task.wait()) do
					pcall(function()
						if not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer:FindFirstChild(__MskDecode("\135\154\162\164\169\154\122\171\154\163\169")) then
							repeat
								wait()
							until game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer:FindFirstChild(__MskDecode("\135\154\162\164\169\154\122\171\154\163\169"))
							local y, P = game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.RemoteEvent
							y.OnClientEvent:Connect(function(Y, H, C, J, F, F, F, q)
								if Y == __MskDecode("\168\169\150\167\169\119\150\167") and J == game.Players.LocalPlayer then
									local J, q = 0.96 / (C * 0.5), 0.2 / (C * 1.5)
									if P then
										P:Disconnect()
									end
									P = game:GetService(__MskDecode("\135\170\163\136\154\167\171\158\152\154")).Heartbeat:Connect(function()
										local c = workspace:GetServerTimeNow()
										local D = 0.02 + (c - H) % C * J
										D = (function() if D >= 0.98 then return 0.98 - (D - 0.98) else return D end end)()
										local J
										if F then
											J = 0.5
										else
											J = 0.4 + (c - H) % (C * 3) * q
											J = (function() if J >= 0.6 then return 0.6 - (J - 0.6) else return J end end)()
										end
										if math.abs(D - J) < 0.03 then
											y:FireServer(__MskDecode("\127\170\162\165"), workspace:GetServerTimeNow())
										end
									end)
								elseif Y == __MskDecode("\160\158\161\161\119\150\167") then
									if P then
										P:Disconnect()
										P = nil
									end
								end
							end)
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\136\161\150\165\085\119\150\169\169\161\154"), V)
	end
)
_, R = Settings[__MskDecode("\136\150\171\154\085\133\164\168\158\169\158\164\163\085\123\158\168\157\158\163\156")], __MskDecode("\133\164\168\158\169\158\164\163\085\111\085")
if _ then
	I = Vector3.new(_.posX, _.posY, _.posZ)
	R = (
		string.format(
			__MskDecode("\133\164\168\158\169\158\164\163\085\111\085\090\099\103\155\097\085\090\099\103\155\097\085\090\099\103\155\085\177\085\118\163\156\161\154\093\153\154\156\094\085\111\085\090\099\102\155\097\085\090\099\102\155\097\085\090\099\102\155"),
			I.X,
			I.Y,
			I.Z,
			math.deg(_.rx),
			math.deg(_.ry),
			math.deg(_.rz)
		)
	)
end
LocalPositionPlantSeed = FishingSection.CreateLabel({ Title = R })
FishingSection.CreateButton({ Title = __MskDecode("\136\150\171\154\085\133\164\168\158\169\158\164\163\085\123\158\168\157\158\163\156") }, function()
	local _ = t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
	if not _ then
		return
	end
	local V = _.CFrame
	local _, y, P, Y = V.Position, V:ToOrientation()
	LocalPositionPlantSeed.SetText(
		string.format(
			__MskDecode("\133\164\168\158\169\158\164\163\085\111\085\090\099\103\155\097\085\090\099\103\155\097\085\090\099\103\155\085\177\085\118\163\156\161\154\093\153\154\156\094\085\111\085\090\099\102\155\097\085\090\099\102\155\097\085\090\099\102\155"),
			_.X,
			_.Y,
			_.Z,
			math.deg(y),
			math.deg(P),
			math.deg(Y)
		)
	)
	SaveSettings(__MskDecode("\136\150\171\154\085\133\164\168\158\169\158\164\163\085\123\158\168\157\158\163\156"), { posX = _.X, posY = _.Y, posZ = _.Z, rx = y, ry = P, rz = Y })
end)
a = {}
for _, V in next, require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).FishReplicated.BaitData).Types, nil do
	table.insert(a, _)
end
FishingSection.CreateDropdown(
	{ Title = __MskDecode("\136\154\161\154\152\169\085\119\150\158\169"), List = a, Search = true, Selected = false, Default = Settings[__MskDecode("\136\154\161\154\152\169\085\119\150\158\169")] or nil },
	function(_)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\119\150\158\169"), _)
	end
)
local _, V, y, P, Y, H =
	game.ReplicatedStorage.FishReplicated.FishingRequest,
	require(game.ReplicatedStorage.Modules.Net):RemoteEvent(__MskDecode("\123\158\168\157\158\163\156\135\154\162\164\169\154"), true),
	require(game.ReplicatedStorage.Util.GetWaterHeightAtLocation),
	game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")),
	require(game.ReplicatedStorage.FishReplicated.FishingClient.Config).WATER_BODY_TAG,
	require(game.ReplicatedStorage.FishReplicated.FishingClient.Config).Rod
require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).FishReplicated.FishingClient.Components)
local function C(J, F, q)
	local c, D, r =
		y(J.Position),
		J.Parent.Head.Position,
		J.CFrame.LookVector * (F:GetAttribute(__MskDecode("\130\150\173\129\150\170\163\152\157\121\158\168\169\150\163\152\154")) or H.MaxLaunchDistance) * (0.5 + q / 201)
	q, F = workspace:FindPartOnRayWithIgnoreList(Ray.new(D, r), { J.Parent, workspace.Characters, workspace.Enemies })
	D, r = workspace:FindPartOnRayWithIgnoreList(
		Ray.new(F + Vector3.new(0, 3, 0), Vector3.new(0, -500, 0)),
		{ J.Parent, workspace.Characters, workspace.Enemies }
	)
	if not r then
		return
	end
	J = Vector3.new(F.X, math.max(r.Y, c), F.Z)
	return J, D and (P:HasTag(D, Y)) or J.Y <= c
end
function DetectRod()
	if not t then
		return nil
	end
	local y = (t.Character or (t.CharacterAdded:Wait())):FindFirstChild(__MskDecode("\123\158\168\157\158\163\156\135\164\153\121\150\169\150"), true)
	if y then
		return y.Parent
	end
	for y, y in ipairs(t.Backpack:GetChildren()) do
		if y:FindFirstChild(__MskDecode("\123\158\168\157\158\163\156\135\164\153\121\150\169\150")) then
			return y
		end
	end
	return nil
end
require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).FishReplicated.FishingClient.Components.CatchingMinigame)
local function y()
	local P = t.Character
	local Y, H = P and (P:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))), DetectRod()
	if not Y or not H then
		return
	end
	if H.Parent == t.Backpack then
		equiptool(H.Name)
		task.wait(0.5)
		return
	end
	P = H:GetAttribute(__MskDecode("\136\154\167\171\154\167\136\169\150\169\154"))
	if P then
		StatusFishingLabel.SetText(__MskDecode("\136\169\150\169\170\168\085\123\158\168\157\158\163\156\085\111\085") .. P)
	end
	if H:GetAttribute(__MskDecode("\136\160\158\161\161\120\157\150\167\156\154\118\161\165\157\150")) >= 1 then
		game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
			:FindFirstChild(__MskDecode("\135\123\100\127\164\151\137\164\164\161\118\151\158\161\158\169\158\154\168"))
			:InvokeServer(unpack({ __MskDecode("\143"), true }))
	end
	if not P or P == __MskDecode("\135\154\154\161\154\153\126\163") then
		getgenv().delaytimeBiting = nil
		_:InvokeServer(__MskDecode("\136\169\150\167\169\120\150\168\169\158\163\156"))
		task.wait(0.7)
		local J, F = C(Y, H, 98)
		if not J then
			return
		end
		if not _:InvokeServer(__MskDecode("\120\150\168\169\129\158\163\154\118\169\129\164\152\150\169\158\164\163"), J, 98, F) then
			equiptool(NameWeapon(__MskDecode("\130\154\161\154\154")))
			return
		end
		if not getgenv().LoadFishingRemote then
			V.OnClientEvent:Connect(function(V, Y, ...)
				if Settings[__MskDecode("\118\170\169\164\085\123\158\168\157\158\163\156")] then
					if V ~= t then
						return
					end
					if Y == __MskDecode("\136\165\150\172\163\123\158\168\157\132\163\119\164\151") then
						task.wait(0.2)
						_:InvokeServer(__MskDecode("\120\150\169\152\157\158\163\156"), true, { fastBite = true })
						task.wait(2)
						game.ReplicatedStorage.FishReplicated.FishingRequest:InvokeServer(__MskDecode("\120\150\169\152\157"), 1, 1, 1)
						game.ReplicatedStorage.FishReplicated.FishingRequest:InvokeServer(__MskDecode("\120\150\169\152\157"), 1, 0, 1)
					end
				end
			end)
			getgenv().LoadFishingRemote = true
		end
	elseif P == __MskDecode("\119\158\169\158\163\156") then
		if not getgenv().delaytimeBiting then
			getgenv().delaytimeBiting = tick()
		end
		if tick() - (getgenv().delaytimeBiting or 0) >= 5 then
			equiptool(NameWeapon(__MskDecode("\130\154\161\154\154")))
			task.wait(1)
		end
	else
		getgenv().delaytimeBiting = nil
	end
end
RunFishingCycle = y
local function _(V, P)
	local Y, H = 1 / 0
	for C, J in ipairs((P or (workspace:WaitForChild(__MskDecode("\130\150\165")))):GetDescendants()) do
		if J:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) and J.CanCollide then
			if J.Position.Y + J.Size.Y / 2 > V.Y then
				C = (J.Position - V).Magnitude
				if C < Y then
					Y, H = C, J
				end
			end
		end
	end
	if H then
		return Vector3.new(H.Position.X, H.Position.Y + H.Size.Y / 2, H.Position.Z), H
	end
	return nil
end
local function V(P, Y)
	local H = (Vector3.new(Y.X, P.Position.Y, Y.Z) - P.Position).Unit
	P.CFrame = CFrame.new(P.Position, P.Position + H)
end
X = game.Players.LocalPlayer.Character.HumanoidRootPart
function GetGoldenVortex()
	local X, P, Y = next, workspace.ActiveFishingSpots:GetChildren()
	local H, C = 1 / 0
	for J, F in X, P, Y do
		if F.Name == __MskDecode("\124\164\161\153\154\163\139\164\167\169\154\173") then
			J = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - F.Position).Magnitude
			if J < H then
				H, C = J, F
			end
		end
	end
	return C
end
okz, execc = pcall(function()
	return identifyexecutor and (identifyexecutor())
end)
if okz and typeof(execc) == __MskDecode("\168\169\167\158\163\156") then
	if execc:find(__MskDecode("\136\154\161\158\172\150\167\154")) then
		task.wait(2)
	elseif execc:find(__MskDecode("\139\154\161\164\152\158\169\174")) or (execc:find(__MskDecode("\121\154\161\169\150"))) or (execc:find(__MskDecode("\135\154\150\161"))) then
		task.wait(5)
	end
end
ElevateIdentity()
StatusFishingLabel = FishingSection.CreateLabel({ Title = __MskDecode("\136\169\150\169\170\168\085\123\158\168\157\158\163\156\085\111") })
FishingSection.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\137\172\154\154\163\085\137\164\085\122\171\154\163\169\085\123\158\168\157\158\163\156\085\136\165\164\169"),
		Desc = nil,
		Default = Settings[__MskDecode("\118\170\169\164\085\137\172\154\154\163\085\137\164\085\122\171\154\163\169\085\123\158\168\157\158\163\156\085\136\165\164\169")] or false,
	},
	function(X)
		SaveSettings(__MskDecode("\118\170\169\164\085\137\172\154\154\163\085\137\164\085\122\171\154\163\169\085\123\158\168\157\158\163\156\085\136\165\164\169"), X)
	end
)
function CheckChestplr()
	local X
	for P, P in pairs(t.Backpack:GetChildren()) do
		X = (function() if string.find(P.Name, __MskDecode("\120\157\154\168\169")) then return P else return X end end)()
	end
	for P, P in pairs(t.Character:GetChildren()) do
		X = (function() if string.find(P.Name, __MskDecode("\120\157\154\168\169")) then return P else return X end end)()
	end
	return X
end
FishingSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\123\158\168\157\158\163\156"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\123\158\168\157\158\163\156")] or false },
	function(X)
		if X then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\123\158\168\157\158\163\156")] and (task.wait()) do
					local P, P = pcall(function()
						if not StackFarmOther then
							return
						end
						if Settings[__MskDecode("\118\170\169\164\085\120\154\161\154\168\169\158\150\161\085\136\164\161\153\158\154\167")] and getgenv().AttackOniSoldier then
							return
						end
						if Settings[__MskDecode("\118\170\169\164\085\135\158\165\085\120\164\162\162\150\163\153\154\167")] and getgenv().AttackBossRedCommander then
							return
						end
						if
							game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.FishingData:GetAttribute(__MskDecode("\136\154\161\154\152\169\154\153\119\150\158\169"))
							and game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.FishingData:GetAttribute(__MskDecode("\136\154\161\154\152\169\154\153\119\150\158\169"))
								~= __MskDecode("\131\164\163\154")
						then
							local Y = t.Character and (t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
							if Settings[__MskDecode("\118\170\169\164\085\137\172\154\154\163\085\137\164\085\122\171\154\163\169\085\123\158\168\157\158\163\156\085\136\165\164\169")] and (GetGoldenVortex()) then
								if not getgenv().Vortex or not getgenv().Vortex.Parent then
									getgenv().Vortex = GetGoldenVortex()
									task.wait(1)
									local H = getgenv()
									H.higherPos, getgenv().partHigher =
										_(getgenv().Vortex.Position, workspace:WaitForChild(__MskDecode("\130\150\165")))
									return
								end
								if getgenv().Vortex then
									local _ = GetGoldenVortex().Position
									if not ((Y.CFrame.Position - getgenv().higherPos).Magnitude <= 5) then
										toTarget(CFrame.new(getgenv().higherPos))
									else
										if t:DistanceFromCharacter(_) > 100 then
											getgenv().Vortex = nil
											return
										end
										V(Y, _)
										y()
									end
									return
								end
							end
							local _ = Settings[__MskDecode("\136\150\171\154\085\133\164\168\158\169\158\164\163\085\123\158\168\157\158\163\156")]
							if not _ then
								return
							end
							local V = Vector3.new(_.posX, _.posY, _.posZ)
							local H = CFrame.new(V) * CFrame.fromOrientation(_.rx, _.ry, _.rz)
							if Y then
								_ = Y.CFrame
								if not ((_.Position - V).Magnitude <= 10 and _.LookVector:Dot(H.LookVector) > 0.99) then
									toTarget(H)
								else
									y()
								end
							end
						else
							local _ = Settings[__MskDecode("\136\154\161\154\152\169\085\119\150\158\169")] or __MskDecode("\119\150\168\158\152\085\119\150\158\169")
							if CheckItemInventory(_) then
								game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
									:InvokeServer(unpack({ [1] = __MskDecode("\129\164\150\153\126\169\154\162"), [2] = _, [3] = { [1] = __MskDecode("\138\168\150\151\161\154\168") } }))
							else
								game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net
									:FindFirstChild(__MskDecode("\135\123\100\120\167\150\155\169"))
									:InvokeServer(unpack({ [1] = __MskDecode("\120\167\150\155\169"), [2] = _, [3] = 1, [4] = {} }))
							end
						end
					end)
					if P then
						print(P)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\123\158\168\157\158\163\156"), X)
	end
)
local X = require(game.ReplicatedStorage.JobsReplicated)
FishingSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\136\154\161\161\085\123\158\168\157\158\163\156"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\136\154\161\161\085\123\158\168\157\158\163\156")] or false },
	function(_)
		if _ then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\136\154\161\161\085\123\158\168\157\158\163\156")] and (task.wait(0.2)) do
					local V, V = pcall(function()
						X.InvokeServer(__MskDecode("\123\158\168\157\158\163\156\131\133\120"), __MskDecode("\136\154\161\161\123\158\168\157"))
					end)
					if V then
						print(V)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\136\154\161\161\085\123\158\168\157\158\163\156"), _)
	end
)
FishingSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\132\165\154\163\085\120\157\154\168\169"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\132\165\154\163\085\120\157\154\168\169")] or false },
	function(_)
		if _ then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\132\165\154\163\085\120\157\154\168\169")] and (task.wait(0.2)) do
					local V, V = pcall(function()
						local y = CheckChestplr()
						if y then
							y.RemoteEvent:FireServer(unpack({ [1] = __MskDecode("\139\158\168\170\150\161") }))
							task.wait(0.1)
							y.RemoteEvent:FireServer(unpack({ [1] = __MskDecode("\132\165\154\163") }))
						end
					end)
					if V then
						print(V)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\132\165\154\163\085\120\157\154\168\169"), _)
	end
)
local _ = {}
for V, V in next, require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Asset.RarityUtil.RarityData), nil do
	_[V.Name] = false
end
function DetectQuestFishing()
	local V = GetNameDoubleQuest()
	if not V then
		return false
	end
	local y
	for P, Y in pairs(_) do
		if string.find(V, P) then
			y = P
			break
		end
	end
	if y and Settings[__MskDecode("\136\154\161\154\152\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156")] then
		for y, P in next, Settings[__MskDecode("\136\154\161\154\152\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156")], nil do
			if string.find(V, y) then
				return true
			end
		end
		return false
	end
	return true
end
FishingSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156"),
		List = PrepareMultiSelectList(_, Settings[__MskDecode("\136\154\161\154\152\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156")]),
		Search = true,
		Selected = true,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156")] or nil,
	},
	function(_, V)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156"), _, V)
	end
)
FishingSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\118\152\152\154\165\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\118\152\152\154\165\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156")] or false },
	function(_)
		if _ then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\118\152\152\154\165\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156")] and (task.wait()) do
					local V, V = pcall(function()
						if Settings[__MskDecode("\118\170\169\164\085\122\171\154\163\169\085\133\150\158\163")] and getgenv().AttackEventLightning then
							return
						end
						if Settings[__MskDecode("\118\170\169\164\085\120\154\161\154\168\169\158\150\161\085\136\164\161\153\158\154\167")] and getgenv().AttackOniSoldier then
							return
						end
						if Settings[__MskDecode("\118\170\169\164\085\135\158\165\085\120\164\162\162\150\163\153\154\167")] and getgenv().AttackBossRedCommander then
							return
						end
						if not StackFarmOther then
							return
						end
						X.InvokeServer(__MskDecode("\123\158\168\157\158\163\156\131\133\120"), __MskDecode("\118\163\156\161\154\167"), __MskDecode("\120\157\154\152\160\134\170\154\168\169"))
						local y = X.InvokeServer(__MskDecode("\123\158\168\157\158\163\156\131\133\120"), __MskDecode("\118\163\156\161\154\167"), __MskDecode("\136\165\154\150\160"))
						if y.canAccept then
							X.InvokeServer(__MskDecode("\123\158\168\157\158\163\156\131\133\120"), __MskDecode("\118\163\156\161\154\167"), __MskDecode("\118\168\160\134\170\154\168\169"))
						elseif y.FailedAnglerQuest or not DetectQuestFishing() then
							game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\118\151\150\163\153\164\163\134\170\154\168\169"))
						end
						task.wait(2)
					end)
					if V then
						print(V)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\118\152\152\154\165\169\085\134\170\154\168\169\085\123\158\168\157\158\163\156"), _)
	end
)
QuestDragonSection = FarmotherMain.CreateSection(__MskDecode("\134\170\154\168\169\085\121\167\150\156\164\163"))
function QuestDojoTrainer()
	return game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
		:WaitForChild(__MskDecode("\130\164\153\170\161\154\168"))
		:WaitForChild(__MskDecode("\131\154\169"))
		:WaitForChild(__MskDecode("\135\123\100\126\163\169\154\167\150\152\169\121\167\150\156\164\163\134\170\154\168\169"))
		:InvokeServer(unpack({ [1] = { NPC = __MskDecode("\121\164\159\164\085\137\167\150\158\163\154\167"), Command = __MskDecode("\135\154\166\170\154\168\169\134\170\154\168\169") } }))
end
AttackAllMobSection = FarmotherMain.CreateSection(__MskDecode("\118\169\169\150\152\160\085\118\161\161\085\130\164\151\168"))
function DetectAllMob()
	local X, _, V = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies:GetChildren()
	for y, y in X, _, V do
		if y.Name ~= __MskDecode("\136\165\158\167\158\169\085\137\167\154\154") and (y:GetAttribute(__MskDecode("\129\154\171\154\161"))) and (y:GetAttribute(__MskDecode("\123\167\170\158\169\137\174\165\154"))) then
			return y
		end
	end
	X, _, V = next, game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):GetChildren()
	for y, y in X, _, V do
		if y.Name ~= __MskDecode("\136\165\158\167\158\169\085\137\167\154\154") and (y:GetAttribute(__MskDecode("\129\154\171\154\161"))) and (y:GetAttribute(__MskDecode("\123\167\170\158\169\137\174\165\154"))) then
			return y
		end
	end
end
AttackAllMobSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\118\161\161\085\130\164\151\085\150\163\153\085\119\164\168\168"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\118\161\161\085\130\164\151\085\150\163\153\085\119\164\168\168")] or false },
	function(X)
		spawn(function()
			while Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\118\161\161\085\130\164\151\085\150\163\153\085\119\164\168\168")] and (wait()) do
				local _, _ = pcall(function()
					if not StackFarmOther then
						return
					end
					local V = DetectAllMob()
					if V then
						repeat
							task.wait()
							UsedualFlock()
							ClickM1(V)
							if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
								toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit, 0))
							else
								toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
							end
						until not IsMobAlive(V) or not Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\118\161\161\085\130\164\151\085\150\163\153\085\119\164\168\168")] or not StackFarmOther
					end
				end)
				if _ then
					print(_)
				end
			end
		end)
		SaveSettings(__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\118\161\161\085\130\164\151\085\150\163\153\085\119\164\168\168"), X)
	end
)
local X, _ = { __MskDecode("\133\158\167\150\169\154\119\167\158\156\150\153\154"), __MskDecode("\133\158\167\150\169\154\124\167\150\163\153\119\167\158\156\150\153\154") }, { __MskDecode("\123\158\168\157\085\120\167\154\172\085\130\154\162\151\154\167"), __MskDecode("\136\157\150\167\160") }
function DetectQuestSeaDragon()
	local V, y, P = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies:GetChildren()
	for Y, Y in V, y, P do
		if
			Y:FindFirstChild(__MskDecode("\122\163\156\158\163\154"))
			and (Y:FindFirstChild(__MskDecode("\125\154\150\161\169\157")))
			and Y.Health.Value > 0
			and t:DistanceFromCharacter(Y.Engine.Position) < 500
		then
			return Y
		end
	end
	V = DetectMob(_)
	if V and t:DistanceFromCharacter(V.HumanoidRootPart.Position) < 500 then
		return V
	end
	V = DetectMob(__MskDecode("\133\158\167\150\163\157\150"))
	if V and t:DistanceFromCharacter(V.HumanoidRootPart.Position) < 500 then
		return V
	end
end
function checkboat()
	local V = t.Name
	V = (function() if Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169\085\140\158\169\157\085\123\167\158\154\163\153")] and Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169")] then return Settings[__MskDecode("\136\154\161\154\152\169\085\123\167\158\154\163\153")] else return V end end)()
	local y, P, Y = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Boats:GetChildren()
	for H, H in y, P, Y do
		if H:IsA(__MskDecode("\130\164\153\154\161")) then
			if H:FindFirstChild(__MskDecode("\132\172\163\154\167")) and tostring(H.Owner.Value) == V and H.Humanoid.Value > 0 then
				return H
			end
		end
	end
	return false
end
getgenv().PosSEaY = -50
function TeleportSeaEvents(V)
	if not V then
		return
	end
	if V:FindFirstChild(__MskDecode("\122\163\156\158\163\154")) and (V:FindFirstChild(__MskDecode("\125\154\150\161\169\157"))) and V.Health.Value > 0 then
		local y = Settings[__MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\123\167\170\158\169\085\123\164\167\085\136\154\150\085\122\171\154\163\169")] and -25 or -15
		toTarget(V.Engine.CFrame * CFrame.new(0, y, 0))
		return
	end
	if V.Name == __MskDecode("\136\154\150\119\154\150\168\169\102") and (V:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))) then
		if
			(Vector3.new(0, V:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")).Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude
			<= 175
		then
			if Settings[__MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\123\167\170\158\169\085\123\164\167\085\136\154\150\085\122\171\154\163\169")] then
				toTarget(V.HumanoidRootPart.CFrame * CFrame.new(0, 200 + PosDodgeskill, 0), true)
			else
				toTarget(V.HumanoidRootPart.CFrame * CFrame.new(0, 200 + PosDodgeskill, 50), true)
			end
		else
			toTarget(CFrame.new(V.HumanoidRootPart.Position.X, 140, V.HumanoidRootPart.Position.Z), true)
		end
	else
		local y = V.Name
		local P = ((Settings[__MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\123\167\170\158\169\085\123\164\167\085\136\154\150\085\122\171\154\163\169")]) and 20 or ((y == __MskDecode("\137\154\167\167\164\167\168\157\150\167\160")) and 60 or 20))
		if V:FindFirstChildWhichIsA(__MskDecode("\125\170\162\150\163\164\158\153")) and V.Humanoid.Health > 0 then
			toTarget(V.HumanoidRootPart.CFrame * CFrame.new(0, P, 0))
		end
	end
end
local V = 0
function DecectPartRoughSea()
	local y, P, Y = next, game.workspace._WorldOrigin.Locations:GetChildren()
	for H, H in y, P, Y do
		if
			H.Name == __MskDecode("\135\164\170\156\157\085\136\154\150")
			and t:DistanceFromCharacter(H.Position) <= 3000
			and Vector3.new(0.0010000000474974513, 0.0010000000474974513, 0.0010000000474974513) ~= workspace._WorldOrigin.RainEmitterPart.Size
			and not H:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))
		then
			return H
		end
	end
end
function AutoQuestDojo()
	local y, P =
		QuestDojoTrainer(), CFrame.new(5868.453125, 1207.7784423828125, 870.819580078125) * CFrame.new(0, 4, -2)
	if not getgenv().QuestTrainer then
		if t:DistanceFromCharacter(P.Position) > 8 then
			toTarget(P)
		elseif y then
			if y.Quest.Progress >= y.Quest.Goal then
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
					:WaitForChild(__MskDecode("\130\164\153\170\161\154\168"))
					:WaitForChild(__MskDecode("\131\154\169"))
					:WaitForChild(__MskDecode("\135\123\100\126\163\169\154\167\150\152\169\121\167\150\156\164\163\134\170\154\168\169"))
					:InvokeServer(unpack({ [1] = { NPC = __MskDecode("\121\164\159\164\085\137\167\150\158\163\154\167"), Command = __MskDecode("\120\161\150\158\162\134\170\154\168\169") } }))
				wait(1)
				return
			end
			if y.Quest.BeltName == __MskDecode("\140\157\158\169\154") then
				getgenv().QuestTrainer = { BeltName = __MskDecode("\140\157\158\169\154"), CountKillMob = 0 }
			elseif y.Quest.BeltName == __MskDecode("\142\154\161\161\164\172") then
				getgenv().QuestTrainer = { BeltName = __MskDecode("\142\154\161\161\164\172"), CountKillMob = 0 }
			elseif y.Quest.BeltName == __MskDecode("\124\167\154\154\163") then
				getgenv().QuestTrainer = { BeltName = __MskDecode("\124\167\154\154\163"), CountKillMob = 300, Progress = y.Quest.Progress }
			elseif y.Quest.BeltName == __MskDecode("\133\170\167\165\161\154") then
				getgenv().QuestTrainer = { BeltName = __MskDecode("\133\170\167\165\161\154"), CountKillMob = 0 }
			elseif y.Quest.BeltName == __MskDecode("\135\154\153") then
				getgenv().QuestTrainer = { BeltName = __MskDecode("\135\154\153"), CountKillMob = 0 }
			else
				A.CreateNoti({
					Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"),
					Desc = "That's enough training for today... Come back tomorrow and we can continue.\10 or dont support Belt Currently",
					ShowTime = 5,
				})
				wait(5)
				return
			end
		end
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\140\157\158\169\154") and getgenv().QuestTrainer.CountKillMob < 20 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), true)
		local y = GetNameDoubleQuest() or ""
		if not HasQuest() and typeof(y) == __MskDecode("\168\169\167\158\163\156") then
			TakeQuestLevel()
		else
			local P = DetectMob(y)
			if not P then
				local Y = DetectPartSpawnMob(y, true)
				if Y then
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
					repeat
						task.wait()
						toTarget(Y.CFrame * CFrame.new(0, 60, 0))
					until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(y))
						or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")]
					wait(1)
				else
					DeleteIgnoredMobSpawn()
				end
			else
				repeat
					task.wait()
					sizepart(P)
					BringMob(P)
					UsedualFlock()
					ClickM1(P)
					if
						game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible
						and (Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\134\170\154\168\169")] or Settings[__MskDecode("\118\170\169\164\085\123\158\163\158\168\157\085\137\167\150\158\163\085\121\167\150\152\164\085\134\170\154\168\169")])
					then
						toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					elseif Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit, 0))
					else
						toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
				until not IsMobAlive(P) or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")]
				if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
					getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
				end
			end
		end
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\140\157\158\169\154") and getgenv().QuestTrainer.CountKillMob >= 20 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), false)
		getgenv().QuestTrainer = nil
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\142\154\161\161\164\172") and getgenv().QuestTrainer.CountKillMob < 5 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), true)
		local y, P = DetectQuestSeaDragon(), checkboat()
		if not y then
			if not P then
				local Y = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
				if (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
					toTarget(Y)
				else
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\119\164\150\169"), __MskDecode("\133\158\167\150\169\154\119\167\158\156\150\153\154"))
				end
			else
				task.spawn(function()
					NoclipBoat(P)
				end)
				local Y = DecectPartRoughSea()
				if Y then
					wait(1)
					V = ((V == 0) and 7000 or 0)
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
					wait(0.5)
				end
				getgenv().RoughSea = V
				Y = CFrame.new(-32975.9921875, P.WorldPivot.Y, 25963.7109375)
					* CFrame.new(0, P.WorldPivot.Y, 0 + RoughSea)
				if not t.Character.Humanoid.Sit then
					toTarget(P.VehicleSeat.CFrame)
				else
					manageTween(P.VehicleSeat, Y, 350, __MskDecode("\137\172\154\154\163\119\164\150\169"))
				end
			end
		else
			repeat
				task.wait()
				TeleportSeaEvents(y)
				local P = y:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")) or (y:FindFirstChild(__MskDecode("\122\163\156\158\163\154")))
				getgenv().AimPos = CFrame.new(P.Position.X, 40, P.Position.Z)
				if y:FindFirstChildWhichIsA(__MskDecode("\125\170\162\150\163\164\158\153")) then
					UsedualFlock()
					ClickM1(y, true)
				elseif t:DistanceFromCharacter(P.Position) < 400 then
					AutoAllSkill()
				end
			until not y
				or not y.Parent
				or y:FindFirstChildWhichIsA(__MskDecode("\125\170\162\150\163\164\158\153")) and y.Humanoid.Health <= 0
				or y:FindFirstChild(__MskDecode("\125\154\150\161\169\157")) and y.Health.Value <= 0
				or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")]
			if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
				getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
			end
		end
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\142\154\161\161\164\172") and getgenv().QuestTrainer.CountKillMob >= 5 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), false)
		getgenv().QuestTrainer = nil
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\133\170\167\165\161\154") and getgenv().QuestTrainer.CountKillMob < 3 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), true)
		local y = DetectEliteHunter()
		if y then
			StackFarm = false
			BananaOwner(__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167"))
			if not EnsureEliteQuest(y.Name) then
				task.wait()
			else
				repeat
					task.wait()
					sizepart(y)
					if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
					ClickM1(y)
					UsedualFlock()
				until not IsMobAlive(y) or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")]
				if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
					getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
				end
			end
			return
		end
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\133\170\167\165\161\154") and getgenv().QuestTrainer.CountKillMob >= 3 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), false)
		getgenv().QuestTrainer = nil
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\124\167\154\154\163") and getgenv().QuestTrainer.CountKillMob == 300 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), true)
		if
			game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible
			and tonumber(
					game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.TextLabel.Text
				)
				== 6
		then
			local y = tick()
			repeat
				wait()
			until tick() - y >= getgenv().QuestTrainer.Progress
				or not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible
				or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")]
			getgenv().QuestTrainer = nil
			SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), false)
		else
			local y = checkboat()
			if not y then
				local P = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
				if (P.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
					toTarget(P)
				else
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\119\164\150\169"), __MskDecode("\133\158\167\150\169\154\119\167\158\156\150\153\154"))
				end
			else
				task.spawn(function()
					NoclipBoat(y)
				end)
				local P = DecectPartRoughSea()
				if P then
					wait(1)
					V = ((V == 0) and 7000 or 0)
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), P).Name = __MskDecode("\126\156\163\164\167\154\153")
					wait(0.5)
				end
				getgenv().RoughSea = V
				P = CFrame.new(-32975.9921875, y.WorldPivot.Y, 25963.7109375)
					* CFrame.new(0, y.WorldPivot.Y, 0 + RoughSea)
				if not t.Character.Humanoid.Sit then
					toTarget(y.VehicleSeat.CFrame)
				else
					manageTween(y.VehicleSeat, P, 350, __MskDecode("\137\172\154\154\163\119\164\150\169"))
				end
			end
		end
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\135\154\153") and getgenv().QuestTrainer.CountKillMob == 0 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), true)
		local y, P = CheckNameBoss(__MskDecode("\137\154\167\167\164\167\168\157\150\167\160")), checkboat()
		if not y then
			if not P then
				local Y = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
				if (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
					toTarget(Y)
				else
					game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\119\170\174\119\164\150\169"), __MskDecode("\133\158\167\150\169\154\119\167\158\156\150\153\154"))
				end
			else
				local Y = DecectPartRoughSea()
				if Y then
					wait(1)
					V = ((V == 0) and 7000 or 0)
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
					wait(0.5)
				end
				getgenv().RoughSea = V
				Y = CFrame.new(-32975.9921875, P.WorldPivot.Y, 25963.7109375)
					* CFrame.new(0, P.WorldPivot.Y, 0 + RoughSea)
				if not t.Character.Humanoid.Sit then
					toTarget(P.VehicleSeat.CFrame)
				else
					manageTween(P.VehicleSeat, Y, 350, __MskDecode("\137\172\154\154\163\119\164\150\169"))
				end
			end
		else
			repeat
				task.wait()
				TeleportSeaEvents(y)
				local P = y:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
				getgenv().AimPos = CFrame.new(P.Position.X, 40, P.Position.Z)
				if y:FindFirstChildWhichIsA(__MskDecode("\125\170\162\150\163\164\158\153")) then
					UsedualFlock()
					ClickM1(y, true)
				elseif t:DistanceFromCharacter(P.Position) < 400 then
					AutoAllSkill()
				end
			until not y or not y.Parent or y.Humanoid.Health <= 0 or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")]
			getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
		end
	elseif getgenv().QuestTrainer.BeltName == __MskDecode("\135\154\153") and getgenv().QuestTrainer.CountKillMob > 0 then
		SaveSettings(__MskDecode("\134\170\154\168\169\121\164\159\164"), false)
		getgenv().QuestTrainer = nil
	end
end
QuestDragonSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")] or false },
	function(y)
		if y then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167")] and (task.wait()) do
					local P, P = pcall(function()
						AutoQuestDojo()
					end)
					if P then
						print(P)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\164\159\164\085\137\167\150\158\163\154\167"), y)
	end
)
game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Notifications.ChildAdded:Connect(function(y)
	if y.Name == __MskDecode("\131\164\169\158\155\158\152\150\169\158\164\163\137\154\162\165\161\150\169\154") then
		repeat
			wait()
		until y:FindFirstChild(__MskDecode("\137\167\150\163\168\161\150\169\154\130\154"))
		local label = y.TranslateMe
		-- thông báo hoàn thành là 1 khối nhiều dòng (Obtained.../Task completed!/Head back to the Dojo...), nên phải tìm chuỗi con chứ không so sánh bằng
		local function CheckQuestDone()
			local text = tostring(label.Text):gsub(__MskDecode("\113\144\147\115\146\096\115"), ""):gsub(__MskDecode("\176\144\147\178\146\095\178"), "")
			if string.find(text, __MskDecode("\125\154\150\153\085\151\150\152\160\085\169\164\085\169\157\154\085\121\164\159\164"), 1, true) then
				getgenv().QuestHunterDragon = nil
			end
		end
		CheckQuestDone()
		label:GetPropertyChangedSignal(__MskDecode("\137\154\173\169")):Connect(CheckQuestDone)
	end
	if y.Name == __MskDecode("\131\164\169\158\155\158\152\150\169\158\164\163\137\154\162\165\161\150\169\154") then
		repeat
			wait()
		until y:FindFirstChild(__MskDecode("\137\167\150\163\168\161\150\169\154\130\154"))
		if y.TranslateMe.Text == __MskDecode("\176\152\164\161\164\167\102\148\135\154\153\178\144\122\135\135\132\135\146\176\152\164\161\164\167\102\148\100\178\085\120\150\163\092\169\085\165\154\167\155\164\167\162\085\150\152\169\158\164\163\168\085\172\157\158\161\154\085\165\167\154\165\150\167\158\163\156\085\169\164\085\169\154\161\154\165\164\167\169\086") then
			y:Destroy()
		end
	end
end)
-- thông báo hoàn thành quest đi qua remote CommE: ("Notify", "<Color=Green>Task completed!<Color=/>") rồi ("Notify", "Head back to the Dojo to complete more tasks.")
task.spawn(function()
	local CommE = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")):WaitForChild(__MskDecode("\135\154\162\164\169\154\168")):WaitForChild(__MskDecode("\120\164\162\162\122"))
	CommE.OnClientEvent:Connect(function(kind, text)
		if kind ~= __MskDecode("\131\164\169\158\155\174") or type(text) ~= __MskDecode("\168\169\167\158\163\156") then
			return
		end
		local clean = text:gsub(__MskDecode("\113\144\147\115\146\096\115"), ""):gsub(__MskDecode("\176\144\147\178\146\095\178"), "")
		if string.find(clean, __MskDecode("\137\150\168\160\085\152\164\162\165\161\154\169\154\153"), 1, true) or string.find(clean, __MskDecode("\125\154\150\153\085\151\150\152\160\085\169\164\085\169\157\154\085\121\164\159\164"), 1, true) then
			getgenv().QuestHunterDragon = nil
		end
	end)
end)
function DetectTree()
	local y = workspace.Map:FindFirstChild(__MskDecode("\140\150\169\154\167\155\150\161\161")) and (workspace.Map.Waterfall:FindFirstChild(__MskDecode("\126\168\161\150\163\153\130\164\153\154\161")))
	if not y then
		toTarget((CFrame.new(5251.900390625, 17.18115234375, 453.6025390625)))
		return nil
	end
	local function P(Y)
		for H, C in ipairs(Y:GetChildren()) do
			if
				C:IsA(__MskDecode("\130\164\153\154\161"))
				and not C:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))
				and C.Name == __MskDecode("\137\167\154\154")
				and not C:GetAttribute(__MskDecode("\118\161\167\154\150\153\174\121\154\168\169\167\164\174\154\153\120\161\158\154\163\169"))
				and (C:FindFirstChild(__MskDecode("\124\167\164\170\165")))
				and (C.Group:FindFirstChild(__MskDecode("\130\154\168\157\154\168\100\151\150\162\151\164\164\169\167\154\154")) or (C.Group:FindFirstChild(__MskDecode("\130\154\168\157\154\168\100\165\161\150\163\169\102\148\126\152\164\168\165\157\154\167\154"))))
				and not workspace:FindFirstChild(__MskDecode("\122\162\151\154\167\137\154\162\165\161\150\169\154"))
			then
				return C
			end
			H = P(C)
			if H then
				return H
			end
		end
		return nil
	end
	local Y = P(y)
	if not Y then
		local function P(H)
			for C, C in ipairs(H:GetChildren()) do
				if C:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
					C.Ignored:Destroy()
				end
				P(C)
			end
		end
		P(y)
	end
	return Y
end
function DetectEmberTemplate()
	for y, y in game.workspace:GetChildren() do
		if
			y.Name == __MskDecode("\122\162\151\154\167\137\154\162\165\161\150\169\154")
			and not y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))
			and (y:FindFirstChild(__MskDecode("\133\150\167\169")))
			and y.Part.Position.Y > -100
		then
			return y
		end
	end
end
function AutoDragonHunter()
	local y = DetectNpc(__MskDecode("\121\167\150\156\164\163\085\125\170\163\169\154\167"))
	-- nhặt ember trước (cả lúc quest vừa xong và chưa nhận quest mới)
	local ember = DetectEmberTemplate()
	if ember then
		Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), ember).Name = __MskDecode("\126\156\163\164\167\154\153")
		repeat
			wait()
			toTarget(ember.Part.CFrame)
		until not ember or not ember.Parent
		return
	end
	if not getgenv().QuestHunterDragon then
		if t:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
			toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
		else
			local y = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
				:WaitForChild(__MskDecode("\130\164\153\170\161\154\168"))
				:WaitForChild(__MskDecode("\131\154\169"))
				:WaitForChild(__MskDecode("\135\123\100\121\167\150\156\164\163\125\170\163\169\154\167"))
				:InvokeServer(unpack({ [1] = { Context = __MskDecode("\120\157\154\152\160") } }))
			if not y or y and not y.Text then
				getgenv().QuestHunterDragon = game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154"))
					:WaitForChild(__MskDecode("\130\164\153\170\161\154\168"))
					:WaitForChild(__MskDecode("\131\154\169"))
					:WaitForChild(__MskDecode("\135\123\100\121\167\150\156\164\163\125\170\163\169\154\167"))
					:InvokeServer(unpack({ [1] = { Context = __MskDecode("\135\154\166\170\154\168\169\134\170\154\168\169") } })).Text
			else
				getgenv().QuestHunterDragon = y.Text
			end
		end
	else
		local questText = getgenv().QuestHunterDragon
		if string.find(questText, __MskDecode("\125\174\153\167\150\085\122\163\155\164\167\152\154\167\168")) then
			local P = DetectMob(__MskDecode("\125\174\153\167\150\085\122\163\155\164\167\152\154\167"))
			if not P then
				local Y = DetectPartSpawnMob(__MskDecode("\125\174\153\167\150\085\122\163\155\164\167\152\154\167"), true)
				if Y then
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
					repeat
						wait()
						toTarget(Y.CFrame * CFrame.new(0, 60, 0))
					until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(__MskDecode("\125\174\153\167\150\085\122\163\155\164\167\152\154\167")))
						or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")]
						or not getgenv().QuestHunterDragon
					wait(1)
				else
					DeleteIgnoredMobSpawn()
				end
			else
				repeat
					task.wait()
					sizepart(P)
					BringMob(P)
					UsedualFlock()
					ClickM1(P)
					if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
				until not IsMobAlive(P) or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")] or not getgenv().QuestHunterDragon
			end
		elseif string.find(questText, __MskDecode("\139\154\163\164\162\164\170\168\085\118\168\168\150\158\161\150\163\169\168")) then
			local P = DetectMob(__MskDecode("\139\154\163\164\162\164\170\168\085\118\168\168\150\158\161\150\163\169"))
			if not P then
				local Y = DetectPartSpawnMob(__MskDecode("\139\154\163\164\162\164\170\168\085\118\168\168\150\158\161\150\163\169"), true)
				if Y then
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
					repeat
						wait()
						toTarget(Y.CFrame * CFrame.new(0, 60, 0))
					until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(__MskDecode("\139\154\163\164\162\164\170\168\085\118\168\168\150\158\161\150\163\169")))
						or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")]
						or not getgenv().QuestHunterDragon
					wait(1)
				else
					DeleteIgnoredMobSpawn()
				end
			else
				repeat
					task.wait()
					sizepart(P)
					BringMob(P)
					UsedualFlock()
					ClickM1(P)
					if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
				until not IsMobAlive(P) or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")] or not getgenv().QuestHunterDragon
			end
		elseif string.find(questText, __MskDecode("\169\167\154\154\168")) then
			local P, Y = workspace.CurrentCamera, DetectTree()
			if Y then
				Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
				local H = tick()
				-- có Skull Guitar: dùng logic phá tree của farm Tyrant (cầm đàn + click vào tree); không có thì spam skill như cũ
				local hasGuitar = CheckItemInventory(__MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167"))
				local timeout = hasGuitar and 30 or 15
				repeat
					task.wait()
					local C = Y.WorldPivot.Position
					if hasGuitar then
						if t:DistanceFromCharacter(C) > 10 then
							toTarget(Y.WorldPivot)
						elseif not NameWeapon(__MskDecode("\124\170\163")) or NameWeapon(__MskDecode("\124\170\163")) ~= __MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167") then
							game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
								:InvokeServer(unpack({ [1] = __MskDecode("\129\164\150\153\126\169\154\162"), [2] = __MskDecode("\136\160\170\161\161\085\124\170\158\169\150\167") }))
						else
							equiptool(NameWeapon(__MskDecode("\124\170\163")))
							-- click vào model player (HumanoidRootPart) thay vì click vào model tree
							local hrp = t.Character and t.Character:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
							if hrp then
								getgenv().ClickWorldPos(hrp.Position)
							end
						end
					else
						if t:DistanceFromCharacter(C) < 50 then
							AutoAllSkill()
						end
						if Y:FindFirstChild(__MskDecode("\130\154\168\157\154\168\100\165\161\150\163\169\102\148\126\152\164\168\165\157\154\167\154"), true) then
							toTarget(Y.WorldPivot)
							getgenv().AimPos = Y.WorldPivot
							G.Hit = CFrame.new(P.CFrame.Position, C)
							G.Target = Y
						else
							local C2, J =
								(Y.WorldPivot * CFrame.new(5, -20, 0)).Position,
								(Y.WorldPivot * CFrame.new(0, -20, 0)).Position
							toTarget(CFrame.new(C2))
							getgenv().AimPos = CFrame.new(J)
							G.Hit = CFrame.new(P.CFrame.Position, J)
							G.Target = Y
						end
					end
				until not Y
					or not Y.Parent
					or not Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")]
					or not getgenv().QuestHunterDragon
					or (Y:GetAttribute(__MskDecode("\118\161\167\154\150\153\174\121\154\168\169\167\164\174\154\153\120\161\158\154\163\169")))
					or tick() - H >= timeout
			end
		end
	end
end
QuestDragonSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")] or false },
	function(y)
		if y then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167")] and (task.wait(0.1)) do
					local P, P = pcall(function()
						AutoDragonHunter()
					end)
					if P then
						print(P)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\134\170\154\168\169\085\121\167\150\156\164\163\085\125\170\163\169\154\167"), y)
	end
)
function DetectBerryCFrame(y)
	for P, P in next, y, nil do
		if P then
			return P
		end
	end
end
function DetectBerry()
	local y, P, Y = next, game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\119\154\167\167\174\119\170\168\157"))
	for H, H in y, P, Y do
		if DetectBerryCFrame(H:GetAttributes()) then
			return H
		end
	end
end
function DetectBerryESP()
	local y, P, Y = next, game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\119\154\167\167\174\119\170\168\157"))
	for H, C in y, P, Y do
		if not C.Parent:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
			H = DetectBerryCFrame(C:GetAttributes())
			if H then
				return C, H
			end
		end
	end
end
function DetectModelBerry(y)
	for P, P in pairs(y:GetChildren()) do
		if P then
			return P
		end
	end
end
function GetCFrameSpawnBerry()
	local y, P, Y = next, game:GetService(__MskDecode("\120\164\161\161\154\152\169\158\164\163\136\154\167\171\158\152\154")):GetTagged(__MskDecode("\119\154\167\167\174\119\170\168\157"))
	local H, C = 1 / 0
	for J, F in y, P, Y do
		if not F.Parent:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153\119\154\167\167\174")) then
			J = t:DistanceFromCharacter(F.Parent:GetAttribute(__MskDecode("\120\123\167\150\162\154")).Position)
			if H > J then
				H, C = J, F
			end
		end
	end
	return C
end
BerrySection = FarmotherMain.CreateSection(__MskDecode("\119\154\167\167\174"))
BerrySection.CreateToggle(
	{ Title = __MskDecode("\125\164\165\085\123\158\163\153\085\119\154\167\167\174"), Desc = nil, Default = Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\119\154\167\167\174")] or false },
	function(y)
		SaveSettings(__MskDecode("\125\164\165\085\123\158\163\153\085\119\154\167\167\174"), y)
	end
)
BerrySection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\154\167\167\174"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\154\167\167\174")] or false },
	function(y)
		if y then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\154\167\167\174")] and (task.wait(0.1)) do
					pcall(function()
						local P = DetectBerry()
						if P then
							local Y = DetectModelBerry(P)
							if not Y then
								toTarget(P.Parent.WorldPivot)
							else
								toTarget(Y.WorldPivot)
								local P = Y:FindFirstChild(__MskDecode("\133\167\164\173\158\162\158\169\174\133\167\164\162\165\169"))
								if P then
									fireproximityprompt(P)
								end
							end
						else
							A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\140\150\158\169\158\163\156\085\119\154\167\167\174\085\168\165\150\172\163"), ShowTime = 5 })
							if Settings[__MskDecode("\125\164\165\085\123\158\163\153\085\119\154\167\167\174")] then
								HopServer()
							end
							wait(5)
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\120\164\161\161\154\152\169\085\119\154\167\167\174"), y)
	end
)
FarmChestSection = FarmotherMain.CreateSection(__MskDecode("\123\150\167\162\085\120\157\154\168\169"))
FarmChestSection.CreateSlider(
	{
		Title = __MskDecode("\139\150\161\170\154\085\120\164\161\161\154\152\169\085\120\157\154\168\169\085\169\164\085\125\164\165"),
		Min = 0,
		Max = 100,
		Default = Settings[__MskDecode("\139\150\161\170\154\085\120\164\161\161\154\152\169\085\120\157\154\168\169\085\169\164\085\125\164\165")] or 20,
		Precise = true,
	},
	function(y)
		SaveSettings(__MskDecode("\139\150\161\170\154\085\120\164\161\161\154\152\169\085\120\157\154\168\169\085\169\164\085\125\164\165"), y)
	end
)
function AutoChest()
	if not StackFarmOther then
		return
	end
	local y = Settings[__MskDecode("\139\150\161\170\154\085\120\164\161\161\154\152\169\085\120\157\154\168\169\085\169\164\085\125\164\165")] or 20
	if CheckNameBoss(__MskDecode("\121\150\167\160\151\154\150\167\153")) and Settings[__MskDecode("\118\169\169\150\152\160\085\121\150\167\160\151\154\150\167\153")] then
		f = y
		return
	end
	if DetectItemPlr(__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")) and Settings[__MskDecode("\136\170\162\162\164\163\085\121\150\167\160\151\154\150\167\153")] then
		f = y
		return
	end
	if
		(DetectItemPlr(__MskDecode("\123\158\168\169\085\164\155\085\121\150\167\160\163\154\168\168")) or (DetectItemPlr(__MskDecode("\124\164\153\092\168\085\120\157\150\161\158\152\154")))) and Settings[__MskDecode("\137\172\154\154\163\085\136\150\155\154\085\158\155\085\157\150\171\154\085\126\169\154\162\168")]
	then
		return
	end
	if f and f >= y and Settings[__MskDecode("\118\170\169\164\085\120\157\154\168\169\085\125\164\165")] then
		HopServer()
		return
	end
	y = GetNearestChest()
	if y then
		f = f + (1)
		local P
		repeat
			task.wait()
			if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - y.Position).Magnitude <= 5 then
				if not P then
					P = (tick())
				elseif tick() - P >= 5 then
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), y).Name = __MskDecode("\126\156\163\164\167\154\153")
					wait(0.1)
				end
				if not Settings[__MskDecode("\138\168\154\085\130\154\169\157\164\153\085\137\154\161\154\165\164\167\169")] then
					game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, __MskDecode("\136\165\150\152\154"), false, game)
					wait()
					game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, __MskDecode("\136\165\150\152\154"), false, game)
				end
				TweenManager.CancelCurrent()
			end
			if Settings[__MskDecode("\138\168\154\085\130\154\169\157\164\153\085\137\154\161\154\165\164\167\169")] then
				t.Character.HumanoidRootPart.CFrame = y.CFrame
				TweenManager.CancelCurrent()
			else
				toTarget(y.CFrame, true)
			end
		until not y
			or not y.Parent
			or not Settings[__MskDecode("\118\170\169\164\085\120\157\154\168\169")]
			or (y:GetAttribute(__MskDecode("\126\168\121\158\168\150\151\161\154\153")))
			or (y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")))
			or not y:FindFirstChild(__MskDecode("\137\164\170\152\157\126\163\169\154\167\154\168\169"))
			or not StackFarmOther
	else
		local y = PathFindChest()
		if y then
			toTarget(y.Part.CFrame)
			if (y.Part.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100 or (GetNearestChest()) then
				Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), y).Name = __MskDecode("\126\156\163\164\167\154\153")
			end
		else
			for y, y in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154"))._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
				if y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
					y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")):Destroy()
				end
			end
		end
	end
end
FarmChestSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\120\157\154\168\169\085\125\164\165"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\120\157\154\168\169\085\125\164\165")] or false },
	function(y)
		SaveSettings(__MskDecode("\118\170\169\164\085\120\157\154\168\169\085\125\164\165"), y)
	end
)
FarmChestSection.CreateToggle(
	{ Title = __MskDecode("\138\168\154\085\130\154\169\157\164\153\085\137\154\161\154\165\164\167\169\085\144\085\135\158\168\160\085\146"), Desc = nil, Default = Settings[__MskDecode("\138\168\154\085\130\154\169\157\164\153\085\137\154\161\154\165\164\167\169")] or false },
	function(y)
		SaveSettings(__MskDecode("\138\168\154\085\130\154\169\157\164\153\085\137\154\161\154\165\164\167\169"), y)
	end
)
FarmChestSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\120\157\154\168\169"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\120\157\154\168\169")] or false },
	function(y)
		if y then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\120\157\154\168\169")] and (task.wait(0.1)) do
					local P, P = pcall(function()
						AutoChest()
					end)
					if P then
						print(P)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\120\157\154\168\169"), y)
	end
)
RaidLawSection = FarmotherMain.CreateSection(__MskDecode("\135\150\158\153\085\129\150\172"))
RaidLawSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\119\170\174\085\120\157\158\165\085\150\163\153\085\118\169\169\150\152\160\085\129\150\172"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\119\170\174\085\120\157\158\165\085\150\163\153\085\118\169\169\150\152\160\085\129\150\172")] or false },
	function(y)
		if y then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\119\170\174\085\120\157\158\165\085\150\163\153\085\118\169\169\150\152\160\085\129\150\172")] and (task.wait()) do
					pcall(function()
						if DetectItemPlr(__MskDecode("\120\164\167\154\085\119\167\150\158\163")) then
							fireclickdetector(
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.CircleIsland.RaidSummon.Button.Main.ClickDetector
							)
							return
						end
						local P = CheckNameBoss(__MskDecode("\132\167\153\154\167"))
						if P then
							repeat
								task.wait()
								sizepart(P)
								UsedualFlock()
								ClickM1(P)
								if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
									toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
								else
									toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
								end
							until not IsMobAlive(P) or not Settings[__MskDecode("\118\170\169\164\085\119\170\174\085\120\157\158\165\085\150\163\153\085\118\169\169\150\152\160\085\129\150\172")]
						elseif
							not DetectItemPlr(__MskDecode("\130\158\152\167\164\152\157\158\165")) and game.Players.LocalPlayer.Data.Fragments.Value >= 1000
						then
							BuyChipLaw()
							wait(2)
						elseif DetectItemPlr(__MskDecode("\130\158\152\167\164\152\157\158\165")) then
							fireclickdetector(
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.CircleIsland.RaidSummon.Button.Main.ClickDetector
							)
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\119\170\174\085\120\157\158\165\085\150\163\153\085\118\169\169\150\152\160\085\129\150\172"), y)
	end
)
FarmObservationSection = FarmotherMain.CreateSection(__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163"))
-- Rejoin lai chinh server hien tai (copy JobId hien tai -> join lai JobId do) thay vi hop sang server moi
local __rejoining = false
function RejoinCurrentServer()
	if __rejoining then
		return
	end
	__rejoining = true
	local jobId = tostring(game.JobId)
	pcall(function()
		if setclipboard then
			setclipboard(jobId)
		end
	end)
	pcall(function()
		require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Notification)
			.new(__MskDecode("\113\120\164\161\164\167\114\135\154\153\115\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141\085\111\085\135\154\159\164\158\163\085\136\154\167\171\154\167\113\120\164\161\164\167\114\100\115"))
			:Display()
	end)
	local ok = pcall(function()
		game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).__ServerBrowser:InvokeServer(__MskDecode("\169\154\161\154\165\164\167\169"), jobId)
	end)
	if not ok then
		pcall(function()
			game:GetService(__MskDecode("\137\154\161\154\165\164\167\169\136\154\167\171\158\152\154")):TeleportToPlaceInstance(game.PlaceId, jobId, game.Players.LocalPlayer)
		end)
	end
	-- doi teleport chay; neu 10s van chua roi server (teleport fail) thi cho phep thu lai
	task.delay(10, function()
		__rejoining = false
	end)
end
function FarmObservation()
	local y = game.PlaceId == getgenv().CheckPlaceId2 and __MskDecode("\130\150\167\158\163\154\085\120\150\165\169\150\158\163") or __MskDecode("\130\150\167\158\163\154\085\120\164\162\162\164\153\164\167\154")
	local P = DetectMob(y)
	if not game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Blur.Enabled then
		game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, __MskDecode("\122"), false, game)
		game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, __MskDecode("\122"), false, game)
		task.wait()
		local Y, H =
			P and P.HumanoidRootPart or (DetectPartSpawnMob(y)), P and (CFrame.new(0, 0, 50)) or (CFrame.new(0, 60, 0))
		toTarget(Y.CFrame * H)
		task.wait(3)
		if not game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Blur.Enabled and Settings[__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146")] then
			RejoinCurrentServer()
		end
	else
		local Y, H =
			P and P.HumanoidRootPart or (DetectPartSpawnMob(y)), P and (CFrame.new(0, 0, 3)) or (CFrame.new(0, 60, 0))
		if P then
			repeat
				task.wait()
				toTarget(Y.CFrame * H)
			until not Settings[__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163")] or not game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Blur.Enabled
		else
			toTarget(Y.CFrame * H)
		end
	end
end
function ObservationV2()
	if game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\158\169\158\175\154\163")) == 0 then
		if
			QuestHas(__MskDecode("\123\164\167\154\168\169\085\133\158\167\150\169\154"))
			and (QuestHas(__MskDecode("\106\101")))
			and HasQuest()
		then
			local y = DetectMob(__MskDecode("\123\164\167\154\168\169\085\133\158\167\150\169\154"))
			if not y then
				local P = __MskDecode("\123\164\167\154\168\169\085\133\158\167\150\169\154")
				if typeof(P) == __MskDecode("\169\150\151\161\154") then
					if #N >= 13 then
						N = {}
						return
					end
					local Y = DetectPartSpawnMob(DetectNameTablePart(P))
					if Y then
						table.insert(N, DetectNameTablePart(P))
						repeat
							wait()
							toTarget(Y.CFrame * CFrame.new(0, 60, 0))
						until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
							or (DetectMob(P))
							or not Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")]
						wait(1)
					end
				else
					local Y = DetectPartSpawnMob(P, true)
					if Y then
						Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
						repeat
							wait()
							toTarget(Y.CFrame * CFrame.new(0, 60, 0))
						until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
							or (DetectMob(P))
							or not Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")]
						wait(1)
					else
						DeleteIgnoredMobSpawn()
					end
				end
			else
				repeat
					task.wait()
					sizepart(y)
					BringMob(y)
					UsedualFlock()
					ClickM1(y)
					if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
				until not IsMobAlive(y) or not Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")]
			end
		elseif t:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
				:InvokeServer(unpack({ [1] = __MskDecode("\136\169\150\167\169\134\170\154\168\169"), [2] = __MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169"), [3] = 1 }))
		else
			toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
		end
	elseif game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\158\169\158\175\154\163")) == 1 then
		if
			QuestHas(__MskDecode("\120\150\165\169\150\158\163\085\122\161\154\165\157\150\163\169"))
			and (QuestHas(__MskDecode("\102")))
			and HasQuest()
		then
			local y = CheckNameBoss(__MskDecode("\120\150\165\169\150\158\163\085\122\161\154\165\157\150\163\169"))
			if y then
				repeat
					wait()
					sizepart(y)
					if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
						toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
					ClickM1(y)
					equiptool(NameWeapon(Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")]))
				until not IsMobAlive(y) or not Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")]
			else
				A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\140\150\158\169\158\163\156\085\119\164\168\168\085\120\150\165\169\150\158\163\085\122\161\154\165\157\150\163\169"), ShowTime = 5 })
				wait(5)
			end
		elseif t:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
				:InvokeServer(unpack({ [1] = __MskDecode("\136\169\150\167\169\134\170\154\168\169"), [2] = __MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169"), [3] = 1 }))
		else
			toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
		end
	elseif game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\158\169\158\175\154\163")) == 2 then
		toTarget(CFrame.new(-12513.8, 336.167, -9872.91))
	elseif game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\158\169\158\175\154\163")) == 3 then
		if
			tonumber((string.gsub(game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\128\154\163\137\150\161\160"), __MskDecode("\136\169\150\169\170\168")), __MskDecode("\090\121"), "")))
			>= 5000
		then
			game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\128\154\163\137\150\161\160\103"), __MskDecode("\136\169\150\167\169"))
			if
				t.Data.Beli.Value >= 5000000
					and (DetectItemPlr(__MskDecode("\133\158\163\154\150\165\165\161\154")) and (DetectItemPlr(__MskDecode("\118\165\165\161\154"))) and (DetectItemPlr(__MskDecode("\119\150\163\150\163\150"))))
				or (DetectItemPlr(__MskDecode("\123\167\170\158\169\085\119\164\172\161")))
			then
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\120\158\169\158\175\154\163\134\170\154\168\169\133\167\164\156\167\154\168\168"), __MskDecode("\120\158\169\158\175\154\163"))
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\128\154\163\137\150\161\160\103"), __MskDecode("\119\170\174"))
			else
				local y = { __MskDecode("\133\158\163\154\150\165\165\161\154\136\165\150\172\163\154\167"), __MskDecode("\119\150\163\150\163\150\136\165\150\172\163\154\167"), __MskDecode("\118\165\165\161\154\136\165\150\172\163\154\167") }
				for P, P in pairs(y) do
					if game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")):FindFirstChild(P) then
						if game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")):FindFirstChild(P):FindFirstChildOfClass(__MskDecode("\137\164\164\161")) then
							firetouchinterest(
								t.Character.HumanoidRootPart,
								game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")):FindFirstChild(P):FindFirstChildOfClass(__MskDecode("\137\164\164\161")).Handle,
								0
							)
						else
							A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\140\150\169\158\163\156\085\123\167\170\158\169"), ShowTime = 5 })
							wait(3)
						end
					end
				end
			end
		else
			local y, P, Y = next, game.workspace.Enemies:GetChildren()
			local H
			for C, C in y, P, Y do
				H = (function() if C:IsA(__MskDecode("\130\164\153\154\161"))
						and C.Name == __MskDecode("\130\150\167\158\163\154\085\120\164\162\162\164\153\164\167\154")
						and (C:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
						and C.Humanoid.Health > 0 then return C else return H end end)()
			end
			if not game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Blur.Enabled then
				if H then
					toTarget(H.HumanoidRootPart.CFrame * CFrame.new(0, 0, 50))
				end
				game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, __MskDecode("\122"), false, game)
				game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, __MskDecode("\122"), false, game)
				wait(2)
			elseif not H then
				GetPart = DetectPartSpawnMob(__MskDecode("\130\150\167\158\163\154\085\120\164\162\162\164\153\164\167\154"))
				toTarget(GetPart.CFrame * CFrame.new(0, 60, 0))
			else
				repeat
					task.wait()
					toTarget(H.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
				until not Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")] or not game:GetService(__MskDecode("\129\158\156\157\169\158\163\156")).Blur.Enabled
			end
		end
	end
end
FarmObservationSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")] or false },
	function(y)
		if y then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103")] and (wait(0.1)) do
					pcall(function()
						ObservationV2()
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\138\133\085\132\151\168\154\167\171\150\169\158\164\163\085\139\103"), y)
	end
)
FarmObservationSection.CreateToggle(
	{ Title = __MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163"), Desc = nil, Default = Settings[__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163")] or false },
	function(y)
		if y then
			spawn(function()
				while Settings[__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163")] and (wait(0.1)) do
					pcall(function()
						FarmObservation()
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163"), y)
	end
)
FarmObservationSection.CreateToggle(
	{
		Title = __MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146"),
		Desc = nil,
		Default = Settings[__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146")] or false,
	},
	function(y)
		if y and not Settings[__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163\085\165\161\175"), ShowTime = 5 })
		end
		SaveSettings(__MskDecode("\123\150\167\162\085\132\151\168\154\167\171\150\169\158\164\163\085\144\085\125\164\165\085\136\154\167\171\154\167\085\146"), y)
	end
)
AutoKillMobSection = FarmotherMain.CreateSection(__MskDecode("\118\170\169\164\085\128\158\161\161\085\130\164\151"))
function TableMob()
	local y, P, Y, H, C = {}, {}, next, require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Quests)
	for J, J in Y, H, C do
		for Y, Y in next, J, nil do
			for H, C in next, Y.Task, nil do
				if C > 1 then
					table.insert(P, H)
				end
			end
		end
	end
	if game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154"))._WorldOrigin.EnemySpawns:FindFirstChildWhichIsA(__MskDecode("\133\150\167\169")) then
		for Y, Y in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154"))._WorldOrigin.EnemySpawns:GetChildren()) do
			if not string.find(Y.Name, __MskDecode("\119\164\168\168")) and y[Y.Name] == nil then
				y[Y.Name] = false
			end
		end
		if string.find(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154"))._WorldOrigin.EnemySpawns:GetChildren()[1].Name, __MskDecode("\129\171\099")) then
			for Y, Y in pairs(getnilinstances()) do
				if table.find(P, tostring(Y.Name:gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), ""))) and y[Y.Name] == nil then
					y[Y.Name] = false
				end
			end
		else
			for Y, Y in pairs(getnilinstances()) do
				if table.find(P, Y.Name) and y[Y.Name] == nil then
					y[Y.Name] = false
				end
			end
		end
	end
	return y
end
AutoKillMobSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\130\164\151"),
		List = PrepareMultiSelectList(TableMob(), Settings[__MskDecode("\136\154\161\154\152\169\085\130\164\151")]),
		Search = true,
		Selected = true,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\130\164\151")] or nil,
	},
	function(y, P)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\130\164\151"), y, P)
	end
)
function FarmSelectMob()
	if not StackFarmOther then
		return
	end
	local y = {}
	for P, Y in next, Settings[__MskDecode("\136\154\161\154\152\169\085\130\164\151")], nil do
		Y = P:gsub(__MskDecode("\085\090\165\129\171\099\085\090\153\096\090\165"), "")
		table.insert(y, Y)
	end
	local P = DetectMob(y)
	if not P then
		if typeof(y) == __MskDecode("\169\150\151\161\154") then
			if #N >= #y then
				N = {}
				return
			end
			local Y = DetectPartSpawnMob(DetectNameTablePart(y))
			if Y then
				table.insert(N, DetectNameTablePart(y))
				repeat
					wait()
					toTarget(Y.CFrame * CFrame.new(0, 60, 0))
				until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob(y))
					or not Settings[__MskDecode("\128\158\161\161\085\130\164\151")]
				wait(1)
			end
		else
			local Y = DetectPartSpawnMob(y, true)
			if Y then
				Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), Y).Name = __MskDecode("\126\156\163\164\167\154\153")
				repeat
					wait()
					toTarget(Y.CFrame * CFrame.new(0, 60, 0))
				until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob(y))
					or not Settings[__MskDecode("\128\158\161\161\085\130\164\151")]
				wait(1)
			else
				DeleteIgnoredMobSpawn()
			end
		end
	else
		repeat
			task.wait()
			sizepart(P)
			BringMob(P)
			UsedualFlock()
			ClickM1(P)
			if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(P) or not Settings[__MskDecode("\128\158\161\161\085\130\164\151")] or not StackFarmOther
	end
end
AutoKillMobSection.CreateToggle({ Title = __MskDecode("\128\158\161\161\085\130\164\151"), Desc = nil, Default = Settings[__MskDecode("\128\158\161\161\085\130\164\151")] or false }, function(y)
	if y then
		spawn(function()
			while Settings[__MskDecode("\128\158\161\161\085\130\164\151")] and (task.wait(0.1)) do
				local P, P = pcall(function()
					FarmSelectMob()
				end)
				if P then
					print(P)
				end
			end
		end)
	end
	SaveSettings(__MskDecode("\128\158\161\161\085\130\164\151"), y)
end)
AutoKillBossSection = FarmotherMain.CreateSection(__MskDecode("\118\170\169\164\085\119\164\168\168"))
local y = {
	__MskDecode("\124\164\167\158\161\161\150\085\128\158\163\156"),
	__MskDecode("\119\164\151\151\174"),
	__MskDecode("\137\157\154\085\136\150\172"),
	__MskDecode("\142\154\169\158"),
	__MskDecode("\130\164\151\085\129\154\150\153\154\167"),
	__MskDecode("\139\158\152\154\085\118\153\162\158\167\150\161"),
	__MskDecode("\136\150\151\154\167\085\122\173\165\154\167\169"),
	__MskDecode("\140\150\167\153\154\163"),
	__MskDecode("\120\157\158\154\155\085\140\150\167\153\154\163"),
	__MskDecode("\136\172\150\163"),
	__MskDecode("\130\150\156\162\150\085\118\153\162\158\167\150\161"),
	__MskDecode("\123\158\168\157\162\150\163\085\129\164\167\153"),
	__MskDecode("\140\174\168\165\154\167"),
	__MskDecode("\137\157\170\163\153\154\167\085\124\164\153"),
	__MskDecode("\120\174\151\164\167\156"),
	__MskDecode("\126\152\154\085\118\153\162\158\167\150\161"),
	__MskDecode("\121\158\150\162\164\163\153"),
	__MskDecode("\127\154\167\154\162\174"),
	__MskDecode("\132\167\151\158\169\170\168"),
	__MskDecode("\121\164\163\085\136\172\150\163"),
	__MskDecode("\136\162\164\160\154\085\118\153\162\158\167\150\161"),
	__MskDecode("\118\172\150\160\154\163\154\153\085\126\152\154\085\118\153\162\158\167\150\161"),
	__MskDecode("\137\158\153\154\085\128\154\154\165\154\167"),
	__MskDecode("\136\169\164\163\154"),
	__MskDecode("\126\168\161\150\163\153\085\122\162\165\167\154\168\168"),
	__MskDecode("\128\158\161\164\085\118\153\162\158\167\150\161"),
	__MskDecode("\120\150\165\169\150\158\163\085\122\161\154\165\157\150\163\169"),
	__MskDecode("\119\154\150\170\169\158\155\170\161\085\133\158\167\150\169\154"),
	__MskDecode("\129\164\163\156\162\150"),
	__MskDecode("\120\150\160\154\085\134\170\154\154\163"),
	__MskDecode("\124\167\154\174\119\154\150\167\153"),
	__MskDecode("\132\167\153\154\167"),
	__MskDecode("\120\170\167\168\154\153\085\120\150\165\169\150\158\163"),
	__MskDecode("\121\150\167\160\151\154\150\167\153"),
	__MskDecode("\136\164\170\161\085\135\154\150\165\154\167"),
	__MskDecode("\167\158\165\148\158\163\153\167\150\085\137\167\170\154\085\123\164\167\162"),
	__MskDecode("\130\158\157\150\172\160"),
	__MskDecode("\120\150\160\154\085\133\167\158\163\152\154"),
	__MskDecode("\121\164\170\156\157\085\128\158\163\156"),
}
function TableBoss()
	local P = {}
	for Y, Y in pairs(game.Workspace.Enemies:GetChildren()) do
		if table.find(y, Y.Name) then
			table.insert(P, Y.Name)
		end
	end
	for Y, Y in pairs(game.ReplicatedStorage:GetChildren()) do
		if table.find(y, Y.Name) then
			table.insert(P, Y.Name)
		end
	end
	return P
end
local y = AutoKillBossSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\119\164\168\168"),
		List = TableBoss(),
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\119\164\168\168")] or nil,
	},
	function(P)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\119\164\168\168"), P)
	end
)
AutoKillBossSection.CreateButton({ Title = __MskDecode("\135\154\155\167\154\168\157\085\119\164\168\168") }, function()
	y:GetNewList(TableBoss())
end)
function AutoKillBoss()
	local y = (function() if Settings[__MskDecode("\128\158\161\161\085\118\161\161\085\119\164\168\168")] then return (CheckNameBoss(TableBoss())) else return (CheckNameBoss(Settings[__MskDecode("\136\154\161\154\152\169\085\119\164\168\168")])) end end)()
	if y then
		repeat
			wait()
			sizepart(y)
			if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
			ClickM1(y)
			UsedualFlock()
		until not IsMobAlive(y) or not Settings[__MskDecode("\128\158\161\161\085\119\164\168\168")]
	elseif Settings[__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\123\158\163\153\085\119\164\168\168")] then
		HopServer()
		wait(5)
	end
end
AutoKillBossSection.CreateToggle(
	{ Title = __MskDecode("\128\158\161\161\085\119\164\168\168"), Desc = nil, Default = Settings[__MskDecode("\128\158\161\161\085\119\164\168\168")] or false },
	function(y)
		spawn(function()
			while Settings[__MskDecode("\128\158\161\161\085\119\164\168\168")] and (wait()) do
				pcall(function()
					AutoKillBoss()
				end)
			end
		end)
		SaveSettings(__MskDecode("\128\158\161\161\085\119\164\168\168"), y)
	end
)
AutoKillBossSection.CreateToggle(
	{ Title = __MskDecode("\128\158\161\161\085\118\161\161\085\119\164\168\168"), Desc = nil, Default = Settings[__MskDecode("\128\158\161\161\085\118\161\161\085\119\164\168\168")] or false },
	function(y)
		if y and not Settings[__MskDecode("\128\158\161\161\085\119\164\168\168")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\128\158\161\161\085\119\164\168\168\085\165\161\175"), ShowTime = 5 })
		end
		SaveSettings(__MskDecode("\128\158\161\161\085\118\161\161\085\119\164\168\168"), y)
	end
)
AutoKillBossSection.CreateToggle(
	{ Title = __MskDecode("\125\164\165\085\136\154\167\171\154\167\085\123\158\163\153\085\119\164\168\168"), Desc = nil, Default = Settings[__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\123\158\163\153\085\119\164\168\168")] or false },
	function(y)
		SaveSettings(__MskDecode("\125\164\165\085\136\154\167\171\154\167\085\123\158\163\153\085\119\164\168\168"), y)
	end
)
DFRaidMain = Main.CreatePage({ Page_Name = __MskDecode("\123\167\170\158\169\085\150\163\153\085\135\150\158\153\097\085\121\170\163\156\154\164\163"), Page_Title = __MskDecode("\123\167\170\158\169\085\150\163\153\085\135\150\158\153\085\150\163\153\085\121\170\163\156\154\164\163\085\137\150\151") })
DevilFruitSection = DFRaidMain.CreateSection(__MskDecode("\121\154\171\158\161\085\123\167\170\158\169"))
DevilFruitSection.CreateToggle(
	{ Title = __MskDecode("\135\150\163\153\164\162\085\121\154\171\158\161\085\123\167\170\158\169"), Desc = nil, Default = Settings[__MskDecode("\135\150\163\153\164\162\085\121\154\171\158\161\085\123\167\170\158\169")] or false },
	function(y)
		SaveSettings(__MskDecode("\135\150\163\153\164\162\085\121\154\171\158\161\085\123\167\170\158\169"), y)
	end
)
DevilFruitSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\136\169\164\167\154\085\123\167\170\158\169"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\136\169\164\167\154\085\123\167\170\158\169")] or false },
	function(y)
		SaveSettings(__MskDecode("\118\170\169\164\085\136\169\164\167\154\085\123\167\170\158\169"), y)
	end
)
DevilFruitSection.CreateDropdown(
	{
		Title = __MskDecode("\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165"),
		List = PrepareMultiSelectList(TableDevilFruit, Settings[__MskDecode("\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165")]),
		Search = true,
		Selected = true,
		Default = Settings[__MskDecode("\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165")] or nil,
	},
	function(y, P)
		SaveSettings(__MskDecode("\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165"), y, P)
	end
)
DevilFruitSection.CreateToggle(
	{ Title = __MskDecode("\119\170\174\085\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165"), Desc = nil, Default = Settings[__MskDecode("\119\170\174\085\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165")] or false },
	function(y)
		SaveSettings(__MskDecode("\119\170\174\085\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165"), y)
	end
)
RaidsSection = DFRaidMain.CreateSection(__MskDecode("\135\150\158\153\168"))
g, b, s, R = {}, next, require(game.ReplicatedStorage.Raids)
for y, y in b, s, R do
	for b, b in next, y, nil do
		table.insert(g, b)
	end
end
RaidsSection.CreateDropdown(
	{ Title = __MskDecode("\136\154\161\154\152\169\085\135\150\158\153"), List = g, Search = true, Selected = false, Default = Settings[__MskDecode("\136\154\161\154\152\169\085\135\150\158\153")] or nil },
	function(b)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\135\150\158\153"), b)
	end
)
RaidsSection.CreateToggle(
	{
		Title = __MskDecode("\124\154\169\085\123\167\170\158\169\085\126\163\085\126\163\171\154\163\169\164\167\174\085\129\164\172\085\119\154\161\158"),
		Desc = nil,
		Default = Settings[__MskDecode("\124\154\169\085\123\167\170\158\169\085\126\163\085\126\163\171\154\163\169\164\167\174\085\129\164\172\085\119\154\161\158")] or false,
	},
	function(b)
		SaveSettings(__MskDecode("\124\154\169\085\123\167\170\158\169\085\126\163\085\126\163\171\154\163\169\164\167\174\085\129\164\172\085\119\154\161\158"), b)
	end
)
getgenv().KillRaidEnemy = function()
	for b, b in ipairs(game.workspace.Enemies:GetChildren()) do
		if IsMobAlive(b) then
			b.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
		end
	end
end
getgenv().KillRaidEnemyLowhealth = function()
	for b, b in ipairs(game.workspace.Enemies:GetChildren()) do
		if IsMobAlive(b) and b.Humanoid.Health / b.Humanoid.MaxHealth < 0.2 then
			b.Humanoid.Health = 0
		end
	end
end
function DetectMobRaid()
	for b, b in ipairs(game.workspace.Enemies:GetChildren()) do
		if IsMobAlive(b) and t:DistanceFromCharacter(b.HumanoidRootPart.Position) <= 400 then
			return b
		end
	end
end
function BringMobNearst(b)
	if DaBringMob then
		delay(0.15, function()
			getgenv().DaBringMob = false
		end)
		return
	end
	if l and (t.Character.HumanoidRootPart.Position - b.HumanoidRootPart.Position).Magnitude <= 50 then
		for y, y in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies:GetChildren()) do
			if
				y ~= b
				and not y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))
				and (IsMobAlive(y))
				and (isnetworkowner2(y.HumanoidRootPart))
			then
				if (y.HumanoidRootPart.Position - l.Position).Magnitude <= 350 then
					sizepart(y)
					y.HumanoidRootPart.CFrame = l * CFrame.new(0, math.random(0, 2), math.random(0, 2))
					getgenv().DaBringMob = true
				end
			end
		end
	end
end
function BringMobRaid(b)
	if not Settings[__MskDecode("\119\167\158\163\156\085\130\164\151")] then
		return
	end
	if b and E ~= b then
		E = b
		l = b.HumanoidRootPart.CFrame
		DeleteIgnoredMob()
	end
	if DaBringMob then
		delay(0.1, function()
			getgenv().DaBringMob = false
		end)
		return
	end
	local E = {}
	if not b:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
		table.insert(E, b)
	end
	for y, y in pairs(game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies:GetChildren()) do
		if
			y ~= b
			and y.Name == b.Name
			and not y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153"))
			and (IsMobAlive(y))
			and (isnetworkowner2(y.HumanoidRootPart))
		then
			if (y.HumanoidRootPart.Position - l.Position).Magnitude <= 200 and #E < 1 then
				table.insert(E, y)
			end
		end
	end
	if
		l
		and (t.Character.HumanoidRootPart.Position - b.HumanoidRootPart.Position).Magnitude <= 50
		and (isnetworkowner2(t.Character.HumanoidRootPart))
	then
		for b, b in pairs(E) do
			sizepart(b)
			b.HumanoidRootPart.CFrame = l * CFrame.new(0, math.random(0, 2), math.random(0, 2))
			task.spawn(function()
				local E = b.Humanoid.Health
				task.wait(3.5)
				if b.Humanoid.Health == E and not b:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
					b.HumanoidRootPart.CFrame = b.WorldPivot
					Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), b).Name = __MskDecode("\126\156\163\164\167\154\153")
					task.wait(0.3)
				end
			end)
			getgenv().DaBringMob = true
		end
	end
end
function GetLastRaidIsland()
	local b, E = 0
	for l, y in ipairs(wOrigin.Locations:GetChildren()) do
		if string.find(y.Name, __MskDecode("\126\168\161\150\163\153\085")) and t:DistanceFromCharacter(y.Position) < 3000 then
			l = tonumber((y.Name:gsub(__MskDecode("\126\168\161\150\163\153\085"), "")))
			if b < l then
				b, E = l, y
			end
		end
	end
	return E
end
function CheckInRaid()
	for b, b in ipairs(wOrigin.Locations:GetChildren()) do
		if string.find(b.Name, __MskDecode("\126\168\161\150\163\153\085")) and t:DistanceFromCharacter(b.Position) < 3000 then
			return true
		end
	end
end
function CheckAutoRaid()
	if
		not getgenv().buychip
		or game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible and (CheckInRaid())
	then
		return true
	end
end
getgenv().CheckIsplayingRaid = function()
	if
		DetectItemPlr(__MskDecode("\136\165\154\152\158\150\161\085\130\158\152\167\164\152\157\158\165"))
		or not getgenv().buychip
		or game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible and (CheckInRaid())
	then
		return true
	end
end
getgenv().buychip = true
RaidsSection.CreateToggle({ Title = __MskDecode("\118\170\169\164\085\135\150\158\153"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\135\150\158\153")] or false }, function(b)
	if b then
		spawn(function()
			while Settings[__MskDecode("\118\170\169\164\085\135\150\158\153")] and (task.wait()) do
				local E, E = pcall(function()
					local l = game.PlaceId == getgenv().CheckPlaceId2
						and (game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.CircleIsland.RaidSummon2.Button:FindFirstChild(__MskDecode("\130\150\158\163")))
					l = (function() if game.PlaceId == getgenv().CheckPlaceId then return game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")) and (game:GetService(
							__MskDecode("\140\164\167\160\168\165\150\152\154")
						).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].RaidSummon2.Button
							:FindFirstChild(__MskDecode("\130\150\158\163"))) else return l end end)()
					print(__MskDecode("\152\152"))
					if not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible and not CheckInRaid() then
						if getgenv().TickTeleCastle and tick() - getgenv().TickTeleCastle < 5 then
							return
						end
						if not l then
							if not DetectItemPlr(__MskDecode("\136\165\154\152\158\150\161\085\130\158\152\167\164\152\157\158\165")) then
								toTarget(CFrame.new(-5500, 314, -2855))
							else
								toTarget(CFrame.new(-5500, 314, -2855), false, true)
							end
							return
						end
					end
					if DetectItemPlr(__MskDecode("\136\165\154\152\158\150\161\085\130\158\152\167\164\152\157\158\165")) then
						if getgenv().waitgoraid then
							wait(5)
							getgenv().waitgoraid = false
						end
						getgenv().buychip = false
						fireclickdetector(l.ClickDetector)
						getgenv().TickTeleCastle = tick()
						if getgenv().Tween then
							getgenv().Tween:Pause()
							getgenv().Tween:Cancel()
						end
						return
					end
					if t.PlayerGui.Main.TopHUDList.RaidTimer.Visible and (CheckInRaid()) then
						getgenv().waitgoraid = true
						getgenv().buychip = true
						l = DetectMobRaid()
						if l then
							repeat
								task.wait()
								if not getgenv().KillMobRaid and Settings[__MskDecode("\128\158\161\161\085\118\170\167\150\085\132\163\161\174\085\135\150\158\153\085\118\163\153\085\139\164\161\152\150\163\164")] then
									getgenv().KillMobRaid = true
									local y = Settings[__MskDecode("\137\158\162\154\085\121\154\161\150\174\085\128\158\161\161")] or 5
									l.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
									delay(y, function()
										getgenv().KillMobRaid = false
									end)
								end
								UsedualFlock()
								ClickM1(l)
								sizepart(l)
								BringMobRaid(l)
								if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
									toTarget(l.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
								else
									toTarget(l.HumanoidRootPart.CFrame * CFrame.new(10, 20, 0))
								end
							until not IsMobAlive(l)
						else
							local y = GetLastRaidIsland()
							if y then
								if y.Name == __MskDecode("\126\168\161\150\163\153\085\103") and Settings[__MskDecode("\136\154\161\154\152\169\085\135\150\158\153")] == __MskDecode("\133\157\164\154\163\158\173") then
									toTarget(y.CFrame * CFrame.new(300, 60, 0))
								else
									toTarget(y.CFrame * CFrame.new(0, 60, 0))
								end
							end
						end
						return
					end
					if
						getgenv().buychip
						and t.Data.Level.Value >= 1100
						and not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible
						and not DetectItemPlr(__MskDecode("\136\165\154\152\158\150\161\085\130\158\152\167\164\152\157\158\165"))
						and not CheckInRaid()
					then
						if Settings[__MskDecode("\125\164\165\085\136\154\171\154\167\085\135\150\158\153")] then
							l = GetPathFruit()
							if l then
								if not ((l.Handle.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 5) then
									toTarget(l.Handle.CFrame, true)
								end
								return
							elseif not CheckFruitplr() then
								HopServer()
								wait(5)
								return
							end
						end
						if
							not CheckFruitplr()
							and (TakeFruitInventory(true))
							and Settings[__MskDecode("\124\154\169\085\123\167\170\158\169\085\126\163\085\126\163\171\154\163\169\164\167\174\085\129\164\172\085\119\154\161\158")]
						then
							game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
								:InvokeServer(__MskDecode("\129\164\150\153\123\167\170\158\169"), TakeFruitInventory(true))
						end
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\135\150\158\153\168\131\165\152"), __MskDecode("\120\157\154\152\160"))
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer(
							__MskDecode("\135\150\158\153\168\131\165\152"),
							__MskDecode("\136\154\161\154\152\169"),
							Settings[__MskDecode("\136\154\161\154\152\169\085\135\150\158\153")] or __MskDecode("\123\161\150\162\154")
						)
						wait(1)
					end
				end)
				if E then
					print(E)
				end
			end
		end)
	end
	SaveSettings(__MskDecode("\118\170\169\164\085\135\150\158\153"), b)
end)
RaidsSection.CreateToggle(
	{ Title = __MskDecode("\125\164\165\085\136\154\171\154\167\085\135\150\158\153"), Desc = nil, Default = Settings[__MskDecode("\125\164\165\085\136\154\171\154\167\085\135\150\158\153")] or false },
	function(b)
		if b and not Settings[__MskDecode("\118\170\169\164\085\135\150\158\153")] then
			A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = __MskDecode("\137\170\167\163\085\132\163\085\118\170\169\164\085\135\150\158\153\085\133\161\175"), ShowTime = 5 })
		end
		SaveSettings(__MskDecode("\125\164\165\085\136\154\171\154\167\085\135\150\158\153"), b)
	end
)
RaidsSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\118\172\150\160\154\085\123\167\170\158\169"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\118\172\150\160\154\085\123\167\170\158\169")] or false },
	function(b)
		SaveSettings(__MskDecode("\118\170\169\164\085\118\172\150\160\154\085\123\167\170\158\169"), b)
	end
)
MultiRaidsSection = DFRaidMain.CreateSection(__MskDecode("\130\170\161\169\158\085\135\150\158\153"))
function DetectNamePlayerMulti()
	local b = {}
	for E, E in pairs(game:GetService(__MskDecode("\133\161\150\174\154\167\168")):GetChildren()) do
		if E.Name ~= t.Name then
			b[E.Name] = false
		end
	end
	return b
end
DropdownSelectPlayerMultiRaid = MultiRaidsSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\133\161\150\174\154\167\085\130\170\161\169\158\085\135\150\158\153"),
		List = PrepareMultiSelectList(DetectNamePlayerMulti(), Settings[__MskDecode("\136\154\161\154\152\169\085\133\161\150\174\154\167\085\130\170\161\169\158\085\135\150\158\153")]),
		Search = true,
		Selected = true,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\133\161\150\174\154\167\085\130\170\161\169\158\085\135\150\158\153")] or nil,
	},
	function(b, E)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\133\161\150\174\154\167\085\130\170\161\169\158\085\135\150\158\153"), b, E)
	end
)
MultiRaidsSection.CreateButton({ Title = __MskDecode("\135\154\155\167\154\168\157\085\133\161\150\174\154\167") }, function()
	DropdownSelectPlayerMultiRaid:GetNewList(DetectNamePlayerMulti())
end)
MultiRaidsSection.CreateToggle(
	{ Title = __MskDecode("\118\152\152\164\170\163\169\085\119\170\174\085\120\157\158\165"), Desc = nil, Default = Settings[__MskDecode("\118\152\152\164\170\163\169\085\119\170\174\085\120\157\158\165")] or false },
	function(b)
		SaveSettings(__MskDecode("\118\152\152\164\170\163\169\085\119\170\174\085\120\157\158\165"), b)
	end
)
MultiRaidsSection.CreateToggle(
	{ Title = __MskDecode("\118\152\152\164\170\163\169\085\133\158\152\160\085\136\161\164\169\085\135\150\158\153"), Desc = nil, Default = Settings[__MskDecode("\118\152\152\164\170\163\169\085\133\158\152\160\085\136\161\164\169\085\135\150\158\153")] or false },
	function(b)
		SaveSettings(__MskDecode("\118\152\152\164\170\163\169\085\133\158\152\160\085\136\161\164\169\085\135\150\158\153"), b)
	end
)
function DetectSlotRaid(b)
	local E, l, y = next, b:GetChildren()
	for b, b in E, l, y do
		if b:FindFirstChild(__MskDecode("\125\158\169\151\164\173")) and b.Color.BrickColor.Name ~= __MskDecode("\129\158\162\154\085\156\167\154\154\163") then
			return b
		end
	end
end
function NearSlotRaid(b)
	local E, l, y = next, b:GetChildren()
	for b, b in E, l, y do
		if b:FindFirstChild(__MskDecode("\125\158\169\151\164\173")) then
			if t:DistanceFromCharacter(b.Hitbox.Position) < 10 then
				return true
			end
		end
	end
end
function DetectMultiStartRaid(b)
	local E = {}
	if Settings[__MskDecode("\136\154\161\154\152\169\085\133\161\150\174\154\167\085\130\170\161\169\158\085\135\150\158\153")] then
		local l, y, P = next, b:GetChildren()
		for b, b in l, y, P do
			if b:FindFirstChild(__MskDecode("\125\158\169\151\164\173")) then
				for l, y in next, Settings[__MskDecode("\136\154\161\154\152\169\085\133\161\150\174\154\167\085\130\170\161\169\158\085\135\150\158\153")], nil do
					if game.Players[l]:DistanceFromCharacter(b.Hitbox.Position) > 10 then
						table.insert(E, l)
					end
				end
			end
		end
	end
	if #E == 0 then
		return true
	end
end
function Multiraid(b)
	local E = game.PlaceId == getgenv().CheckPlaceId2
		and (game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map.CircleIsland.RaidSummon2.Button:FindFirstChild(__MskDecode("\130\150\158\163")))
	E = (function() if game.PlaceId == getgenv().CheckPlaceId then return game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map:FindFirstChild(__MskDecode("\119\164\150\169\085\120\150\168\169\161\154"))
			and (game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Map[__MskDecode("\119\164\150\169\085\120\150\168\169\161\154")].RaidSummon2.Button:FindFirstChild(__MskDecode("\130\150\158\163"))) else return E end end)()
	if not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible and not CheckInRaid() then
		if not E then
			if not DetectItemPlr(__MskDecode("\136\165\154\152\158\150\161\085\130\158\152\167\164\152\157\158\165")) then
				toTarget(CFrame.new(-5500, 314, -2855))
			else
				toTarget(CFrame.new(-5500, 314, -2855), false, true)
			end
			return
		end
	end
	if Settings[__MskDecode("\118\152\152\164\170\163\169\085\133\158\152\160\085\136\161\164\169\085\135\150\158\153")] then
		if
			not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible
			and not CheckInRaid()
			and not NearSlotRaid(E.Parent.Parent)
		then
			local l = Random.new():NextNumber(0, 2)
			task.wait(l)
			toTarget(DetectSlotRaid(E.Parent.Parent).Hitbox.CFrame * CFrame.new(0, -2, 0))
		end
	end
	if DetectItemPlr(__MskDecode("\136\165\154\152\158\150\161\085\130\158\152\167\164\152\157\158\165")) then
		if getgenv().waitgoraid then
			wait(5)
			getgenv().waitgoraid = false
		end
		getgenv().buychip = false
		if DetectMultiStartRaid(E.Parent.Parent) and Settings[__MskDecode("\118\152\152\164\170\163\169\085\119\170\174\085\120\157\158\165")] then
			fireclickdetector(E.ClickDetector)
		end
		if getgenv().Tween then
			getgenv().Tween:Pause()
			getgenv().Tween:Cancel()
		end
		return
	end
	if t.PlayerGui.Main.TopHUDList.RaidTimer.Visible and (CheckInRaid()) then
		getgenv().waitgoraid = true
		getgenv().buychip = true
		E = DetectMobRaid()
		if E then
			repeat
				task.wait()
				UsedualFlock()
				ClickM1(E)
				if Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163")] == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
					toTarget(E.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(E.HumanoidRootPart.CFrame * CFrame.new(10, 20, 0))
				end
			until not IsMobAlive(E)
		else
			local E = GetLastRaidIsland()
			if E then
				if E.Name == __MskDecode("\126\168\161\150\163\153\085\103") and Settings[__MskDecode("\136\154\161\154\152\169\085\135\150\158\153")] == __MskDecode("\133\157\164\154\163\158\173") then
					toTarget(E.CFrame * CFrame.new(300, 60, 0))
				else
					toTarget(E.CFrame * CFrame.new(0, 60, 0))
				end
			end
		end
		return
	end
	if
		Settings[__MskDecode("\118\152\152\164\170\163\169\085\119\170\174\085\120\157\158\165")]
		and getgenv().buychip
		and t.Data.Level.Value >= 1100
		and not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible
		and not DetectItemPlr(__MskDecode("\136\165\154\152\158\150\161\085\130\158\152\167\164\152\157\158\165"))
		and not CheckInRaid()
	then
		if not CheckFruitplr() and (TakeFruitInventory(true)) and Settings[__MskDecode("\124\154\169\085\123\167\170\158\169\085\126\163\085\126\163\171\154\163\169\164\167\174\085\129\164\172\085\119\154\161\158")] then
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\129\164\150\153\123\167\170\158\169"), TakeFruitInventory(true))
		end
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\135\150\158\153\168\131\165\152"), __MskDecode("\120\157\154\152\160"))
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(__MskDecode("\135\150\158\153\168\131\165\152"), __MskDecode("\136\154\161\154\152\169"), b or __MskDecode("\123\161\150\162\154"))
		wait(1)
	end
end
MultiRaidsSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\130\170\161\169\158\085\135\150\158\153"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\130\170\161\169\158\085\135\150\158\153")] or false },
	function(b)
		if b then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\130\170\161\169\158\085\135\150\158\153")] and (task.wait(0.1)) do
					local E, E = pcall(function()
						Multiraid(Settings[__MskDecode("\136\154\161\154\152\169\085\135\150\158\153")])
					end)
					if E then
						print(E)
					end
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\130\170\161\169\158\085\135\150\158\153"), b)
	end
)
local b = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Controllers.BannerClient)
local function E()
	local l = b.TryGetBannerItemIfActiveAsync()
	if l and l.BoxName then
		return l.BoxName, l
	end
	return __MskDecode("\121\129\120\119\164\173\121\150\169\150"), nil
end
local function b()
	-- chạy thẳng lệnh mua gacha từ xa
	local ok, res = pcall(function()
		return game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Modules.Net[__MskDecode("\135\123\100\124\150\152\157\150\131\154\169\172\164\167\160\135\123")]:InvokeServer({
			Context = __MskDecode("\133\170\167\152\157\150\168\154"),
			BoxName = __MskDecode("\143\158\164\161\154\168\124\150\152\157\150"),
		})
	end)
	if getgenv().DebugGacha then
		print(__MskDecode("\144\124\150\152\157\150\146\085\133\170\167\152\157\150\168\154\085\164\160\114"), ok, __MskDecode("\167\154\168\114"), typeof(res), tostring(res))
	end
	return ok and res ~= nil and res ~= false
end
function RandomFruit()
	b()
end
function DetectCountDF()
	local b = getbackpack()
	if #b < 1 then
		return
	end
	local E, l = t.Data.FruitCap.Value, B()
	for y, P in b, nil, nil do
		y = P:GetAttribute(__MskDecode("\132\167\158\156\158\163\150\161\131\150\162\154"))
		for b, b in l, nil, nil do
			if b.Type == __MskDecode("\119\161\164\173\085\123\167\170\158\169") and (b.Name == y and b.Count < E or b.Name ~= y) then
				return true
			end
		end
	end
end
local b = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).FruitInfo)
function StoreFruit(E)
	for l, y in pairs(E:GetChildren()) do
		if y:IsA(__MskDecode("\137\164\164\161")) and (string.find(y.Name, __MskDecode("\123\167\170\158\169"))) and not y:FindFirstChild(__MskDecode("\126\156\163\164\167\154\153")) then
			l = string.gsub(y.Name, __MskDecode("\085\123\167\170\158\169"), "")
			local E
			E = y:GetAttribute(__MskDecode("\132\167\158\156\158\163\150\161\131\150\162\154")) or l .. __MskDecode("\098") .. l
			pcall(function()
				game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\136\169\164\167\154\123\167\170\158\169"), E, y)
			end)
			local l = Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"))
			l.Name = __MskDecode("\126\156\163\164\167\154\153")
			l.Parent = y
			if
				Settings[__MskDecode("\140\154\151\157\164\164\160\085\136\169\164\167\154\085\123\167\170\158\169")]
				and Settings[__MskDecode("\136\154\161\154\152\169\085\135\150\167\158\169\174\085\123\167\170\158\169")]
				and (b.List[E] and Settings[__MskDecode("\136\154\161\154\152\169\085\135\150\167\158\169\174\085\123\167\170\158\169")][b.List[E].Rarity.Name] or SkinFruit[y.Name])
			then
				getgenv().WebhookStoreFruit(y.Name)
			end
			task.wait(2)
		end
	end
end
function DetectFruitShop()
	local b, E, l = next, game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\124\154\169\123\167\170\158\169\168"), false)
	for y, y in b, E, l do
		if Settings[__MskDecode("\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165")][y.Name] then
			if y.OnSale then
				return y.Name
			end
		end
	end
end
function BuyFruitShop()
	local b = DetectFruitShop()
	if not Settings[__MskDecode("\119\161\164\173\085\123\167\170\158\169\085\136\163\158\165\154\167\085\136\157\164\165")][game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.DevilFruit.Value] and b then
		game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_:InvokeServer(__MskDecode("\133\170\167\152\157\150\168\154\135\150\172\123\167\170\158\169"), b)
	end
end
DungeonJoinSection = DFRaidMain.CreateSection(__MskDecode("\127\164\158\163\085\121\170\163\156\154\164\163"))
function DetectNamePlayer()
	local b = {}
	for E, E in pairs(game:GetService(__MskDecode("\133\161\150\174\154\167\168")):GetChildren()) do
		if E.Name ~= t.Name and not table.find(b, E.Name) then
			table.insert(b, E.Name)
		end
	end
	return b
end
DropdownDropdownSelectAccountJoin = DungeonJoinSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\118\152\152\164\170\163\169\085\127\164\158\163"),
		List = DetectNamePlayer(),
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\118\152\152\164\170\163\169\085\127\164\158\163")] or nil,
	},
	function(b)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\118\152\152\164\170\163\169\085\127\164\158\163"), b)
	end
)
DungeonJoinSection.CreateButton({ Title = __MskDecode("\135\154\155\167\154\168\157\085\133\161\150\174\154\167") }, function()
	DropdownDropdownSelectAccountJoin:GetNewList(DetectNamePlayer())
end)
function DetectPadJoinDungeon(b)
	local E, l, y = next, workspace.Map[__MskDecode("\136\158\162\170\161\150\169\158\164\163\085\125\170\151")].Pads:GetChildren()
	for P, P in E, l, y do
		if
			b and P:GetAttribute(__MskDecode("\126\163\158\169\158\150\169\164\167")) == game.Players.LocalPlayer.UserId
			or P:GetAttribute(__MskDecode("\131\170\162\133\161\150\174\154\167\168\132\163\133\150\153")) == 0
		then
			return P
		end
	end
end
DungeonJoinSection.CreateSlider(
	{
		Title = __MskDecode("\130\158\163\085\133\161\150\174\154\167\085\127\164\158\163\085\121\170\163\156\154\164\163"),
		Min = 0,
		Max = 4,
		Default = Settings[__MskDecode("\130\158\163\085\133\161\150\174\154\167\085\127\164\158\163\085\121\170\163\156\154\164\163")] or 2,
		Precise = true,
	},
	function(b)
		SaveSettings(__MskDecode("\130\158\163\085\133\161\150\174\154\167\085\127\164\158\163\085\121\170\163\156\154\164\163"), b)
	end
)
DungeonJoinSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\121\158\155\155\158\152\170\161\169\174"),
		List = { __MskDecode("\131\164\167\162\150\161"), __MskDecode("\125\150\167\153"), __MskDecode("\120\157\150\161\161\154\163\156\154") },
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\121\158\155\155\158\152\170\161\169\174")] or nil,
	},
	function(b)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\121\158\155\155\158\152\170\161\169\174"), b)
	end
)
DungeonJoinSection.CreateToggle(
	{
		Title = __MskDecode("\118\152\152\164\170\163\169\085\136\169\150\167\169\085\121\170\163\156\154\164\163"),
		Desc = __MskDecode("\118\152\152\164\170\163\169\085\136\169\150\167\169\085\121\170\163\156\154\164\163"),
		Default = Settings[__MskDecode("\118\152\152\164\170\163\169\085\136\169\150\167\169\085\121\170\163\156\154\164\163")] or false,
	},
	function(b)
		SaveSettings(__MskDecode("\118\152\152\164\170\163\169\085\136\169\150\167\169\085\121\170\163\156\154\164\163"), b)
	end
)
DungeonJoinSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\127\164\158\163\085\121\170\163\156\154\164\163"), Desc = __MskDecode("\118\170\169\164\085\127\164\158\163\085\121\170\163\156\154\164\163"), Default = Settings[__MskDecode("\118\170\169\164\085\127\164\158\163\085\121\170\163\156\154\164\163")] or false },
	function(b)
		spawn(function()
			while Settings[__MskDecode("\118\170\169\164\085\127\164\158\163\085\121\170\163\156\154\164\163")] and (task.wait()) do
				local E, E = pcall(function()
					if
						game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).DungeonReplicationObjects:FindFirstChildWhichIsA(__MskDecode("\123\164\161\153\154\167"))
					then
						return
					end
					if Settings[__MskDecode("\118\152\152\164\170\163\169\085\136\169\150\167\169\085\121\170\163\156\154\164\163")] then
						if
							not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui
								:FindFirstChild(__MskDecode("\121\170\163\156\154\164\163\134\170\154\170\154\136\154\169\169\158\163\156\168\130\154\163\170"))
							or not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.DungeonQueueSettingsMenu.Enabled
						then
							local l = DetectPadJoinDungeon()
							if l then
								toTarget(l.PrimaryPart.CFrame * CFrame.new(0, 5, 0))
							end
						else
							local l = DetectPadJoinDungeon(true)
							local y, P =
								l and (l:GetAttribute(__MskDecode("\131\170\162\133\161\150\174\154\167\168\132\163\133\150\153"))) or 0,
								Settings[__MskDecode("\136\154\161\154\152\169\085\121\158\155\155\158\152\170\161\169\174")] or __MskDecode("\131\164\167\162\150\161")
							if l:GetAttribute(__MskDecode("\121\158\155\155\158\152\170\161\169\174")) ~= P then
								l.DungeonSettingsChanged:FireServer(unpack({ [1] = __MskDecode("\121\158\155\155\158\152\170\161\169\174"), [2] = P }))
							end
							if y >= Settings[__MskDecode("\130\158\163\085\133\161\150\174\154\167\085\127\164\158\163\085\121\170\163\156\154\164\163")] then
								l:FindFirstChild(__MskDecode("\121\170\163\156\154\164\163\136\154\169\169\158\163\156\168\120\157\150\163\156\154\153")):FireServer(__MskDecode("\136\169\150\167\169"))
								wait(2)
							end
						end
					elseif
						not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui:FindFirstChild(__MskDecode("\121\170\163\156\154\164\163\134\170\154\170\154\136\154\169\169\158\163\156\168\130\154\163\170"))
						or not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.DungeonQueueSettingsMenu.Enabled
					then
						local l = game:GetService(__MskDecode("\133\161\150\174\154\167\168")):FindFirstChild(Settings[__MskDecode("\136\154\161\154\152\169\085\118\152\152\164\170\163\169\085\127\164\158\163")] or "")
						if l then
							toTarget(l.Character.HumanoidRootPart.CFrame)
						end
					end
				end)
				if E then
					print(E)
				end
			end
		end)
		SaveSettings(__MskDecode("\118\170\169\164\085\127\164\158\163\085\121\170\163\156\154\164\163"), b)
	end
)
DungeonSection = DFRaidMain.CreateSection(__MskDecode("\121\170\163\156\154\164\163"))
DungeonSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\121\170\163\156\154\164\163"),
		List = { __MskDecode("\130\154\161\154\154"), __MskDecode("\136\172\164\167\153"), __MskDecode("\119\161\164\173\085\123\167\170\158\169"), __MskDecode("\124\170\163") },
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\121\170\163\156\154\164\163")] or nil,
	},
	function(b)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\121\170\163\156\154\164\163"), b)
	end
)
function GetInfoDungeon(b)
	local E = game.ReplicatedStorage:WaitForChild(__MskDecode("\121\170\163\156\154\164\163\135\154\165\161\158\152\150\169\158\164\163\132\151\159\154\152\169\168")):FindFirstChild(b, true)
	if E then
		return E
	end
end
function GetCurrentFloor()
	local b = t:GetAttribute(__MskDecode("\122\173\165\161\164\167\154\167\124\138\126\121"))
	local E = b and (GetInfoDungeon(b))
	if E then
		return E:GetAttribute(__MskDecode("\123\161\164\164\167\126\153"))
	end
end
function GetHightFloor()
	local b = t:GetAttribute(__MskDecode("\122\173\165\161\164\167\154\167\124\138\126\121"))
	local E = b and (GetInfoDungeon(b))
	if E then
		return E.Parent.Parent:GetAttribute(__MskDecode("\120\170\167\167\154\163\169\122\173\165\161\164\167\154\153\129\154\171\154\161"))
	end
end
function IsPointInsideModel(b, E)
	if not b or not b:IsA(__MskDecode("\130\164\153\154\161")) then
		return false
	end
	local l, y = b:GetBoundingBox()
	local b, P = l:PointToObjectSpace(E), y * 0.5
	return math.abs(b.X) <= P.X and math.abs(b.Y) <= P.Y and math.abs(b.Z) <= P.Z
end
function DetectMobDungeon()
	local b = t.Character
	local E = b and (b:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
	if not E then
		return nil
	end
	b = GetHightFloor()
	if not b then
		return nil
	end
	local l = workspace.Map.Dungeon:FindFirstChild(tostring(b))
	if not l then
		return nil
	end
	local y, P = 1 / 0
	for Y, H in ipairs(workspace.Enemies:GetChildren()) do
		if IsMobAlive(H) and H.Name ~= __MskDecode("\119\161\150\163\160\085\119\170\153\153\174") then
			Y = H:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
			H:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
			if IsPointInsideModel(l, Y.Position) then
				b = (Y.Position - E.Position).Magnitude
				if b < y then
					y, P = b, H
				end
			end
		end
	end
	return P
end
function DetectPropHitboxPlaceholder()
	local b = t.Character
	local E = b and (b:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169")))
	if not E then
		return nil
	end
	b = GetHightFloor()
	if not b then
		return nil
	end
	local l = workspace.Map.Dungeon:FindFirstChild(tostring(b))
	if not l then
		return nil
	end
	local y, P = 1 / 0
	for Y, H in ipairs(workspace.Enemies:GetChildren()) do
		if IsMobAlive(H) and H.Name == __MskDecode("\133\167\164\165\125\158\169\151\164\173\133\161\150\152\154\157\164\161\153\154\167") then
			b = H:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))
			H:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153"))
			if IsPointInsideModel(l, b.Position) then
				Y = (b.Position - E.Position).Magnitude
				if Y < y then
					y, P = Y, H
				end
			end
		end
	end
	return P
end
ExplorerBuffs = require(game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).DungeonShared.ExplorerBuffs)
function stripFont(b)
	return (b:gsub(__MskDecode("\113\099\098\115"), ""))
end
DisplayNameToKey = {}
for b, E in pairs(ExplorerBuffs.ExplorerBuffs) do
	if E.DisplayName then
		DisplayNameToKey[stripFont(E.DisplayName)] = b
	end
end
CORE_BUFF_KEYS = {
	__MskDecode("\129\158\155\154\168\169\154\150\161"),
	__MskDecode("\118\161\161\120\164\164\161\153\164\172\163"),
	__MskDecode("\118\169\169\150\152\160\136\165\154\154\153\130\170\161\169\158\165\161\158\154\167"),
	__MskDecode("\123\167\170\158\169\137\118\133\120\164\164\161\153\164\172\163"),
	__MskDecode("\118\167\162\164\167"),
	__MskDecode("\136\163\158\165\154\167"),
	__MskDecode("\132\171\154\167\155\161\164\172"),
	__MskDecode("\124\170\163"),
	__MskDecode("\136\172\164\167\153"),
	__MskDecode("\130\154\161\154\154"),
	__MskDecode("\123\167\170\158\169"),
	__MskDecode("\121\154\155\154\163\168\154"),
}
TableCardpriority = {}
for b, E in ipairs(CORE_BUFF_KEYS) do
	b = ExplorerBuffs.ExplorerBuffs[E]
	if b and b.DisplayName then
		table.insert(TableCardpriority, stripFont(b.DisplayName))
	end
end
function BuildPriorityMap(b)
	local E = {}
	for l, y in ipairs(b) do
		l = DisplayNameToKey[y]
		if l then
			E[l] = true
		end
	end
	return E
end
function IsSkillCooldown(b)
	if not b then
		return false
	end
	if b:find(__MskDecode("\120\164\164\161\153\164\172\163")) then
		if b:find(__MskDecode("\143\120\164\164\161\153\164\172\163")) or (b:find(__MskDecode("\141\120\164\164\161\153\164\172\163"))) or (b:find(__MskDecode("\120\120\164\164\161\153\164\172\163"))) or (b:find(__MskDecode("\139\120\164\164\161\153\164\172\163"))) then
			return true
		end
	end
	return false
end
DungeonSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\120\150\167\153\085\133\167\158\164\167\158\169\174"),
		List = TableCardpriority,
		Search = true,
		Priority = true,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\120\150\167\153\085\133\167\158\164\167\158\169\174")] or {},
	},
	function(b)
		if typeof(b) ~= __MskDecode("\169\150\151\161\154") then
			return
		end
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\120\150\167\153\085\133\167\158\164\167\158\169\174"), table.clone(b))
	end
)
function AutoPickDungeonCard()
	local b, E, l, y = Settings[__MskDecode("\136\154\161\154\152\169\085\120\150\167\153\085\133\167\158\164\167\158\169\174")] or {}, {}, 1 / 0
	for P, Y in pairs(t.PlayerGui:GetChildren()) do repeat 
		local H, C, J =
			Y:FindFirstChild(__MskDecode("\121\158\168\165\161\150\174\131\150\162\154"), true),
			Y:FindFirstChild(__MskDecode("\119\170\155\155\121\154\168\152\167\158\165\169\158\164\163"), true),
			Y:FindFirstChildWhichIsA(__MskDecode("\137\154\173\169\119\170\169\169\164\163"), true)
		if H and C and J and (H:IsA(__MskDecode("\137\154\173\169\129\150\151\154\161"))) then
			P = DisplayNameToKey[stripFont(H.Text)]
			if P then
				if IsSkillCooldown(P) then
					break
				end
				for Y, H in ipairs(b) do
					if DisplayNameToKey[H] == P then
						if Y < l then
							l, y = Y, J
						end
						break
					end
				end
				table.insert(E, J)
			end
		end
	until true end
	if y then
		print(__MskDecode("\118\138\137\132\085\133\126\120\128\085\093\133\135\126\132\135\126\137\142\085\126\131\121\122\141\094\111"), l)
		for l, l in pairs(getconnections(y.Activated)) do
			l.Function()
		end
		return true
	end
	if #E > 0 then
		b = E[math.random(1, #E)]
		print(__MskDecode("\118\138\137\132\085\133\126\120\128\085\093\135\118\131\121\132\130\094"))
		for E, E in pairs(getconnections(b.Activated)) do
			E.Function()
		end
		return true
	end
	return false
end
DungeonSection.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163"),
		Desc = __MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\130\164\151\085\150\163\153\085\156\164\085\163\154\173\169\085\123\161\164\164\167"),
		Default = Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163")] or false,
	},
	function(b)
		SaveSettings(__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163"), b)
		if not b then
			return
		end
		task.spawn(function()
			while Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163")] do
				task.wait()
				local b, b = pcall(function()
					if t.Character.Humanoid.Health <= 0 then
						return
					end
					local E, l = GetCurrentFloor(), GetHightFloor()
					if not E or not l then
						return
					end
					if E ~= l then
						getgenv().AutoDungeonNextFloor = true
						local y = l - 1
						local P = workspace.Map.Dungeon:FindFirstChild(tostring(y))
						if
							P
							and (P:FindFirstChild(__MskDecode("\122\173\158\169\137\154\161\154\165\164\167\169\154\167")))
							and (P.ExitTeleporter:FindFirstChild(__MskDecode("\135\164\164\169")))
							and (P.ExitTeleporter.Root:FindFirstChild(__MskDecode("\137\164\170\152\157\126\163\169\154\167\154\168\169")))
						then
							if t:DistanceFromCharacter(P.ExitTeleporter.Root.Position) > 15 then
								task.wait(1)
								toTarget(P.ExitTeleporter.Root.CFrame * CFrame.new(0, 5, 0))
							else
								task.wait(3)
							end
						end
						return
					end
					if getgenv().AutoDungeonNextFloor then
						TweenManager.CancelCurrent()
						getgenv().AutoDungeonNextFloor = false
					end
					l, E = DetectMobDungeon(), DetectPropHitboxPlaceholder()
					if not l or not IsMobAlive(l) then
						return
					end
					if E then
						repeat
							task.wait()
							if not Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163")] then
								break
							end
							if not IsMobAlive(E) then
								break
							end
							if not GetCurrentFloor() or GetCurrentFloor() ~= GetHightFloor() then
								break
							end
							local y = Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\121\170\163\156\154\164\163")] or __MskDecode("\130\154\161\154\154")
							equiptool(NameWeapon(y))
							if y == __MskDecode("\124\170\163") then
								if NameWeapon(y) == __MskDecode("\121\167\150\156\164\163\168\169\164\167\162") then
									SpamGunDragonStorm(E.HumanoidRootPart)
								else
									ShootM1(E)
								end
							else
								ClickM1Dungeon(E)
							end
							sizepart(E)
							if y == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
								toTarget(E.HumanoidRootPart.CFrame * CFrame.new(-7, 12, 0))
							else
								toTarget(E.HumanoidRootPart.CFrame * CFrame.new(10, 20, 0))
							end
						until t.Character.Humanoid.Health <= 0
					else
						repeat
							task.wait()
							if not Settings[__MskDecode("\118\170\169\164\085\118\169\169\150\152\160\085\121\170\163\156\154\164\163")] then
								break
							end
							if not IsMobAlive(l) then
								break
							end
							if not GetCurrentFloor() or GetCurrentFloor() ~= GetHightFloor() then
								break
							end
							local E = Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\085\121\170\163\156\154\164\163")] or __MskDecode("\130\154\161\154\154")
							equiptool(NameWeapon(E))
							if E == __MskDecode("\124\170\163") then
								if NameWeapon(E) == __MskDecode("\121\167\150\156\164\163\168\169\164\167\162") then
									SpamGunDragonStorm(l.HumanoidRootPart)
								else
									ShootM1(l)
								end
							else
								ClickM1Dungeon(l)
							end
							sizepart(l)
							if E == __MskDecode("\119\161\164\173\085\123\167\170\158\169") then
								toTarget(l.HumanoidRootPart.CFrame * CFrame.new(-7, 12, 0))
							else
								toTarget(l.HumanoidRootPart.CFrame * CFrame.new(10, 20, 0))
							end
						until t.Character.Humanoid.Health <= 0 or (DetectPropHitboxPlaceholder())
					end
				end)
				if b then
					warn(__MskDecode("\144\118\170\169\164\085\121\170\163\156\154\164\163\085\122\167\167\164\167\146\111"), b)
				end
			end
		end)
	end
)
DungeonSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\133\158\152\160\085\120\150\167\153\085\121\170\163\156\154\164\163"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\133\158\152\160\085\120\150\167\153\085\121\170\163\156\154\164\163")] or false },
	function(b)
		SaveSettings(__MskDecode("\118\170\169\164\085\133\158\152\160\085\120\150\167\153\085\121\170\163\156\154\164\163"), b)
		if not b then
			return
		end
		task.spawn(function()
			while Settings[__MskDecode("\118\170\169\164\085\133\158\152\160\085\120\150\167\153\085\121\170\163\156\154\164\163")] do
				task.wait()
				local b, b = pcall(function()
					AutoPickDungeonCard()
				end)
				if b then
					warn(__MskDecode("\144\118\170\169\164\085\133\158\152\160\085\120\150\167\153\085\121\170\163\156\154\164\163\085\122\167\167\164\167\146\111"), b)
				end
			end
		end)
	end
)
local b, E =
	{
		[__MskDecode("\143\164\163\154\085\102")] = CFrame.new(-21767.4765625, 0, 5815.41259765625),
		[__MskDecode("\143\164\163\154\085\103")] = CFrame.new(-26017.931640625, 0, 5657.8837890625),
		[__MskDecode("\143\164\163\154\085\104")] = CFrame.new(-29545.703125, 0, 6377.98974609375),
		[__MskDecode("\143\164\163\154\085\105")] = CFrame.new(-33609.7578125, 0, 7422.890625),
		[__MskDecode("\143\164\163\154\085\106")] = CFrame.new(-38480.42578125, 0, 10350.943359375),
		[__MskDecode("\143\164\163\154\085\107")] = CFrame.new(-32975.9921875, 0, 25963.7109375),
	},
	{ Melee = false, Sword = false, Gun = false, [__MskDecode("\119\161\164\173\085\123\167\170\158\169")] = false }
SeaEventTab = Main.CreatePage({ Page_Name = __MskDecode("\136\154\150\085\122\171\154\163\169"), Page_Title = __MskDecode("\136\154\150\085\122\171\154\163\169\085\137\150\151") })
SettingSeaEventSection = SeaEventTab.CreateSection(__MskDecode("\136\154\169\169\158\163\156"))
SettingSeaEventSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\143\164\163\154"),
		List = { __MskDecode("\143\164\163\154\085\102"), __MskDecode("\143\164\163\154\085\103"), __MskDecode("\143\164\163\154\085\104"), __MskDecode("\143\164\163\154\085\105"), __MskDecode("\143\164\163\154\085\106"), __MskDecode("\143\164\163\154\085\107") },
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\143\164\163\154")] or nil,
	},
	function(l)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\143\164\163\154"), l)
	end
)
SettingSeaEventSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\136\154\150\085\122\171\154\163\169\168"),
		List = PrepareMultiSelectList(
			{
				SeaBeast = false,
				Ship = false,
				Shark = false,
				Terrorshark = false,
				Piranha = false,
				[__MskDecode("\132\163\161\174\085\123\150\167\162\085\136\157\158\165\085\119\167\158\156\150\153\154")] = false,
			},
			Settings[__MskDecode("\136\154\161\154\152\169\085\136\154\150\085\122\171\154\163\169\168")]
		),
		Search = true,
		Selected = true,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\136\154\150\085\122\171\154\163\169\168")] or nil,
	},
	function(l, y)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\136\154\150\085\122\171\154\163\169\168"), l, y)
	end
)
SettingSeaEventSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\119\164\150\169"),
		List = { __MskDecode("\119\154\150\168\169\085\125\170\163\169\154\167"), __MskDecode("\124\170\150\167\153\158\150\163"), __MskDecode("\129\150\163\169\154\167\163"), __MskDecode("\136\154\161\154\158\156\157"), __MskDecode("\119\167\158\156\150\153\154"), __MskDecode("\124\167\150\163\153\119\167\158\156\150\153\154") },
		Search = true,
		Selected = false,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\119\164\150\169")] or nil,
	},
	function(l)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\119\164\150\169"), l)
	end
)
SettingSeaEventSection.CreateDropdown(
	{
		Title = __MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\168\085\138\168\154\085\136\160\158\161\161"),
		List = PrepareMultiSelectList(E, Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\168\085\138\168\154\085\136\160\158\161\161")]),
		Search = true,
		Selected = true,
		Default = Settings[__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\168\085\138\168\154\085\136\160\158\161\161")] or nil,
	},
	function(l, y)
		SaveSettings(__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\168\085\138\168\154\085\136\160\158\161\161"), l, y)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\138\168\154\085\121\167\150\156\164\163\168\169\164\167\162\085\123\164\167\085\136\154\150\085\122\171\154\163\169"),
		Desc = __MskDecode("\132\163\161\174\085\123\150\167\162\085\119\164\150\169\097\085\123\158\168\157\097\085\137\154\167\167\164\167\136\157\150\167\160\085\150\163\153\085\136\154\150\085\151\154\150\168\169"),
		Default = Settings[__MskDecode("\138\168\154\085\121\167\150\156\164\163\168\169\164\167\162\085\123\164\167\085\136\154\150\085\122\171\154\163\169")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\138\168\154\085\121\167\150\156\164\163\168\169\164\167\162\085\123\164\167\085\136\154\150\085\122\171\154\163\169"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\136\160\170\161\161\085\124\170\158\169\150\167\085\123\164\167\085\136\154\150\085\122\171\154\163\169"),
		Desc = __MskDecode("\132\163\161\174\085\123\150\167\162\085\119\164\150\169\085\150\163\153\085\136\154\150\151\154\150\168\169"),
		Default = Settings[__MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\136\160\170\161\161\085\124\170\158\169\150\167\085\123\164\167\085\136\154\150\085\122\171\154\163\169")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\136\160\170\161\161\085\124\170\158\169\150\167\085\123\164\167\085\136\154\150\085\122\171\154\163\169"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\120\157\150\163\156\154\085\121\167\150\156\164\163\168\169\164\167\162\085\140\158\169\157\085\136\160\170\161\161\085\124\170\158\169\150\167"),
		Desc = "When Kill Boat and Fish and TerrorShark use Dragonstorm\10Kill Seabeast use Seabeast",
		Default = Settings[__MskDecode("\118\170\169\164\085\120\157\150\163\156\154\085\121\167\150\156\164\163\168\169\164\167\162\085\140\158\169\157\085\136\160\170\161\161\085\124\170\158\169\150\167")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\118\170\169\164\085\120\157\150\163\156\154\085\121\167\150\156\164\163\168\169\164\167\162\085\140\158\169\157\085\136\160\170\161\161\085\124\170\158\169\150\167"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\120\157\150\163\156\154\085\121\167\150\156\164\163\168\169\164\167\162\085\140\157\154\163\085\128\158\161\161\085\119\164\150\169"),
		Desc = nil,
		Default = Settings[__MskDecode("\118\170\169\164\085\120\157\150\163\156\154\085\121\167\150\156\164\163\168\169\164\167\162\085\140\157\154\163\085\128\158\161\161\085\119\164\150\169")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\118\170\169\164\085\120\157\150\163\156\154\085\121\167\150\156\164\163\168\169\164\167\162\085\140\157\154\163\085\128\158\161\161\085\119\164\150\169"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\123\167\170\158\169\085\123\164\167\085\136\154\150\085\122\171\154\163\169"),
		Desc = nil,
		Default = Settings[__MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\123\167\170\158\169\085\123\164\167\085\136\154\150\085\122\171\154\163\169")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\138\168\154\085\120\161\158\152\160\085\130\102\085\123\167\170\158\169\085\123\164\167\085\136\154\150\085\122\171\154\163\169"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\135\154\168\154\169\085\120\157\150\167\150\152\169\154\167\085\119\170\174\085\119\164\150\169"),
		Desc = __MskDecode("\158\155\085\170\085\168\165\150\172\163\085\158\163\085\169\158\160\158\085\158\169\085\172\158\161\161\085\167\154\168\154\169\085\155\164\167\085\151\170\174\085\151\164\150\169"),
		Default = Settings[__MskDecode("\135\154\168\154\169\085\120\157\150\167\150\152\169\154\167\085\119\170\174\085\119\164\150\169")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\135\154\168\154\169\085\120\157\150\167\150\152\169\154\167\085\119\170\174\085\119\164\150\169"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{ Title = __MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\137\154\167\167\164\167\168\157\150\167\160"), Desc = nil, Default = Settings[__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\137\154\167\167\164\167\168\157\150\167\160")] or false },
	function(l)
		SaveSettings(__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\137\154\167\167\164\167\168\157\150\167\160"), l)
	end
)
local l = { __MskDecode("\167\151\173\150\168\168\154\169\158\153\111\100\100\109\108\101\109\103\103\102\108\110\103"), __MskDecode("\167\151\173\150\168\168\154\169\158\153\111\100\100\109\108\101\109\103\103\103\106\106\107") }
game.workspace._WorldOrigin.ChildAdded:Connect(function(y)
	if
		(Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169")] or Settings[__MskDecode("\118\170\169\164\085\136\157\158\165\172\167\158\156\157\169")])
		and Settings[__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\137\154\167\167\164\167\168\157\150\167\160")]
		and getgenv().PathTerrorshark
	then
		if
			y:IsA(__MskDecode("\133\150\167\169"))
			and (y.Name == __MskDecode("\136\157\150\167\160\136\165\161\150\168\157") or y.Name == __MskDecode("\120\157\150\167\156\154\138\165"))
			and (getgenv().PathTerrorshark.HumanoidRootPart.Position - y.Position).Magnitude < 20
		then
			getgenv().Doding = true
			getgenv().ReadyToDodge = true
			local P = tick()
			repeat
				wait(0.2)
			until not y or not y.Parent or tick() - P > 14
			if tick() - P < 1 then
				wait(2.5)
			end
			getgenv().Doding = false
			getgenv().ReadyToDodge = false
		end
	end
end)
getgenv().PosDodgeskill = 0
function AddAnimationSeabeastPlayed(y)
	getgenv().PathAnimationSeabit = y.Humanoid.AnimationPlayed:Connect(function(y)
		if table.find(l, tostring(y.Animation.AnimationId)) then
			getgenv().PosDodgeskill = 0
			if tostring(y.Animation.AnimationId) == __MskDecode("\167\151\173\150\168\168\154\169\158\153\111\100\100\109\108\101\109\103\103\103\106\106\107") then
				task.wait(0.7)
			else
				task.wait(1.9)
			end
			local l = tick()
			getgenv().PosDodgeskill = 600
			repeat
				task.wait()
			until not y.IsPlaying or tick() - l >= 10
			getgenv().PosDodgeskill = 0
		end
	end)
end
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\136\154\150\151\154\150\168\169"),
		Desc = __MskDecode("\121\164\153\156\154\085\132\163\161\174\085\136\160\158\161\161\085\128\150\162\154\157\150\085\150\163\153\085\172\150\169\154\167\151\154\150\162"),
		Default = Settings[__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\136\154\150\151\154\150\168\169")] or false,
	},
	function(l)
		if l then
			spawn(function()
				while Settings[__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\136\154\150\151\154\150\168\169")] and (task.wait(0.15)) do
					pcall(function()
						if getgenv().PathSeaBeast then
							local y = getgenv().PathSeaBeast
							spawn(function()
								AddAnimationSeabeastPlayed(y)
							end)
							repeat
								wait(0.1)
							until not y
								or not y.Parent
								or getgenv().PathSeaBeast ~= y
								or not Settings[__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\136\154\150\151\154\150\168\169")]
							if getgenv().PathAnimationSeabit then
								getgenv().PathAnimationSeabit:Disconnect()
							end
						end
					end)
				end
			end)
		end
		SaveSettings(__MskDecode("\118\170\169\164\085\121\164\153\156\154\085\136\160\158\161\161\085\136\154\150\151\154\150\168\169"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\137\154\161\154\165\164\167\169\085\119\164\150\169\085\132\169\157\154\167\085\120\123\167\150\162\154\085\158\155\085\135\164\170\156\157\085\136\154\150"),
		Desc = nil,
		Default = Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\119\164\150\169\085\132\169\157\154\167\085\120\123\167\150\162\154\085\158\155\085\135\164\170\156\157\085\136\154\150")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\137\154\161\154\165\164\167\169\085\119\164\150\169\085\132\169\157\154\167\085\120\123\167\150\162\154\085\158\155\085\135\164\170\156\157\085\136\154\150"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{
		Title = __MskDecode("\137\172\154\154\163\085\138\163\169\158\161\085\125\150\171\154\085\136\154\150\085\122\171\154\163\169"),
		Desc = __MskDecode("\140\157\154\163\085\169\157\154\167\154\092\168\085\150\085\168\154\150\085\154\171\154\163\169\097\085\158\169\085\172\158\161\161\085\168\169\164\165\085\169\164\085\155\158\156\157\169\097\085\150\163\153\085\150\155\169\154\167\085\155\158\163\158\168\157\158\163\156\085\169\157\154\085\155\158\156\157\169\097\085\158\169\085\172\158\161\161\085\152\164\163\169\158\163\170\154\085\169\172\154\154\163\158\163\156"),
		Default = Settings[__MskDecode("\137\172\154\154\163\085\138\163\169\158\161\085\125\150\171\154\085\136\154\150\085\122\171\154\163\169")] or false,
	},
	function(l)
		SaveSettings(__MskDecode("\137\172\154\154\163\085\138\163\169\158\161\085\125\150\171\154\085\136\154\150\085\122\171\154\163\169"), l)
	end
)
SettingSeaEventSection.CreateToggle(
	{ Title = __MskDecode("\140\158\161\161\085\119\150\152\160\085\140\157\154\163\085\164\171\154\167\085\102\101\160\162"), Desc = nil, Default = Settings[__MskDecode("\140\158\161\161\085\119\150\152\160\085\140\157\154\163\085\164\171\154\167\085\102\101\160\162")] or false },
	function(l)
		SaveSettings(__MskDecode("\140\158\161\161\085\119\150\152\160\085\140\157\154\163\085\164\171\154\167\085\102\101\160\162"), l)
	end
)
local function l(y)
	local P = t and t.Character
	if not P then
		return
	end
	for Y, Y in ipairs(P:GetDescendants()) do
		if Y:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
			Y.CanCollide = not y
		end
	end
end
local y, P, Y = setmetatable({}, { __mode = __MskDecode("\160") }), 0, getgenv().BoatSpeed
if type(Y) ~= __MskDecode("\169\150\151\161\154") then
	Y = { cap = 100, ceiling = 1 / 0, nextRaise = 0 }
	getgenv().BoatSpeed = Y
end
local H = 5
local function C()
	local J, F = pcall(function()
		return game:GetService(__MskDecode("\136\169\150\169\168")).Network.ServerStatsItem[__MskDecode("\121\150\169\150\085\133\158\163\156")]:GetValue()
	end)
	return J and F / 1000 or 0.1
end
function manageTween(J, F, q, c)
	if not J or not J:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) or typeof(F) ~= __MskDecode("\120\123\167\150\162\154") then
		return
	end
	q, c = math.max(tonumber(Settings[__MskDecode("\139\150\161\170\154\085\136\165\154\154\153\085\137\172\154\154\163\085\119\164\150\169")]) or (tonumber(q)) or 350, 1), c or __MskDecode("\137\172\154\154\163\119\164\150\169")
	if not y[J] and (J.Position - F.Position).Magnitude <= H then
		return
	end
	local D = y[J]
	if D and D.TweenKey == c and D.PlaybackState == Enum.PlaybackState.Playing then
		D.Target = F
		D.Speed = q
		getgenv()[c] = D
		return D
	end
	if D then
		D:Cancel()
	end
	local D = getgenv()[c]
	if D then
		pcall(function()
			D:Cancel()
		end)
	end
	local D, r, n, u, W =
		{ PlaybackState = Enum.PlaybackState.Playing, Speed = q, Target = F, TweenKey = c },
		false,
		false,
		false,
		J.CFrame
	local noclipConn
	local function F(q)
		if u then
			return
		end
		u = true
		if noclipConn then
			noclipConn:Disconnect()
			noclipConn = nil
		end
		D.PlaybackState = q
		P = math.max(P - 1, 0)
		if y[J] == D then
			y[J] = nil
		end
		if getgenv()[c] == D then
			getgenv()[c] = nil
		end
		if P == 0 and not (type(ToggleNoclip) == __MskDecode("\155\170\163\152\169\158\164\163") and ToggleNoclip() == true) then
			l(false)
			getgenv().noclip = false
		end
	end
	D.Play = function(q)
		if u then
			return
		end
		n = false
		q.PlaybackState = Enum.PlaybackState.Playing
	end
	D.Pause = function(q)
		if u then
			return
		end
		n = true
		q.PlaybackState = Enum.PlaybackState.Paused
	end
	D.Cancel = function(q)
		if u then
			return
		end
		r = true
		F(Enum.PlaybackState.Cancelled)
	end
	D.Destroy = function(q)
		q:Cancel()
	end
	y[J] = D
	getgenv()[c] = D
	P = P + (1)
	l(true)
	getgenv().noclip = true
	-- NOCLIP THUYỀN: set CanCollide=false mỗi frame (Stepped, trước bước physics) cho cả thuyền và nhân vật.
	-- Trước đây chỉ set 1 lần nên game/Humanoid bật lại collision -> thuyền va model đảo, bị đẩy lùi và tween bị giật ngược.
	do
		local nc_parts, nc_next = {}, 0
		noclipConn = x.Stepped:Connect(function()
			if u or not J.Parent then
				return
			end
			if tick() >= nc_next then
				nc_next = tick() + 0.5
				nc_parts = {}
				-- model thuyền = model nằm ngay dưới workspace.Boats
				local boat = J.Parent
				while boat and boat.Parent and boat.Parent.Name ~= __MskDecode("\119\164\150\169\168") and boat.Parent ~= workspace do
					boat = boat.Parent
				end
				if boat then
					for _, d in ipairs(boat:GetDescendants()) do
						if d:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
							nc_parts[#nc_parts + 1] = d
						end
					end
				end
				local ch = t and t.Character
				if ch then
					for _, d in ipairs(ch:GetDescendants()) do
						if d:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) then
							nc_parts[#nc_parts + 1] = d
						end
					end
				end
			end
			for i = 1, #nc_parts do
				local part = nc_parts[i]
				if part.CanCollide then
					part.CanCollide = false
				end
			end
		end)
	end
	task.spawn(function()
		while not r and not u and J.Parent do
			local l = x.Heartbeat:Wait()
			if not n then
				local y = t.Character and (t.Character:FindFirstChildOfClass(__MskDecode("\125\170\162\150\163\164\158\153")))
				if not y or y.SeatPart ~= J then
					WarnOnce(
						__MskDecode("\119\164\150\169\131\164\169\136\154\150\169\154\153"),
						__MskDecode("\120\157\170\150\085\163\156\164\158\085\169\167\154\163\085\156\157\154\085\169\157\170\174\154\163\085\163\154\163\085\168\154\167\171\154\167\085\160\157\164\163\156\085\163\157\150\163\085\171\158\085\169\167\158\085\169\172\154\154\163\099\085\121\150\085\153\170\163\156\085\169\172\154\154\163\099")
					)
					F(Enum.PlaybackState.Cancelled)
					break
				end
				local y, P = math.min(D.Speed, Y.cap), D.Target
				local q, c = (P.Position - W.Position).Magnitude, y * l
				if (J.Position - W.Position).Magnitude > math.max(20, c * 3) then
					Y.ceiling = y * 0.9
					Y.cap = math.max(y * 0.7, 40)
					Y.nextRaise = tick() + math.max(C() * 4, 1)
					W = J.CFrame
					c, q = Y.cap * l, (P.Position - W.Position).Magnitude
				elseif q > c and Y.cap <= D.Speed and Y.cap < Y.ceiling and tick() >= Y.nextRaise then
					Y.cap = math.min(Y.cap * 1.08, Y.ceiling)
					Y.nextRaise = tick() + math.max(C() * 4, 1)
				end
				if q <= c or q <= H then
					W = P
					J.CFrame = P
					J.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
					J.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
					F(Enum.PlaybackState.Completed)
					break
				end
				W = W:Lerp(P, c / q)
				J.CFrame = W
				J.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
				J.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
			end
		end
		if not u then
			F(Enum.PlaybackState.Cancelled)
		end
	end)
	return D
end
local function l(y, P, Y)
	if not (y and (y:FindFirstChild(__MskDecode("\139\154\157\158\152\161\154\136\154\150\169")))) then
		return
	end
	return manageTween(y.VehicleSeat, P, Y or 350, __MskDecode("\137\172\154\154\163\119\164\150\169"))
end
local function y()
	local P = getgenv().TweenBoat
	if P then
		pcall(function()
			P:Cancel()
		end)
	end
	getgenv().TweenBoat = nil
end
NumberSpinBoat = NumberSpinBoat or 1
if not CFrameSpinBoat then
	-- PLACEHOLDER: ban goc bi mat, dung 6 goc xoay 60 do quanh truc Y
	CFrameSpinBoat = {}
	for i = 0, 5 do
		CFrameSpinBoat[i + 1] = CFrame.Angles(0, math.rad(60 * i), 0)
	end
end
function SpinBoat()
	local P = checkboat()
	if
		getgenv().PathSpinBoat
		and P
		and not Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169\085\140\158\169\157\085\123\167\158\154\163\153")]
		and game.PlaceId == getgenv().CheckPlaceId
		and not t.Character.Humanoid.Sit
	then
		RoughSeaSpin = Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\119\164\150\169\085\132\169\157\154\167\085\120\123\167\150\162\154\085\158\155\085\135\164\170\156\157\085\136\154\150")] and V or 0
		local Y, H =
			SelectedZoneCFrame() * CFrame.new(0, P.WorldPivot.Y, 0 + RoughSeaSpin) * CFrameSpinBoat[NumberSpinBoat],
			tick()
		local C = l(P, Y, 300)
		repeat
			task.wait()
		until tick() - H >= 3
			or not getgenv().PathSpinBoat
			or not Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169")]
			or not C
			or C.PlaybackState == Enum.PlaybackState.Completed
		if NumberSpinBoat >= 6 then
			NumberSpinBoat = 1
		else
			NumberSpinBoat = NumberSpinBoat + (1)
		end
	end
end
function NoclipBoat(P)
	for Y, Y in ipairs(P:GetDescendants()) do
		if (Y:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) or (Y:IsA(__MskDecode("\133\150\167\169"))) or (Y:IsA(__MskDecode("\130\154\168\157\133\150\167\169")))) and Y.CanCollide then
			Y.CanCollide = false
		end
	end
end
function TurnOffNoclipBoat(P)
	for Y, Y in ipairs(P:GetDescendants()) do
		if (Y:IsA(__MskDecode("\119\150\168\154\133\150\167\169")) or (Y:IsA(__MskDecode("\133\150\167\169"))) or (Y:IsA(__MskDecode("\130\154\168\157\133\150\167\169")))) and not Y.CanCollide then
			Y.CanCollide = true
		end
	end
end
function BuyBoatAndTeleBoat(P)
	local Y = checkboat()
	if Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169\085\140\158\169\157\085\123\167\158\154\163\153")] and Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169")] then
		toTarget(game:GetService(__MskDecode("\133\161\150\174\154\167\168"))[Settings[__MskDecode("\136\154\161\154\152\169\085\123\167\158\154\163\153")]].Character.HumanoidRootPart.CFrame)
		return
	end
	if not Settings[__MskDecode("\118\170\169\164\085\136\154\150\085\122\171\154\163\169")] and not P then
		return
	end
	if not Y or Y and t:DistanceFromCharacter(Y.VehicleSeat.Position) >= 4000 then
		local H = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
		H = (function() if game.PlaceId == getgenv().CheckPlaceId then return (CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)) else return H end end)()
		if (H.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
			if
				(H.Position - t.Character.HumanoidRootPart.Position).Magnitude > 1000
				and game.PlaceId == getgenv().CheckPlaceId
			then
				if Settings[__MskDecode("\135\154\168\154\169\085\120\157\150\167\150\152\169\154\167\085\119\170\174\085\119\164\150\169")] then
					if not t:GetAttribute(__MskDecode("\120\170\167\167\154\163\169\129\164\152\150\169\158\164\163")) or t:GetAttribute(__MskDecode("\120\170\167\167\154\163\169\129\164\152\150\169\158\164\163")) ~= __MskDecode("\137\158\160\158\085\132\170\169\165\164\168\169") then
						if
							game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.LastSpawnPoint.Value == __MskDecode("\137\158\160\158")
							or game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.Data.LastSpawnPoint.Value == __MskDecode("\137\158\160\158\103")
						then
							t.Character.Humanoid.Health = 0
							return
						end
					end
				end
			end
			toTarget(H)
		else
			local H = Settings[__MskDecode("\136\154\161\154\152\169\085\119\164\150\169")]
			if not H then
				WarnOnce(__MskDecode("\136\154\161\154\152\169\119\164\150\169"), __MskDecode("\120\157\164\163\085\169\157\170\174\154\163\085\164\085\136\154\150\085\122\171\154\163\169\085\115\085\136\154\161\154\152\169\085\119\164\150\169\085\169\167\170\164\152\085\153\150\099"))
				return
			end
			local C = H == __MskDecode("\119\167\158\156\150\153\154")
			game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.CommF_
				:InvokeServer(__MskDecode("\119\170\174\119\164\150\169"), (function() if C or H == __MskDecode("\124\167\150\163\153\119\167\158\156\150\153\154") then return __MskDecode("\133\158\167\150\169\154") .. H else return H end end)())
			task.wait(3)
		end
	else
		task.spawn(function()
			NoclipBoat(Y)
		end)
		if Settings[__MskDecode("\137\172\154\154\163\085\138\163\169\158\161\085\125\150\171\154\085\136\154\150\085\122\171\154\163\169")] then
			local H = CFrame.new(-118834.515625, Y.WorldPivot.Y, 999920.0494155884)
			if not t.Character.Humanoid.Sit then
				toTarget(Y.VehicleSeat.CFrame)
			else
				l(Y, H, 350)
			end
		else
			local H, C = CFrame.new(654.3875732421875, Y.WorldPivot.Y, 6321.95947265625), DecectPartRoughSea()
			if C then
				task.wait(1)
				V = ((V == 0) and 7000 or 0)
				Instance.new(__MskDecode("\126\163\169\139\150\161\170\154"), C).Name = __MskDecode("\126\156\163\164\167\154\153")
				task.wait(0.5)
			end
			getgenv().RoughSea = Settings[__MskDecode("\137\154\161\154\165\164\167\169\085\119\164\150\169\085\132\169\157\154\167\085\120\123\167\150\162\154\085\158\155\085\135\164\170\156\157\085\136\154\150")] and V or 0
			H = (function() if game.PlaceId == getgenv().CheckPlaceId then return SelectedZoneCFrame() * CFrame.new(0, Y.WorldPivot.Y, 0 + RoughSea) else return H end end)()
			if (Y.VehicleSeat.Position - H.Position).Magnitude > 200 then
				C = CFrame.new(H.Position.X, Y.WorldPivot.Y, H.Position.Z)
				if not t.Character.Humanoid.Sit then
					toTarget(Y.VehicleSeat.CFrame)
				else
					l(Y, C, 350)
				end
			else
				if Settings[__MskDecode("\118\170\169\164\085\135\154\165\150\158\167\085\138\167\085\136\157\158\165")] then
					if t.PlayerGui.Main.BottomHUDList.ShipHealthBar.Visible then
						local C = string.gsub(
							game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.BottomHUDList.ShipHealthBar.TextLabel.Text,
							__MskDecode("\136\157\158\165\085"),
							""
						)
						C = string.split(C, __MskDecode("\100"))
						if tonumber(C[1]) < tonumber(C[2]) then
							if t:DistanceFromCharacter(Y.PrimaryPart.Position) < 20 then
								if not t.Character.Humanoid.Sit then
									if t.Character:FindFirstChild(__MskDecode("\148\135\154\165\150\158\167\125\150\162\162\154\167")) then
										if t.Character._RepairHammer:FindFirstChild(__MskDecode("\130\102\138\133")) then
											t.Character._RepairHammer.M1UP:Destroy()
										elseif not t.Character._RepairHammer:GetAttribute(__MskDecode("\135\154\165\150\158\167\158\163\156")) then
											t.Character._RepairHammer.M1Down:FireServer(__MskDecode("\121\154\155\150\170\161\169"))
											task.wait(0.5)
										end
									else
										game:GetService(__MskDecode("\135\154\165\161\158\152\150\169\154\153\136\169\164\167\150\156\154")).Remotes.SubclassNetwork.UseSubclass
											:InvokeServer(unpack({ [1] = { Action = __MskDecode("\135\154\166\170\154\168\169\125\150\162\162\154\167") } }))
										task.wait(3)
									end
								else
									toTarget(Y.PrimaryPart.CFrame * CFrame.new(0, 15, 0))
								end
							else
								toTarget(Y.PrimaryPart.CFrame * CFrame.new(0, 15, 0))
							end
							return
						end
					end
				end
				if not P then
					if not t.Character.Humanoid.Sit then
						toTarget(Y.VehicleSeat.CFrame)
					end
					local P = CFrame.new(H.Position.X, Y.WorldPivot.Y, H.Position.Z)
					if DetectSeaEvents(true) then
						local H = tick()
						repeat
							task.wait()
							toTarget(P * CFrame.new(0, 2500, 0))
						until tick() - H >= 12
					elseif t.Character.Humanoid.Sit then
						l(Y, P, 350)
					end
				end
			end
		end
	end
end
function SafeMultiSelect(l)
	local P = Settings[l]
	if type(P) ~= __MskDecode("\169\150\151\161\154") then
		P = {}
		Settings[l] = P
	end
	return P
end
function SelectedZoneCFrame()
	local l = Settings[__MskDecode("\136\154\161\154\152\169\085\143\164\163\154")]
	return l and b[l] or b[__MskDecode("\143\164\163\154\085\102")]
end
function WarnOnce(b, l)
	getgenv().__BFWarned = getgenv().__BFWarned or {}
	local P = getgenv().__BFWarned[b]
	if P and tick() - P < 15 then
		return
	end
	getgenv().__BFWarned[b] = tick()
	pcall(function()
		A.CreateNoti({ Title = __MskDecode("\130\126\136\118\128\122\133\135\132\139\126\133\130\118\141"), Desc = l, ShowTime = 5 })
	end)
end
function DetectSeaEvents(b)
	local l = SafeMultiSelect(__MskDecode("\136\154\161\154\152\169\085\136\154\150\085\122\171\154\163\169\168"))
	if b or l.SeaBeast then
		local P, Y, H = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).SeaBeasts:GetChildren()
		for C, C in P, Y, H do
			if C.Name == __MskDecode("\136\154\150\119\154\150\168\169\102") and (C:FindFirstChild(__MskDecode("\125\170\162\150\163\164\158\153\135\164\164\169\133\150\167\169"))) and (C:FindFirstChild(__MskDecode("\125\154\150\161\169\157\119\119\124"))) then
				local P, Y = C.HealthBBG.Frame.TextLabel.Text:gsub(__MskDecode("\100\090\153\096\097\090\153\096"), ""), C.HealthBBG.Frame.TextLabel.Text
				if
					tonumber(
							(
								((function() if string.find(P, __MskDecode("\097")) then return (Y:gsub(__MskDecode("\090\153\096\097\090\153\096\100"), "")) else return (Y:gsub(__MskDecode("\090\153\096\100"), "")) end end)()):gsub(
									__MskDecode("\097"),
									""
								)
							)
						)
						>= 90000
					and t:DistanceFromCharacter(C.HumanoidRootPart.Position) < 2000
				then
					return C
				end
			end
		end
	end
	if b or l.Terrorshark then
		local P = CheckNameBoss(__MskDecode("\137\154\167\167\164\167\168\157\150\167\160"))
		if P and t:DistanceFromCharacter(P.HumanoidRootPart.Position) < 2000 then
			return P
		end
	end
	if b or l.Ship then
		local P, Y, H = next, game:GetService(__MskDecode("\140\164\167\160\168\165\150\152\154")).Enemies:GetChildren()
		for C, C in P, Y, H do
			if
				C:FindFirstChild(__MskDecode("\122\163\156\158\163\154"))
				and (C:FindFirstChild(__MskDecode("\125\154\150\161\169\157")))
				and C.Health.Value > 0
				and t:DistanceFromCharacter(C.Engine.Position) < 2000
			then
				if l[__MskDecode("\132\163\161\174\085\123\150\167\162\085\136\157\158\165\085\119\167\158\156\150\153\154")] then
					if table.find(X, C.Name) then
						return C
					end
				else
					return C
				end
			end
		end
	end
	if b or l.Shark then
		local X = DetectMob(_)
		if X and t:DistanceFromCharacter(X.HumanoidRootPart.Position) < 2000 then
			return X
		end
	end
	if b or l.Piranha then
		local b = DetectMob(__MskDecode("\133\158\167\150\163\157\150"))
		if b and t:DistanceFromCharacter(b.HumanoidRootPart.Position) < 2000 then
			return b
		end
	end
	return false
end
function UseSkillGun()
	local b = NameWeapon(__MskDecode("\124\170\163"), true) or false
	if b and not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(b.Name) then
		equiptool(b.Name)
		return
	end
	local X = (function() if b and (CheckCDSkillTransformation(b, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. b.ToolTip])) then return (CheckCDSkillTransformation(b, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. b.ToolTip])) else return nil end end)()
	if X then
		b = X.Parent.Name
		equiptool(b)
		if t.Character:FindFirstChild(b) then
			task.wait(0.2)
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, X.Name, false, game)
			if Settings[__MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153")] then
				task.wait(0.05)
			else
				task.wait(HoldDelay(X.Name, b))
			end
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, X.Name, false, game)
		end
	end
end
function AutoUseSkillSeabeast(b)
	b = SafeMultiSelect(__MskDecode("\136\154\161\154\152\169\085\140\154\150\165\164\163\168\085\138\168\154\085\136\160\158\161\161"))
	local X, l, _, P, Y =
		b.Melee and (NameWeapon(__MskDecode("\130\154\161\154\154"), true)) or false,
		b.Sword and (NameWeapon(__MskDecode("\136\172\164\167\153"), true)) or false,
		b[__MskDecode("\119\161\164\173\085\123\167\170\158\169")] and (NameWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169"), true)) or false,
		b.Gun and (NameWeapon(__MskDecode("\124\170\163"), true)) or false,
		game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Skills
	if X and not Y:FindFirstChild(X.Name) then
		equiptool(X.Name)
		return
	end
	if l and not Y:FindFirstChild(l.Name) then
		equiptool(l.Name)
		return
	end
	if _ and not Y:FindFirstChild(_.Name) then
		equiptool(_.Name)
		return
	end
	if P and not Y:FindFirstChild(P.Name) then
		equiptool(P.Name)
		return
	end
	Y = (function() if X and (CheckCDSkillTransformation(X, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. X.ToolTip])) then return (CheckCDSkillTransformation(X, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. X.ToolTip])) else return (function() if l and (CheckCDSkillTransformation(l, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. l.ToolTip])) then return (CheckCDSkillTransformation(l, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. l.ToolTip])) else return (function() if P and (CheckCDSkillTransformation(P, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. P.ToolTip])) then return (CheckCDSkillTransformation(P, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. P.ToolTip])) else return (function() if _ and (CheckCDSkillTransformation(_, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. _.ToolTip])) then return (CheckCDSkillTransformation(_, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. _.ToolTip])) else return nil end end)() end end)() end end)() end end)()
	if Y then
		X = Y.Parent.Name
		equiptool(X)
		if t.Character:FindFirstChild(X) then
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, Y.Name, false, game)
			if Settings[__MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153")] then
				task.wait(0.05)
			else
				task.wait(HoldDelay(Y.Name, X))
			end
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, Y.Name, false, game)
		end
	end
end
function UseSkillonlyFruit()
	local b = NameWeapon(__MskDecode("\119\161\164\173\085\123\167\170\158\169"), true)
	if b and not game:GetService(__MskDecode("\133\161\150\174\154\167\168")).LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(b.Name) then
		equiptool(b.Name)
		return
	end
	local X = (function() if b and (CheckCDSkillTransformation(b, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. b.ToolTip])) then return (CheckCDSkillTransformation(b, Settings[__MskDecode("\136\154\161\154\152\169\085\136\160\158\161\161\168\085") .. b.ToolTip])) else return nil end end)()
	if X then
		b = X.Parent.Name
		equiptool(b)
		if t.Character:FindFirstChild(b) then
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(true, X.Name, false, game)
			if Settings[__MskDecode("\138\168\154\085\168\160\158\161\161\085\155\150\168\169\085\153\164\163\169\085\157\164\161\153")] then
				task.wait(0.05)
			else
				task.wait(HoldDelay(X.Name, b))
			end
			game:GetService(__MskDecode("\139\158\167\169\170\150\161\126\163\165\170\169\130\150\163\150\156\154\167")):SendKeyEvent(false, X.Name, false, game)
		end
	end
end
function AutoSeabeast()
	if not StackFarmOther then
		return
	end
	local b = false
	-- Phần AutoSeabeast trong file nguồn bị cắt giữa hàm; đóng hàm để tránh lỗi cú pháp.
end
