-- Check for table that is shared between executions.
if not shared then
	return warn("No shared, no script.")
end

-- Initialize Luraph globals if they do not exist.
loadstring("getfenv().LPH_NO_VIRTUALIZE = function(...) return ... end")()

getfenv().PP_SCRAMBLE_NUM = function(...) return ... end
getfenv().PP_SCRAMBLE_STR = function(...) return ... end
getfenv().PP_SCRAMBLE_RE_NUM = function(...) return ... end

local Menu = {}
Menu.__index = Menu

-- Constants.
local ACCESS_KEY = "ANXEL" -- đổi key ở đây
local TITLE = "Anxel"
local HEADLINE = "Anxel Hub"
local SUBTITLE = "AnLex Beta Hub"
local IMAGE_ID = "rbxassetid://89680501050011" -- "" để luôn dùng hình vẽ
local ACCENT_COLOR = Color3.fromRGB(240, 190, 92)
local BLUE_COLOR = Color3.fromRGB(122, 172, 232)
local BACKGROUND_COLOR = Color3.fromRGB(14, 21, 42)
local TEXT_COLOR = Color3.fromRGB(252, 242, 224)
local MUTED_COLOR = Color3.fromRGB(196, 208, 232)
local GLASS_COLOR = Color3.fromRGB(255, 255, 255)
local TOGGLE_KEY = Enum.KeyCode.RightShift
local RGB_TEXT = true -- false để dùng màu của Anna
local RGB_SPEED = 0.25
local BEZEL = 12
local WINDOW_WIDTH, WINDOW_HEIGHT = 680, 420
local ARC_X, ARC_RADIUS = 398, 410
local ITEM_X, ITEM_SPACING = 422, 66
local WHEEL_Y = 231
local PANEL_POSITION = UDim2.fromOffset(372, 56)
local PANEL_SIZE = UDim2.fromOffset(296, 350)
local TICK_SPACING, TICK_COUNT = 33, 13
local MARQUEE_SIZE, MARQUEE_REPEAT = 54, 10
local ITEM_NAMES = { "Trạng Thái", "Farm", "Setting Farm", "Get Item", "Fruit + Chest", "Config", "Fix Lag" }
-- Logo AX dạng nét ngang {x, y, dài, độ đậm}, không cần tải ảnh
local LOGO_W, LOGO_H = 88, 71
local LOGO_RUNS = {33,0,1,2,32,1,1,1,33,1,1,2,34,1,1,1,32,2,3,2,31,3,1,1,32,3,3,2,31,4,5,2,30,5,1,1,31,5,5,2,36,5,1,1,30,6,7,2,29,7,1,1,30,7,7,2,37,7,1,1,29,8,9,2,28,9,10,2,38,9,1,1,27,10,1,1,28,10,11,2,27,11,12,2,39,11,1,1,42,11,1,1,43,11,10,2,74,11,1,1,75,11,13,2,27,12,13,2,43,12,11,2,74,12,13,2,26,13,14,2,40,13,1,1,43,13,1,1,44,13,10,2,54,13,1,1,73,13,13,2,86,13,1,1,26,14,15,2,44,14,11,2,72,14,1,1,73,14,13,2,25,15,16,2,41,15,1,1,44,15,1,1,45,15,10,2,55,15,1,1,72,15,13,2,24,16,1,1,25,16,17,2,45,16,11,2,71,16,13,2,84,16,1,1,24,17,18,2,42,17,1,1,45,17,12,2,70,17,1,1,71,17,13,2,23,18,1,1,24,18,19,2,46,18,11,2,57,18,1,1,70,18,6,2,76,18,1,1,77,18,6,2,23,19,20,2,43,19,1,1,46,19,1,1,47,19,11,2,69,19,5,2,74,19,1,1,76,19,1,1,77,19,5,2,82,19,1,1,22,20,1,1,23,20,21,2,47,20,12,2,68,20,1,1,69,20,3,2,72,20,1,1,76,20,6,2,22,21,22,2,44,21,1,1,47,21,1,1,48,21,11,2,59,21,1,1,68,21,3,2,75,21,1,1,76,21,5,2,21,22,1,1,22,22,23,2,48,22,12,2,67,22,2,2,69,22,1,1,75,22,5,2,80,22,1,1,21,23,12,2,34,23,11,2,45,23,1,1,48,23,1,1,49,23,12,2,66,23,1,1,67,23,1,2,74,23,6,2,20,24,1,1,21,24,11,2,32,24,1,1,34,24,1,1,35,24,11,2,49,24,5,2,54,24,1,1,55,24,6,2,70,24,2,1,73,24,1,1,74,24,5,2,79,24,1,1,20,25,12,2,35,25,11,2,46,25,1,1,49,25,6,2,55,25,1,1,56,25,6,2,68,25,1,1,69,25,2,2,73,25,6,2,19,26,1,1,20,26,11,2,31,26,1,1,35,26,1,1,36,26,11,2,50,26,5,2,55,26,2,1,57,26,5,2,62,26,1,1,67,26,3,2,70,26,1,1,72,26,6,2,19,27,12,2,36,27,11,2,47,27,1,1,50,27,1,1,51,27,5,2,57,27,6,2,63,27,1,1,65,27,1,1,66,27,4,2,71,27,1,1,72,27,5,2,18,28,1,1,19,28,11,2,36,28,1,1,37,28,11,2,51,28,5,2,56,28,1,1,58,28,11,2,71,28,6,2,18,29,5,2,23,29,1,1,24,29,6,2,37,29,11,2,48,29,1,1,51,29,1,1,52,29,5,2,58,29,1,1,59,29,9,2,68,29,1,1,70,29,1,1,71,29,5,2,17,30,12,2,29,30,1,1,37,30,1,1,38,30,11,2,52,30,6,2,59,30,9,2,70,30,5,2,75,30,1,1,17,31,5,2,22,31,1,1,23,31,6,2,38,31,11,2,49,31,1,1,53,31,5,2,58,31,1,1,60,31,7,2,69,31,6,2,16,32,1,1,17,32,5,2,22,32,1,1,23,32,5,2,38,32,1,1,39,32,11,2,53,32,1,1,54,32,5,2,60,32,1,1,61,32,5,2,66,32,1,1,68,32,1,1,69,32,5,2,16,33,5,2,21,33,1,1,22,33,6,2,39,33,11,2,50,33,1,1,54,33,6,2,61,33,5,2,68,33,5,2,73,33,1,1,15,34,6,2,22,34,5,2,39,34,1,1,40,34,11,2,55,34,5,2,60,34,2,1,62,34,3,2,65,34,1,1,67,34,1,1,68,34,5,2,14,35,1,1,15,35,5,2,21,35,1,1,22,35,5,2,40,35,11,2,51,35,1,1,55,35,6,2,62,35,1,1,63,35,2,2,66,35,1,1,67,35,5,2,14,36,6,2,21,36,5,2,26,36,1,1,40,36,1,1,41,36,11,2,56,36,5,2,61,36,1,1,63,36,1,2,66,36,5,2,71,36,1,1,13,37,1,1,14,37,5,2,20,37,1,1,21,37,5,2,41,37,11,2,52,37,1,1,56,37,1,1,57,37,5,2,65,37,1,1,66,37,5,2,13,38,5,2,18,38,1,1,20,38,6,2,26,38,11,1,41,38,1,1,42,38,11,2,56,38,1,1,57,38,5,2,66,38,5,2,12,39,1,1,13,39,5,2,19,39,1,1,20,39,16,2,36,39,3,1,42,39,11,2,56,39,5,2,61,39,1,1,63,39,1,2,64,39,1,1,66,39,1,1,67,39,4,2,71,39,1,1,12,40,5,2,17,40,1,1,19,40,15,2,34,40,1,1,36,40,1,1,37,40,2,2,39,40,1,1,42,40,1,1,43,40,9,2,55,40,6,2,62,40,1,1,63,40,2,2,67,40,5,2,11,41,1,1,12,41,5,2,18,41,1,1,19,41,12,2,31,41,1,1,34,41,6,2,43,41,8,2,51,41,1,1,55,41,5,2,60,41,2,1,62,41,4,2,67,41,1,1,68,41,5,2,11,42,5,2,16,42,1,1,18,42,11,2,29,42,1,1,32,42,1,1,33,42,7,2,43,42,1,1,44,42,7,2,54,42,6,2,61,42,5,2,66,42,1,1,68,42,5,2,73,42,1,1,10,43,1,1,11,43,5,2,18,43,9,2,30,43,1,1,31,43,10,2,44,43,6,2,53,43,1,1,54,43,5,2,60,43,1,1,61,43,6,2,68,43,1,1,69,43,5,2,10,44,5,2,15,44,1,1,17,44,7,2,24,44,1,1,28,44,1,1,29,44,12,2,41,44,1,1,44,44,5,2,49,44,1,1,53,44,5,2,58,44,1,1,60,44,8,2,69,44,6,2,9,45,1,1,10,45,5,2,17,45,4,2,21,45,1,1,26,45,1,1,27,45,15,2,45,45,4,2,52,45,6,2,59,45,9,2,68,45,1,1,70,45,5,2,75,45,1,1,9,46,5,2,14,46,1,1,16,46,1,1,17,46,2,2,19,46,1,1,24,46,1,1,25,46,17,2,42,46,1,1,45,46,3,2,48,46,1,1,51,46,1,1,52,46,5,2,58,46,1,1,59,46,10,2,70,46,1,1,71,46,5,2,8,47,6,2,16,47,2,1,22,47,1,1,23,47,20,2,46,47,1,2,47,47,1,1,51,47,5,2,56,47,1,1,58,47,5,2,63,47,1,1,64,47,6,2,71,47,6,2,8,48,5,2,22,48,1,1,46,48,1,1,50,48,6,2,57,48,1,1,58,48,4,2,64,48,1,1,65,48,5,2,70,48,2,1,72,48,5,2,7,49,5,2,12,49,1,1,18,49,1,1,19,49,1,2,49,49,1,1,50,49,5,2,55,49,2,1,57,49,4,2,65,49,6,2,72,49,6,2,7,50,5,2,16,50,1,1,17,50,2,2,19,50,1,1,49,50,6,2,56,50,3,2,59,50,1,1,66,50,6,2,72,50,1,1,73,50,5,2,78,50,1,1,6,51,6,2,14,51,1,1,15,51,4,2,48,51,1,1,49,51,5,2,54,51,2,1,56,51,2,2,58,51,1,1,66,51,6,2,72,51,1,1,73,51,6,2,5,52,1,1,6,52,5,2,12,52,1,1,13,52,5,2,18,52,1,1,47,52,1,1,48,52,5,2,53,52,1,1,55,52,1,2,56,52,1,1,67,52,6,2,73,52,1,1,74,52,6,2,5,53,13,2,47,53,6,2,54,53,1,2,55,53,1,1,59,53,1,2,60,53,1,1,67,53,1,1,68,53,12,2,80,53,1,1,4,54,1,1,5,54,12,2,17,54,1,1,46,54,6,2,54,54,1,1,57,54,1,1,58,54,1,2,59,54,1,1,68,54,13,2,81,54,1,1,4,55,13,2,45,55,1,1,46,55,5,2,51,55,1,1,56,55,1,1,57,55,2,2,69,55,13,2,3,56,1,1,4,56,12,2,16,56,1,1,45,56,6,2,55,56,3,2,58,56,1,1,61,56,1,1,69,56,1,1,70,56,12,2,82,56,1,1,3,57,13,2,44,57,1,1,45,57,5,2,50,57,1,1,53,57,1,1,54,57,4,2,61,57,1,2,62,57,1,1,70,57,13,2,2,58,1,1,3,58,12,2,15,58,1,1,44,58,6,2,52,58,1,1,53,58,4,2,60,58,1,1,61,58,2,2,71,58,13,2,2,59,13,2,43,59,6,2,50,59,1,1,51,59,5,2,56,59,1,1,59,59,1,1,60,59,4,2,71,59,1,1,72,59,12,2,84,59,1,1,1,60,1,1,2,60,12,2,14,60,1,1,42,60,1,1,43,60,5,2,48,60,2,1,50,60,6,2,59,60,5,2,72,60,13,2,1,61,13,2,42,61,13,2,58,61,1,1,59,61,6,2,72,61,1,1,73,61,13,2,0,62,13,2,13,62,1,1,41,62,13,2,54,62,1,1,58,62,7,2,65,62,1,1,73,62,1,1,74,62,12,2,86,62,1,1,0,63,13,1,40,63,1,1,41,63,13,2,57,63,9,2,74,63,12,1,39,64,1,1,40,64,13,2,56,64,1,1,57,64,9,2,39,65,13,2,52,65,1,1,56,65,10,2,66,65,1,1,38,66,1,1,39,66,13,2,55,66,12,2,38,67,13,2,51,67,1,1,55,67,1,1,56,67,12,2,37,68,13,2,50,68,1,1,56,68,12,2,36,69,1,1,37,69,13,2,56,69,1,1,57,69,12,2,36,70,1,1,37,70,12,2,49,70,1,1,57,70,12,2}

-- Services.
local playersService = game:GetService("Players")
local runService = game:GetService("RunService")
local textService = game:GetService("TextService")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local workspaceService = game:GetService("Workspace")

-- ============================================================
-- DỮ LIỆU GAME. Nguồn: AnxelDump.txt (PlaceVersion 7625), AnxelQuest.txt (7624).
-- Vị trí là toạ độ world lúc dump. nil hoặc {} = chưa có dữ liệu, tính năng bị khoá.
-- ============================================================
local function boss(name, level, x, y, z)
	return { name = name, level = level, position = Vector3.new(x, y, z) }
end

local GAME = {
	placeId = 75616037906915,
	questModules = { "Modules.Quests", "QuestData" }, -- trong ReplicatedStorage
	questRemote = "QuestRequest", -- ReplicatedStorage.Remotes
	chestFolder = "Chests", -- workspace; rương có ChestSetup=true + TouchInterest
	toolCategory = { Melee = "Melee", Sword = "Sword", Fruit = "Blox Fruit", Gun = "Gun" },
	getLevel = function()
		local value = playersService.LocalPlayer:FindFirstChild("Level")
		return value and value.Value
	end,
	quests = {}, -- nạp từ bảng nhiệm vụ của game khi chạy
	addStat = nil, -- chưa biết tham số remote cộng stat
	statNames = { "Melee", "Sword", "Fruit", "Gun" }, -- giả định, chưa xác nhận
	bosses = {
		boss("The Gorilla King", 25, -1103, 6, -414),
		boss("Yeti", 110, 1146, 106, -1528),
		boss("Mob Leader", 120, -2881, 13, 5431),
		boss("Vice Admiral", 130, -5142, 99, 4447),
		boss("Saber Expert", 200, -1483, 23, -89),
		boss("Warden", 220, 5278, 3, 944),
		boss("Chief Warden", 230, 5207, 3, 815),
		boss("Fishman Lord", 425, 61353, 32, 1029),
		boss("Cyborg", 675, 6217, 7, 3990),
		boss("Wysper", nil, -7921, 5545, -704),
		boss("Thunder God", nil, -7779, 5607, -2422),
	},
	saberSteps = {},
	fruitFilter = nil, -- nil = mọi Tool rơi dưới đất
	chestName = nil,
}

local httpService = game:GetService("HttpService")
local lightingService = game:GetService("Lighting")
local localPlayer = playersService.LocalPlayer
local replicatedStorage = game:GetService("ReplicatedStorage")

local function resolve(root, path)
	local node = root
	for part in string.gmatch(path, "[^%.]+") do
		node = node and node:FindFirstChild(part)
	end
	return node
end

local function loadQuests()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	for _, path in ipairs(GAME.questModules) do
		local module = resolve(replicatedStorage, path)
		local ok, data = pcall(require, module)
		if module and ok and type(data) == "table" then
			for group, list in pairs(data) do
				if type(list) == "table" and group ~= "PlayerHunterQuest" and group ~= "OwnerTask" then
					for key, quest in pairs(list) do
						local number = tonumber(key)
						if number and type(quest) == "table" and type(quest.LevelReq) == "number" and type(quest.Task) == "table" then
							local mob, need = next(quest.Task)
							if type(mob) == "string" and type(need) == "number" and next(quest.Task, mob) == nil then
								table.insert(GAME.quests, {
									name = string.format("%s (%d)", mob, quest.LevelReq),
									enemy = mob,
									minLevel = quest.LevelReq,
									group = group,
									number = number,
									boss = need <= 1,
								})
							end
						end
					end
				end
			end
			table.sort(GAME.quests, function(a, b)
				if a.minLevel ~= b.minLevel then
					return a.minLevel < b.minLevel
				end
				return a.name < b.name
			end)
			return
		end
	end
	warn("Không đọc được bảng nhiệm vụ")
end

loadQuests()

local LABELS = {
	autoFarm = "Farm level",
	farmAura = "Farm aura (đánh quái gần)",
	autoStat = "Auto stat",
	bypassTp = "Bay tới mục tiêu (tắt = TP thẳng)",
	autoSkill = "Auto skill khi farm",
	instantChest = "TP tức thì tới chest",
	instantFarm = "TP tức thì khi farm",
	instantFruit = "TP tức thì nhặt fruit",
	infEnergy = "Inf energy",
	infSoru = "Inf Soru",
	noCooldown = "Inf cooldown",
	autoRoll = "Auto roll fruit",
	autoWebhook = "Tự gửi webhook",
	autoShop = "Auto đổi quà Giáng Sinh",
	safeHp = "Bay lên khi máu thấp",
	autoBoss = "Auto đánh boss",
	autoSaber = "Auto nhiệm vụ Saber",
	autoFruit = "Auto nhặt fruit",
	autoChest = "Auto nhặt chest",
}
local LABEL_ORDER = { "autoFarm", "farmAura", "autoStat", "autoSkill", "bypassTp", "safeHp", "autoBoss", "autoSaber", "autoFruit", "autoChest", "instantChest", "instantFarm", "instantFruit", "autoRoll", "autoShop", "infEnergy", "infSoru", "noCooldown" }
-- Thứ tự ưu tiên: chỉ một việc được điều khiển nhân vật tại một thời điểm.
local JOB_ORDER = { "safeHp", "autoFruit", "autoChest", "autoBoss", "autoSaber", "autoFarm", "farmAura" }
local WEAPONS = { "Melee", "Sword", "Fruit", "Gun" }
local SKILL_KEYS = { "Z", "X", "C", "V" }
local LAG_ORDER = { "Tắt", "25%", "50%", "75%", "100%", "Ultimate" }
local LAG_LEVELS = { ["Tắt"] = 0, ["25%"] = 1, ["50%"] = 2, ["75%"] = 3, ["100%"] = 4, Ultimate = 5 }
local GENERIC_NAMES = { Part = true, MeshPart = true, Union = true, Model = true }

local function defaultConfig()
	local bossOff = {} -- boss mặc định tắt, tự chọn con muốn đánh
	for _, entry in ipairs(GAME.bosses) do
		bossOff[entry.name] = true
	end
	return {
		toggles = { bypassTp = true, instantChest = true, instantFarm = true, instantFruit = true },
		attackDelay = 0.3, -- giây giữa 2 đòn M1
		skillDelay = 1, -- giây giữa 2 lần xài skill
		skills = {}, -- ví dụ Melee_Z = true
		skillTaps = {}, -- các lần chạm đã ghi cho từng skill
		actions = {}, -- lệnh roll / đổi quà đã ghi
		rollMinutes = 10,
		shopMinutes = 20,
		webhookUrl = "",
		hookMinutes = 5,
		weapon = "Melee",
		weaponTools = {},
		stat = "Melee",
		quest = "Auto",
		lowHp = 30,
		safeHeight = 100,
		flySpeed = 250,
		auraRange = 80,
		fixLag = "Tắt",
		chestName = "",
		bosses = {},
		bossOff = bossOff,
	}
end

local config = defaultConfig()
local doing = "Đang chờ"
local doingJob = nil -- tên chức năng đang chạy, để hiện trên island
local humanoids, tools = {}, {}
local ignored, arrived, watch, noclipped = {}, {}, {}, {}
local travelTarget, safeSpot, travelInstant = nil, nil, false
local casting, lastSkill, skillIndex = false, 0, 0
local recording, tapMode, skillNote = false, nil, "chưa bấm"
local sessionActions, lastRun, actionNote = {}, {}, {}
local lastAttack, lastAccept, lastStep, lastStat = 0, 0, 0, 0
local chestList, chestScan = {}, 0
local activeQuest, questFails, lastSeen = nil, 0, {}

local function getCharacter()
	local character = localPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if humanoid and root and humanoid.Health > 0 then
		return character, humanoid, root
	end
end

local function isSkipped(object)
	return (ignored[object] or 0) > os.clock()
end

local function goTo(cframe, instant)
	travelTarget, travelInstant = cframe, instant == true
end

local function chestName()
	if config.chestName ~= "" then
		return config.chestName
	end
	return GAME.chestName
end

local function bossList()
	local list = {}
	for _, boss in ipairs(GAME.bosses) do
		list[boss.name] = boss.position
	end
	for name, p in pairs(config.bosses) do
		list[name] = Vector3.new(p[1], p[2], p[3])
	end
	return list
end

-- Chỉ trả về NPC, không bao giờ là người chơi.
local function findEnemy(name, range, origin)
	local best, bestDistance = nil, range
	for humanoid in pairs(humanoids) do
		local model = humanoid.Parent
		local part = model and model:FindFirstChild("HumanoidRootPart")
		if part and humanoid.Health > 0 and not isSkipped(humanoid)
			and not playersService:GetPlayerFromCharacter(model)
			and (name == nil or model.Name == name) then
			local distance = (part.Position - origin).Magnitude
			if distance < bestDistance then
				best, bestDistance = part, distance
			end
		end
	end
	return best
end

local function equipWeapon(character, humanoid, weapon)
	weapon = weapon or config.weapon
	local name = config.weaponTools[weapon]
	if not name then -- tự tìm theo ToolCategory
		local category = GAME.toolCategory[weapon]
		for _, container in ipairs({ character, localPlayer:FindFirstChildOfClass("Backpack") }) do
			for _, object in ipairs(container:GetChildren()) do
				if object:IsA("Tool") and object:GetAttribute("ToolCategory") == category then
					name = object.Name
				end
			end
		end
		if not name then
			return nil
		end
	end

	local tool = character:FindFirstChild(name)
	if not tool then
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		tool = backpack and backpack:FindFirstChild(name)
		if tool then
			humanoid:EquipTool(tool)
		end
	end
	return tool
end

local function isPointer(input)
	local kind = input.UserInputType
	return kind == Enum.UserInputType.Touch or kind == Enum.UserInputType.MouseButton1
end

local function coveredByMenu(x, y)
	local gui = localPlayer:FindFirstChildOfClass("PlayerGui")
	for _, object in ipairs(gui and gui:GetGuiObjectsAtPosition(x, y) or {}) do
		local screen = object:FindFirstAncestorOfClass("ScreenGui")
		if screen and screen.Name == "PotentMenu" then
			return true
		end
	end
	return false
end

local function click()
	pcall(function()
		local virtual = game:GetService("VirtualUser")
		local camera = workspaceService.CurrentCamera
		local point = camera.ViewportSize / 2
		if coveredByMenu(point.X, point.Y) then -- tránh bấm nhầm vào menu
			return
		end
		virtual:CaptureController()
		virtual:Button1Down(point, camera.CFrame)
		virtual:Button1Up(point, camera.CFrame)
	end)
end

local function enabledSkills()
	local list = {}
	for _, weapon in ipairs(WEAPONS) do
		for _, key in ipairs(SKILL_KEYS) do
			local id = weapon .. "_" .. key
			if config.skills[id] and config.skillTaps[id] then
				table.insert(list, { id = id, weapon = weapon, key = key })
			end
		end
	end
	return list
end

local function sendTap(mode, x, y, hold)
	local input = game:GetService("VirtualInputManager")
	if mode == "touch" then
		input:SendTouchEvent(7, 0, x, y)
		task.wait(hold)
		input:SendTouchEvent(7, 2, x, y)
	else
		input:SendMouseButtonEvent(x, y, 0, true, game, 0)
		task.wait(hold)
		input:SendMouseButtonEvent(x, y, 0, false, game, 0)
	end
end

-- Chạm thử 1 điểm rồi đo độ lệch toạ độ, không đoán trước
local function calibrate()
	if tapMode then
		return true
	end
	local viewport = workspaceService.CurrentCamera.ViewportSize
	local probe = Vector2.new(viewport.X / 2, viewport.Y * 0.3)
	if coveredByMenu(probe.X, probe.Y) then
		return false
	end
	for _, mode in ipairs({ "touch", "mouse" }) do
		local seen
		local connection = userInputService.InputBegan:Connect(function(input)
			if isPointer(input) then
				seen = Vector2.new(input.Position.X, input.Position.Y)
			end
		end)
		local ok = pcall(sendTap, mode, probe.X, probe.Y, 0.05)
		task.wait(0.2)
		connection:Disconnect()
		if ok and seen and (probe - seen).Magnitude < 150 then
			tapMode = { send = mode, offset = probe - seen }
			return true
		end
	end
	return false
end

-- Trả về nil nếu đã chạm, hoặc chuỗi lý do thất bại
local function useSkill(skill, part)
	local character, humanoid = getCharacter()
	if not character then
		return "chưa có nhân vật"
	end
	if not equipWeapon(character, humanoid, skill.weapon) then
		return "không thấy vũ khí " .. skill.weapon
	end
	task.wait(0.3)
	if not calibrate() then
		return "không giả lập được chạm (đóng menu rồi thử lại)"
	end
	if part then
		local camera = workspaceService.CurrentCamera
		camera.CFrame = CFrame.lookAt(camera.CFrame.Position, part.Position)
	end
	for _, tap in ipairs(config.skillTaps[skill.id]) do
		task.wait(tap.gap)
		if coveredByMenu(tap.x, tap.y) then
			return "menu đang che nút skill"
		end
		sendTap(tapMode.send, tap.x + tapMode.offset.X, tap.y + tapMode.offset.Y, tap.hold)
	end
	task.wait(0.4)
end

local function castSkill(part, skill)
	casting = true
	task.spawn(function()
		local ok, problem = pcall(useSkill, skill, part)
		if not ok or problem then
			skillNote = tostring(problem)
			warn("skill:", skillNote)
		else
			skillNote = "đã chạm " .. skill.weapon .. " " .. skill.key
		end
		casting, lastSkill = false, os.clock()
	end)
end

local function fight(part)
	local character, humanoid, root = getCharacter()
	if casting then -- đang ra skill, đừng đổi vũ khí
		goTo(CFrame.lookAt(part.Position + Vector3.new(0, 7, 2), part.Position), config.toggles.instantFarm)
		return "Đang xài skill lên " .. part.Parent.Name
	end
	local tool = equipWeapon(character, humanoid)
	if not tool then
		goTo(nil)
		return "Chưa có vũ khí: gán tool ở Setting Farm"
	end

	local foe = part.Parent:FindFirstChildOfClass("Humanoid")
	local spot = part.Position + Vector3.new(0, 7, 2)
	goTo(CFrame.lookAt(spot, part.Position), config.toggles.instantFarm)

	-- Đứng gần 10 giây mà máu không giảm thì bỏ qua mục tiêu này.
	local close = (root.Position - spot).Magnitude < 12
	if not close or watch.foe ~= foe or foe.Health < watch.health then
		watch.foe, watch.health, watch.since = foe, foe.Health, os.clock()
	elseif os.clock() - watch.since > 10 then
		ignored[foe] = os.clock() + 60
	end

	if close and config.toggles.autoSkill and os.clock() - lastSkill >= config.skillDelay then
		local list = enabledSkills()
		if #list > 0 then
			skillIndex = skillIndex % #list + 1
			local skill = list[skillIndex]
			castSkill(part, skill)
			return "Đang xài " .. skill.weapon .. " " .. skill.key
		end
	end

	-- Bản cũ chỉ click khi 4 giây không gây sát thương nên đánh rất chậm
	if close and os.clock() - lastAttack >= config.attackDelay then
		lastAttack = os.clock()
		tool:Activate()
		click()
	end

	return "Đang đánh " .. part.Parent.Name
end

local function visit(object, part, root, instant, dwell)
	goTo(CFrame.new(part.Position), instant)
	if (root.Position - part.Position).Magnitude > 8 then
		return
	end

	if firetouchinterest then
		firetouchinterest(root, part, 0)
		firetouchinterest(root, part, 1)
	end

	arrived[object] = arrived[object] or os.clock()
	if os.clock() - arrived[object] > (dwell or 2) then
		ignored[object], arrived[object] = os.clock() + 120, nil
	end
end

local function currentQuest()
	if config.quest ~= "Auto" then
		for _, quest in ipairs(GAME.quests) do
			if quest.name == config.quest then
				return quest
			end
		end
	end

	local level = GAME.getLevel()
	assert(type(level) == "number", "getLevel không trả về số")

	local best
	for _, quest in ipairs(GAME.quests) do
		if level >= quest.minLevel and not quest.boss and (not best or quest.minLevel > best.minLevel) then
			best = quest
		end
	end
	return best
end

local jobs = {}

local function installHook()
	if shared.AnxelHooked then
		return true
	end
	if not (hookmetamethod and getnamecallmethod) then
		return false
	end
	local old
	old = hookmetamethod(game, "__namecall", function(object, ...)
		local method = getnamecallmethod()
		if shared.AnxelCapture and (method == "FireServer" or method == "InvokeServer")
			and not (checkcaller and checkcaller()) then
			task.defer(shared.AnxelCapture, object, method, table.pack(...))
		end
		return old(object, ...)
	end)
	shared.AnxelHooked = true
	return true
end

local function actionCalls(name)
	return sessionActions[name] or config.actions[name]
end

local function runAction(name)
	local calls = actionCalls(name)
	task.spawn(function()
		for _, call in ipairs(calls) do
			local ok, reply = pcall(function()
				local node = game
				for _, part in ipairs(call.path) do
					node = node:FindFirstChild(part)
					assert(node, "không thấy remote " .. part)
				end
				if call.method == "InvokeServer" then
					return node:InvokeServer(table.unpack(call.args, 1, call.n))
				end
				node:FireServer(table.unpack(call.args, 1, call.n))
				return "đã gửi"
			end)
			actionNote[name] = tostring(reply)
			if not ok then
				warn(name, reply)
				return
			end
			task.wait(1)
		end
	end)
end

function jobs.safeHp(humanoid, root)
	local percent = humanoid.Health / humanoid.MaxHealth * 100
	if safeSpot and percent >= math.min(config.lowHp + 30, 100) then
		safeSpot = nil
	elseif not safeSpot and percent < config.lowHp then
		safeSpot = root.CFrame + Vector3.new(0, config.safeHeight, 0)
	end

	if safeSpot then
		goTo(safeSpot)
		return "Máu thấp, đang đợi hồi trên cao"
	end
end

function jobs.autoFruit(_, root)
	local best, bestHandle, bestDistance = nil, nil, math.huge
	for tool in pairs(tools) do
		local handle = tool:FindFirstChild("Handle")
		local model = tool:FindFirstAncestorOfClass("Model")
		local held = model and model:FindFirstChildOfClass("Humanoid")
		if handle and handle:IsA("BasePart") and not held and not isSkipped(tool)
			and (not GAME.fruitFilter or GAME.fruitFilter(tool)) then
			local distance = (handle.Position - root.Position).Magnitude
			if distance < bestDistance then
				best, bestHandle, bestDistance = tool, handle, distance
			end
		end
	end

	if best then
		visit(best, bestHandle, root, config.toggles.instantFruit)
		return "Đang nhặt " .. best.Name
	end
end

function jobs.autoChest(_, root)
	local name = chestName()
	if os.clock() - chestScan > 5 then
		chestScan, chestList = os.clock(), {}
		local folder = not name and workspaceService:FindFirstChild(GAME.chestFolder)
		for _, part in ipairs(folder and folder:GetChildren() or {}) do
			if part:IsA("BasePart") and part:GetAttribute("ChestSetup") and part:FindFirstChildOfClass("TouchTransmitter") then
				chestList[part] = part
			end
		end
		for _, object in ipairs(name and workspaceService:GetDescendants() or {}) do
			if object.Name == name then
				local part = object:IsA("BasePart") and object or object:FindFirstChildWhichIsA("BasePart", true)
				if part then
					chestList[object] = part
				end
			end
		end
	end

	local best, bestPart, bestDistance = nil, nil, math.huge
	for chest, part in pairs(chestList) do
		if part:IsDescendantOf(workspaceService) and not isSkipped(chest) then
			local distance = (part.Position - root.Position).Magnitude
			if distance < bestDistance then
				best, bestPart, bestDistance = chest, part, distance
			end
		end
	end

	if best then
		local instant = config.toggles.instantChest == true
		visit(best, bestPart, root, instant, instant and 0.6 or 2)
		return "Đang nhặt chest"
	end
end

function jobs.autoBoss(_, root)
	local waitAt
	for name, position in pairs(bossList()) do
		if not config.bossOff[name] then
			local enemy = findEnemy(name, math.huge, root.Position)
			if enemy then
				return fight(enemy)
			end
			waitAt = waitAt or position
		end
	end

	-- Không có việc farm nào khác thì ra chỗ boss đợi.
	if waitAt and not (config.toggles.autoFarm or config.toggles.farmAura) then
		goTo(CFrame.new(waitAt), config.toggles.instantFarm)
		return "Đang đợi boss"
	end
end

function jobs.autoSaber(_, root)
	for _, step in ipairs(GAME.saberSteps) do
		if not step.done() then
			goTo(CFrame.new(step.position))
			if (root.Position - step.position).Magnitude < 10 and os.clock() - lastStep > 1 then
				lastStep = os.clock()
				step.run()
			end
			return "Saber: " .. step.name
		end
	end
end

-- nil = không đọc được, false = không có nhiệm vụ, chuỗi = tiêu đề
local function readBoard()
	local ok, result = pcall(function()
		local board = localPlayer.PlayerGui.Main.Quest
		if not board.Visible then
			return false
		end
		return board.Container.QuestTitle.Title.Text
	end)
	if ok then
		return result
	end
end

local function boardMatches(title, mob)
	if not title then
		return false
	end
	local target, current, total = string.match(title, "^Defeat%s+(.-)%s*%((%d+)/(%d+)%)")
	if not target or tonumber(current) >= tonumber(total) then
		return false
	end
	target = string.gsub(target, "^%d+%s+", "")
	return target == mob or target == mob .. "s"
end

local function requestQuest(quest, title)
	goTo(nil)
	if os.clock() - lastAccept < 3 then
		return "Đang nhận " .. quest.name
	end
	if questFails >= 3 and title then
		return 'Dừng nhận, bảng ghi "' .. title .. '". Tắt rồi bật lại Farm level'
	end
	lastAccept = os.clock()
	questFails += 1
	local remote = replicatedStorage.Remotes[GAME.questRemote]
	task.spawn(function()
		local ok, message = pcall(function()
			if title then
				remote:InvokeServer("AbandonQuest")
				task.wait(1)
			end
			if config.toggles.autoFarm then
				remote:InvokeServer("StartQuest", { Table = quest.group, Number = quest.number })
			end
		end)
		if not ok then
			warn("quest:", message)
		end
	end)
	if questFails > 3 then
		return "Server chưa nhận, thử đứng cạnh NPC nhiệm vụ"
	end
	return "Đang nhận " .. quest.name
end

function jobs.autoFarm(_, root)
	local title = readBoard()
	assert(title ~= nil, "không đọc được bảng nhiệm vụ")

	-- giữ nhiệm vụ đang làm tới khi xong
	local quest = activeQuest
	if not (quest and boardMatches(title, quest.enemy)) then
		quest = currentQuest()
		if not quest then
			return
		end
		if not boardMatches(title, quest.enemy) then
			activeQuest = nil
			return requestQuest(quest, title)
		end
		activeQuest = quest
	end
	questFails = 0

	local enemy = findEnemy(quest.enemy, math.huge, root.Position)
	if enemy then
		lastSeen[quest.enemy] = enemy.Position
		return fight(enemy)
	end

	local spot = lastSeen[quest.enemy]
	goTo(spot and CFrame.new(spot + Vector3.new(0, 20, 0)) or nil, config.toggles.instantFarm)
	return "Đang chờ quái: " .. quest.enemy
end

function jobs.farmAura(_, root)
	local enemy = findEnemy(nil, config.auraRange, root.Position)
	if enemy then
		return fight(enemy)
	end
end

local function wrongGame()
	if GAME.placeId and game.PlaceId ~= GAME.placeId then
		return "sai game"
	end
end

local REQUIRES = {
	autoFarm = function()
		if #GAME.quests == 0 then
			return "dữ liệu nhiệm vụ"
		end
		if not resolve(replicatedStorage, "Remotes." .. GAME.questRemote) then
			return "remote nhiệm vụ"
		end
		return wrongGame()
	end,
	autoStat = function()
		if not GAME.addStat then
			return "remote cộng stat"
		end
		return wrongGame()
	end,
	autoSaber = function()
		if #GAME.saberSteps == 0 then
			return "các bước Saber"
		end
		return wrongGame()
	end,
	autoBoss = function()
		for name in pairs(bossList()) do
			if not config.bossOff[name] then
				return wrongGame()
			end
		end
		return "chọn boss trước"
	end,
	autoChest = function()
		if not chestName() and not workspaceService:FindFirstChild(GAME.chestFolder) then
			return "chọn chest trước"
		end
	end,
}

REQUIRES.autoRoll = function()
	if not actionCalls("roll") then
		return "chưa ghi lệnh roll"
	end
end
REQUIRES.autoShop = function()
	if not actionCalls("shop") then
		return "chưa ghi lệnh đổi"
	end
end

-- ---------------- Inf energy + dò dữ liệu ----------------
local Extra = { note = "chưa dò" }
do
	local source, isAttribute, highest = nil, false, 0

	local function read()
		if isAttribute then
			return source:GetAttribute("Energy")
		end
		return source.Value
	end

	-- Tên "Energy" là GIẢ ĐỊNH, chỉ nhận khi đọc ra đúng là số
	function Extra.findEnergy()
		local character = localPlayer.Character
		if not character then
			return false
		end
		if source and (source == localPlayer or source:IsDescendantOf(character) or source:IsDescendantOf(localPlayer))
			and type(read()) == "number" then
			return true
		end
		source, highest = nil, 0
		local gui = localPlayer:FindFirstChildOfClass("PlayerGui")
		for _, root in ipairs({ character, localPlayer }) do
			local objects = root:GetDescendants()
			table.insert(objects, 1, root)
			for _, object in ipairs(objects) do
				if not (gui and object:IsDescendantOf(gui)) then
					if object.Name == "Energy" and object:IsA("ValueBase") and type(object.Value) == "number" then
						source, isAttribute = object, false
						return true
					elseif type(object:GetAttribute("Energy")) == "number" then
						source, isAttribute = object, true
						return true
					end
				end
			end
		end
		return false
	end

	function Extra.refill()
		if not Extra.findEnergy() then
			return
		end
		local value = read()
		highest = math.max(highest, value)
		if value < highest then
			if isAttribute then
				source:SetAttribute("Energy", highest)
			else
				source.Value = highest
			end
		end
	end

	local function short(value)
		if type(value) == "table" then
			local parts = {}
			for key, item in next, value do
				table.insert(parts, tostring(key) .. "=" .. string.sub(tostring(item), 1, 30))
				if #parts >= 10 then
					break
				end
			end
			return "{" .. table.concat(parts, ", ") .. "}"
		end
		return string.sub(tostring(value), 1, 80)
	end

	local KEYWORDS = { "soru", "flashstep", "flash step", "cooldown", "energy", "dodge", "dash" }
	local function hit(text)
		text = string.lower(text)
		for _, word in ipairs(KEYWORDS) do
			if string.find(text, word, 1, true) then
				return true
			end
		end
		return false
	end

	function Extra.probe()
		if not writefile then
			return "Executor không có writefile"
		end
		local lines = { "AnxelProbe PlaceId=" .. game.PlaceId .. " PlaceVersion=" .. game.PlaceVersion }
		local function add(line)
			if #lines < 4000 then
				table.insert(lines, line)
			end
		end

		local character = localPlayer.Character
		local gui = localPlayer:FindFirstChildOfClass("PlayerGui")
		add("## VALUES / ATTRIBUTES / SCRIPTS")
		for _, root in ipairs({ character, localPlayer }) do
			local objects = root and root:GetDescendants() or {}
			table.insert(objects, 1, root)
			for _, object in ipairs(objects) do
				if not (gui and object:IsDescendantOf(gui)) then
					if object:IsA("ValueBase") then
						add(object:GetFullName() .. " = " .. short(object.Value))
					elseif object:IsA("LuaSourceContainer") then
						add(object:GetFullName() .. " [" .. object.ClassName .. "]")
					end
					for name, value in pairs(object:GetAttributes()) do
						add(object:GetFullName() .. " @" .. name .. " = " .. short(value))
					end
				end
			end
		end

		add("## FUNCTIONS")
		local getConstants = debug.getconstants or getconstants
		local getUpvalues = debug.getupvalues or getupvalues
		if not (getgc and getConstants and getUpvalues) then
			add("THIẾU getgc / getconstants / getupvalues")
		else
			for _, func in ipairs(getgc()) do
				pcall(function()
					if type(func) ~= "function" or (islclosure and not islclosure(func)) then
						return
					end
					local owner = rawget(getfenv(func), "script")
					if typeof(owner) ~= "Instance" then
						return
					end
					local path, constants, found = owner:GetFullName(), {}, false
					for _, constant in pairs(getConstants(func)) do
						if type(constant) == "string" then
							found = found or hit(constant)
							if #constants < 25 then
								table.insert(constants, short(constant))
							end
						end
					end
					if not (found or hit(path)) then
						return
					end
					add("FUNC " .. path .. " name=" .. tostring(debug.info(func, "n")) .. " line=" .. tostring(debug.info(func, "l")))
					add("  const: " .. table.concat(constants, " | "))
					for index, value in pairs(getUpvalues(func)) do
						add("  up" .. tostring(index) .. " (" .. typeof(value) .. "): " .. short(value))
					end
				end)
			end
		end

		local ok = pcall(writefile, "AnxelProbe.txt", table.concat(lines, "\n"))
		return ok and ("Đã ghi AnxelProbe.txt (" .. #lines .. " dòng)") or "Không ghi được file"
	end
end

REQUIRES.infEnergy = function()
	if not Extra.findEnergy() then
		return "không thấy giá trị Energy"
	end
end
REQUIRES.infSoru = function()
	return "cần file AnxelProbe"
end
REQUIRES.noCooldown = function()
	return "cần file AnxelProbe"
end

local function missing(key)
	return REQUIRES[key] and REQUIRES[key]()
end

local function setFeature(key, enabled)
	local reason = enabled and missing(key)
	if reason then
		return reason
	end

	config.toggles[key] = enabled
	if key == "autoFarm" then
		activeQuest, questFails = nil, 0
	end
	if key == "safeHp" and not enabled then
		safeSpot = nil
	end
end

local function think()
	doingJob = nil
	if config.toggles.infEnergy then
		local ok, problem = pcall(Extra.refill)
		if not ok then
			warn("energy:", problem)
		end
	end
	if recording then
		travelTarget = nil
		return "Đang ghi / thử thao tác"
	end
	local _, humanoid, root = getCharacter()
	if not root then
		safeSpot, travelTarget = nil, nil
		return "Đang chờ nhân vật hồi sinh"
	end

	if config.toggles.autoStat and not missing("autoStat") and os.clock() - lastStat > 1 then
		lastStat = os.clock()
		local success, message = pcall(GAME.addStat, config.stat)
		if not success then
			warn("autoStat:", message)
		end
	end

	for _, name in ipairs({ "roll", "shop" }) do
		local toggle = name == "roll" and "autoRoll" or "autoShop"
		local minutes = name == "roll" and config.rollMinutes or config.shopMinutes
		if config.toggles[toggle] and not missing(toggle)
			and os.clock() - (lastRun[name] or -1e9) >= minutes * 60 then
			lastRun[name] = os.clock()
			runAction(name)
		end
	end

	for _, key in ipairs(JOB_ORDER) do
		if config.toggles[key] and not missing(key) then
			local success, result = pcall(jobs[key], humanoid, root)
			if not success then
				warn(key, result)
				travelTarget = nil
				return "Lỗi ở " .. LABELS[key] .. " (xem console)"
			end
			if result then
				doingJob = LABELS[key]
				return result
			end
		end
	end

	travelTarget = nil
	return "Đang chờ"
end

local function stepMovement(deltaTime)
	local _, _, root = getCharacter()
	if not (travelTarget and root) then
		return
	end

	root.AssemblyLinearVelocity = Vector3.zero
	local offset = travelTarget.Position - root.Position
	local step = config.flySpeed * deltaTime

	if config.toggles.bypassTp and not travelInstant and offset.Magnitude > step then
		root.CFrame = CFrame.new(root.Position + offset.Unit * step)
	else
		root.CFrame = travelTarget
	end
end

local function stepNoclip()
	local character = localPlayer.Character
	if travelTarget and character then
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") and part.CanCollide then
				noclipped[part] = true
				part.CanCollide = false
			end
		end
	elseif next(noclipped) then
		for part in pairs(noclipped) do
			part.CanCollide = true
		end
		table.clear(noclipped)
	end
end

-- ---------------- Fix lag ----------------
local lagChanges, lagConnection, lagGrey, lagToken = {}, nil, nil, 0
local EFFECTS = { ParticleEmitter = true, Trail = true, Beam = true, Smoke = true, Fire = true, Sparkles = true }

local function change(object, property, value)
	local success, old = pcall(function()
		return object[property]
	end)
	if success and old ~= value and pcall(function() object[property] = value end) then
		table.insert(lagChanges, { object, property, old })
	end
end

local function isCharacterPart(object)
	if object:FindFirstAncestorOfClass("Tool") then
		return true
	end

	local model = object:FindFirstAncestorOfClass("Model")
	while model do
		if model:FindFirstChildOfClass("Humanoid") then
			return true
		end
		model = model:FindFirstAncestorOfClass("Model")
	end
	return false
end

local function optimize(object, level)
	if EFFECTS[object.ClassName] then
		change(object, "Enabled", false)
	elseif object:IsA("Terrain") then
		if level >= 3 then
			change(object, "WaterWaveSize", 0)
			change(object, "WaterReflectance", 0)
		end
	elseif object:IsA("BasePart") then
		if level >= 3 then
			change(object, "Material", Enum.Material.SmoothPlastic)
			change(object, "Reflectance", 0)
			change(object, "CastShadow", false)
		end
		-- Ẩn chứ không Destroy: vẫn đứng được trên block.
		if level >= 5 and not isCharacterPart(object) then
			change(object, "Transparency", 1)
		elseif level >= 4 and object:IsA("MeshPart") and not isCharacterPart(object) then
			change(object, "TextureID", "")
		end
	elseif object:IsA("Decal") and level >= 4 and not isCharacterPart(object) then
		change(object, "Transparency", 1)
	elseif object:IsA("PostEffect") and level >= 2 then
		change(object, "Enabled", false)
	end
end

local function restoreLag()
	lagToken = lagToken + 1
	if lagConnection then
		lagConnection:Disconnect()
		lagConnection = nil
	end
	if lagGrey then
		lagGrey:Destroy()
		lagGrey = nil
	end
	for index = #lagChanges, 1, -1 do
		local entry = lagChanges[index]
		pcall(function()
			entry[1][entry[2]] = entry[3]
		end)
	end
	table.clear(lagChanges)
end

local function applyFixLag(name)
	restoreLag()
	config.fixLag = name

	local level, token = LAG_LEVELS[name] or 0, lagToken
	if level == 0 then
		return
	end

	if level >= 2 then
		change(lightingService, "GlobalShadows", false)
	end
	if level >= 4 then
		pcall(function()
			change(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01)
		end)
	end

	lagConnection = workspaceService.DescendantAdded:Connect(function(object)
		task.defer(function()
			if token == lagToken then
				optimize(object, level)
			end
		end)
	end)

	task.spawn(function()
		local objects = workspaceService:GetDescendants()
		for _, object in ipairs(lightingService:GetDescendants()) do
			table.insert(objects, object)
		end
		for index, object in ipairs(objects) do
			if token ~= lagToken then
				return
			end
			optimize(object, level)
			if index % 1500 == 0 then
				task.wait()
			end
		end
		if level >= 5 and token == lagToken then
			lagGrey = Instance.new("ColorCorrectionEffect")
			lagGrey.Saturation = -1
			lagGrey.Contrast = -0.2
			lagGrey.Parent = lightingService
		end
	end)
end

-- ---------------- Config ----------------
local CONFIG_DIR = "AnxelHub"
local INDEX_PATH = CONFIG_DIR .. "/index.json"
local profiles = { current = "config1", names = { "config1" } }

local function readJson(path)
	local success, data = pcall(function()
		return isfile(path) and httpService:JSONDecode(readfile(path))
	end)
	return success and type(data) == "table" and data or nil
end

local function writeJson(path, data)
	local success = pcall(function()
		if not isfolder(CONFIG_DIR) then
			makefolder(CONFIG_DIR)
		end
		writefile(path, httpService:JSONEncode(data))
	end)
	return success
end

local function configPath(name)
	return CONFIG_DIR .. "/" .. name .. ".json"
end

local function saveConfig()
	return writeJson(configPath(profiles.current), config) and writeJson(INDEX_PATH, profiles)
end

local function useConfig(data)
	config = defaultConfig()
	for key, value in pairs(data or {}) do
		if key == "toggles" and type(value) == "table" then
			for name, on in pairs(value) do -- giữ mặc định cho nút mới
				config.toggles[name] = on
			end
		elseif type(value) == type(config[key]) then
			config[key] = value
		end
	end
	safeSpot, chestScan = nil, 0
	activeQuest, questFails = nil, 0
	applyFixLag(config.fixLag)
end

-- ---------------- Webhook Discord ----------------
local Hook = { note = "chưa gửi" }
do
	local LOGO = "\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\096\000\000\000\096\008\006\000\000\000\226\152\119\056\000\000\035\228\073\068\065\084\120\218\237\157\119\152\020\069\250\199\063\085\221\051\155\051\081\004\004\003\113\065\194\145\101\201\081\096\089\092\005\015\020\061\069\016\193\200\233\157\010\114\042\234\221\253\004\243\121\006\020\080\114\080\004\021\081\146\036\097\065\210\002\034\057\167\205\108\152\233\238\250\253\209\061\195\070\226\238\122\156\215\207\051\207\238\206\206\084\119\125\223\170\247\253\190\161\170\004\191\237\037\033\078\194\010\011\176\242\255\035\042\170\065\117\075\200\058\032\027\010\065\044\088\215\161\168\013\066\067\080\203\254\110\129\203\066\177\031\148\137\096\031\200\099\074\177\013\172\237\082\089\187\083\083\119\028\190\212\123\151\231\037\126\155\123\038\074\152\013\096\250\222\172\080\161\089\085\175\101\182\069\152\183\009\100\075\133\170\043\016\017\066\156\127\068\165\148\239\183\011\118\167\240\119\020\042\093\032\118\041\172\245\040\109\149\075\106\171\207\156\073\058\158\239\139\026\036\002\179\173\011\052\126\205\011\192\007\188\031\244\136\136\070\181\132\070\031\032\030\104\046\164\022\230\003\216\006\091\041\080\206\232\020\034\223\243\150\244\220\249\036\228\147\150\144\032\132\200\247\117\101\153\153\192\070\096\129\050\089\152\158\190\117\255\249\038\018\181\242\020\132\040\127\224\155\185\162\042\152\093\148\082\247\002\189\133\144\161\231\001\183\076\187\227\066\058\207\086\090\207\167\028\161\088\118\155\082\243\009\068\041\043\011\088\036\132\248\052\245\140\182\020\146\188\229\041\136\050\022\064\162\118\030\248\250\238\136\104\125\176\016\226\113\033\068\067\187\243\038\160\012\251\057\252\160\151\199\229\019\134\002\161\011\161\249\102\221\118\165\212\196\244\020\099\026\036\123\138\246\225\218\017\064\190\081\031\167\071\068\167\222\099\003\047\027\218\029\181\044\091\069\148\043\232\023\017\134\016\066\072\233\204\010\071\016\081\083\096\133\081\150\179\065\148\229\168\143\138\106\216\075\073\057\078\008\173\005\088\040\101\153\142\046\151\252\103\094\022\040\037\132\212\064\162\148\249\147\176\172\241\169\169\219\023\151\213\108\016\101\049\234\163\163\099\175\183\132\248\155\016\242\062\155\137\152\255\233\192\151\032\008\077\179\159\223\154\044\149\026\155\146\178\237\072\105\207\134\210\018\128\244\025\186\168\010\177\131\148\146\019\133\144\149\149\050\173\124\255\191\022\047\203\230\095\154\084\202\058\041\132\245\120\234\153\109\211\243\017\004\171\052\128\043\005\149\131\005\205\244\136\152\198\111\130\254\057\080\089\041\195\112\218\191\086\193\247\225\035\157\190\084\006\253\115\187\143\205\116\187\207\137\218\111\060\003\226\116\088\097\068\070\214\171\137\230\158\046\132\214\090\041\195\116\030\092\240\223\117\041\192\018\066\215\148\050\215\098\122\006\165\165\237\060\232\195\224\055\016\128\125\227\168\168\006\109\149\212\231\010\033\042\043\101\026\032\116\254\171\047\101\008\161\233\074\169\147\194\050\006\164\166\238\088\125\053\066\184\066\001\052\115\065\146\055\034\186\113\127\041\152\133\064\119\024\142\198\239\226\082\166\016\082\067\097\088\138\059\211\083\182\204\247\097\114\185\045\105\087\014\126\131\004\033\228\108\080\154\195\233\127\039\224\251\194\027\202\002\164\016\034\049\032\168\194\246\188\156\045\059\108\108\142\095\150\097\150\151\175\118\146\188\017\209\141\018\132\208\103\131\146\249\066\007\191\179\075\056\125\087\082\008\125\118\068\116\163\004\123\006\196\233\101\052\003\108\061\023\017\221\040\065\010\049\235\060\248\252\014\193\047\160\194\021\032\164\016\119\004\004\085\222\158\151\243\211\014\027\171\131\214\165\054\112\169\130\050\195\162\026\182\214\164\182\234\127\224\023\235\047\008\016\150\105\153\183\101\166\110\095\235\195\172\052\004\032\001\043\042\170\065\117\037\181\036\016\021\193\178\202\067\237\008\033\242\229\000\254\227\013\179\005\082\130\058\045\044\179\153\147\000\146\023\115\214\228\197\005\148\040\032\078\087\082\159\045\132\086\209\014\025\151\015\248\030\143\247\090\210\070\018\044\083\008\173\162\146\250\108\091\013\037\094\052\164\174\093\092\239\047\054\035\098\194\223\144\066\079\176\061\194\178\231\249\062\240\171\093\087\153\220\220\060\076\211\044\144\229\250\015\023\130\033\132\094\035\032\232\092\116\094\206\178\069\023\179\007\218\133\067\012\139\205\240\168\134\119\106\210\245\143\242\004\223\178\044\162\162\034\248\244\147\215\057\121\234\012\059\119\237\197\229\114\093\067\051\193\052\164\208\091\185\003\042\236\204\203\221\176\205\198\050\089\093\142\010\146\048\091\005\087\172\095\069\074\237\061\059\126\095\062\084\083\211\036\153\153\089\036\244\239\065\203\022\141\121\240\079\003\113\185\174\053\231\090\072\165\044\075\074\237\189\224\138\245\171\192\236\018\009\075\009\160\038\010\192\114\153\218\223\133\144\209\182\209\045\123\198\035\165\036\039\039\143\090\055\084\039\161\127\015\092\046\023\055\222\088\147\192\192\000\012\227\090\081\067\062\092\045\075\008\025\237\050\181\191\219\134\056\081\092\162\000\236\164\067\068\076\108\103\041\181\033\229\165\122\124\151\097\024\116\236\216\134\182\109\154\225\245\122\169\081\179\026\019\095\031\139\016\226\090\018\000\032\116\165\012\067\074\109\072\068\076\108\103\059\145\083\052\122\042\139\178\158\250\010\234\187\133\226\031\062\173\092\046\143\043\004\030\143\135\202\149\043\240\240\240\193\072\041\145\154\134\075\215\233\219\167\011\061\186\183\039\061\061\003\077\187\150\034\030\054\118\054\150\245\221\054\182\005\089\081\033\001\196\105\048\222\138\140\214\006\009\169\055\177\051\089\104\229\245\168\202\082\244\232\030\071\147\038\013\108\123\032\037\166\105\017\022\026\194\029\003\122\082\177\098\012\094\195\123\045\205\004\077\041\211\020\082\111\018\025\173\013\130\241\150\141\113\241\142\152\205\089\235\215\215\035\079\104\219\016\242\102\167\182\166\092\056\191\215\235\037\050\034\156\069\095\077\038\182\097\029\255\251\000\150\165\240\228\121\072\028\052\146\239\190\091\069\104\104\048\150\165\144\082\218\099\076\021\207\182\077\211\186\106\071\078\211\164\253\028\037\220\195\247\190\082\096\154\102\009\094\178\016\040\107\079\090\021\051\150\228\100\003\127\153\012\232\005\071\255\010\035\242\132\062\080\072\237\022\059\177\082\126\017\078\151\203\197\059\111\191\072\163\216\186\152\166\133\166\201\002\179\035\048\040\128\097\015\012\098\221\186\077\120\060\094\012\211\036\039\059\199\030\034\062\033\020\186\034\035\195\175\202\155\086\074\145\145\145\133\215\107\148\120\143\252\239\071\070\134\151\100\144\077\033\245\091\034\079\136\129\105\048\037\127\254\160\208\012\104\166\071\070\123\183\009\041\111\177\169\103\217\171\031\077\211\200\072\207\228\158\033\009\188\057\233\005\130\130\003\011\140\126\031\016\066\008\012\195\164\255\128\097\124\183\116\053\077\110\173\079\203\150\183\226\210\117\044\231\255\133\175\041\083\231\145\147\147\139\203\165\095\150\016\132\176\103\093\112\112\016\029\226\090\082\173\090\085\044\203\042\246\030\074\041\052\041\241\120\189\076\153\058\151\018\110\099\010\033\165\178\172\095\210\082\092\177\144\100\020\154\001\054\243\009\143\054\058\010\041\235\216\201\244\242\025\253\082\218\234\231\134\090\213\009\014\009\194\048\076\116\093\043\054\038\164\235\026\163\030\025\202\146\239\086\017\020\028\200\184\231\031\037\042\042\162\196\182\099\099\235\048\250\209\023\174\064\037\074\178\179\179\168\095\255\102\062\120\255\053\066\066\130\046\250\157\079\167\206\229\227\201\179\208\117\173\056\033\104\074\153\150\144\090\157\240\104\163\099\070\010\075\124\152\059\061\109\032\033\089\005\005\087\122\077\008\173\094\121\005\219\052\077\035\035\035\139\022\045\110\229\213\009\079\019\018\018\228\232\117\081\098\104\170\082\197\024\246\236\217\207\162\047\191\165\066\197\010\180\110\221\212\175\235\125\047\223\223\077\155\052\224\192\254\195\108\076\218\070\064\128\251\146\102\129\207\019\175\090\181\050\083\063\125\157\234\215\087\181\085\016\170\192\061\124\247\145\082\176\108\249\058\030\120\240\207\142\234\044\113\220\154\066\104\066\096\006\231\230\156\154\229\195\220\169\090\152\109\070\070\214\171\169\148\232\169\236\242\201\114\025\253\190\105\221\181\075\059\170\086\173\084\068\245\020\007\076\120\120\040\127\188\187\031\145\081\081\076\253\108\001\071\142\156\064\215\053\164\148\104\154\134\166\105\184\092\058\082\010\044\075\113\207\061\003\136\138\140\184\100\021\036\165\036\043\043\155\145\035\134\208\040\182\030\150\165\208\117\221\223\182\239\037\165\068\215\053\114\115\243\152\252\201\044\242\242\188\184\221\174\011\220\071\104\074\089\040\037\122\070\070\214\171\233\020\120\073\167\070\030\144\174\126\082\106\193\078\129\108\153\243\060\031\243\233\221\187\019\227\198\062\234\215\243\023\083\087\150\165\104\223\190\037\221\186\199\177\125\219\078\102\204\090\136\101\089\197\182\015\208\228\214\006\244\237\219\149\212\148\180\034\170\173\248\048\200\057\122\246\136\227\238\065\125\029\086\163\138\120\066\074\129\165\020\121\121\030\198\191\248\006\051\102\126\133\219\237\042\246\057\010\218\088\203\148\082\011\070\186\250\057\196\071\250\022\040\160\080\009\156\231\020\229\067\146\053\141\081\035\135\034\029\109\119\049\001\248\108\065\100\068\056\119\221\121\059\225\097\193\044\253\126\053\210\046\233\044\086\000\065\065\129\060\245\228\131\180\106\213\132\236\236\028\251\179\037\140\252\188\060\047\213\175\175\194\132\151\198\080\185\114\069\064\020\251\121\165\044\052\041\057\116\248\024\243\231\127\075\080\080\192\037\143\059\103\197\066\130\253\231\010\075\002\086\072\165\134\149\129\063\040\101\137\242\208\253\082\074\206\157\203\166\111\159\174\052\111\022\139\186\140\042\063\077\147\040\165\232\115\123\023\218\180\107\201\207\155\182\240\201\167\115\048\013\171\200\008\244\205\152\155\111\186\129\191\062\051\018\183\219\093\098\104\091\041\069\094\094\030\131\006\246\165\078\157\027\253\247\242\122\013\150\175\088\199\241\019\167\253\062\137\082\138\035\071\078\240\232\099\227\057\120\232\040\046\151\235\018\085\156\144\054\198\252\193\193\220\146\000\186\033\219\073\169\007\131\042\023\245\163\148\034\044\044\148\033\131\227\253\078\213\229\122\183\046\151\206\168\145\247\146\158\149\195\091\111\127\194\129\131\071\144\082\150\032\004\139\158\061\059\208\175\095\055\114\115\243\138\168\020\091\029\026\196\199\119\227\249\231\071\227\118\187\072\077\203\096\219\246\221\012\185\247\113\190\093\178\146\240\176\016\063\200\154\166\049\099\214\066\190\255\097\013\033\033\193\023\083\061\133\103\128\041\165\030\172\027\178\221\249\080\132\080\237\157\167\042\243\252\159\174\107\164\167\103\208\163\123\123\090\181\106\138\101\217\076\162\036\035\125\161\145\213\169\083\027\186\119\139\099\235\182\093\044\088\176\004\211\180\138\009\093\217\014\190\174\235\076\252\231\115\052\111\222\136\188\060\175\255\158\182\127\097\216\020\119\228\189\184\093\046\246\239\063\204\248\191\077\162\071\175\123\249\113\245\070\122\247\236\072\072\072\048\166\105\034\165\096\203\214\157\076\254\100\054\129\129\001\087\226\228\217\070\069\168\246\126\001\008\069\027\103\241\072\153\142\126\033\004\121\121\094\170\084\169\200\192\187\250\016\022\026\098\087\020\149\112\219\146\040\169\205\136\020\110\151\139\145\035\134\160\105\026\051\103\045\228\200\145\227\072\033\080\202\042\224\084\217\142\149\069\120\068\024\015\143\024\082\196\224\091\150\226\181\087\158\225\182\118\045\152\057\235\043\018\018\135\243\246\059\083\056\126\252\036\119\036\244\164\101\203\091\049\012\003\077\211\056\126\252\020\163\030\029\199\047\191\236\187\008\235\185\128\155\167\044\027\115\064\070\069\053\168\174\016\117\156\134\100\089\011\192\048\012\090\181\108\066\207\030\029\108\047\082\147\197\170\040\143\199\203\171\127\127\143\221\187\247\249\121\119\145\224\157\082\180\108\209\152\254\241\221\217\248\211\207\204\153\187\024\211\180\016\142\025\243\122\013\050\050\050\207\135\178\021\036\014\232\201\208\123\239\224\236\233\020\002\002\220\228\228\228\210\185\083\027\250\246\233\194\061\067\159\096\212\163\047\144\145\158\073\116\116\036\221\186\182\103\252\248\199\157\108\156\173\202\022\046\250\158\109\219\118\019\030\030\090\082\236\231\162\038\208\094\056\040\234\068\069\053\168\046\077\225\170\043\132\008\045\107\006\228\211\179\097\097\033\140\024\062\164\068\135\197\231\027\108\076\218\198\191\255\253\057\179\231\046\186\192\044\176\136\112\024\081\100\116\004\051\103\047\114\140\180\253\153\220\220\092\054\108\220\074\106\106\186\159\065\185\092\046\186\118\105\071\076\197\024\114\115\243\008\010\010\100\203\214\093\180\185\109\000\027\054\108\101\196\240\193\140\027\251\024\097\097\033\060\246\232\253\068\132\135\097\154\038\154\102\251\007\179\103\047\034\039\039\247\106\160\018\246\218\003\017\106\010\087\093\169\176\234\009\033\197\249\213\136\101\235\120\181\191\173\005\113\237\091\150\096\156\237\159\217\217\057\204\152\185\144\195\135\142\048\111\222\183\028\060\120\180\216\160\154\207\232\118\236\216\154\078\157\218\177\231\151\061\172\250\241\039\132\176\035\147\097\097\161\212\172\089\141\047\023\046\037\035\035\011\041\005\166\105\018\223\175\027\143\142\026\074\094\158\007\211\052\057\120\240\048\221\187\181\103\193\188\127\051\246\185\209\044\252\106\041\125\110\239\076\215\046\183\217\118\005\123\006\125\240\209\012\214\172\077\186\092\195\091\092\079\045\033\164\080\088\245\180\224\224\042\195\132\160\073\190\053\091\101\070\061\165\020\076\124\125\044\181\110\168\238\216\034\081\132\095\075\041\217\185\243\087\254\246\210\155\024\150\034\053\053\141\240\240\080\218\182\109\142\082\020\048\216\062\161\004\005\006\018\016\224\102\225\194\239\088\177\106\035\221\187\199\017\019\019\133\097\152\132\134\134\176\124\197\058\220\110\055\053\107\084\243\235\255\070\141\234\145\158\145\069\118\078\046\175\189\242\052\127\121\230\097\042\084\136\230\155\111\087\176\113\195\086\222\122\227\005\191\145\213\052\201\063\254\239\223\060\247\252\255\093\169\225\045\034\001\097\143\250\227\018\084\245\098\114\003\165\206\124\082\082\210\184\189\119\039\154\053\109\232\143\171\156\061\155\074\094\158\199\111\008\133\016\156\061\155\202\200\209\227\056\118\236\036\001\110\023\121\121\030\230\127\177\132\189\123\015\161\105\197\209\076\159\095\208\153\214\109\090\112\096\255\001\230\204\093\140\097\024\040\165\008\012\012\160\083\135\214\076\122\227\035\146\119\238\241\011\061\042\042\130\191\191\250\012\223\044\250\132\033\131\019\080\074\177\109\219\110\158\249\203\171\244\235\215\149\208\208\016\199\240\074\188\094\047\211\062\155\143\148\162\068\071\238\242\213\016\128\170\046\081\170\150\237\008\149\013\003\178\153\143\135\186\117\111\100\196\240\033\004\007\007\059\212\083\114\236\248\073\206\157\203\046\096\124\247\236\057\192\150\045\201\004\005\005\225\245\026\132\134\006\179\099\199\047\204\095\240\173\019\020\187\144\087\125\047\166\037\152\059\239\107\078\158\060\131\203\165\099\024\006\077\155\054\164\197\031\026\051\099\230\087\014\128\206\204\009\010\164\066\133\104\255\243\188\241\214\100\066\067\067\232\115\123\023\103\148\011\178\179\115\120\236\137\023\217\191\255\048\193\193\065\087\169\122\206\163\162\236\181\228\181\202\124\037\139\174\107\100\102\100\209\171\103\071\218\180\110\138\097\120\209\052\141\131\135\142\082\169\098\005\162\163\035\081\074\249\071\215\140\089\011\029\214\114\158\034\074\041\153\061\119\017\007\015\029\117\244\126\241\042\032\174\125\075\122\116\143\099\211\166\237\076\124\227\099\050\179\206\249\213\212\152\167\030\034\055\055\151\239\127\088\141\047\193\117\062\162\041\089\240\197\018\214\172\077\226\181\087\158\038\038\038\018\211\180\195\226\219\182\239\102\225\194\165\142\125\042\253\085\170\018\033\106\057\173\139\178\024\253\185\185\030\170\084\173\068\251\219\090\056\250\087\098\090\022\071\143\158\224\216\241\083\126\227\012\240\233\148\185\076\157\054\191\008\037\013\008\112\179\117\235\046\230\205\255\166\128\238\047\204\136\002\002\220\060\052\236\110\066\066\130\121\243\237\079\152\051\103\049\154\166\249\105\108\255\248\238\188\244\242\219\236\219\119\200\094\097\103\217\153\183\221\191\236\227\207\207\188\202\189\067\006\112\219\109\045\252\066\249\117\239\065\254\250\236\223\057\125\250\044\001\001\174\018\005\127\069\042\200\118\128\106\149\249\034\186\188\060\015\189\123\117\244\079\107\093\215\056\118\236\036\233\233\153\052\138\173\227\128\111\171\169\057\243\190\038\053\053\029\183\187\096\236\222\167\203\063\251\108\001\007\014\030\041\118\036\250\116\123\203\022\183\114\123\239\078\152\094\131\105\159\047\032\053\053\221\047\228\214\173\154\242\240\136\033\124\181\232\007\132\016\152\166\133\097\024\124\250\233\092\164\020\060\240\167\129\126\207\092\211\052\038\127\050\155\229\043\214\019\018\026\226\176\161\050\224\038\101\029\110\110\219\166\025\111\076\028\135\148\182\208\243\242\060\044\095\190\142\189\251\014\161\105\026\094\175\109\232\166\076\155\199\015\063\172\246\079\127\159\243\228\003\086\074\201\222\125\135\152\049\115\225\005\253\130\168\168\008\006\036\244\162\066\197\104\086\174\088\199\179\207\255\211\111\056\149\082\116\234\216\154\156\220\092\190\253\118\037\110\183\139\067\135\143\179\097\227\022\158\253\203\072\098\098\034\253\247\220\176\097\043\051\102\046\036\044\044\180\148\244\126\009\018\040\091\175\215\100\244\168\161\004\007\007\249\019\237\153\153\231\248\124\250\023\012\188\171\143\227\024\233\100\103\231\176\121\243\014\178\179\115\049\077\011\211\052\243\189\044\127\085\156\016\240\249\244\047\109\021\114\001\191\160\091\215\118\196\181\111\133\097\120\249\233\167\159\217\188\121\007\154\166\097\024\038\049\049\081\212\174\093\131\143\038\207\036\045\045\131\023\095\126\139\166\077\027\050\100\112\002\134\097\123\182\007\014\030\225\193\225\207\112\228\232\009\127\244\245\154\018\128\047\220\220\185\083\027\218\223\214\194\113\100\192\227\241\242\206\187\083\072\232\223\131\010\049\081\126\246\177\231\215\003\252\176\108\013\149\042\087\032\032\192\077\080\080\160\255\021\016\224\038\052\052\216\239\225\030\058\116\148\153\179\190\042\054\080\231\155\025\161\161\033\012\188\235\118\170\215\168\206\166\205\059\120\225\111\147\056\115\038\021\093\183\133\016\223\183\027\074\065\183\030\131\089\179\102\035\247\056\052\212\231\133\207\156\245\021\251\246\029\034\052\036\168\064\092\169\076\072\010\246\002\130\082\023\132\203\165\051\104\096\095\162\163\035\241\122\189\184\092\046\086\253\184\150\031\150\173\097\222\156\127\021\008\136\197\196\068\050\230\169\097\004\007\005\097\041\005\234\124\036\052\052\052\024\033\004\051\102\046\036\105\211\118\014\031\062\198\130\047\150\112\199\128\158\220\124\115\045\191\016\011\251\005\009\253\123\048\113\210\199\028\062\176\223\169\237\041\104\216\115\114\114\201\202\202\070\008\193\154\117\155\168\091\247\070\255\103\050\210\051\241\122\013\220\110\055\150\101\150\037\254\150\022\024\084\233\030\164\140\166\228\210\163\043\072\180\103\210\169\099\091\198\140\121\136\192\000\183\195\134\242\120\097\252\036\226\227\187\211\174\109\115\063\088\000\225\225\097\052\109\210\144\216\134\117\104\020\091\151\070\177\117\105\220\168\030\141\027\215\195\052\045\142\028\057\065\163\070\117\185\103\072\002\135\015\031\103\237\218\036\170\086\173\068\203\150\183\022\169\025\245\009\118\239\222\131\124\244\241\116\034\035\195\121\241\111\099\104\080\255\022\012\195\196\229\210\089\180\120\025\027\146\182\242\205\215\083\200\200\056\199\228\201\179\184\235\174\062\132\134\134\000\112\211\077\055\176\248\155\229\156\058\117\186\008\033\040\173\148\136\163\067\247\201\210\036\183\190\104\103\084\084\036\137\119\244\034\038\058\210\095\041\176\102\237\038\114\115\243\232\211\187\115\017\154\105\089\086\001\149\146\117\046\155\079\062\157\195\027\111\078\230\212\169\051\132\132\004\209\189\107\123\218\180\110\198\083\079\060\136\066\048\123\238\215\249\252\002\203\223\150\082\138\147\039\207\048\114\212\088\118\238\216\078\155\182\173\232\212\177\141\063\160\118\230\076\042\091\183\237\226\209\081\247\017\030\022\202\035\015\015\161\090\181\202\124\062\253\011\191\032\107\214\172\198\043\047\255\153\240\240\240\050\053\192\128\146\008\177\095\216\229\093\170\052\004\224\245\122\105\216\224\022\006\222\213\007\203\178\208\117\155\233\188\243\238\020\090\181\106\066\229\202\021\048\012\211\113\130\108\227\106\199\137\036\166\097\050\117\218\060\070\063\058\142\021\043\215\083\171\086\117\058\117\106\067\124\191\110\132\134\133\096\089\022\053\106\092\071\165\074\049\108\222\188\131\121\243\190\177\219\144\182\125\240\057\109\043\087\253\068\210\198\045\052\110\210\156\231\159\125\196\015\162\148\146\077\155\183\019\021\025\078\247\110\237\241\122\013\042\086\140\097\236\115\143\178\120\241\050\142\029\059\233\111\167\111\159\046\012\025\220\159\172\172\115\101\080\016\172\148\064\128\016\251\037\136\195\254\105\113\149\151\105\154\184\221\046\070\012\031\076\096\096\128\095\040\107\215\109\098\247\238\189\252\161\121\035\255\072\247\149\145\164\164\164\113\252\196\041\094\158\240\054\029\058\015\100\253\250\159\233\031\223\131\247\223\123\153\190\125\186\248\219\245\249\046\055\222\088\147\137\255\247\060\161\033\065\204\152\249\149\237\207\248\003\121\130\101\203\215\242\231\167\095\225\204\217\052\070\143\026\202\077\055\221\224\127\142\245\235\055\243\246\059\159\210\185\083\091\127\144\205\178\044\218\180\105\070\108\108\093\102\207\089\228\208\101\155\137\253\233\254\059\169\091\247\038\039\153\047\074\087\005\217\079\117\088\154\074\109\041\013\039\216\167\126\154\054\141\165\087\207\014\005\060\214\137\147\062\162\067\135\214\116\234\216\006\041\037\046\151\206\218\117\155\248\250\155\229\060\243\215\215\104\209\042\158\125\251\015\241\248\099\015\240\214\155\227\233\115\123\103\199\000\250\132\165\021\136\158\246\232\030\071\183\238\113\236\218\181\135\213\107\054\250\013\177\199\227\229\163\143\103\113\096\223\033\238\190\059\158\001\009\061\010\204\178\121\243\191\037\241\142\094\212\173\123\163\127\016\248\108\200\132\151\198\176\119\223\033\118\236\248\005\077\211\176\148\162\094\221\155\152\244\250\088\034\194\067\157\068\079\233\110\175\100\042\181\069\010\228\078\165\172\171\014\069\251\028\173\071\070\222\235\231\253\066\008\150\175\088\199\182\237\187\105\221\186\041\000\027\054\108\229\197\151\222\228\161\017\127\165\111\252\003\120\060\094\038\127\244\015\062\120\255\085\006\036\244\040\208\201\243\000\225\128\104\131\021\022\022\194\144\063\198\019\024\232\230\133\241\147\252\204\103\197\202\245\124\185\112\041\177\141\235\241\226\248\039\136\136\008\247\027\229\025\051\023\018\016\024\192\144\193\009\126\085\229\251\159\082\010\183\219\069\167\142\109\120\252\169\151\056\115\054\021\221\241\027\218\182\105\070\183\110\237\201\201\201\045\173\072\168\175\058\066\009\228\078\093\083\222\093\022\090\150\016\034\236\074\179\098\046\151\206\233\019\167\121\226\169\135\184\189\087\071\076\211\242\023\065\125\248\209\076\220\110\023\129\001\110\158\254\203\107\044\092\248\029\059\119\236\166\093\251\086\172\088\054\147\070\177\117\009\013\013\193\052\077\060\030\111\177\041\202\162\137\029\069\183\174\237\185\181\073\044\091\127\222\202\103\159\047\160\110\221\155\120\229\181\119\241\122\060\012\030\220\159\154\053\171\225\245\026\184\092\058\201\201\123\120\125\226\135\124\248\193\107\254\218\211\188\060\015\223\255\176\154\184\246\045\009\010\010\196\178\044\250\220\222\153\163\071\079\176\100\201\074\006\013\236\011\064\096\096\000\255\120\237\175\108\220\184\149\253\007\142\248\063\123\117\234\071\008\165\084\166\166\140\093\122\106\234\142\195\145\209\177\187\133\144\205\149\237\117\104\151\171\122\060\030\047\053\110\168\078\151\206\237\112\185\092\120\189\094\060\030\139\009\175\188\195\188\121\223\016\022\030\194\200\071\198\018\016\224\166\081\227\122\028\063\121\154\208\208\016\222\255\247\231\108\254\057\217\230\233\136\075\014\136\043\103\118\156\056\113\154\148\180\044\062\250\120\022\081\209\017\172\090\185\142\251\238\187\139\049\079\014\115\146\055\022\030\143\135\037\223\173\228\142\001\061\105\216\160\014\082\218\033\230\007\031\122\134\117\235\127\230\237\055\199\211\179\071\007\135\037\105\244\235\219\141\015\063\158\193\145\163\039\168\126\189\093\021\093\169\082\012\061\186\199\241\238\191\166\149\006\037\181\132\016\026\206\110\190\186\157\158\097\141\016\178\057\202\084\151\059\001\052\077\146\154\146\070\191\190\093\233\217\035\206\239\116\109\218\188\157\233\051\191\196\107\216\049\252\094\189\058\242\199\187\227\169\080\033\138\126\253\031\100\205\154\036\076\203\014\134\093\169\110\117\187\093\068\068\068\176\109\251\046\178\179\115\169\122\093\085\030\027\125\191\019\023\178\001\221\252\115\050\121\121\030\070\061\050\020\175\215\203\142\029\191\240\198\091\147\153\049\243\043\116\093\099\226\164\143\168\115\075\109\106\214\172\134\105\154\092\127\125\021\218\181\253\003\091\183\238\164\074\229\138\254\104\234\171\175\060\077\242\206\095\089\185\234\039\002\003\003\174\098\022\040\133\144\040\097\174\241\121\194\160\196\074\148\026\125\185\234\199\023\110\174\087\239\102\030\027\125\159\063\137\001\176\103\207\001\246\254\122\128\251\239\191\139\065\003\251\210\182\077\115\220\110\023\015\141\120\150\212\212\012\116\093\067\211\053\002\002\220\087\149\099\182\253\008\059\202\154\208\191\007\013\026\220\226\215\237\089\089\217\172\089\147\068\189\122\055\019\028\028\196\162\175\151\241\244\211\175\176\251\151\125\068\069\069\160\105\146\239\190\253\129\037\075\127\100\248\176\187\253\089\180\046\157\219\050\127\193\018\050\050\178\136\137\137\116\194\214\026\035\134\015\102\197\202\245\005\108\199\021\135\162\149\088\233\143\005\025\186\245\163\101\025\217\078\085\180\186\116\089\042\148\178\024\061\106\040\077\154\052\068\041\219\030\028\057\122\130\157\187\126\101\217\015\051\153\052\113\028\029\059\180\198\237\118\177\122\077\018\223\045\093\133\082\150\191\003\062\039\236\074\094\118\194\071\039\045\061\131\190\125\186\048\246\185\081\126\103\076\074\201\172\057\139\200\206\201\161\102\141\106\220\059\244\009\158\124\234\037\002\131\002\185\238\186\042\120\189\094\188\094\131\240\200\104\062\252\112\058\063\255\156\092\224\153\218\181\109\206\174\221\191\022\096\115\189\122\118\224\185\103\071\145\153\145\085\108\078\251\018\245\191\102\089\070\182\161\091\063\250\004\032\207\157\218\126\018\216\032\132\084\151\090\029\097\199\211\077\110\185\165\054\119\012\232\089\032\089\081\181\074\069\254\242\244\195\220\214\238\015\004\007\005\226\245\026\100\103\231\050\117\218\060\142\029\059\089\090\137\109\164\148\100\103\231\080\187\118\013\070\062\124\015\049\049\081\254\100\202\129\003\071\088\180\248\007\090\181\184\149\103\159\255\039\075\190\091\069\239\094\157\120\247\237\023\185\177\118\013\188\094\003\001\232\046\157\159\183\036\243\193\135\211\209\052\205\079\075\043\086\140\166\117\171\102\254\190\218\229\232\058\247\015\077\100\208\160\190\254\129\124\005\213\016\010\216\224\096\046\117\223\022\238\002\049\015\068\220\165\206\000\041\037\217\057\185\012\031\246\071\162\163\035\001\229\167\105\190\026\122\223\104\114\185\116\146\054\109\099\233\247\063\226\114\149\078\102\201\055\000\130\131\131\024\063\246\113\090\181\108\226\175\094\075\073\073\231\145\209\227\088\183\126\051\153\025\089\252\186\247\032\083\167\076\162\253\109\045\072\184\227\033\214\173\223\108\151\147\043\123\143\239\176\176\080\230\206\255\134\206\157\219\145\208\191\187\127\112\020\174\192\176\044\069\149\042\021\121\229\229\063\147\180\105\059\007\015\030\033\032\224\178\236\129\083\007\040\230\057\073\212\243\229\233\088\222\047\044\203\204\006\121\081\053\228\027\121\173\090\054\161\123\247\246\023\228\199\118\217\183\135\233\211\191\228\192\193\035\151\188\082\229\210\216\151\135\091\027\215\163\111\159\046\054\008\142\074\088\245\227\122\054\038\109\181\019\254\066\240\213\151\031\209\165\115\091\230\206\251\154\111\190\093\073\199\014\173\168\091\247\070\063\001\144\082\146\145\145\197\159\159\158\192\142\228\095\252\201\157\226\125\029\069\181\106\085\184\243\142\222\151\155\037\083\032\053\203\050\179\177\188\095\216\111\057\229\233\144\168\165\165\237\060\040\132\250\218\046\235\083\230\133\059\111\255\028\144\208\131\026\213\175\115\138\086\075\022\194\150\173\059\089\240\229\018\194\066\175\184\156\175\216\236\151\020\146\007\031\024\068\104\104\176\109\015\052\141\172\172\108\222\125\111\026\153\153\231\248\191\127\060\203\252\057\255\162\126\189\155\201\202\202\230\131\015\103\128\229\033\033\161\039\175\077\120\006\016\254\184\084\080\080\032\039\078\158\097\218\180\005\142\113\191\176\031\242\192\159\238\162\126\189\155\047\184\230\160\016\254\166\016\018\033\212\215\246\118\151\246\126\171\005\190\105\041\249\111\080\023\220\098\088\211\036\153\089\231\104\214\180\033\137\003\122\023\008\043\023\034\091\126\227\053\117\218\124\078\159\078\041\053\087\094\008\065\118\078\046\137\137\189\137\239\215\173\064\052\244\203\175\150\018\020\020\192\007\239\191\194\240\135\254\072\072\072\048\169\169\233\012\027\254\087\214\172\217\200\208\251\006\209\187\103\071\226\226\090\050\244\222\059\252\131\073\041\091\085\078\122\243\099\222\125\111\170\095\125\022\159\123\182\103\193\251\255\154\064\165\138\049\037\174\160\044\154\252\082\194\198\184\072\070\108\182\009\136\140\020\125\153\178\172\221\066\104\130\098\183\219\178\019\217\001\110\055\241\253\186\113\253\245\085\138\132\130\207\191\236\247\055\108\220\202\023\095\044\041\181\029\079\108\149\150\071\147\091\235\243\218\171\207\056\021\202\246\251\075\150\172\098\203\150\157\076\249\116\034\119\015\234\231\183\053\063\111\073\102\233\210\021\212\170\093\131\023\199\063\073\149\042\021\001\120\226\241\063\021\000\218\023\149\253\108\250\023\156\056\121\218\142\208\022\090\000\232\163\218\134\097\018\219\176\014\241\241\221\072\075\073\187\216\044\048\133\208\132\178\172\221\025\041\250\050\155\171\219\155\128\231\251\086\156\230\236\123\057\001\127\229\076\209\020\190\199\227\229\214\198\245\025\246\224\032\191\193\205\159\064\247\189\124\177\150\201\159\204\038\053\045\221\111\148\175\118\228\003\024\134\201\253\067\239\204\151\111\176\187\017\027\091\135\177\207\141\038\060\044\212\209\239\176\035\249\023\198\142\123\157\179\103\211\024\050\184\063\085\171\086\242\215\003\085\170\024\195\216\231\070\059\139\054\236\200\104\096\096\000\091\182\236\100\222\188\111\252\005\003\069\251\038\208\029\031\230\249\103\071\209\167\111\087\178\179\179\047\032\004\127\225\219\004\103\103\069\127\180\033\095\216\225\160\002\100\110\173\152\228\192\076\238\066\200\010\133\179\100\246\072\211\120\255\095\019\168\092\169\002\153\153\089\228\228\228\145\157\157\091\224\117\238\092\054\121\121\030\214\172\221\196\155\111\127\066\102\230\185\139\046\144\187\084\001\100\100\100\242\232\232\251\024\243\228\048\132\144\005\098\071\097\097\161\254\197\114\190\209\252\210\203\111\049\103\214\023\180\105\219\146\009\047\143\033\052\036\216\063\155\003\002\220\212\169\083\155\173\219\118\057\245\254\110\127\244\117\215\238\189\068\068\132\081\163\250\117\100\101\101\147\147\083\176\143\217\057\118\063\003\002\003\208\117\157\085\063\110\032\047\047\175\056\033\216\123\201\041\115\079\090\021\115\036\167\079\171\252\059\104\233\005\197\020\167\145\188\194\067\116\236\004\033\228\039\074\025\086\097\231\088\008\152\062\227\075\022\127\189\028\211\048\138\173\104\244\213\241\172\089\147\196\201\083\103\074\141\249\088\150\069\124\124\119\070\012\031\130\174\023\093\253\126\254\111\123\164\046\253\254\071\102\207\089\204\013\055\214\230\237\055\199\083\181\074\037\191\112\132\176\215\015\196\196\068\209\176\254\045\044\250\242\059\194\194\066\240\122\013\164\020\028\060\120\148\127\190\254\001\201\059\247\096\120\075\238\167\203\229\098\249\242\181\100\102\158\043\097\069\190\082\206\238\235\019\072\078\246\020\222\230\184\152\245\060\227\004\204\214\035\163\181\117\066\106\077\236\045\137\011\006\232\236\080\243\165\235\236\082\097\061\074\017\224\118\177\116\201\052\098\027\214\117\066\202\162\088\134\034\165\096\247\238\125\244\075\024\198\238\228\093\060\057\230\097\038\188\052\198\241\079\100\129\126\104\154\100\214\236\069\060\050\122\028\185\185\121\206\074\119\229\047\220\186\020\183\072\041\074\138\226\154\066\072\077\089\230\230\180\020\179\021\036\026\048\094\229\111\084\022\085\086\201\002\146\061\074\048\230\124\243\133\074\041\116\089\100\225\114\073\175\210\044\115\073\028\208\139\122\117\111\114\000\186\048\069\254\236\243\005\028\058\176\159\174\221\059\242\228\019\015\248\023\111\023\102\116\074\041\226\227\187\209\177\067\043\135\205\156\031\221\154\038\046\169\143\037\171\087\167\162\084\048\198\062\147\038\185\200\150\031\197\136\205\222\217\041\253\236\182\239\045\203\156\042\132\174\059\007\237\020\104\182\040\235\041\254\117\245\224\219\225\227\155\111\172\201\240\135\254\136\148\090\177\139\186\125\065\057\143\215\203\143\171\055\178\248\235\101\120\012\072\073\073\227\196\137\211\126\079\182\056\053\226\118\185\120\115\210\011\132\133\133\144\151\119\126\063\162\171\235\167\050\132\208\117\203\050\167\166\159\221\246\125\073\199\159\148\032\186\100\001\008\045\180\194\026\077\201\251\065\004\149\086\217\202\149\056\092\225\225\097\188\247\206\075\180\105\221\204\031\104\043\073\088\199\143\159\226\177\199\199\179\035\121\015\033\033\033\028\060\120\148\000\183\155\078\029\219\160\235\090\017\193\157\207\136\185\057\115\038\133\164\164\237\151\148\020\186\152\185\002\041\064\165\122\053\163\191\055\251\116\054\036\023\155\119\151\037\055\144\040\178\079\039\159\176\044\115\132\125\186\144\042\247\227\254\124\107\011\106\215\170\206\013\053\175\047\016\238\046\206\248\154\166\201\156\185\139\089\189\038\201\225\240\038\065\065\001\044\254\122\025\201\201\123\074\012\049\248\082\146\195\030\184\187\148\118\235\085\150\016\082\090\150\057\034\251\116\242\009\223\038\136\197\199\166\047\120\057\027\118\199\196\190\037\133\235\017\165\188\229\126\064\131\015\156\042\149\043\018\224\171\180\040\142\101\059\159\061\113\226\052\089\249\022\125\248\132\120\253\245\085\008\015\183\179\174\069\212\151\243\051\039\059\135\035\199\078\094\229\052\087\134\016\046\221\082\222\183\211\207\110\027\117\177\195\029\046\118\047\231\100\164\083\034\050\038\237\071\033\100\203\242\222\073\203\039\004\143\199\123\193\145\233\019\130\203\229\042\162\066\164\180\215\039\095\044\014\037\132\184\170\004\145\029\239\209\053\165\172\245\105\103\035\219\065\037\117\177\019\151\254\163\055\239\046\012\226\165\060\110\073\070\241\210\182\189\084\087\017\042\191\178\205\187\255\183\125\125\233\092\087\188\125\253\165\002\104\066\156\158\153\186\125\173\082\234\078\129\112\110\248\219\157\195\251\159\006\190\064\088\074\169\059\109\240\227\244\075\001\255\114\102\064\065\163\028\221\040\065\008\049\219\009\093\255\158\103\130\111\228\043\165\084\098\122\202\214\121\151\123\162\210\021\024\252\252\135\248\232\206\081\038\234\119\120\142\140\114\082\112\194\082\202\184\051\061\101\199\188\043\057\073\233\010\064\075\242\066\051\087\122\202\142\121\074\145\040\016\166\227\039\152\191\035\240\077\033\164\020\008\083\041\018\175\020\124\174\092\117\216\167\005\165\167\108\153\143\101\116\080\138\147\246\193\151\202\248\029\128\111\008\161\105\074\113\018\203\232\096\159\033\102\159\046\117\069\236\238\202\031\100\133\001\113\122\106\234\142\213\152\158\150\074\169\181\066\184\124\198\071\253\055\034\111\071\055\093\186\082\106\045\166\167\229\213\158\162\119\129\088\208\165\094\007\045\072\212\114\115\087\164\230\230\092\063\037\032\200\140\148\066\107\101\219\022\101\252\247\216\005\101\216\199\160\107\210\082\214\091\233\103\245\065\185\185\091\083\124\167\140\092\085\184\165\180\252\036\254\119\156\045\229\172\130\138\062\040\036\106\169\103\182\077\151\202\106\174\148\057\089\008\041\243\025\104\235\218\002\222\049\180\066\074\165\204\201\082\089\205\109\240\253\135\048\148\074\127\254\119\164\121\081\224\175\217\035\205\011\181\107\031\111\014\113\122\068\116\234\061\066\136\199\133\144\013\237\189\130\044\043\159\239\240\091\159\198\160\124\156\222\158\173\002\165\172\237\074\169\137\233\041\081\083\108\003\091\186\199\152\151\135\000\040\058\098\234\187\035\162\245\193\182\032\068\067\187\163\166\099\224\016\229\044\012\095\017\178\002\161\011\167\040\092\041\229\000\111\076\179\083\136\101\051\234\203\081\000\133\103\131\237\073\071\085\048\187\040\165\238\005\122\011\033\067\125\059\104\057\251\086\231\159\025\162\244\000\247\131\046\108\070\099\055\175\148\149\005\044\018\066\124\154\122\070\091\122\158\207\151\221\168\047\111\001\148\032\008\136\136\104\084\075\104\244\001\226\129\230\066\106\097\062\188\108\129\168\124\229\242\034\191\064\196\005\128\246\141\112\223\082\080\105\171\151\243\095\087\150\153\009\108\004\022\040\147\133\233\233\091\247\023\154\181\101\014\252\111\033\128\194\130\128\124\017\195\010\021\154\085\245\090\102\091\132\121\155\064\182\084\168\186\002\017\081\120\027\130\130\056\023\223\157\194\223\081\168\116\129\216\165\176\214\163\180\085\046\169\173\062\115\038\233\120\065\127\040\145\242\004\254\183\020\064\033\026\028\231\043\145\047\064\235\162\162\026\084\183\132\172\003\178\161\016\196\130\117\029\138\218\032\052\004\181\138\097\082\022\138\253\160\076\004\251\064\030\083\138\109\096\109\151\206\130\184\075\189\119\121\094\255\015\054\147\094\090\226\231\142\145\000\000\000\000\073\069\078\068\174\066\096\130"
	local TOTALS = CONFIG_DIR .. "/webhook_totals.json"
	local base, last = {}, {}

	local function signed(number)
		local text = tostring(math.floor(math.abs(number)))
		text = text:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
		return (number < 0 and "-" or "+") .. text
	end

	-- Đọc mọi chỉ số game đặt dưới người chơi, không đoán tên
	local function stats()
		local gui = localPlayer:FindFirstChildOfClass("PlayerGui")
		local list = {}
		for _, object in ipairs(localPlayer:GetDescendants()) do
			local parent = object.Parent
			local main = parent == localPlayer or parent.Name == "leaderstats" or parent.Name == "Data"
			if main and object:IsA("ValueBase") and not (gui and object:IsDescendantOf(gui))
				and (type(object.Value) == "number" or parent.Name == "leaderstats") then
				table.insert(list, { key = parent.Name .. "." .. object.Name, name = object.Name, value = object.Value })
			end
			if #list >= 12 then
				break
			end
		end
		return list
	end

	function Hook.valid(url)
		return type(url) == "string" and (url:match("^https://discord%.com/api/webhooks/%d+/[%w_%-]+$")
			or url:match("^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$")) ~= nil
	end

	function Hook.send()
		if not Hook.valid(config.webhookUrl) then
			return "chưa dán link webhook"
		end
		local sender = request or http_request or (syn and syn.request) or (http and http.request)
		if not sender then
			return "executor không có request"
		end
		local list = stats()
		if #list == 0 then
			return "chưa đọc được chỉ số nào"
		end

		local totals, fields = readJson(TOTALS) or {}, {}
		for _, stat in ipairs(list) do
			local value, text = stat.value, tostring(stat.value)
			if type(value) == "number" then
				base[stat.key] = base[stat.key] or value
				totals[stat.key] = (totals[stat.key] or 0) + value - (last[stat.key] or base[stat.key])
				last[stat.key] = value
				text = signed(value):gsub("^%+", "") .. "\nPhiên " .. signed(value - base[stat.key]) .. " · Tổng " .. signed(totals[stat.key])
			end
			table.insert(fields, { name = stat.name, value = text, inline = true })
		end
		writeJson(TOTALS, totals)

		local payload = {
			username = "Anxel Hub",
			embeds = { {
				author = { name = "Anxel Hub | Blox Fruit", icon_url = "attachment://ax.png" },
				color = 0x2ECC9A,
				fields = fields,
				footer = { text = localPlayer.Name },
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			} },
		}
		local function post(body, kind)
			local ok, reply = pcall(sender, { Url = config.webhookUrl, Method = "POST", Headers = { ["Content-Type"] = kind }, Body = body })
			local code = ok and type(reply) == "table" and (reply.StatusCode or reply.Status)
			return type(code) == "number" and code >= 200 and code < 300, code or reply
		end

		local mark = "AnxelBoundary7f3a"
		local body = "--" .. mark .. '\r\nContent-Disposition: form-data; name="payload_json"\r\nContent-Type: application/json\r\n\r\n'
			.. httpService:JSONEncode(payload)
			.. "\r\n--" .. mark .. '\r\nContent-Disposition: form-data; name="files[0]"; filename="ax.png"\r\nContent-Type: image/png\r\n\r\n'
			.. LOGO .. "\r\n--" .. mark .. "--\r\n"
		local done, code = post(body, "multipart/form-data; boundary=" .. mark)
		if not done and code ~= 429 then -- thử lại không kèm logo
			payload.embeds[1].author.icon_url = nil
			done, code = post(httpService:JSONEncode(payload), "application/json")
			if done then
				return "đã gửi (không kèm được logo)"
			end
		end
		return done and "đã gửi" or ("lỗi " .. tostring(code))
	end

	function Hook.start(menu)
		for _, stat in ipairs(stats()) do
			if type(stat.value) == "number" then
				base[stat.key] = stat.value
			end
		end
		task.spawn(function()
			local sentAt = -1e9
			while menu.screenGui.Parent do
				if config.toggles.autoWebhook and Hook.valid(config.webhookUrl) and os.clock() - sentAt >= config.hookMinutes * 60 then
					sentAt = os.clock()
					local ok, result = pcall(Hook.send)
					Hook.note = ok and result or tostring(result)
					if not ok then
						warn("webhook:", result)
					end
				end
				task.wait(2)
			end
		end)
	end
end

REQUIRES.autoWebhook = function()
	if not Hook.valid(config.webhookUrl) then
		return "chưa dán link"
	end
end

local function loadConfig(name)
	profiles.current = name
	useConfig(readJson(configPath(name)))
	writeJson(INDEX_PATH, profiles)
end

local function newConfig()
	profiles.current = "config" .. (#profiles.names + 1)
	table.insert(profiles.names, profiles.current)
	useConfig(nil)
	return saveConfig()
end

local function loadProfiles()
	local data = readJson(INDEX_PATH)
	if data and type(data.current) == "string" and type(data.names) == "table" then
		profiles = data
	end
	useConfig(readJson(configPath(profiles.current)))
end

local function startAutomation(menu)
	local function track(object)
		if object:IsA("Humanoid") then
			humanoids[object] = true
		elseif object:IsA("Tool") then
			tools[object] = true
		end
	end

	for _, object in ipairs(workspaceService:GetDescendants()) do
		track(object)
	end
	menu:connect(workspaceService.DescendantAdded, track)
	menu:connect(workspaceService.DescendantRemoving, function(object)
		humanoids[object], tools[object] = nil, nil
	end)
	menu:connect(runService.Heartbeat, stepMovement)
	menu:connect(runService.Stepped, stepNoclip)

	loadProfiles()

	menu.brain = task.spawn(function()
		while true do
			doing = think()
			task.wait(0.05)
		end
	end)
end

local function stopAutomation(menu)
	if menu.brain then
		task.cancel(menu.brain)
	end
	if menu.picking then
		menu.picking:Disconnect()
	end
	travelTarget, safeSpot = nil, nil
	stepNoclip()
	shared.AnxelCapture = nil
	restoreLag()
end

---Create an instance with properties.
---@param className string
---@param properties table
---@return Instance
local function create(className, properties)
	local instance = Instance.new(className)

	if instance:IsA("GuiObject") then
		instance.BorderSizePixel = 0
	end

	for property, value in pairs(properties) do
		if property ~= "Parent" then
			instance[property] = value
		end
	end

	instance.Parent = properties.Parent
	return instance
end

---Round the corners of an object.
local function addCorner(parent, radius)
	create("UICorner", { CornerRadius = radius or UDim.new(1, 0), Parent = parent })
end

---Outline an object.
---@return UIStroke
local function addStroke(parent, color, mode)
	return create("UIStroke", {
		Color = color,
		ApplyStrokeMode = mode or Enum.ApplyStrokeMode.Border,
		Parent = parent,
	})
end

---Give an object a glass surface with a lit edge.
---@return UIStroke
local function addGlass(object, transparency)
	object.BackgroundColor3 = GLASS_COLOR
	object.BackgroundTransparency = transparency

	local stroke = addStroke(object, GLASS_COLOR)
	create("UIGradient", {
		Rotation = 55,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.25),
			NumberSequenceKeypoint.new(0.45, 0.9),
			NumberSequenceKeypoint.new(1, 0.45),
		}),
		Parent = stroke,
	})

	return stroke
end

---Create a text object with the menu style.
local function createText(className, properties)
	properties.Font = properties.Font or Enum.Font.GothamMedium
	properties.TextColor3 = properties.TextColor3 or TEXT_COLOR
	properties.TextSize = properties.TextSize or 13
	properties.BackgroundTransparency = properties.BackgroundTransparency or 1
	return create(className, properties)
end

local function isPlain(value, depth)
	local kind = type(value)
	if kind == "string" or kind == "number" or kind == "boolean" then
		return true
	end
	if kind ~= "table" or depth > 5 then
		return false
	end
	local count, texts = 0, 0
	for key, item in pairs(value) do
		if type(key) == "string" then
			texts += 1
		elseif type(key) ~= "number" then
			return false
		end
		count += 1
		if not isPlain(item, depth + 1) then
			return false
		end
	end
	return texts == count or (texts == 0 and #value == count)
end

function Menu:reopen(notice)
	self.notice = notice
	self.root.Visible = true
	if self.openIndex then
		self:openPanel(self.openIndex)
	end
end

function Menu:showRecorder(text, onDone)
	self.root.Visible = false
	local box = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Size = UDim2.fromOffset(440, 52),
		Position = UDim2.new(0.5, 0, 0, 60),
		BackgroundColor3 = BACKGROUND_COLOR,
		Parent = self.screenGui,
	})
	addCorner(box, UDim.new(0, 12))
	local label = createText("TextLabel", {
		Size = UDim2.new(1, -96, 1, 0),
		Position = UDim2.fromOffset(10, 0),
		Text = text,
		TextWrapped = true,
		Parent = box,
	})
	local done = createText("TextButton", {
		Size = UDim2.fromOffset(72, 36),
		Position = UDim2.new(1, -80, 0, 8),
		Text = "XONG",
		BackgroundColor3 = ACCENT_COLOR,
		BackgroundTransparency = 0,
		TextColor3 = BACKGROUND_COLOR,
		Parent = box,
	})
	addCorner(done, UDim.new(0, 8))
	done.Activated:Connect(function()
		box:Destroy()
		self:reopen(onDone())
	end)
	return label
end

function Menu:recordSkill(weapon, key)
	if recording then
		return
	end
	recording = true
	local character, humanoid = getCharacter()
	if not (character and equipWeapon(character, humanoid, weapon)) then
		recording = false
		self:reopen("Không tìm thấy vũ khí " .. weapon)
		return
	end

	local id = weapon .. "_" .. key
	local taps, downs, lastUp = {}, {}, nil
	local function slot(input)
		return input.UserInputType == Enum.UserInputType.Touch and input or "mouse"
	end
	local began = userInputService.InputBegan:Connect(function(input)
		if isPointer(input) and not coveredByMenu(input.Position.X, input.Position.Y) then
			downs[slot(input)] = { x = input.Position.X, y = input.Position.Y, at = os.clock() }
		end
	end)
	local ended = userInputService.InputEnded:Connect(function(input)
		local down = isPointer(input) and downs[slot(input)]
		if not down then
			return
		end
		downs[slot(input)] = nil
		local moved = (Vector2.new(input.Position.X, input.Position.Y) - Vector2.new(down.x, down.y)).Magnitude
		if moved < 20 and #taps < 4 then -- bỏ qua vuốt camera
			table.insert(taps, {
				x = down.x,
				y = down.y,
				hold = math.clamp(os.clock() - down.at, 0.05, 3),
				gap = lastUp and math.clamp(down.at - lastUp, 0.1, 1) or 0,
			})
			lastUp = os.clock()
		end
	end)

	self:showRecorder("Ra chiêu " .. key .. " (" .. weapon .. ") như bình thường, chỉ chạm vào chiêu, rồi bấm XONG", function()
		began:Disconnect()
		ended:Disconnect()
		recording = false
		if #taps == 0 then
			return "Chưa ghi được lần chạm nào"
		end
		config.skillTaps[id], config.skills[id] = taps, true
		saveConfig()
		return "Đã ghi " .. #taps .. " lần chạm cho " .. weapon .. " " .. key
	end)
end

function Menu:testSkills()
	local list = enabledSkills()
	if recording or casting then
		return
	end
	if #list == 0 then
		self:reopen("Chưa bật skill nào")
		return
	end
	recording = true
	self.root.Visible = false
	task.spawn(function()
		local report = {}
		for _, skill in ipairs(list) do
			local ok, problem = pcall(useSkill, skill)
			local result = (not ok or problem) and tostring(problem) or "đã chạm"
			table.insert(report, skill.weapon .. " " .. skill.key .. ": " .. result)
			task.wait(1)
		end
		recording = false
		self:reopen(table.concat(report, "\n"))
	end)
end

local ACTION_TITLES = { roll = "roll fruit", shop = "đổi món muốn lấy" }

function Menu:recordAction(name)
	if recording then
		return
	end
	if not installHook() then
		self:reopen("Executor không có hookmetamethod, chưa ghi lệnh được")
		return
	end
	recording = true
	local noise, calls, listening = {}, {}, false
	shared.AnxelCapture = function(remote, method, args)
		local path, node = {}, remote
		while node and node ~= game do
			table.insert(path, 1, node.Name)
			node = node.Parent
		end
		if not node then
			return
		end
		local first = args[1]
		local signature = table.concat(path, ".") .. "|" .. (type(first) == "string" and first or typeof(first))
		if not listening then
			noise[signature] = true -- lệnh game tự gửi liên tục
		elseif not noise[signature] and #calls < 6 then
			table.insert(calls, { path = path, method = method, n = args.n, args = { table.unpack(args, 1, args.n) } })
		end
	end

	local label = self:showRecorder("Đứng yên 4 giây, đừng bấm gì...", function()
		shared.AnxelCapture = nil
		recording = false
		if #calls == 0 then
			return "Ghi được 0 lệnh. Thử lại, đợi hết 4 giây rồi mới bấm"
		end
		if isPlain(calls, 0) then
			config.actions[name], sessionActions[name] = calls, nil
		else -- tham số không lưu file được, chỉ giữ trong lần chơi này
			sessionActions[name], config.actions[name] = calls, nil
		end
		lastRun[name] = os.clock()
		saveConfig()
		local lines = { "Đã ghi " .. #calls .. " lệnh:" }
		for _, call in ipairs(calls) do
			local words = { call.path[#call.path] }
			for index = 1, call.n do
				table.insert(words, tostring(call.args[index]))
			end
			table.insert(lines, table.concat(words, " "))
		end
		return table.concat(lines, "\n")
	end)
	task.delay(4, function()
		listening = true
		if label.Parent then
			label.Text = "Giờ tự " .. ACTION_TITLES[name] .. " 1 lần, xong bấm XONG"
		end
	end)
end

---Track a connection for cleanup.
function Menu:connect(signal, callback)
	table.insert(self.connections, signal:Connect(callback))
end

---Handle mouse and touch dragging.
function Menu:bindDrag(handle, onStart, onMove)
	local activeInput = nil

	self:connect(handle.InputBegan, function(input)
		local inputType = input.UserInputType
		if inputType ~= Enum.UserInputType.MouseButton1 and inputType ~= Enum.UserInputType.Touch then
			return
		end

		-- Bảng đang mở thì khoá bánh xe và tay kéo phía sau.
		if self.openIndex and handle ~= self.panelHandle and handle:IsDescendantOf(self.window) then
			return
		end

		activeInput = input
		onStart(input.Position)
	end)

	self:connect(userInputService.InputChanged, function(input)
		if not activeInput then
			return
		end

		local isMouseMove = activeInput.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseMovement

		if isMouseMove or input == activeInput then
			onMove(input.Position)
		end
	end)

	self:connect(userInputService.InputEnded, function(input)
		if input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1 then
			activeInput = nil
		end
	end)
end

---Move a target by dragging a handle.
function Menu:bindMove(handle, target)
	local dragStart, startPosition = nil, nil

	self:bindDrag(handle, function(position)
		dragStart, startPosition = position, target.Position
		self.moved = false
	end, function(position)
		local delta = position - dragStart

		if delta.Magnitude > 8 then
			self.moved = true
		end

		target.Position = startPosition + UDim2.fromOffset(delta.X, delta.Y)
	end)
end

---Let an object rotate the wheel by dragging or scrolling.
function Menu:bindWheel(object)
	local startY, startIndex = 0, 1

	self:bindDrag(object, function(position)
		startY, startIndex = position.Y, self.selected
		self.dragged = false
	end, function(position)
		local delta = (position.Y - startY) / self.scale.Scale
		if math.abs(delta) < 10 then
			return
		end

		self.dragged = true
		self:select(startIndex - math.floor(delta / ITEM_SPACING + 0.5))
	end)

	self:connect(object.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel and not self.openIndex then
			self:select(self.selected - math.sign(input.Position.Z))
		end
	end)
end

---Create a round header button.
function Menu:createCircleButton(text, offsetX, callback)
	local button = createText("TextButton", {
		Size = UDim2.fromOffset(32, 32),
		Position = UDim2.fromOffset(offsetX, 14),
		Text = text,
		TextSize = 18,
		ZIndex = 8,
		Parent = self.window,
	})

	addCorner(button)
	addGlass(button, 0.84)
	self:connect(button.Activated, callback)
	return button
end

---Decode a base64 string.
---@return string
---Vẽ logo AX bằng Frame (bóng đen trước, nét trắng sau)
local function makeLogo(properties)
	local parent = properties.Parent
	properties.Parent = nil
	properties.BackgroundTransparency = 1
	local holder = create("Frame", properties)
	local z = holder.ZIndex

	local function draw(color, shift, layer, fade)
		local canvas = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5 + shift, 0.5 + shift),
			Size = UDim2.fromScale(1, LOGO_H / LOGO_W),
			BackgroundTransparency = 1,
			ZIndex = layer,
			Parent = holder,
		})
		for i = 1, #LOGO_RUNS, 4 do
			local x, y, width, level = LOGO_RUNS[i], LOGO_RUNS[i + 1], LOGO_RUNS[i + 2], LOGO_RUNS[i + 3]
			create("Frame", {
				Position = UDim2.fromScale(x / LOGO_W, y / LOGO_H),
				Size = UDim2.fromScale(width / LOGO_W, 1.08 / LOGO_H),
				BackgroundColor3 = color,
				BackgroundTransparency = level == 2 and fade or 0.5 + fade / 2,
				BorderSizePixel = 0,
				ZIndex = layer,
				Parent = canvas,
			})
		end
	end

	draw(Color3.new(0, 0, 0), 0.025, z, 0.55)
	draw(Color3.new(1, 1, 1), 0, z + 1, 0)
	holder.Parent = parent
	return holder
end

-- Hình nền vẽ bằng dải màu, không cần tải file
local WALL_ROWS, WALL_RADIUS = 210, 36
local WALL_CUTS = { 0, 80, 160, 240, 310, 380, 460, 680 }
local WALL_DATA = "0009e8e60323aa9569505a69065555a08a5e5a5a28b5d646856e416e6775e318286d4e248787055248c88b72409198f7949a0990774baaaa68958afaa78553b4b9c7642fffa57d49;000a57d4926e99743f2a27054272d6a68b6230abfa983371b0a57e3a5bcb1853d9d1c29240ddac791474c3af7e510d9d7bb578dfe8d45abf7fcee5dffffff6fffffffea;000ffffea578fffff374afefee4819e4d6ad91daa854e9ec6a512ea206a5232b579f845bbbead8b5fc8eae8c65cf5b1875dec8a98355f63af8a5dfffac895f;000ac8a62129a27c4e3b69d764b76b9a7b56894866742a3392744fc8590683adaea27342f12a47d54fff99724a;000966d470778d603e0b27142231647a492b2167e462628d98492d3f196422ffff492d44;000482d45647322951fff302a57;000302b57a383a367afff31306c;000553f1d2ce5442223a65a48284365d491f4c564502659d65522862d6e5a319436c512298b876d3a9d28f7645a628a7246af29f8353b3aa48553bc99e7742fffa67e4a;000a67e4a23a9c743f26e97713d2a27154282d6aa8f6630abda78133db1a27d371b1a77e3a5bcb1853d9d1c29240ddac791474c3af7e510d9d7bb578dfe8d45abf7fcee5dffffff6ffffffff2;000fffff3716fffff077ef8f6dc819e4d6b291da6854d9ec69502ea546d5a35b8ba47d53c5aac8258e94a87f52efca88154f63b18b5efffae895f;000ae8a620eda27c4d28da27c506078d663f7308e674290b845d39cfb93693ae9ba8825af12a78560fff9f7850;0009b734c03b99714c0778f65420b272442419f79482c216804627251924a2d3049c462efff4a2e44;000482d455ab342a51fff312b58;000312b589953a367bc81393579fff302f6b;0008a6e3a1938367334756451207585e461b8a7644b209715f491f9b4684d1e9f7826632a3a8e7541ac08b7243b47a18352bcda07a46fffa67e4a;000a67e4a137a37c4826e96713d2a274562a2d6a98f6630abba68033db1a17d371b1a77f40dd8c590441d2bc81474c4b07f510d8d7ba578e0e9d65abf8fdee5dffffff6ffffffff8;000fffff84dcfffffb716fbfcec77ef4f2da819e0d1b091da3834c9ec684f2da87765d36b579e754bbbea97c4edf9a97d50ec8a27a4cf63af8759fffad875a;000aa865a0ed9f774828da67d535909062389bd885b34c858c6336de99b7247f12a68864f88a58662fffa17b53;000a07a5303ba27a56077946c490b27247260ed71442619f7a492c216824627251934a2e28d9a4a2f37a9c4631fff4a2e45;000492e455ab352a51fff322b58;000322b589643b377cc2d3a367afff2f2f6a;000a380432409c783d500876a3097f7a5d2c9ff806431a7f8e7441abf8b7240b7fa28352bffa07943fffa67e4a;000a67e4a103a57d4926e96713d2a275572b2d6a88e6530abaa67f33db1a17d371b1a77f40dd7c58f441d2bd81474c4b07f544dce1ca578e1ead65abf8fdee5dffffff6ffffffff7;000fffff7371fffff64a8fafcef6e2fffff974affffed7b2fbf6d184ddccd9991da2844b9b8785f369ec654e2ba20634e2eb57a0784abbeae7e4dec8a37a49fffaa8456;000a882550ed9e75461dba87e5228da87f555559467389818a5d32cc0906337e60997044f4da3805cfff9d7a51;000a0795303ba17b56077956e4b0b2724a270ed714727164774c2e216834627251954a2f28d9c4a3037a9d4632fff4b2e45;0004a2e45647352a52fff322b58;000322b5992d3c377dc503a367afff2f2e69;000b68c550f8b58b565d19671388008f69349f0896d37a6c987642b26977a47ba2a88753c1ea37b46fffa67e4a;000a67e4a0cfa6804c23a9c743e26e95703c2a276582c2d6a68e6330abaa67f33db2a17d371b1a77f40dd8c28f441d3bc84474c3b180510dad7ba578e4ead65abf8fdee5dffffff6ffffffff6;000fffff62a2fffff5371f9fbe9441ffffff4dcfffffa647b7bbac6afafb3a577eacafa1881ae9e7591d9d834b9848e73429ec6b5029a206a4f29b579c7b4cbbeaa8352c8eaf7d48e94a37647fffa88053;000a67f520ed9d74451dba87f5328daa805733fa77c503f19e714259094673aa6f875e32bd3895e34e249c6d3df889e7851fff947048;000956f470779069450b2754d2b0ed714627164784d2f216854829251964a2f2c8a04930fff4c2f45;0004b2e465ab372b52fff332c59;000332c59a043d387ffff2f2e69;000be93562d3b891555a5a37b427879d773da1d957841a5aa7834da96af8853b4ba6864fbc3b08b55c3ba57b48fffa67e4a;000a67e4a103a77f4b23a9e743f26e956e3b2a2795d2f2d6a58e6130ab8a77d371b2a77e40dd7be8c441d7ba87474c3b380510ddd6ba578eae9d85abfafcec5dffffff4ffffffff5;000fffff523afffff42a2f8faea33dfffffe3a5fffff63d9eff0e640dd2d4cd4a86165625103236385ab181c2c6470f112681913142191d30292198442382a9ec493a1fabb816c43aef967443bf2aa8251e94a27547fffa57f51;000a47e500ed9c7545251a9835a2c8af82573b6a274476b9916237a33885e33bd38c6034dae9a6d42e9b9d6a3df8898704bfff906941;0008e663e0778a623e0b2774d2b0ed714425164784d2f1db80492a2c8a24a2ffff4d2f45;0004c2f465ab382b52fff342c59;000342c5999d3d3880c273b377cfff2f2e69;000c09557333bb94596dba7804783aa57d45a48a88346a83b79159abebe9764b32b3925bbe2b7935ec57a77d4ac92a67b48fffa77f4b;000a8804c137a67e4a23a9d743f26e956e3b2a27c5f312d6a88f6330ab9a87e371b1a67e40dd7be8c441d7ba87474c3b37f578eaead65abf9fbeb5dffffff0ffffffff5;000fffff5206fafbeb2d6fefffa30adddfd93a53d414340d181c214740d111b5101e21316472a2e3d95015213ca541d251da87262c20abb394131b57a77d4fb8bb58552c26a97a46c8e9e7d54cf5a77a48ec89e7447fffa37d4f;000a37d4e0ed9b7344216a982582c8b083573b6a275484a39f6f3e6b99264399bd8a6035e249e6d3ffff8d663e;0008c663d077865d390b2744b280ed714626164774c2e216864a2b2c8a24b30fff4e2f46;0004d2f46544392b51fff352c5a;000352c5a9723e3981ce03a367afff2e2e68;000c094543c7b8915558eab834b8e3a77b3fa38a68042a71ab8546aaaba945bae3bf9a66bffb7925dc71a87e4bcaaa67b47fffa57d49;000a77f4b103a77f4b23a9d733e2a27c5f302d6a78e6230ab8a77d371b1a57f3d9cdbb8e40dd6be8e441d7ba87474c6b4804a8c8bb8b510ddd6b6578e7e7d25abf3f7e45dffcffebffffffff4;000fffff3137fefff219ff5f6e31d3fffff523afffffa26ec5c6c32d63b3f3e30a181e1e33d0c111540d242839474282b3f91d1f282ca54222434aef171c27b57302923b8b51402bbf2a67b51c26b98958cc2a4733dfffa27c4e;000a27c4e0ed98704019fa57d512c8b184583f1a0734590b8b6136ae58d6338d379e6a41e9b9d693df88916945fff8d663e;0008b643c077845b370b2734a270ed714626164774c2f1db814a2b2c8a24a30fff4e3046;0004e30465ab3a2c53fff352d5a;000352d5a96f3f3982bc53d387ffff2e2e68;000c09559773a57a428fca77e45a4dad894faf5c39c67c0db99560c7da57b48cb6a27644fffa17945;000a37b47103a37b4723a99703b2a27e61322d6a78e6130ab6a57c371afa47d3d9ccbc8e40dd6be8e441d6b987474c6b77f4a8c7bc88510dad5b5578e1e2cc5dff2f7e1647fafce7ffffdfef0;000fdfef0137f5f7e519fffffff1d3e4e5e123a40434026e13171b2a20c10192d61b1f2e33d262940474282f3e5ab0e112867b191d307160c12257b2282d3eb2321243abbe15151ebf2261d1bc8eaf7f54d29a17442fffa27c4e;000a27c4e0ed98703f19fa47c50251a9825a2c8af815642ca1734667e96683d7309b663e9818b6136dae986a40e609d673cf88976f4afff8f6840;0008d663d077845b370b2734a270ed714626164774c2f216884a2b2c8a34b31fff4f3046;0004f30465ab3b2c53fff362d5a;000362d5b9763f3a83c643c377dfff2e2e68;000c7985f183bf94593adbe945d7c8ad844c914af884fb06c39d68c1bbb9661c8aa9834dcf8a17a46eb399743efffa17741;000a27843103a17a4523a9671362a27d62332d6a68e6230ab9a57c371b2a27d3d9d0bb90441d5ba874a8cbb887510d8cea55abe4e1c5647f1ebd2ffff3f6e4;000f4f4e10cfeeecd6137fffff616bd0d2cc1d32223272060e0f152a22c2d3a4a8131527510393d425dfbabaae67bd2d3c66e2b9baaa77e201f297b210102384d242a44c5a191717cf5a07c50d29b08552d5da6753afffa27b4c;000a27c4c0ed936e3b19fa27b4e251a882554a3a2744167e986a3d7e298693e9818b6236cfb906438e9b97693ff4d99714afff936a44;000906840077845d390b2734b280ed704626164794b2f1db814a2c2c8a44c32fff503046;0004f30475443c2c52fff372d5b;000372d5b90b403a84c2f3d387ffff2e2e68;000c1955f259b9935b444bf9964555bd96605c2b38c5581bad864eb4ebc9966d03a8824dd70a7814cfffb28c57;000b48e59103b08c5923aa07c422a2846a3a2d6a8906430abaa27a371b4a27e3d9cfb78d441d6bb894a8cbb5805abdbd3ab613e2d4b6bbee8dcc5fffe4e6cb;000e6e4c8068e2dec00cff9f8e4103cacbc316b1617192062c2d3c3d9121527510eae5cc578f7f1d974af4e8d877ecdc4b37e640413c84d0e161d8b523293ac26222731cc2111414cf52c2418d5dad8250dc59e7339fffa37c4e;000a37d4e0779d77470ed906b391dba37d502c8a88151642986a3cbd3875d34de98e6337f4d9b734cfff966d46;000926a42077835d390b2734b280ed6f45261db824b2d2c8a54d33fff513147;0005031475ab3d2d54fff382e5b;000372e5b914413a85c473d387ffff2e2e68;000c19a652f2b9955f50dc09e66579be9c645e5b28d55794ae8951b28b89566d0dab8451fffb59863;000b69a64137b7956423aab8a532a29a804f2d6ae966b30ab9a179371b4a17c3d9c8b288441d2b8854a8c2af795abcbbf90647cdc093e94d6cfb2fffd5d0ac;000d0cca5068e6e7bf09cc1c2a610315151b19f2c2b382d6272f4233d12182c371292835441e4e1bc578ccc1a07b2d9cea4819adab838812f2f298b514141e95022293acc2212634d29131114d5d48311fd91a47c54fffa78354;000a681530ed997343251ad875c5909d7042c0e805832dae8c6134f4d9e7750fff986f48;000936b43077835c390b27049260ed6e44241db834c2d2c8a64e34fff513147;0005131475ab3d2d54fff382e5b;000382e5c909413b86bc63f3982fff2e2e68;000bd945e174ba8d58388c39b613bdbf995f45dc5a0684c7bc9d6559cc4a067606b48d567e5af8750b03b48d5bd4caf8857fffb69b68;000b79c6a103b99a6c26eaf925f2a2ae936230ab7a078371b09e793d9baa379441bea4704dcaf9b6874ab6a575aefbaa77fdf9c2b591f97c3b793fffc0b28d;000d1c9a9034b6b19809c1619170cf0f141a137292d4226e242e3b2d6181a1b371b9b2883a5ccc596441baab7e84dbeb285881aea4838e940392a91d1b1b1ed291f293cd5d11131ad912f2213dc5997a56df9b88d5afffac865a;000a98457129a27c4e19faf885c251b58d656429e71429bd9a7144ae58d6537c49845d34d728e653ae9ba17950f4da17d54fff9b724b;000966e46077865f3b0b2744b290ed6e452519f7f4b2e2c8a64e34fff523147;0005231475df3e2d54fff392e5c;000392e5c8eb423b87bf13f3982fff2f2e68;000bc8f562e9b6884f3f2b98d55492be986359cb99059606b287516dbb67f4e959a87d47cacb1824cd16ab8454ef5b49365fffb69567;000b797692a2b59a6a30ab49d753a5a6926b441a48b584dc9880546af998651aefa18b5ddf9a79771f97a5946efffb6a382;00076675803423191e0cf292c4226e1920202a238372e2d6827b6230aafa07b3a5a38b597e6af94688e998885791d796c5b9503c332d9841e18189ec212837d5d1a2a3cdc51f180cdf99b7f5ce2cb48c5be60a47e4ffffaa845b;000a9835a0eda57f52251b68f67304b58f62590a2754867ea073467a69e7649946aa81549f8a67e50ae5976e40c0e8b6537cfb8e683ae9ba27b52f4da17e55fff997049;000946c4507786603b0b2784f2d0ed7147271db834c2d2c8a74e35fff533247;0005231485df3f2e55fff3a2e5c;0003a2e5c6903e38806c8403a7a714594d7c74c443d7b7723f39818fe433c88b0f413b86fff2f2e69;000c2905741ab5864c4b8b98e56520b58b556f9b7844ca41b17f47cb7b48249fffac8758;000ad885816bad8d5b26eba9f6f30ab89a6f4419074454dc80653d5787d663db23876f47df9887d53e948b795bf308b7b4df97928062fcb807a5ffff3d392e;0001b122106830294919f1f2a482061c1f2223a3936292a294876233d86734684d917c4f8e97f693d9507c67499b82d26289ec1b1c2ca2020243ad5d1c222ed91282840dc50d0818df953442fe2cb69e64e60a47f43fffa68053;000a57f520eda57e51216b48d602c8b98e62590a173496f49e7448981b08b639f8b08b5faaaa3794bc0e946b3ef12a07a53fff956c47;0009168440ed7544251db834e2b2c8a651365559b4735fff543247;0005332485ab402e55fff3a2f5c;0003a2f5d4673934746ad40397a6c0493f796e666567f70b6f5e8273160527f756453c7c76940397f870433c88a7e433c88fff2f2e69;000c08e553e6b8884d555b98d55a41b28048c82b8874ee26ac804afffa97e4b;000a97e4b16baa835119fac8655206b998672a2c19d7033dba9567371b18d603d99671444418a6438578765c31abb715b2ec5a786138df9726437e9479603fefc736135f3073633af63796a4cf975f5240fcb211e1dfff22212d;0002d2a3d137232a4219f221e271d32d282a23a7366502d66f5e365107c5e4081973653c9506553299b85d55479ec332f2ea201a1e25abb1c2735d291e222cd91262443dc5150d25df9413423e2cb09961e60a27c46fff9f7649;0009e74480ed9f764a216ae85582c8b38659590a072476b99d6f447a69e774b90bad8a639bdb48d63a33b28a5eb21a37746c0e9b7042ed69d744dfff916542;0009064410ed7c492a1db834e2b2c8a651364de9e4a35b976a383efff543348;000533249544412e54fff3b2f5d;0003b2f5d6ad40397b6e662547f70b6d5b827315d507e756443c7d77c413a84adc433c88fff2f2e69;000be8d543b1ba884d555b98e567cbb38249a41b38249be5ba8950dbeb18146fffb07d49;000b07d4916baf814f19fb08551206bd96652a2c49c6d33dbe96673d9a2764840d9e72435108f6b3caef7c6230c8e846737ec87c6133efc756033f30776a48f971e191afcb26243afff282a42;000242939103262b381371b1e3016b2a242219f59442b1d3705b4226e6e56324dc795d308197156319845e4d239ec65573da54191815abb1a2433d291c212dd91262646dc518112bdf9372c1de2ca98e5be609e7643fff9b7042;0009b70411649d734528da97e504de9d70426f4976a3d7e2986f43981af885cc0e9c6c3ecfb94693de249a6b40fff8f5e3b;0008e5d3b0ed7f4c2c1647b4d2c2c8a6503537aa54f33b9767383efff553248;000543248544422e54fff3c2f5d;0003b2f5d69b3f39826c0413a7d70b53487d744433b7e769413a84b14433c88fff2f2f69;000bd8c534b8ba8e55834b38149c82b9884fdf2b07f47fffb07d4b;000b07d4b19fac834e23abe99662a2c09d6833dbe98653d9a87b4b4749d7341abb96723ccf59b7744ec892723defc967e4ef30675c3df631f1c19f97292b3ffff262838;000242b330cf27293f1031f1c251372e2b2316b73694a19f876e402067e60354a894764571683622b9b8835e29a207f663fa87191712abb1e242cd291b2428d91242745dc50d0822df93f3324e2cab8e58e60986e38fff9b6d3f;0009b6c401649e6f4128da778495909a6d3d7e2966a3e9bda77f52c0e9c683acfb95653ae249c653dfff925e39;000915c38129784e29304a75035b9763373efff543248;0005432485df422f56fff3c2f5d;0003c2f5e2b738316a8bb453d8bbd0423b86fff302f6a;000bc8b52474b98b515abbc9058819b28148c5aba8950e2cae7c48fffaf7d4c;000af7d4c19faa834c23abc96612a2bd9b6633dbd99643d9a97f4b474a47844578a87c49a54a87a45d29aa834de94a57d42ec8a98751efc8c764ef30281f0cf63292a31f97252943fff272935;000242a3a09c2527490cf1c172a10332261a1378d7c5019f9673322a29e76484dc4e40368193f3942984654b2aa20866a40a54988569a873d342aabb151416aef212531d5d1f2631dc51c1316df9857152e2ca98b4cfffaa7841;000a8763e19f9b673928da073443b6a5734381d95683d9bda67c4ea33a87b4cc499a6438de99d673cfff935f38;000925d371297d4e291db854f2c2c8a5503533fa74f35b215f383dfff533248;0005331485ab432f56fff3d2f5e;0003c2f5e921463d8cc33413a85fff302f6a;000bd8c5040dbb8b50578bf92606afb6854b819b28148bf2bb8a51dc5b07d48fffaf7e49;000af7e4919fae824a23ac0955c30ac19a68371b9925e3d9aa7f49441a67b46bbeb88650df9b18750e60b68344e94b4844bec8ba976fefc503d2ef301c161df632b2b3ef9723253ffff272836;000222a420681d2b490cf201c1210392805b137ab8d5116b99773d26e58463a371323b4f4dc30487274a32477391d1a2f4f9b8191b1ea543c3633abb1d1a21d291e2437d9119131cdc5382d23df9695842ec8433525fff684c2a;00071522e0ed9b6d43164a470442519870383b69f72416b9996c3d7309c663f81d95673c8cf9f73479bda67a4ca6fa97848ae5a36e3dc0e9a6339dae9c683bfff926236;000905f37129814c2b1db874d2d2c8a1513637aa1513473070483dae5583a3dfff513147;0005131485ab432f56fff3d305e;0003d305e31139326d623403a82a14463e8dcb63f3982d38443e7bdbb3b367bfff302f6a;000bc8b5040dbb8b504dcbf935c5abbe925f6afb6854a8b5b28048bf2ba8950e2cae7b46fffae7d49;000ae7d4919fae824a23ac3985f2a2c39b6733dc098643d9ac804a441a77c468e9b88650df9b48756e60b78151e94bf8d62ec8a58266efc291811f302d2730f6329283bf9725273efff25262d;0001d272e068182a2f0cf1923221033e3f3f13743383519f2f395733d304d7a77e3247667e616274281911203795019213398421243ba87121c29aef1d2432cf51c2223d5d141a2fdc5262f42df9232e3ee94293559fff263042;000232c3c03b26313f0b23530290ed3b342b16457422e25197704528da076462c8a577413f19a6d3c6429a6d3e7a694663b9f8a87b4cb5c9f683bd72a06b3efff926136;000915f371297c4d2b3049a53395557754406f4634c3ec0e4d353dfff4e3047;0004e31485ab442f56fff3d305e;0003d305e35c3a336f841463e8cc90403a84cc8423b7ed3854497fd714f457ddbb3c3778fff302f6a;000bb8a4f40db9894f5abbe925f67bb6854b91db38149c26b7864de94ae7b46fffae7d49;000ae7d4919fad814926ec69c6333dc3986340daa7d45510b4814c819b4844d91dbb8953cf5bb8b54e2cb48448e60b9884fe94c8a071efc161008f3023282df971f2630fff212549;000242f4a09c32445e1373a437819f354a6f30a2d4d7051038486557832496f7b23549688811f293a91d1924259ec1d2438abb122526b231e2231cf51a1d2ad5d323851d91323e53e2c254345e94224351efc2b3d50fff293f4e;0002a3f4c03b2b404c0b21f405c19f2432392162f2e2b25137343128d4e3e2e2c86d471f304825a3333f90663f3b6a275464a39c653151a95683b7a695673c9bdab7f51ae5a36e3ec85a16c3dd37a57042fff925f35;000926037129784f2b3048d5a3e3f1825a3c590615542c0e48353dfff492f46;0004a2f4723a4d314ffff3e305e;0003e305e3493a336f7f6463e8ca27473e8ec7d413a85ca3413a80cee564b82d13584c81d83554a7ede13b3679fff312f6b;000bc8b5040db6864c5abc39663647b7884b6e2b37f47c26b4834aec8ad7a45fffae7d49;000ae7d4919fae824a23ac0965e2d6c59963371bf925b40daf7e44510b6834d77eb2824b950bc8a54c26bc8b54d5db6854fdf9c19553e60b98952e94a37d5aec8322017efc191925f30243148f97313f59fff364975;0003b4d76137324b7619f35487081933486c8b52d405f91d232a42984192031cf51a232bd291f2637d5d1d233cdf91c2629e94212a3afff293b4a;000293e4c251293b502c826313f33f312f323b65c443342c8d613d4a3a06c3e5559265387a695673d9bdb08455ae5a57040cfba67141fff915e34;000905e350ed7a522a2c8835f4251a665843730564a3dd3742313efff462e46;000462e4626e4c314f5df442f556af4a355e74a442f56fff3e305e;0003e305f2c73a326c854473e8ec33423b87c90413a81cee594c83d96564b7fdf33b3679fff312f6b;000bb8a4e40db185495abc09963716b08043fffad7b48;000ae7b4816bae7f492a2c19963371bf935d40daf7e46510b6834c819b17f4991dbb8852a54ba865ab57b88e4cc26b48c60cc2bc844fd5dcb9456dc5ab7c44df97f6955e2c604f44e943b3a43efc3a4d70f3039507afff344c72;000344a7133d344a748812e43698e933466d9842d3a589ec192434a2018212fb8b1d2332d2917212fe941c1c35efc172030fff162233;000182636164283b49251273b4b2c8213c5933f273e583b624313f42c35302d46844382e51a8e643b5559d6b3e590a56c376079c622b6b98669477309b66367e2976a328cfaa7c549bdb48959b21a67140cc0aa7345fff926037;0008f5f360ed7b583328d7861443f1675e466f4524b3cde93e2f3ffff422d45;000432d461d34b304e5ab442f5467b5b43736af5c447577e4530587b2442f56fff3f305f;0003e305f2b43b326c879473f8fc58423b87c90423b81cc8574b82cee594d83da9554a7edf33b3679fff312f6b;000b7874a40db183485dfbd986274aaf7f447e6ab7843dc5ab7b47fffb2804c;000b2804c1d3b3884f2a2c09a63371c0945e40db5834a578b6834c647af7c46819ae7c4691db88650bf2bb865ac8eca9451cf5b2894bd914e433ddc53e3943df9373859e2c3b4368ec8345082fff344b72;000344b7271632486e8e92f42689b83345649ec31405da541c2a3dabb13202fb571d2531fff1a212e;00019202d0ed121e302c82e3d4f3b6243c5542c2b3b494a3282f3451a2e2e2c555473a2c5906b51346079b6a3b642a16b376b99761297309364417e2916a3d8cfa686529bdb88e5ea33b88a59b5ca87142cc0aa7244fff8f5f37;0008b61370ed7a5f3c2167763453046d614651a56503ade93d303ffff3f2c45;000402c452d64b30515ab4530566475c44756af62497c71658417177e4632597b2442f56fff3f305f;0003f305f3243b336f841473f8fbe8443c8ac90423b82cc8564a83cee594d84d96564b7fdf33c367afff312f6c;000b7874a40db28247510b68b525abc09968716b3814c819aa7842b57a77844c26b1854fdc5b1804cfffb68852;000b6885319fb4885026ec0975f30ac3986140db989526e2a67a4584daa7e4991db48952a54b48b4faefbd885cb57bd8656bf2ce975bc26c99859c5aad814dcc25d4533cf5453c3bd5d324360dc532507ce2c3c4e7dfff344b72;000344b7267b334a6f74a2f426881933466c91d2b436e984273e66a202f4266abb1f3354b23152226b8b1a252fc5a1b2333fff1a212f;0001b212f216151e2d3042734483b6263c5342c22384c51a253d525901e2f395cc2b303260741372a67e8f5d306b9a667317309369337e29464428cfa585539bdbb9366a33b98f61b5ca97345cc0a87143de99f6a39fff896039;00088623b16474684721674654737a5f563b4a3554f38fff3d2c44;0003e2c4530a4a31515ab452f556af59416f77e453057fff3f305f;0003f305f3113b336f879483f90acf473f8fc7d413a84ca3443c82cee584d83d13594d83d96544a7fde13c377afff31306c;000b9894c3d9b48247510b689515dfbe95607e6aa784391da87640b57a57a47bf2b38954c5ab48c56d91b2824efffb78b55;000b78c5519fb6895230ac5996140db78b56544b58a546afa2794584da8814c91db38c57a54b0895eaefb5884eb57c19a60b8bbe9c64bbeab8a53c26444930c5a363837cc2374175cf53b4989dc5374e62e2c344c74fff354c73;000354c734a831486f4dc364d7467b243b617e631446b98433486cabb2e4267aef31435eb232d3d50b8b162438bbe152032c261b2433fff1c202f;0001c202f304131a2b3f126374d4a3263a4f4de2b38455cc273c5067e2e2c296b93e38337308f662676b9b703781d9d663c8cfa97b5c9bdb69166a33b79063b5ca87547bd3a67241cfba57140e249a6839f4d896238fff836640;0008267421647069493045c55393b6575139fff3c2c43;0003c2c4530a4a305067b483259fff3f315f;0003f315f27c3b326b8c4494091bb0443c8ac3347428bca3423c82d26574c82d71534980dce3d377bfff32306c;000bd8d503a5b7854b544b586515abb2894b67bb8884f7e6ac794491da87640aefa87643b57a67c49bbeb38b56cc2b6905cd91b4854ffffb98d58;000b98d5819fb88b5433dc4985e40db68b58544b48b54613a57b456af9f7844819a67e4b91db18d57a54af8658a87b08851aefb99456b23a38556b8b504446bbe3c364ac2638447bc8e38517acf52d5072dc5394a7cfff354c73;000354c7333d31486f40d354c734a82f466d4dc263d64578233a606472f466c84d34486c9b8233352b57314065b8b303d5fc26151e2fcf51c2332fff1d1f2f;0001d1f2f25117212e2c81d20323b6151d2b42c192434468222f404de27394d642283d4f6b923384873039272a7e2936f4581d9e76448949a734290ba3805a9bdae8c64a6faf885db97a4723fdaea0693cf4d87643bfff7a6c44;000796c451297368492515d573a304595237fff3c2c44;0003c2c454a8493155fff40315f;0003f315f2693b326b693443c897e3473e8c82e53488c879483f8fa4d494091bb0453d89bfb4f4c98c33514f9bcdb433c81d384b427fde13d377efff32306c;000c18f5030ab8864b647b8874d91da7753faefa67640bbeb38c57c8eb7905cd91b3864dfffb98d56;000b98d561d3bb8c5230ac6975b441b68650544b28751647a077446af9e7742819a57e4c8e9ad89579ecad8659a20b5894ea54bc9053a87aa8857aef554a3ab2337393db57303a4fb8b37496ebbe394f7ecc2384d72fff344c75;000344c75371344b71441243b615ab354c7374a2c456d7b231496f8812538559502a425ea202b425fabb243c58b232b3d65bf2364366c262e3c59c8e0f1f30d291c2431dc51a2229e941c1f31fff1a212f;0001a212f468161d2b4de1a27365552a39486422337486f4233d54730213a5276b2634427a62628287e23b2e1e8598c693f894a47c4c8cfa97c4790ba176449469e77539bda3815da33a3835cb97a0703fdae9e683bfff756f49;000746d4b0b271694928d5a5438fff3d2d44;0003c2c45474493154fff40315f;0003f315f2693b326b610433b867e3473e8c82e51468c879483f8fa85494091b8a453d89bd5524f9dc0d5453a0c9051509bcee403a82fff32306c;000c18e4f30ab684485dfb9874f91da7753fb23a57744bbeb08953c8eb78d59d5db4864cfffba8b54;000ba8b5416bba8a512d6c8995c40db6854c578ae814d6af9e764184da47f418e9ae865b950ac8058984ae84549b8ba90579ecb68d4ea20937857a5467554aa87443939abb3b364db23414c7db573f5184bbe334d76fff344c75;000344c752a2354d7333d263e63371253d634a8344b716e22f466e74a384a6e77e3145697b225395c8192137598812e456691d31496cb57294163c5a304463c8e2c415ccf51a2438d29131e2fd911b2531fff1a212f;0001a212f555141e2c5cc2736456072a3b4976b26394a7a62c3c4d7e22b394481d272c2e859302a238944d3b288cf785e4290b9c7754946a8794d9bd9d7344a6fa07743c859e683be248e663af4d80694afff736e49;000726b4919f5e573928d5a5337cc0493d46fff3f2f46;0003e2e46474493154fff40315f;0003f315f2d93c336e88c494092b78453d8abb0514f9cbd55554a1ca352519dd00403982fff32306c;000c08e4f26eb6844867bb8874e8b5a87640b23a87844b8baf844ec8eb58c55d91b5854cfffbb8953;000bb8a5416bbe8b522d6cb9a5c441b6844b716a77c467e6a97c4684da67d5b8e9aa854091daf8c44950ba975b984b08e669ec61413da20383942a542f3f53a873e4d6dabb3e4f7eb23344b84bbe334f68c26364c77fff344c75;000344c751d3374e752a2263d643d9374d754743249706e2344c6e74a25335277e243453819344b6e8e92b466fc26284163cc2314568cf5303f5dd5d13243ad91112032fff1a202e;00019212f51a19212e5cc111c2867e293a497302a34457e21d3b5b859263d518cf26262a90b403228946704c2a98199744b9bda47d4ea339c6f35ae59e703cc859b663bdae88663bf4d7b694afff726d48;0006f68471645c553781d4f493dc854f434afff423248;0004131485df473057fff40315f;00040315f2b43c336d81c494091b65453e8bbc25554a2cb652519dd00403a82fff32306d;000c3905123ab7854967bb8874e8b5a97741b23ab7945b8bb2864ec8eb78c53d5db7844cfffbb8853;000bc895319fc18e5223acb995b2d6ce9c5c441ba874d7e6b2824b84da97c58881aa7f518b5b88f558e9ba975a91da389539506a5b3c9843f3c3a9b83137529ec364574a203d4f7aaef324d77bbe374d6cc26354d76fff344c74;000344c7416b344c72206233a6030a374d783d9324872647334b6d67b314a696af213a566e219324e77e34496dbbe2b4463d29304568d5d2e415fdc5132233fff19202e;00019202e5cc18202d642101b2a6f429394781d223a4e8cf2b3c4d946242b309812e29259bd5c49349f8926e4aa33aa7c49aaaa36d38c499a643af12796b49fff6d6742;0006961400775f58371295a533576b504a3db5c594d4edae554650fff47364b;00045354b16b402e4a4a8483155fff40315f;0003f315f2c73c336e809494091a144a4093b65453e8bbc25554a2cb652529dd00413b82d13403982fff32306d;000c39052206b9884b5dfb9874f91dab7843aefa97a46b8bb3874fc5ab68c53d5db7844cfffbb8851;000bb885116bbe8a512d6cf9c5d441bd8950647b4824974ab183507e6b77f4c819ba844784dc39648881c2985c8b59b77598e9664a4a91d3c2f45984394b709b835567a9ec2b5578a54374a80aef344e75bbe394b7efff344c79;000334b760cf344b7316b243a6019f263d61206334a7126e364c7557830446e5df364c7264720375867b1b32516e22f4664716324a6bb232c436dbf22f4464cf5274068d29263e64d91324463dc52f415be2c142132fff19202e;00019202e60718202e6b9101a276f40e1f307301d334376b293947859273741946213d5998125394b9bd232a2d9f831281fa33594128a6f8f6842aaaab794eb21a36637b5c9b6737c0e9c663cdae7e6a45f12756b48fff635d3a;000605a370b25b5434730514c3d859534d439bd655b56aaa675a58de95c4b57fff4d3b4f;0004b394e19f412f4b4dc473155fff40315f;0003f315f05d3e31600a848386c1183c30627f6494091b65463e8cb7846408bbc25554a2cb652519dd00413a82fff32306d;000c5925623aba8b4d6e2b5834e91dac7a41aefa77b46b57b0854fc8eb98b55d29b5844bfffba874e;000ba874e19fbc89502d6cb9a5e510b7864d77eb2824a7e6cc945d819c08c5884d8a6d49881503b328b5382f428e9373c6691d3c4d7f9503a51839b8374c79f97334a76fff344b7f;000364c7d0cf293a5f1032b3c6116b374a7319f354c7651034466c578384b755ab31436a5df20335661321345467b35496b6af384b73716314570cf52a4262dc52e3f69e2c2c3e5be940d202defc1b232ffff19202d;00017213019f131b2830418202d6b918202c730111a2876b151d2b7a625303f7e22b394a9462838459bd253c509f8233a4ea6f272725aaa533c2aae58a5f3db21a97246b97956438d3785663edae796946ed6736947fff5d5836;0005c573576b534d3f8595852479bd71655fa6f736662de964535dfff534053;000503d521d342304c510473055fff40315f;0003f315f0383e305f0835140760a854437b0ce52417a1183d316312b3c30637e3494091a144a4193b78463e8bbc254529fbe85554a1ca352519dcee413b83fff32306d;000c5925640db7884b647b7864d91dad7b43aefa77b46b57b18650c26b88c56d29b4824afffb9864e;000b9864e19fbc894f2d6c79559441bb8850613b6854a67baf8261716b8823777ec095577b2a8875e81948383284d2e34528b5414e7e8e93b4f82950344e769ec3b4a83a54364d7bf63324a75fcb385079fff344a74;0002b416a068263d640cf364b74137394d7b19f3149724a830476d510384a7254431466e5ab172e54613344c706af2f466c84d31486fcc22c4463d912e4067e602e4160e94283956ec81a283cefc111c2dfff19202e;00017213028d131b2833f171f2c6f4171f2c7a6111a278592a3a498cf233647946293844a33273c4fa6f293845ae5262423b21453a32b5c7e5b3db97966b45c49895f37de9776846fff5b5534;0005b553476b55504281d5a544990b736a62a337f716de24695662fff584558;00055425713748354f26e422f4efff3f315f;0003f315f0253e305e07054427909656447d0e054447d11841346813e3b30637e3494091a274a4193b8a453e8bbe853519fc0d5553a1c90514f9acc8443e87cee413a83fff32306d;000c390541d3bc8c4f40dc0955c510b9884dabba87c45b57b48953c26ba8d58d5db28048fffb9864e;000b9864e33dc39054474b7864d6afb28541716c5995974aaa865777e6c55417b23d34427e63535618193b497e84d3454828b52f4d7e984374f6a9ec394c79ec8324a75f6338507bfcb253c61fff20375a;000273e64034334a7009c354d794742f466d4a8364d734dc364970544192f5457820395d5ab354d7361330476fcf5304361e60293d63ec8314260f30132138f63121b2efff19202e;00017212e33f141c297a6171f2c81d0f1b2785912212e8cf2b3b49a33213950ae5283d52b21203345b5c2f2624b97473428bd36e5845c0e856a4dc857e5f38d72766948f125d5838fff5a5433;0005a54337305651427e25f594d90b7e746ca33897975fff5c495b;0005a465a16b4936502d6432f4ffff3f315f;0003f315f03840336107054437a09656447d0e055447e12b3c316313e3b30637e3494091a3a4a4193bb0463d8bc334f4d99cc8423a84fff32306d;000bf8c5026ebe8e51371ca9a5d40dc69d65510b78c4f77eb07e46abbac8047b8bbd915cc8eba8b57cf5b1814bd5db17f47fffbb8850;000bb885026ec29053441b8854e613b98850647bb83466afce9b666e2af87647166c524774a40333e7b23c4e767e636528484d32506e8e93a4a829843a4d749ec354d7eec8374f7aefc364e79f631d3561f971e3662fff354c70;000374d7506832497840d314870474354d734dc192c53544324b6c578344d6d5df2f476fefc2d4062f302f3f5cf631d283ff97171e31fff1a212e;00018212e4a3131b285cc18202d81d15212c8940c1a2890b22354494625394ea33263749b5c263b53bd3232728c0e423a27c49725d3dc85846c43cfb74633dd726e6645f125c5537fff5a5433;0005a543364256503e6f45d574790b877c749bd8e8079b5c887778fff5f4c5d;0005d495c19f4a365030a442f50fff3f305f;0003f305f0383e305f0704f3f740a855447d0e051417812b3b3062542413a829344b4194c3346408afff32306d;000bd8b4f206c08e50371c6985c3d9c29b67544ba894f6e2af7e4384db28148a54ad7d44b8bc29b64c26c09660d29b17f48fffbc884f;000bc894f26ec38f51474b789475abbe8b595dfba8851613c7965c647cc9e5867bb68b4f6af6d4f3a6e23b2f42716313d6374a35507877e3154787e6314e748e9394b80e60364e78e94344c76efc1d355ff97364e77fff324a72;0003249723d92f477140d354c754412e466d474182d544a81d30564dc34476e5103a4c6f54431476a84d31486fc8e2c4468f63323f5ff972d3753fcb1a243afff131b2d;00019212f4de181f2d55511192667e171f2c90b111c2b9812b374c9bd2c3c4da33243747b2127374ab5c233952bd32a3b4dc0e1f2c35c49202725c853f3e2fcc06d6750cfb7a6f4ed3774643dd726a633bf12595434fff5a5433;0005a54335cc56513e7a67d756790b91847c98193847fb5c8b7a7bfff614e60;0005f4b5e1d34a375130a443050fff3f305f;0003e305f04b3d2f5f0a84b3c701063c316212b3b30639344b4194b78483f8ffff32306c;000be8c501d3c28d4d33dc6955a3d9c29c6740dc39b664a8b68a5267bb18140984b18046a54b4864db8bc8a36dc26c59d66cf5af834bdc5b17f47fffba874e;000bb884f2a2bf8e5240db9874b4a8b88a59578c4884c5dfcda36b613b6905964769543367b332f316e24048877163a4e9277e2e5070819384c7bd91324a77df9385079e2c344c75e60233b64e941f3760efc334b74fff324b74;000324a733d9304973441142b514742a40664a8384b73510314468544334970c8e2c4469f632b3b5ffcb32405efff222e44;000121c2e0b2192128946131829981161e2e9bd2634439f8293c4ca33233749c49263b4fc851e2d38cc0212926d3770664bd726d6743dae615e38f12595432fff5a5433;0005a543355558523d76b8a807290b988b82b5c8c7c7dfff635062;000604d602064b3652371433051fff3e305f;0003e305f4623e377b74e4a408d9474b4194c58453d8afff32306c;000c28f500cfbc8a4b26ec490503d9bc925b474b5874e647b58545819ba89509ecb88a51b8bcea975c26c7a06bcf5b0844cd29b27f48fffba8750;000ba88512a2c291563a5bb8b50441bd8c53474b98c5f4a8bc8e5c510c98c43578d8a0615abb68d635df6d5345613402f34647323d5a67b3554826e239498477e3a4c70819354e80d91364e78e2c1f365fe94354d76fff334b74;000324a7333d304871371354d753a52c446a3d9162e5540d1f375e441384e754dc31476e84d31486ff632b3c60fff32415d;00026364e03b122337077131e2e0b21c222f607181f2d6f4131b28946161f2e9bd0d1926a33293949c0e20394dc85263b4bcc02a3944cfb1e292dd37273132d72555543dae6b6441e245e5735fff5a5433;0005a54334a356523b5555c58436427d77646f490867776b9a8d808599e9085a6f958582fff635063;000614e6130a453150fff3e305e;0003e305f2693b326b6b8463c8870353479573b554a997be483e8d89e4a4193b78483f8ffff32306c;000c49150137be8c4b1d3c78f4d2d6c28e4f441b384475dfbc8c5067bba8a4a819bf8e559ecb88d56a87bb925eb8bc9a474cf5ae804ad5dad7c43fffb7864f;000b9875026ec4945d40dbb8d544a8bc90454dcc0954e510cea366544b58f635786d54405ab3a2f395df36385f613414b8864738528267b2e526c74a3c4d6e7e6364d80d29364e78d91223b63dc51f3760e2c354d76fff334b74;000334b7433d31497237122365c3a51b2d543d930456c40d364d7447430476f84d31486ffff2b3f62;0002d416103b283f5c0771d293f0b2151b2c0ed1920317a6141c2998117212d9bd171f2c9f80e1824aaa293a49b21213645cc023394bcfb293e4fd371e3342d72192827dae343829de9565745e24635e46e9b5f5432fff5a5433;0005b55343f1534f364de59553f51a5d59435cc7b766267e948b7a730a295867e2a5968a9469f8f88fff635163;000614f621d34e3a55371443150fff3e305e;0003d305e693443c876f0584c9c7615b4d9f786594c9d7d1493f8db65483f8fcee413a84d71463d7cdce3d377dfff32306c;000c59251103bf8d4c2d6c69050474bb8a4f5dfc08f5467bbb8b4c9ecb68b55b8bba9464cf5a87c47d91a8773ffffb2824c;000b4834d2a2c59861441b5874d474bf8d474a8ca9c5c4dcb18c635106c574754436323a578323d545ab3c53766132e4f7b67b3c4a7a6e2394d72cc2334b76cf5334b74d5d213962dc5385078e2c314a73fff334b74;000334b742a22e466f2d6324a7330a2a426b33d19315837123355a3a53b4d7340d30466c4dc2e487384d31486fefc2e4260fff293f66;000263e6203b263f6207734405a0b2282c410ed151d301641a2132981131d299f81a202da330f1625a6f101a29ae5263846d72243d48de91d2c2ae24444a3ee60605a45ed65e5330fff5b5535;0005c56354685453394de5f5d465907f7c676429a907f6b9a4978976bab9a8e9f89a8a86fff635164;000614f622064d39543a5433050fff3d305e;0003d305e680443c866cb584b9b7735b4da07ab594b9d7f6483f8da024a4193cc8423a84cee433c80d38594c7fd715b4e7fde13e3879fff32306c;000c893523a5c69051441bd8b4e4dcc391595dfc1925867bbb8a4fb8bb2844fdc5a6743ffffac7a47;000ae7c4919fb68a5323abe945e2a2c8936e33dba95523d9b2805940db68349441c89246474b2924e4a8705d394dc3c2f375103537625443c4d7e57839547b5ab315070647364e7ebbe354c7ad292e4671d5d374f7afff324a73;000324a732a237496e2d623355930a1c2f5233d324466371374c733a531476eabb2e466ffff2b3f63;0002a3f620b22e445b0ed283b51129152335164161f2e19f1b2230a33161e2baaa101825ae5171f2cb2129313fb5c28394ddae1b3d4ade9283d50e241e2736e6035322fe9b5a5338ed6625b31f125b552ef4d5a543dfff5a5538;0005a55391db58513342c54533e590918b75642a59a876f4ad9f8f90ba2938bfff635163;000604e622064d3a543d9422f51fff3d305e;0003c305e66d433c866b8584b9a7865b4da07be584b9c7f6483f8da5f4a4092cb6423a83cdb493f7fd005a4d81d38655683da960527fe063d3678fff32306c;000c9945230ac89352441bd8b4e4dcc5935b5abc4935a67bbb894d881b37f45b8baa7440fffa77341;000a7734119fb3834e26ec0965f30ac5915f3a5b083413d9b38b5140dae885b441805e414743c343e4a833345c4dc42457e510414d93578334d755ab35506d6133b4c7c67b364e76fff324a73;000324a732062f466c23a344a7026e3043692a2172a512d625365b30a394a6d5782f476efff2e4164;0002c40620b22940621292d3e581641e2b3f19f161f308cf161e2b946111926a6f181f2dae5101724b21111925b97233449bd325364bd72233848e24293a51e9b232e27ed6474c34f12605c3cf88584f33fff585337;0005853373b655523f42c62624c55597917b642aea18e6f4b0a29290ba3938bfff625163;000614f6226e493752474412e51fff3c2f5e;0003c2f5e4d23d37795554d4c915d8403a8166d433b856b8584b9a7995b4da07be584c9d7f6483f8da3a4a4092cb6443b80d00645583d96635580dce5f517ee193c3677fff32306b;000cc975433dc89352441bf8c4d4dcc7965c5abc6945a647bc8a4e819b37d41fffa97340;000aa734019fad7a4723abb8c592a2bc9a5030ac38a64371c48d523a5bc94513d9826a3940d4339304413432514743a4d774a839527f4dc334b795783550706133b4a8267b364e76fff324a73;000324a7319f33476d206374b7226e1729502d6374d7330a31466d91d314570c5a2c4366c8e31486acf51c2f52d292e4264d5d324668d912d4164fff2e4264;0002d40630ed293c6316430405e1db141f3125119222e90b181f2d9bd131b28ae5161e2bb5c0d1728bd3243243c0e273748d3721394cdae2c3448e60203d53e9b223d4ced61a2d30f1232382cf4d5b5538fff575237;00058533733f5452393b65d5c46555a59d87642b4a69481dad9b8ffff625163;000604f6223a4a385440d412f51fff3c2f5d;0003c2f5e4ad3c37784bf3e397a50a5152985555658a05b25151995fd413b8166d433b856b8574a996f0594d9c7ab5a4d9e7f6473e8ca024a4092ca3423a82cee645583d26655683dce62547ee06473e76e2c3b3578fff32306b;000ce9a54441c38f4e4dcca9a5d819b57e3fb57ad763efffae7641;000ae764119fad7a4723abd8b582a2bf915d2d6bb8c5530abf905b33dc99c6d371a580603a55841383d936313f40d3c476c4413b51834a83250695ab374d79fff324a73;000324a7313730487119f3444681d3394b6e20623355a23a1b2d5326e30466c2a2344c722d62c446b30a3148718192e456ca5436496fabb2e3f61aef30456ac8e2c4466cc21b3254d2934486ad5d2d4063fff2e4164;0002d4063129283d6319f2e41611db283753216151f36251181e31b21161e2bb97101926bd3161e2dc49273847dae273751e60203949ed62e3e56f12252e3df4d262c2af88494b3afc45b5739fff5b5638;0005551351db5b533b2c854503737a5c5a3e3b65f5e474de9d9983555b1a591607b8aa977e2af9d91fff615163;0005f4e622064b39543d9412f50fff3b2f5d;0003b2f5d49a3c36774f855569d5a05659a25d852539b610413b82623413a82680433b856de584c9b7615a4d9e7995a4d9e7e3483e8ca97494090ca3423a81cee645583d13655683dce62547fe193e3776e2c3b3578fff322f6b;000d09c5640dc4924e4dccc9c5e5abc9995c67bc0894b7e6b67f3f9ecb0793cfffaf7741;000af774119fae7b4a23abb8a552a2c389562d6cc9b6330abd9a6533d6f5738371372f313d9414c81474354d7a578394b7e61332526b67b364e79fff324a74;000324a7413730477019f3747691d31a2b5020623355823a36496f2a22e456c30a3048728812d456a9843544709ec324169a541b2a4da87162749aef34466bc5a2f4669cc21b2f51cf534496cd292e4366fff2e4164;0002d406319f283b601db2f40622162e3a5b2511b224328d1119322c819212fa33181f2daaa121a27b5c171d2abd3111a27c0e131f2cc85253648d72203853e24243942ed6283655f122d3b55f881d2a2bfc4423f25fff5e583d;0005a543a33f56553937a5c5b4042c85846f4a39d9a85555b7a9965ccbcab9876bb3a193b97857679fff605162;0005f4e612064a3954441402e50fff3a2f5d;0003a2f5d4873b36764e554579d5c55659a25eb53549c610454187635413a82693433b856f056499873b594c9d773584b9c7d1463e8ba72494090ca3423a82cb6443c7fcee605282d13655683dbb62547fe193d3676fff322f6a;000d09c5740dc5944f4dccd9e5d5abc79a5d67bc2884c7e6b57e3ea20af763db8bae753ccc2b47b43e60a8713efffaf7741;000af77410cfb17445137a67b4016ba879431d3b77b5023ab7854b2a2d0a35c2d698744b30a45332e33d35354d3713f50763a53750783d9334b724413a4b78544354d74819364d7cfff324a75;000324a750cf314870137394b7416b32446b19f19294d1d32c3c6420637486f26e30456c8e930486c9502d3f60a200f1a36a87314160abb344666bf2294369c5a344567c8e223353cc2273858cf5334a6fd292b4369fff2e4164;0002e416425126396028d1325432c8111f2b3b61c1d304a316202bc0e121b28c85162532cc0213442cfb243948e9b223749f4d253a50f88293a4afc4272926fff322f27;00059524403b6557420775f4f350b260533516458593a2c84f4d3633f5b594342c93917b4a3a7a18a555bbad985ccbeae9a7a6b19f90ae5887a7afff605062;0005e4e611d34c3a543d9402f50fff3a2f5c;0003a2f5d4753b367649a413e7e4d254579c5c55659a25eb5557a0623423e83635403a816b8433c8673b5146947ab473d8aa3a494090ca3413a83cc8443c7ed13625381d4b645581da961537ee063c3776fff322f6a;000d19d5840dc898524dcd0a0605abc89b5c67bc2884a819b47d3eaefb1783fcc2b98247e94a7703bfffae7640;000ae76400cfae7444137a8784119fb0773a206b6804823ac2955926eb08f5f2a25b4f412d62b292f30a474b6333d3f4f76371354e7a3d9314f7367b364d7bfff314974;0003049740cf31486f103384c7416b182b5319f2d42681d3374c7320631466d74a2b446e8813446689501522369b8101e359ec13223ca54354b68abb294365bf229436ac5a334566c8e1f3050cf530476bd292b4368fff2e4164;0002e4164216293b5f2512d3f6528d2a3c5b2c8162739304111e3133f1821343f11a1f2bc850f1c2ad37263947f4d24384bfc42e3b50fff28313c;000282d2703b4e4d37077635e3c0b25e5531164574f3928d524f392c858564042ca19d864deb8ad98555c0b09b730b5a393ae5857777fff5f5061;0005d4e6123a46365240d3e2e50fff392e5c;000392e5c4753a35754873c38764bf5052974d253569c5d85659a25fd515299623433e84635403a817e3473f8e992494090cc8403980cee453d7cd26594c7ed5e5f517ed96594d7bdf33b3677fff322f69;000d39f5a3a5cd99554dcd1a1615dfca9b5967bc4894a74aba8442984b1783fa20af763dcc2bd8748e94aa753bfffad753f;000ad753f137a8754419fac74351d3b07c40206b58e6023a85674b26e3b302c2a2293d592d63e537933d314d823d932517467b364d7bfff314974;00030497409c3046710cf364e7510322365e1371b2d5516b31476f19f314b7377e2b41697e634476a8193243658b515233c9501b2236984101d329ec314461a20324867c5a314364c8e1d2e4dcc22f4161cf52e4568fff2e4164;0002e416428d2b3e602c8293d5830415273f33f111e313f11a1f2bb21161e2bc490f1726cc0131e30cfb101e2ed72283a4bde9223548f4d25394bfc4213655fff293c53;00028374003b202b240b257563e129544c34251504e382c861604a42caaa58d4a3bbb09a555c4b29c67ebbaa97a6f897a78fff5e5061;0005c4d6019f4b3b543d93e2f4ffff392e5c;000382e5c4873a36754d252559a5b25659a15eb53549d623403c81635403a8181c473f8eaaa473f8ecdb403981d71494079df33b367afff312f69;000d39f5a371ce9a544dcd1a1615abc99e5a6afc38a467e6b88140a20b0773fc8ec08a49e60b07a3dfffae7640;000ad764009cab7539137a3704b16ba46e4119fb27d431d3a47843206563d2923a372f4526e434c7b2a239537e2d6324b7b30a344c813d9365070441344e7dfff314974;00030497409c3248721031d3058137394a7219f2c487333d31486a77e2e476d81914253d8e91f263191d161e359501a25409b8374b6da202a436ac5a2f4263c8e1d2e4ecc22f4061cf52d4468fff2e4164;0002e4164304293c5a33f18283d37a121f2b468181e2fb97181f2cc85101827cc0141d2fd37141b2edae21384cfff21384a;000283a4e03b2b384c077232b380b23133340ed4b493c129504e341644d49272514d4b382c85d5e4a37a8d907d3f1ada58c42cb7ae954dec3b39d642bfab989bd90807cfff5e4f61;0005b4d6019f4a3a543713e2f4ffff382e5b;000382e5c4873b35754ad3f3d7b4d24e4f924f853579c5a05658a05d852549c610403c816233f3a80854473f8ea72473f8efff312f69;000d39f5a23acf9b55510cf9f615dfcb995567bc58a4874abb8642a20b1793dc26bf894ae60b47d3ffffb07841;000af7640068ad733b0cfa77545103a76b3a137ad6e3c16bb37e5019f7f5c3b1d3392d2523a3e4f8226e354c852a2334b763a5374e7384d354d7cfff2d4971;0002d49710cf2a4169103364b7216b30476e6e230456b71631436477e1b27417b21421378811b25328e9151e2d91d1d2e4d95034466998435486b9b82e4466b232b456bc5a324163c8e182546cc2314063cf52e4469fff2e4164;0002e41643042a425f33f2a3d5537a1927393b6111a2a3f11a202e4681a202ec49161e2cc85121927d37171f2ed72101e2cde9263747fff23384a;00024374e077293b4f0ed232c291294045351644c4c3419f4a472d2514b4b3728d5255413047b7c6837a9a9a8242cbbb2984a3c2b59d5ccc3af9a946968680fff5d4e61;0005b4d5f23a4435514413c2d4ffff372e5b;000372e5b2d937326c3373d366938238336f49a3a35754bf3d3b7950a51549857a55589f5b252539a5eb4340846103f397f7f6463e8ca85473e8dfff312f68;000d09c56441cd9954544cf9e6267bc3864674ab7823f7b2b77e46a54b0793bc5abc8648fffae7540;000af75400cfa3713a103b0773f137ad774a16b67443019f352d371d33c4c6f2063b568423a334c7b91d364e77950354d749842740659ec344d70a54344c75fff2d4a6f;0002f4b705df30416f67b36476c6af30426271618253f74a1c1f357b21e253384d1c25368b5111d328e92c385191d364b6d9842e4264b232c456bc5a334368c8e121d45cc22f3d65cf52e456bfff2e4164;0002e41642c825436137a2c3c553b618223a3f1131b2f42c1a222f4a319222ac85161f2bcc0131b27d7217202bdae111d29de9142431e24263540f4d21384cfff24384b;00023384d0b2283b490ed28363f12921292d1643c3e3f19f4d4b371db47452b21646452f3048a897337aa6a08542cbeb3984a3c5b79f590c6b19d859a19186fff5c4e61;0005b4c5f23a4335503d93b2e4efff362d5b;000362d5b2ff38326733751466c38237326c4bf3a35765554e4f9458d4b4b8f5eb3e397d81c463e8caf5463e8bfff312f68;000cc9853441c99754544cf9f63613c8925467bc0854874ab37e3da54ad773bbf2b78146cc2b78146fffac7542;000a9713f068a8704109caa72340cfb48341103926c4413749352f16b3b3a5619f4250811d3364c8426e3a4d6e2a2344c744a8364d7b881334b768e9374f789502139629b8324b71a20344c75fff314b70;000274067034274067068334b725102d446b57831437261335466b6473041606af1524398191c263884d14223788117253f8b532415e8e93847659b82e4165c5a32436bc8e0e1a40cc22a3a5ecf530476cd292a4367fff2e4264;0002e416437a2c3e5d3b62c3b573f11521374a3172229de9101d2ae24142230e60213241e9b26384aed6203446fff24384b;00023384d1292d364a16420293a19f373a341db4f514321655584930498947a3b6b9b095468c7b9a05ccc4af9cae5867878fff5b4f60;0005a4c5f23a42355040d3a2d4efff352d5a;000362d5b2ec3531693113c36673374c436a36f39346939437326f4f83a36765553f3c7d5c53d377c6934c438d73b423b859a4473e8dbb0443c87fff312e67;000c994523d9c693514a8cfa164510cfa16674aae7b3db23ad793dc8eb68348d5db47e40e60b37f46fcba6733efffa77543;000a2703e068a7714109cac8056103322a291373e4a6816b39538319f304b8223a354e748b5354d768e9233c6591d1e375f950314972984374f78a20324a73f972f4670fcb364b73fff2d4168;0001e325a0343548705442d406b5ab37496e5df2f406064715233867b141f316e21f263577e1e25368190f1d3184d1c2d47881344666bbe29416ac26324365c5a2f3a56c8e0b0d22cc22a324ccf5314a6fd292a4268fff2f4365;0002e41643b62a3e603f124375242c10203446812202e4a319232d7e2141c29d72141c29de9162231e24121d2ae60132131e9b233346ed625374afff23374a;00023374b16429374f19f1f28301db353c3b2166c726928d85836937abbb39942ccabaa15ccc4b09caaa857777fff5b4e60;000594b5e23a41345040d3a2c4dfff352d5a;000352d5a3243632675eb3e387e6484f458f6a65349956f052479374e423b858e9463e8cb8a443c87fff312e67;000ca95542d6c18d4c510c99d6374aa9773c8e9a8753d9b8b17d44b23b27f45c5abc894fdc5b27d43e60b28047fffa26e3c;0009f6d3d034ab7b4b068a8733f09c55382c0cf2e2e4d10341517413733537f16b2c4d7a1d3394d6c26e314e7d2d6354d7684d364e758812e466e8b51f365f8e9243c6591d374f789ec324a74f97314972fcb2e3f68fff1f2e58;00035456f034394a7306832456c4dc2c436a54435496e5df13253c6131220336471c263577e1e25347e6141f3284d3848668e92f4371bf22f4666c2625334cc5a3c4050c8e70686bcc2232532cf52f4870d292a4268fff2f4365;0002e416437a253d653f12d4161468101f2d4de19212ed37161e2be9b0e1c30ed61f2e42f1227394ef4d22344afff22384a;00023364a12923374919f2d3a4b1db1b272e21639413d2518a8c7a2c89e9978304b2a88837ac2b89f42cd0bda4607c3ad999818e7f7aae57e7172de96c616cfff5a4e60;000584b5e23a4034503d9382d4dfff342d5a;000342d5a5c53d377d6355247926de544996716544895773423b85acf453d89fff302e66;000c8975526ebb894c3d9bf914d544c49460647b17e49716af744084da5723aa87b1834bc26c2955dd91b58149efcad7c4bf97b2703bfcba86834fffa86e41;000aa7e5a0347b5f45068402d1609c373d4c0cf3c5284103374c77137344c7674a344b7e7b2314974819374d7588124365d8b53446708e9384d7a91d324978f6334486ef9730436afcb1a2e56fff30456d;00032476e4dc33466c5ab0e1e3161325374b67b1a263774a21272d7b2141f3581936476eabb304368aef343e78b8b224558bbe2e4676bf2293064c262c2639c5a948879c8eb09a7fcc22a2220cf5293e60d292d456afff2c4367;0002b43672c82b3f5f37a2a3c6742c2f405d468182b3f4a30f1f2e64217202b81d161e2b859121a278cf171f2cde9131d29e60172130ed6101b2cf12243143f4d2a394afff24384b;00025384c16423374a1db2c3b5221618252e2513a413928d9a9d8733fc0b5973b6ccbca35ccc5b09c6f4b5a19189494847ca6f7d7171dae6d626cfff594e5f;000574b5e2064135503d9382c4cfff332c59;000332c5a5c53d377b61050479070354499673b524794786413b848b1453d8ab78433c85fff302e65;000c5925623ab785483a5ba8a494dcc19057613ae7c44819a47137a87b3844cc26c29b61d91b48049efcaf7947f63a8743df97a5733bfcba87e4bfff957857;000473e33034212934068354b6609c3b517a0cf344b767b2364e787e6334c7481920385e84d283c62881394d75950334a7bf6334476df971b2d54fcb2b4067fff334c73;0002e466d09c334a70103283f6616b4259801d32a41674a8364867544111d3a5df33425e64715233a77e171f327b22e3c567e6364867b8b2d4771bf2312d42c26948471c8eaf9276cc24e3e42cf51b2b48d2934486afff2b4368;0002b43683b62d3d664682c3e594a31424394de131c2d51a18202f894131b28e24131c29ed6162030f12111b2cf4d252f3ff88263746fff23374a;00024374b16423374b19f2035522162a3b4c25119262828d3b41362c8afaf9c304bcb59a33fc0b29537ac9b89d3f1cebca0590c7b29c67ebaa59281d95847da33796e6fdae6d626cfff584d5f;000574a5e23a3e344f40d362b4cfff322c59;000322c595b23b377a61051479071654499574e514692786413b83b52433c85fff302e65;000c08b521d3b680424a8bc894d5dfae783d881a67439a54af7d48b57bb925ebf2bc9a5fc8ec1965dd91b27e47ec8ad7841efcb17136f30b27438f97aa834efcb715935fff2e2518;0002a343d0343b51750683250880cf374c7577e364e777b22e46707e61b325b8192e456d84d3750778b5304a758e9344c7af3031486df631b2d54fcb354b72fff2e456c;00031486f09c253c63137748bb119f778db51d32b4369441374b684dc131d3357833426961318223d74a151f387b2394a69b572f4279bbe2f2c42bf29a8971c5a9b7e4fc8eb39077cc27f6c6bcf5101c2dd29374664fff2a4267;0002a42684682c3d5e4a32837564de18203251a141c2b555181f3085918202d8cf11192690b161e2be60131b29f4d151d2efc424394cfff213548;00023364a1db1f38512512a3c4a28d1822282c8444944304cac4b337ac8b6983b6cfbb9f555c9b49d76b9b8c7e9f8776e70aaa71696ccfb70666efff584d5f;000564b5e2063f3551474352a4cfff322c59;000322c595b23b37795fd50468e72853499474e514792773453e86799413a83b1a433c85fff302e64;000b9844819fb57f414a8bc8649647b17a3d84dae7b3f91da8763aa54a97640aefaf7c46b8bb78c57c5abb915ad91b17b45e94a6743cec8a9743defcb37e46f30ac7c4af63805d3cf9748352afcb231f28fff373f56;000445577034364c7367b344b7c716324b7174a364f7477e233c617b21c355c7e6354c7681936507984d2f4c75dc5314972ec82d456cefc344d73f301c3359f6322345bf973a4c73fcb31466dfff30476e;00031486e068243b620cf788fb616b788fb61d3243b6240d354565474121e3c544384b6a5ab11223d6e218212e77e374669b8b2f2f47bbe998871bf2b19161cc29f9579cf522242fd5d2f4668e942c446eefc162443fff2a4067;0002941683b62e3e654682939614a3323d654de262d3f51a141c29555181f2f859171f2c90b111926946171f2ce9b131b2af12192033f4d121a2df88152032fc41e3447fff213649;000203447129273b4e19f21364728d2d3b502c819222c30454544f33fd4ccb937ad3c4a93b6c6b4983f1cbb99f468cbb9a0555c7b29b6b9a3918076b94877e90b867d7cae56f686dcfb70676efff574d5f;000554b5d2063f3551441342a4bfff312b58;000312b595b23a367961050468f728534894799403a82acf433c85fff302e63;000b57f3f4dcbb8344a20a8723daefa8753fbbeb48751d29b67946dc5a57b40e2ca86f3ee94b57c43ec8ab7b3defc745e44f30453d38f972a3150fcb324471fff384f86;000334c80068365073441364d7e6af324a756e2394f78716354b7274a1e355a77e243b607b23a527a819314b75e942f456cec8364a71efc23385ef301c3359f63374b71f9732456cfff2f476e;00031486f068243c6209c738ab10cf7c93ba1376c83aa19f263d643a534476b441121f4051032456f5781124376e216203174a33446eb231e2950b5733354bb8b958c79cc2aca073d291b2333d5d354b6befc1c2942fff294367;0002941673042e406533f2c3d6237a1d2f523b61d2f4f3f12e3e5f4a32f39664de31394f51a1a2333555141d2e59019213081d181f2d90b111826981171e2bde91a1e2ced6131b2af12181f30fc4102336fff203345;0002135460b22437490ed223548129192c4016425384b1db2235442512438502c82f3c4d3041e232833f4b494037abfbaa83b6d2c8af3f1c7b59c51ac5b39e642ad978873092867c8cf8f8785a6f716b6ecc071686ffff574c5f;000554a5d2063e35514a833294bfff302b58;000302b585b23a36786104f468e70352489273b5147917863f3981b07423b83fff2f2d63;000b67f3f19fba8444544b88242abba7743ec8eb4824ad29b77645d91a17b3ddc5a17735df9af7235e2cbd7542e60b1734eec8433f33efc373f56f30394469f6329375afcb3a5178fff354c76;000354d76474364d7e67b314b766af3a517e71620305d74a35447277e3c4c797b2334974df9304871e9436486cec8354668efc1b2c50f3033466dfff2f466d;0002f466d0682a41680cf61789f16b263d6437137466c3d9112547474304a6c5781a26366af121e36716364866aef1d2949b579d957cb8ba89362cf5948580d291f1f28d5d324460efc323642f30867e8bf63231f2efff20436c;00029436b03b353f630b22e406828d2b3e6033f3040683b60c1f3442c3241594a32a35664de303e5c51a25334a555121e3460718222c81d1b202e9461218269bd1a1f2ced6131b28fff122330;0002436420ed2438471291b2d401641f2d4019f2a374b1db25334828d21384d30430414b33f1c252a37a2a31353b6b6b4aa3f1d4c6b042cc4b09851ac1b29f5ccb9a2886f4998b7f894968d8da6f706b6dcc071696ffff574d5e;000544a5d23a3c345047432294bfff2f2b58;0002f2b585c53936786234e458d6de5147917284f468f7733f397facf423b83fff2f2d62;000b67f3f26ebc86463a5b57e3e819b47b42abba6733dc8eb38048d29a47a38d91be763cdc5c27942df9a9713fe603f3e39e942d3d5aec834497eefc323e62f30232d4af63374667f97405277fcb364c73fff374f78;000354d760342f47700cf364e79441374e7d613304c7967b3650736e21d345c7162f446d77e3349787b22e4676881354d79e9435476cec8243558efc25385bf30364970f632f466cfff2f466d;0002f466d33d34496f3a50f214640d344a6f54418243867b141f386e2354668a54314371abb1c2e4ab23ac9788bbead8b59cf5b49d8dd29494243d5d202f42d9131486ce9433446cefc242131f30a49a82f97242726fff2b4587;000253f7303b2c425b0b22e406937a2e3f623b61828413f10e1d2f4682f3b5d4a32c36624de2a395851a313f5a5551a2840590111e3067e1a202b8cf1b202d9461319269bd1a1f2ced6161e2bf4d121a27fc4161f2efff0d1b28;00016273303b2538480771f334312925384b1641c2d4019f1d2c3c1db27374a28d23364f3042a394d33f38415237a1d25373b64443423f1cec5b0468c4ae92555c2ae9a6b9a594848599b938fa6f766f71cfb71686ffff564d5e;000544a5d26e3b324e47431284afff2e2b57;0002e2b585eb3a37786484d458b6cb5047907034d458d7613e397eb40413a80fff2f2d61;000b88141206bd87473a5b67f3f544b88141abba4723cc26b38249cf5af7742d29bc7c45d5db87e40d919a6f35dc5665031df93c3f4be2c293d6be602c4174e943a4260ec82e2a35efc26304bf303c4e72fcb344d76fff2a446f;000314a730344c658e09c334b733a5374f7c4412f46744a8374f7c61335517d64735507767b21395b6af1e375b74a607aa67b27b93c57e63a50848812a436c91d324a74e6035486fe9434466bec81b2c4fefc334568fff2f466d;0002f466d3d934466e647131c336af37466aa20334670a87262a37aefae9c85bf2a2845ac5ad2bd97c8ea68663cf5b29576d298d8072d5d182027d9132455ee942f436cec8323973efc1e192df63b3a066fcb1c1d36fff263670;0002a427603b2942600b22e40682c829416133f2b3c6637a3243683f10f203242c111e324a332395e55529385359011203464217222c90b1a1f2c946151b28a331a1f2cf4d131b28fff161e2d;0000e1c2807723364616424374a19f192a3a1db1b2c3b21624364930426374f37a2f3d563b62027323f15a564d42cc7bcad4a3c0ab91555c2ae996b9ad9c8c81da1978fa6f7d7475cfb71686ffff564c5e;000534a5d30a362e4c47431284afff2e2a57;0002e2a575fd3936776a64a438973b3d387d9a4413b83bc23e3979c2048488ac7d3c3676fff2f2d61;000b8824116bbd8747441b57e3e647b88140a20a4703aaefa4733ebbeb07f47c5ab07e44cc2c0894acf5b0793fd5d5b4845d91353c5ddc52c3e6be2c46404ae60655550e945c4a45ec83f3237efc434e6dfcb334d78fff4d6994;0007893bb0348aa2c809c2c446b1d3324a7526e6f87b22d63048723d92f4772441536b954a8324a755df35517b64717305b7167997c07b2748eb87e6364d7a8192c416e881425a838b56e87af91d284069ec8223255fff2f466d;0002f466d47436456c4dc192136613181d336af344466a542f3144abbb19770bbea58262c26f5e7b8c5affefc4cc2a57e57d29b5a188d5d474c4cd91162a3edc5384d6aec82f446defc232337f63b48d65fcb807a68fff1c2835;0002b3d6203b3241740772d3d6b2c828415f37a2d3f663b62f3e5a3f117253642c152133468171e344de2b3d6251a26385d5552d3f5e5cc101f3067e17222c90b1a1f2c9811319269f8191f2bfc417172afff1b1d2f;000151e2c03b0d1c2b0771c2f3e0b223374612920344516424374a19f2135451db15293625127394928d2335473b6303f513f122263442c585353468c5b7a94debcac935ccc0aa967e2a89b90a6f837978fff554d5e;000524b5c23a3c344f441302949fff2d2a57;0002d2a576933e397c96c413b82b9d3e3879bc2413e7ebfb505195c20515497c454e5092c903b3674fff2f2d60;000b781403a5b48039441c1834b4a8b77d36544b38149950b07048a549f712dc26c18757c5ab9855acf5543f2ed29343a52d91314167dc5464852e2ca2743ce6078542ae9439333aec8384c7ef972c456efcb6079a5fff839cc7;000637ca70682f456e16b2a426e1d37087b426e7d95c12d62e4672371324a7540d859dc8474384f7a5ab3650796130f28526af7b97c077e728eb77e6223a628b588a0c891d253d66e60354969e941c304fefc374973fff2f476f;0002e466d44131446a4dc19223161319233c67b3546669842b45749ec1e2f49a549d8979b57a3825ebf2ffe7bfc8effe5bfcc2eccda6cf5ab8b5dd5d9d8f82d9126272edf9344666efc282d4cf30493d40f63ab9277fff857e68;00022293a03b2b3e6f0772d42750b22c3f671292e406033f2b3e663b62f426242c0f1c2e4681c25334a3171e2f51a2e3a5d5902c3a5a5cc13223a60710202e9461c202e9bd1117249f81a1f2dfff131a2a;000171e2d0770d1a2b0b2202e3e0ed2739491292033461db23364821611243625123354737a28394b3f134415242c2529324685955544a3bfb4a851abaab915ccbeaa9876bb0a192aaa867b79fff544c5e;000524b5d26e3a324e4412f2849fff2c2a56;0002c2a568413f3a80b9d3d3878bb03f3a7abd54c4c8fbfb525498c45515396c584e4f91c7d3f3d7bca33b3573fff2f2d5f;000b67f3f40dbb83504419b633b474be86524dcb38035647bc8646984a8772ba879e6b41b8bb68343bbeaf8447c5a49403ecc22a3770d29423f59dc5a3834cdf9a27d4de2c62442de603a3138e943d4f6fec82d507bfff39517b;0002b41701372e447319f7b92c02067d94c22a22d456e3713a527d3a56881ab3d96780aa4412d45705783c517b5df182e586477690b67167d96c277e2c44707b2263d678197d96bc84d7e97bc881748cb28e9294169fff293c65;0002b436940d2e45694a81424395df141f376473346679503346759b822304ca20b39982b23a68860b8bf4dcb3bbefce2b9cf5f6dfb3d29b99e75d5da78b6fdc5222231df93c4e6dec8344273f30272a33f63918470fffae9170;0007b736f03b1b273b077273e640b22c46701642e3f633b62d40653f12d3e5c42c1525394a319242b4de121c2d51a2d33515902e3a616070c1d2e64216222c6b91b1f329811a1f2d9bd131a26a331a1f2dfff111c29;000141c2b0b2171f310ed26354519f2134481db26394e25116283d28d23354a33f24364942c3440504682328324a35a57554debbb2a2555b9a68c642baa89676bb1a291a6f8b807dfff544c5d;000524a5c2a237314d4742e2749fff2b2a56;0002b2a567d13d397eb9d3d3777bb03e3978be84e4f91c0d515396c454e5192c903b3672fff2e2d5e;000b57e3e3d9b57d3940dbf905844169442547466462a4a8c49c69544c47e3867bbf8948aef9e7a38b578f6637bbe443d43c2623345ecc259595ed29a07d4dd91c0813fdc5a26e3ddf9503933e2c2f395be60355283fff334b76;000364d7b1032d447316b829ac81d3748bb923a314877544364c765ab192f596137c91bc6af7a97bf74a26416f7b22c446f7e6637ba2819758cb3881344b748b5294169e2c36486de941d314fec834476bfcb354765fff1e2e4f;0002c406340d32436547415233b5ab161f346133748668e934476d9501f32529843d40509b88d7e7b9ecb59681abb9e8864b57ffe7bfd29ffe7b7d91af9a86dc52e2827e2c394b6fefc364568f30232a37f97b29670fffa68156;000ab907803b7a6b620772733420b21e395a0ed2f456b16429406d3b62c3e653f1344464468151e314a31c253351a1721385552a33555902e3a6160711203667e18202c81d1c212f9811b202e9f8121926a33191e2bfff111b29;000131b2a0771820320b2111b2d1292334471db20334721625384c25117293d28d182b3f2c824374b3b624384c4683541524a322282d4de6d6b6551ac2baa9555b5a59067eb8a69476bb1a191fff534b5d;000514a5c33d332c495442a2649fff2a2956;0002a2a567f63d397dbb03c3775c0d4a4b8bc33494988c7d3a3571fff2e2c5d;000b67f3f40dae7f40441bc945a4747a56364a8613e2b4dc9d7453510c18e5aa20aa772faef593a3cb57222d54bbe303a52c8eab8350cf5bd8139d5db68144d919c7040dc5533b29e2c375186e602d4d8aec8374d6cfff364e79;000364d7b103364d7b137667dac16b6d84b31d3344b792062b42704dc394f795441b315b5ab2d436d5df788eb8613869ac567b6987ae6e225426e74a334e7e84d2b436de2c36496fe941f3450ec834476bf9734476cfff15213b;0003544633d93344694411d28405781821375ab1d2a435df374a658b534466b91d22303e984a89283a54a48660aefffe5bdd29f4d9a7d91f9e4c1dc5b1a99bdf91e2228e6033486eefc314566f63383633f97a59077fffad8454;000a2805703bbda280077c4c2b30b21f2a330ed2e3857129303e6e1db28445f251303f673f134436742c2b3856468161e3551a1520305551922425902b375e5cc2e3d6060713233c642151f309f8131926a6f1a1f2cfff141e2c;000131b29077171f310ed0e1f2f1642238481db1f314521624374b25122354928d14263a30427394e37a24364a4a3313e4f4de282f35555bbb2a3590b3a2925ccb39f8e6b9b4a4927e2ac9d8ffff534b5d;000504a5c23a39334e40d2e2748fff292955;0002a29568e93e397dc203d3a76fff2e2c5d;000b47d3d441ae7b35474c18e564a8ab795a4dc6f4c3d5106646325448b6f4a578b286465dfc8934691db1773a984986833a20493c45a872e3147aef363e4cbf2b27f53cf5a97a45d29bd7e54d912e3435df9365278fff364e79;000364d7b19f2f467423a374e7c4a8394f784dc3147715101a315b5442f456f5ab364b755df516791647405a8267b2b49716af27436e716334c7de2c34476de94223754ec834476bf63324570f972d4266fcb1d2a41fff192338;0003544603d93646694411b213757816243c5df35476584d3446698b51d32588e92b3d5c950b6997c9eca8835ca87fde4c0d5df8d4a1dc5fff8e0df9b8bab7e2c132131e60334868f3035465df6324272dfcbb59878fffa68255;000a8895b03b9a7f56077fbedca0b2a89e910ed171126129373b6a1642e40701db28445a28d313d6b42c3440624681e27414a3161f324de1a252e555141f3c5901b264f5cc3341696071b2a47642131d327301b202efff16202e;000131c2b1290d1e321641d324319f25384c2512335492c816283c3042335493f1273742468283a554a32d3d554de33404d51a222629555605e56590b2a99d607ac9c8c6f4b0a1917e2ab9c8ffff524b5c;0004f495b40d2c2747fff292955;0002929558e93d397cc6b3b3673fff2e2c5c;000b27b3c40daf7b3c474b1803f4dcc094585448962385787d553967b9871437b28e6a3284d7a5d349503c31339ec4b3f40aef8d754ab57b17f46c8ea67c4acf5b0885fd296e4f3bd5d312b2cd9140546edf9314983fff364e79;000364d7b4413349794743d4f764dc203257510394d74544384f765df2c44706af344c7aaef30486fe2c36476ee60263a58e94233654ec835476cefc2f3f6af6335476cf97213552fcb223248fff17243f;0003445643a53243683d9313f6140d1b244154413213a5ab36476681930467c8812a2d508e9a49c83950a08158984a4855ba20fbe2bbdc5efd5a9df9fff9dbe60141c35e94364a71f3035476ff973a3437fcbac9879fffa88c5a;000a8895703b997957077d5b6890b2fffacd1291f1e311642f3f6319f2d456b251343e5f33f2d3f6842c31425f4a312203451a192531590141c3a5cc2a33536072e3654642131c34981182331a330f1725ae5181f30fff151e2b;000151e2a0771118290ed192135129141c2f16419213419f2533481db26364b28d24364a3041a2b4033f26394d37a20334746826384d51a37414b555262a2f5904b4a4a5cc9f9994607aea594642a69b887e2aa9b90fff514b5c;0004f495b30a312d49510282548fff282955;0002829559213d387bc583b3672fff2e2c5b;000b27b3d40db37e424dcb58a4c544c89c605abaa8d6267b7a5c4377e644b3e84d614f338e96a5d3e91d786a4c9b89d744cabba46b37bf2ac7e4cc5aa67c41cc2b48659cf569432fd29373245d5d45506bdc5324d7bfff364e79;000364d7b40d324a75441364e794a82136584dc354b71510374d75613324c7abbe30496edf9324371e2c36476ee60263a58e94233554ec837496cefc2e3f68f30354471f6327395df97243854fcb314159fff152440;0003344643a535456840d19213b51019222c57835486a7b230477081923304484d484c49881948e758b5af9b7791da5885f9b8fde4bcdc5f4daaae2cfdf4e2e60636368e94162137ec83b4c69f6336446df97222432fffb49872;000ae8a6003ba57f5d077c39d6e0b2fadcaa0edfff6db129867e7b164141c2e19f3143622162e446a42c2e405d4682d3b544a3132337590171e355cc1e243e607303751642161e3567e161f31a33111a28aaa1b2031fff161e2b;000171f2b0771018270ed191f33164161c2f19f18243a1db25354a28d24354a2c821334730418293d37a22354a46824364a55537424d590262c355cc38393c607888076642ada39767ea3968a859a5978afff504b5c;0004e495a23a36334d40d2b2647fff272954;0002829558d73c3879c0d3b3672fff2e2c5b;000b37c3e40db48045474bc8c51510bd93585dfbd944f77eb67f488e9b075369eca26e31bbeaf7c47c26a87d42c5aaf8b56c8e9b7e5bcc2563928cf5433641d293a4f7fd91364c7ee2c334f6bec8394c7cfff364e79;000364d7b40d364e76441243b634741c355e4a8354f77e2c36476ee60273a59e94243655ec835476af3033436ff631d2f53f972e425efcb33435afff162541;0003143633a534456940d1a24385101b233654431426057831446877e3243737b2262d617e636345484da6996b8b5ac8c63950ffe5bcdf9f4d7aae60f8f5dee94626159ec81f2946efc374972f63334b72fcb363139fffa78e81;000b08c6f077ac84580b2f0ca9e129fbedcf164605a5119f1a1c2e1db3743672512a466b2c8303f6246832405e4a31b27414de171f2d5cc171f35607252c4267e171f306b91c24329f819202da6f0f1623aaa1c202efff161e2b;000171f2c03b171f2e0770f17270ed171f3219f111f3421626354a28d2133472c825374b33f17293e37a22354a4a323364b5903241525cc2c354160738343667ea299946f4a0928681da3978a9819a8c84fff504a5b;0004d485a30a2f2c494dc272547fff272954;0002729549213b3878bd53b3672fff2e2c5a;000b67f413a5b7834140db784474a8c4935d578c496615dfc38f626afb27a3f7b2a57537881a36f44bbead7843c26ae8852c5a806844c8e3e3534cc23c3d63cf53e4f80d292d5073d913d487ee2c324f6fec83a4b7afff354d78;000354c7a2a2354c7b3a53149713d937507540d1e385a4411f385a474325079c2630476edf9324270e2c37476fe60273a59e94243654ec834476befc33436ef302c3d69f63192b4ff97374b66fcb324259fff152440;00033446437134456e3d91726404dc19203454436476971635496a77e292f497e69a887884dba9e738b5f4ddb98e9fce1c3e2cf6d6ace94fcf9dcec84f4b61efc1a2343f3039516df63284666f97394e71fcb272846fff67565f;000ba9f8a03ba78a5f0779c7d580b2d0b28e0edf9dfa9129f2dca6164f6ebcd19f594e541db1d203f21634456a25124436142c2b3c5c4683341614de161d2f946192033a331a1f2ba6f0d111caaa181d27b211d2026fff161e2b;000161e2b0b21119290ed161e3019f0f1e331db12223721625334825125344a30424364933f182a3e3b62235484a3233547590303d4e64231353f67e4c4a4d6b98982806f4a197907309b8e838599f92879f8948781fff4e495a;0004c485930a2e2b48441292546fff262854;0002629548fc3a3777992463f74a4d3b3776fff2e2c59;000ba84453a5bb874540dbb884d474c4925c510c3985b5abba944d6afb18042819a97441b8baa7643bbeb2834fbf2a1784dc26654931c5a3d3234c8e3f4765cc2364e87cf52c4e81d292f5368dc542467de60324f74fff354d78;000354c7a30a354d78371334a713a53951773d91e375b40d253d5f4413950744a82c49784dc314e7ae2c35486ee60283b5be94243656ec836486cefc364770f3021325bf63243659f97394d69fff182844;00033446437135466d3d917243c4a8161e2d5103d46656af314a6c7161a284674a4f47557b2c4b48884dffdfbd8e9f1dbb2d91f8ddbee60f3d5a6e94fae7bfec8e6dce0efc40424ff30182a38f63325169fcb34435cfff302d38;00099887803bae9771077a283620b2ad8c6c0edf4d9a9129ead096164f6e3af19feee4d41db45395021622264c2512e49664683340624de171b2fa331e222ea6f0b0b13aaa4e4d50ae52a292bb2111151ab5c1d2231fff161e2b;000161e2b0b2121a291291920311db0e1e312512434482c81f324430424364937a16283b3b62134475552835465cc2f3d4e60727384c642303d4d6b937393e730958e8876b9a90887a69589818cf998d859f8938680fff4d4859;0004b46582d6302c48510252447fff252854;0002528548b139377690f3b38729925249769ca4f4775a273b3772fff2e2c58;000bb85453a5bb85474dcc7955b578c49553613b888487e6aa773f950ab75479ecaa783ca87ac7747b23a97439b57ac7840b8bab8352bbe796040bf23c3032c263a395dc5a434d80cf5364f68d29364c76fff354d78;000354c7a2a2324c7c371374f753a51f355b3d92b3e6540d3d4f7747432487667b334a7be2c304769e94233559ec838476befc37486bf301d2e4ff97354a68fcb2c3f5cfff1a2b48;0003142623713445673d91c273c4a81420364dc2d3f5c51035496b5442c3e5f6473447736af18233d6e23c46547169e9b8c74aebd4a477ef3d9ade94f4d8adefcefeaccf305d605af63182842f972e4275fcb384a80fff313758;000453e3803bad9f760b29f744c0ede7cab5129f9e9c4164e1ce8719ffdecac1dbdbc8b92162b1d3c28d294866468313f604de1920339f810221fa3323222ea6f0b0212aaa5d4d48ae5847b67b21070709b971a2136fff161e2b;000161e2b0ed121a281db17223221611202e25120324028d2235472c81e334133f22354737a182a3d3f12234446072f3b4c6422934456b93c44546f43438447304a494f76b7772737a6948a8481d91867ca6f8d807cfff4b4658;0004a445830a2d2a474a8262545fff252853;0002528548e939367294751497696c534a769ef504874a3a3a3670c3339356dfff2e2c57;000b983433a5b9834540db9874c474c39058510c6975a7e6ac7841950a9773da20ad7349aefaa762fb23b1823eb579b7849b8b5a4237bbe352e48bf2414a74c263a5178c5a324d6ccf53a4a77fff344c77;000344b7930a354d7633d354c7337120375d3d9374d7467b314879df92c446ae2c30476ee602d4265e941d2e50ec8374868efc2f3f60f301c2d4df63304264f97354968fcb2d3f5cfff1a2b48;00031426233d33466c3713546643a51a28414741820324dc394b6857835447564725334867b5355596afbab09c6e2fce5b5716ffeab47b2efd5a98e9f5e1bbec8f4d0adf30faf4c3f63676c53f971e2a3efcb3f4683fff414384;0002e2d4f03b4b4d46077b3a06e1298b756c164e4cda519ff0d7951dbfff4bf216b4aea125110123028d2a38632c83042664683142604de1a2133a331f2131a6f150822aaa382823ae5ac987bb5c01070fb9715222dfff161e2b;000161e2b0ed121a2821613202f28d2235453041e324133f2235473b61527393f12235446072c394c67e2833476f43a425276b3b3d467a64e4e547e275717581d8c86828948b817b9f88d817dae5857a78e6059515dfff4a4457;0004843562d62e2b474a8252545fff242853;0002428548e93936709214e46749475249759ef524974a4d3a366ffff2e2c57;000b781403a5b9844540db8864b4a8c6945c544c89a5a819ab784091daa7643950a97a3a9ecac724fa87a77639aefb1834fb5740382cb8b403d52bbe434c81bf2314884c5a305070cf539477ad5d364c76fff344c77;000344b7930a344a7333d20375c371273e633a53950773d9334973df92c456de2c324a71e60304567e941a2b4bec8364665efc2c3d5bf30192948f63334366f97324769fcb2e3f5efff1c2d48;0002e3e6003436486c33d35496e3a51725394741a20364dc3e4f6c5782536665ab18304f5df2f495e6132c373f647525b5c67bc9c8c26e2e9d29574affe7c1e60f2d6b1efcffe4adf63ffffd1f974c4f39fcb1c2034fff434770;000414a6a0773736270b26d573d0ed66483a129c6a496164ffe4ca1dbe3d692216fffccd28d1e17372c82e416333f3142654a32b405751a1b2131aaa231b15ae59a8158b21ac8b63b5c3a3732b97080f15bd31d2229fff161e2b;000161e2b251101f2e28d1f30412c823354537a2232473b615263742c2336474681f32456422a374d6b927344776b3b44547e23a3f4d81d53525585974706f89486807fae5827776e60574e5bfff484356;00046425526e302c484a8242445fff232853;0002428538d738367093451497497f524974a02514873a4d39366dca3383468fff2e2c56;000b780403a5bb854740dba884d4a8c8975e544cb9c5c819ac7840950a776379b8a8704ca54a37630a87a68140abb9a7854aef623c37b23362e49b57384a72b8b3e4f6dbbe384a68c5a36497fd5d324872d91384f79fff344c77;000344b792d6384b7330a24375d33d273d62371374f753a5334a72441314b7cdf92c4571e60344869e941f304eec82f425cefc2d3f5cf30182949f63334368f9731446bfcb324361fff1d2e49;0002a3a5c33d35486e3a51425334741d25414a8323e5f5101a315e5442a364e5dfe7debf613f2e0ba6afa5927874a827a67881eddba991dfff1bce2cfff1baec8e3d9a3f30837a73f633e3742f972f2c3dfcb4d4f5dfff293238;00032425103b4355710771f1d390edbfa471129b68e51164efc9a1216e3d5a0251fff9d52c805193433f3344604a32a405f51a1b2130a6f161a49aaa110f13ae58f7849b21b18856b5c8c7c74b97221d24bd3141419fff161e2b;000161e2b129131b292161621302510e1d2c2c823354633f202f4337a2533473b6192a3c3f1182c3b42c22354667e2937486f42634437e240485a85941434e8cf6f6b6d90b807978946847b77b5c7a7070e24584e5bfff474254;0004541542a22e2a464a8242345fff232853;0002328538e938356e9475149739ef514972a4d39356dfff2e2c55;000b8824240dbc8a4f474c8955c544cc9d5f819a8753d9b8a77145a20a57335a54aa8243a877f643aabb3f322faef3e3554b23394d88b572b4f87bbe434859bf2444861c5a364c89cf5293c59d291d315bd913a4e77fff344c77;000344b7826e3049742a2384c762d621376030a283d6533d374e76e2c2c436ce60324b6fe94253a59ec8283b4eefc324153f301c2941f63314164f97304670fcb324664fff1e304a;00027395833d374a713a514223840d232c3b441131426474221a2f5109aa09d578ffe6c0613f9d6a1716ebdcc08194042428812e2d36a87adab83bf2c9bb9ad91b4ab93ec8282633f30584a4ff97e3d1b4fcbfff2d8fffadaf9c;0002d31420774056870b2232f38129b68a5719ff9d2bd251efd89b28dfcf2c82c855565c304171e3f33f2f436c4682c3e6751a1c2230a6f191c3eaaa0a030aae5806c4bb21ab885ab9779675abd313080ec49172138fff161e2b;000161e2b0ed11192728d111f2f2c821304130424354737a2333483f11627384682334486b92a38496f4232d3b730383f4976b3e45507a62f3745859464b5a8cf4848519466a65689bd7d7473b5c766b6de24564c5afff464253;00045405330a2a27444a8232345fff222853;0002228538fc37356d9474e467197f5148719dc504771a3a38356cfff2e2c54;000b9834340dbd8b51544cb9c607e6a7743b950a171449b8a57434a20aa7e52a546b4939a873b2c38abb414862aef395170b2332496fbf2304d7fc5a273d62c8e4a5069cc25c4c52cf5392b36d2932436dd5d3b5079fff344c77;000344c7723a304b7226e3550772a22039622d6223b6430a364f78371324a75e602c486fe942c4665ec825374bf30202b3df63344464f972c4672fcb324767fff243652;00020345103433466433d364a713711f28423d920323840d0e1a19441373430474dcd1c7510fdecb16e2f7daaf7e6fff5d184dede1c89ec363551b2311213dd9111203ee2c39445defce6ddcef30ffeecafcbf1d49dffffff2d1;000d6d2c303b4e544e077182a450b2364a721295040341dbfadca72c8ece3c93043c3b4c33f12234c37a2a476551a1c2231a331d243aaaa060005ae57b6854b21af9166b5c917444b97a89172c0e0b061dc491a2039fff161e2b;000161e2b0ed101725164161e2c28d131d2e3042231463b62031453f11726384682434486072532436b926384f6f429334473035394276b6d6e757a668686f81d3f444f8593c424f981535359a33726a6baaa766d6efff464253;00045405223a2f2c464412424449b820254ab23282b54c5a21264dfff222853;00022285390f37356c9924d466fa2738356bc33383467fff2e2c53;000b9834340dbf8d51578ca9b5f7e6a6733c984a471309b8a87d399ec8f6e3ba204c342fa5442345aa87484883aef2d4f65b573a4873bbe1e477abf2274161c2648454bc5a856b61c8e816459cc243312fd29384f77fff344c77;000344c7623a354b7226e273d632a21d355f2d6354d7633d2f4772371344b76e2c2c436fe942f496aec82a3d57efc1d283cf301e283ef63374768f972a446bfcb304568fff2c3d5e;00021345303430436133d35476d3711c24333a51a23313d92a374140d060d0d441605c53474ffffe44a8f5d4aa4dcf6d6a3819f7daa9950fff5c5abbd0d0a9bf2c2bfabd5dcdc5addc5dacfade2cfdebbde94fff5b9fffead8ac;000f9e6bf03bfcedc80b23c354e0ed273851164304343216ffe9ab28de7d09d2c8f6ebb3304e2dfc633f383a3f37a252f4ba6f23253eaaa010109ae57b6855b21b28f63b5c947548bd3998678c0e251c1fc49131323fff161e2b;000161e2b0ed1118262c8121f3133f2234483b62435493f118273842c16273a4682233486072432446f42a3b50730252f3e76b3c3e467a67974757e27d74738cf4f505890b4c4d579f8525158ae5696266b5c6d6467fff464154;0004440522a22c28445102023459501f254aa542f315cb23353564bf2323360cf520264efff212853;00021285377332336d90f36346d9923e3b6aa2737356cfff2e2c53;000ba844440dc08d4f510c99961819a4703b9509f7039984a67d4c9ec392d2ca203f405da543f4a79aef355172b57293d68b8b354056bbe5a514dc26b78454c5a90633ec8e3a2924cc233486bcf52e5285d29304d73fff344c76;000344c741d33749712063c4d7526e25365f2a2344c762d6354d76d292f466bd5d2d456ad91243c61df932456ce942e466dec8344464efc25304af301c2740f63374666f972a446cfff33436a;00025375a0682336530cf3345642a22e416830a34487033d314467371181d2f3d92a314d40d01020f4416e655f474fdf7db4a8f4d3a6510fcdabb74af9e4b08b5f8ddc0984f4ddaea87ffe4bbcf5ffedb9e94f7d8b1ffff7dcba;000f4d8b10b2e7e1b91292e3f5a16418274e1db4f423e216d0bc97251fffdc133fd8cdae37a27202c3f12a3e6c981100b079bd846e5ba330d0611a6f242943aaa00010dae57a6655b21b79061bd3a58f6fc490e070bfff161e2b;000151d2a0b2171f2c1291118271db1a1d2c2c8111e3033f22334737a1e31443b624344742c1324364682232476072132477302e3c4e76b29303c7e2766e6d81d7169668cf777171981676266a6f5c585ec85635b61fff474253;00045405223a2e2a4447422234591d1f244aa20353664bbe383868c5a353664d5d20264efff212853;000212853a0237356bfff2f2c52;000ba844440dbe8c4c578c6965d74aa9713b8e99c6a3891da3723f9509976449846147359b83c2e4a9ec404479a8730505eaef2b3871b2338385cb8b9b7357bbeac7540bf2b07f43c5a32322dc8e3b4c68cc2364b7efff344c75;000344c731d3394b7220633436a23a25305926e3b48712a2344c75d5d2f4769d911c3453dc52c4262df933476de2c2b436de602b4672efc36405ef30242e49f632e3f5ef972b466afff354671;0002c3d6103423365306826395609c21354e0cf35476513731426b2a231446630a364b7133d2438573711013153a5181b253d930364a40d03050c474fffcce4a8efd69a4dcf9dfb2510f5ddc1544f9debdcf5f4e1afffff9ddb3;000f7ddb2129ecdebf19f47555d2160b0f1928ddfd0bd2c8ffeac233ffff4b937abdb2a63b61c203f4a33738649811f170d9bdab8d6e9f88b6e57a3313090da6f1d2540aaa000415b21bb9160c0ea19073c85110b22fff161e2b;000151d2a0b2171f2c1291118272c8111e3030411203333f1e2e4337a1e31453f122314242c1223354681e2f434a32132466071f324b67e2733457302b3b4f7a63238427e25f5d6281d6d6a688596b6662981766d6cfff464253;000443f5123a2e29435101f23458b51d24498e91f244a9b8353664bbe383868cc2353565d911f274ffff202853;00020285397f36346bc90373362fff2f2c51;000b98544544c5925d7e69d77468b5a671378e9a77c4d91d8d6d4b950473a3b9b8444b6ba54354c7ba872f3a68abb363548b23947c54b57aa7d53b8ba2713fbbeaa7c4bbf27e6446c262f3232c5a364d68c8e334e7afff344c77;000344c7619f3749701d331466c2061e345d23a31477426e374f7c2a2314875cf52b446ad5d334767d91182a47dc52d3f5cdf9334870f302c4165fff2d4373;00031456c0342737590682f3e5c0cf2d3c5b10336486b19f2c456b1d3313f7526e30475b2d632436f33d303939371c8c8a23a52b2b273d924254140d0404104418f8a72474fffacf4a8f3d5a84dcf9dcb4578fadfbaffffadfb7;000fadfb719ff3eacb2514f455128d3e343737aefead83b65050453f1131d3842c3644774de1e243390b2026359460f050d9bdad94659f89c8763a331f1716aaa09041eae5826d57b21b59054c49867562c85100b15fff161e2b;000161e2b0b2171f2c1291118271db161f2e304131d2f37a2333483f1202f3e42c14233546818293b4a32535475551e31456f427374c7a63138467e23b3f4981d646464981706766cfb615960fff464152;000443e502062f29434742123458b51e2449984353664bbe373868cc2363768dc51f274ffff202853;00020285392135346ac7d373361fff2f2c50;000bd8948371cc985d7b2ac814984daf783a881ac773d8b5af855d91d3e35349503941649b8384d62a20323c76a54313351a875b5740abb937f53aefa58564b579f7539b8ba87f4fbbe947155bf2443435c5a3c507bfff344c77;000344c7819f394a701d320355b23a37507d26e2e4976bbe30476ecf52a446ad5d334667d91182947dc52d3f5cdf9324870e2c2d436efff2a456f;000344a6b068131f3509c212b420cf192844103324568137334b7819f284a5a26e2a48562d638477a30a232a5033d3c3e39371ffffe33a56b655f3d9110f2940d05030f44198937a474fff9d14a8f4d6ad578fadfb9ffffadfb9;000fadfb9251fff2c730498897b37a8d876c3f11a1f2c46833406d4de1e253690b101024981a88d669f8a88f68a332c241eaaa10051eae5836e5eb21b3915dc0e9c7c50c49a69177c853a3331cc00b0d1fcfb1d2437fff161e2b;000161e2b0b2171f2c1291118271db15202f304141e2d33f17223637a2130453f122303f42c1625384681323344a323334567e2232477a6353d4b7e2313642859645f5d894635c599816d6462cfb61575efff463f50;000433c4e2062f28425101f23458811d2449984363765b8b373868cf5363767dc51e274ffff1f2853;0001f28538e9343469c7d373360fff2f2c50;000c18b4d4a8c8975e77ea48251819b37b3b881af87668b568534b8e9302e3d91d3d4b669b83642779ec32305ca204e444aa5488754fa87ad8f51b23aa7a3eb8ba38461bbe483839bf2393959c263f4c7dc5a32497efff344b79;000344b7916b384a7119f24365d206354d75cf52b456bd5d334667d91172946dc52e405cdf9324870e2c2d436efff2a466e;0002f4059034282f37068afb1b109c8588880cf3e434a10313203216b2942661d334468226e2947652d639487430a21273e33d646350371fdfed03a5c0b8a43d91c112340d08040a441aca285474fff7c94a8f5d6afffffadfb9;000fadfb937af5e3af3b6ffffe042c0b0f2e468424b754de1d253690b1a1422946a48d70981b394679bd9b79459f8ae916ca33302520aaa0c0717ae58a7668b21b19064c49a48a6bc8577695acc00e0e0ecfb1d1f2dfff161e2b;000161e2b0b218202d1291018261db15202f304131e2c33f141f3337a1d2c423f12531424680d1c2d4a32131426b92232477e2333b4a81d34373d859565455894625b5a9bd695f5ccfb5f545bfff443c4e;00042394c19f32294330a2825428811c2449984353765cc2363869d29323463dc51e274ffff1f2853;0001f2853992353467fff302d4f;000c58f534a8c5935b77ea57e4f7e6b1783c819b9854f84da585628814d443d8b531394a8e93d4e6d9842f3c599b83f3a569ec816d5fa20ab8b54b23ac8040b57aa8559b8b594d3dbbe2f3b4cbf239507ac26344b7efff344b7a;000344b7a137374d7516b25385f19f293c631d33b5177206334a7367b3249706af31486f6e2263e6474a31486fcf52b456bd5d344667d91152844dc52e405bdf9334872e2c2d446ff972e466afcb284576fff344c77;000181f320347b726b068fff8db0cff6e1be103c9c1af16b41475219f2130522d63e4f7630a1b1f2d33d9d9a79371fff7ac3a5fef4d43d979677240d000000441b9b391474fff5c34a8f5d5afc5affedc6cf5f5e0b9ffffadfb9;000fadfb937aeed09e3b6fdfcc442c090b19468424c754de1f26346b90e15236f4342e2e730a5968e76b0a08099461f160f9f8bfa691a3339322ea6f0e0e17aaa191518ae593816cc859f8b6ccc0322f1ecfb111116fff161e2b;000161e2b0b218202d1290f172519f14202e304141e2d33f131f333b62330433f127304142c1e283b4680b182a4a31d2b3d4de2230466f42332477e2303b4b81d3138438593b3d438945c58599bd665a56cfb5d4f56fff44394b;0004236492a22a25428811c24498e922284f984343765c8e363869cf5343666d91202851dc51e274ffff1e2853;0001f28538c4333367c7d37335efff302d4e;000c590554a8c08e567b2ae74427e6bd81528199c735184d45372c8b53a51709503532539845d544b9b89987529ecae8b4ea20a6774caefa17d4db23b08c64b57745a43b8b333237bbe3b5372bf22f4f7bc8e374c6ffff344b7c;000344b7c0cf2f4975103364d7716b23375c19f394d7326e314a7967b31466d6af2d43696e21c335a7162d446c74a31486fd2930476ad5d334666d91162845dc52d3f5bdf9354972e2c2f446ef6330466bfcb2d477bfff283b67;0002a2732034e1d0b9068f9dbad09cf2c890137ffeac720684898826e30444e2d625345c30a0b132833dc5c7b9371ffeea93d9f2e9e540d2d231f441a9a381474fffacc4a8f1d3ac9ecf8dcb8c8eb19b74cf5f9e9c0ffff9e0b9;000f9e0b93b6fffac93f1a0a08942c000000555403c3c590706d706071213236b91d1f226f49f927b730b0997876b1c130c8590d101e8cfa5937c9814336289f86d5f57a6f060f14ae5ab9879c85a7906acfb100b0dfff171e2c;000171e2c0b2171d2c0ed111827164171f2d33f121d3137a1522363b625324542c1e293c4680b15284de2230436b921304681d303a4b8593036418cf5f585790b5e5450a33655653b5c625251fff433548;00040344633d2624438b51b244a9b8343665c5a363869cf5303462d911d274ffff1e2853;0001e28538fc333366c7d37335dfff302d4d;000c491554dcbb8a5077ea377367b2b284557e68c64508193d29318813c51758b53a4d6f8e92f345191d483b4d9508b6b56984a5804c9eca1743eaefb28252b23856951b57373739b8b444a66bf2324b7fc5a354d67fff334a78;000334a780cf364e781371a345916b344e7126e32497a6472e436b67b394a716af23365d6e21d335a716364d7474a2f466cc26334572cf52b456dd5d334564d911a2b48df9374a72e2c30436bf6332456cfcb354c7dfff162445;0005f5a58034fff9d7068f1d4a623afff1c326ee3d7c62d6645b6730a373c3833dcecfbd371fee5c23a5efcda73d9fceec940dc3b292441a28e6d474fbedca4a8f0d6b09b8f8daafa54dac19ac26dfc79ecf5f7e0b9ffff8e1ba;000f7e0b93b6f7e7c442c92886f4a3dcd0b751aa3855b590b6a0825cc33282660717152967e463d396b99f907081d7c685e894ac8e719bda78f6fa330b1014aaa2c302fae57f6851c8598795dcc08e7767cfb1c1414fff1a1d2f;000191c2e0b2191c2e0ed1317291641a1d2f33f131c2f37a151f313b61f2e3f3f123334342c1b2a394680a17264de1f2c3b51a2231426421e2f4581d2b384b89434343d8cf544d4f90b5d5452ae561514ffff423244;0004030433712424438e91b244aa20343766bf2353869c8e313564d5d1d274ffff1e2853;0001e2853992343364d0037335afff312d4d;000c39054510b9884f74aa5743a77eae8e547e635293381942436d84d3f4e8188136476c8b52d303e91da280649b8a27836a20ac7752a87a87c3faefa67d55b233c2e2bb5735455eb8b3d5276bf2314d80c5a374c6dfff334a78;000334a780cf324a7310319315b13730486f16b344c7440d31487667b35476e6af182b526e22c4469716334a7174a2f466dc8e2e4671d5d364969d911f314edc5293b58df9374a73e2c30436bf9730436afcb3a4e7dfff0a1332;000a49d99034fef5d4068f3d5a50cff6dab516bfcd9b523af6d5a02a2ffe7d033df9e0b03a5f7dbb140dfff4cb474ffe9be510ffe9b67e6fff5c69b8fff1bea87fff6c7b23fff6bdc26ffedc2c5af3ddb5df9f9e2bbffff8e1ba;000f7e0b93b6f3d9b14a3ffedc651a9d8051555b1935b64296866867eb096749469e82599819d83609bdb59f8ba330b0509a6f252024aaa887d77b21846346c0e7c613dcc088705bcfb322926d370d1320d721f2637fff191c2e;000171b2c03b1418290b21a1d2f0ed1317291641a1d2f37a131d303f124324342c1e2a3b4680d182651a2230426f420304681d2936488943235408cf3f3b4190b595353ae55f4e4bd37573c44fff422f42;000402e4233d2524438811a244b9501c254ba87313563b57333767bf2313564cf51d2750fff1d2853;0001d29549b7343363fff312e4c;000c49155578b5854e6e2a67640716a9764074ab28b5c7b22f2b307e641476d8193b4a818813837448b57865528e9ab8555950a770449b8a57b3aa20ac774fa87ac7a3aabbb08f5baef614838b2331324cb5738517cfff334a78;000344b7909c344c750cf1d355c137364e7916b30477319f334a786132e466e6473449716af1b2e556e2324a6f7162e446bcc22e466fd5d36496cd91253655dc5263757df9344870f9731446cfcb354775fff070b27;000cdc6bc034ffefc9068f2d2a0103f9ddb83a5f8e2b63d9b2a18140da69b85441b1a68e77e9483707e679695688173604c8e9806e5a91d736550b235a4f4bbbe52463bc26363125c5a7a735cc8efef5ccd29f4dcb5ffff8e1ba;000f8e1ba4a3f9deb34deaa8e7151aa484645ccbc9f68607a88e5a7a69f855a946a88860981af93749f80c0000a332b1d16a6f8b756aaaaaf937ec85a7845dcc0b69c80cfb6a5d55d37090b11d72212735e24141829fff1b1e30;00015182a03b1316280b21c1e310ed1216281641b1e3137a141d313b61a26383f127354642c1f2b3b4680e1727555222f4476b2130458943138468cf31333e946585251981574e4aae55d4c49cc0583b42fff412d40;000402c4033d2524435df1a23489841a254baef272e59cc21c274ffff1d2954;0001d29548fc323363d4b373357fff322e4b;000c28f534a8b886506afa37449716ae835574a68482f77e2e2b407b2434b6e7e63b4b7884d40383b8819476578b5af834e8e9a67739a20a77a54a87bb8a48abb90754baef302a31b23424976bbe314f6cc8e3a4879fff354c7a;000324977068344b7b09c233b640cf263e63103374f7816b31487b64731476e67b1b2d556e2324a6f7162e456bc26324669cf52d466fd5d35476cdc5233355df9344770f9733466ffcb314068fff0f0d23;000d8cfc6034ffebc3068f5d49f3a5f8e1b740da9a59b441423c3147409040074a1d160e77e0c06007e6615d5d8196a65638816b65638b52e27218e918100b91d372f2a9501b110cc261b1210c8e555446cf5f0e2bbffff8e1ba;000f8e1ba468f9e2ba4a3efd6b04debea87c5ccfde3be642d0be8e7a6d6bc947e2a68862946b28f60981947c5b9bd2f251ea33a28772a6fb48c6baaaaa7f57c85a07950cc0a7886acfb7e6f61d370a0b0cd721c232ffff191d2f;00013162803b14172a0771c20310ed1316291291b1e3037a151f333b61923363f126314342c202b3b4680e1828555212f4276b202f458942d374a90b363740946504c4da335a4e4cd7254353efff412c3f;0003f2b3f5df1a2348fff1d2954;0001d295497f333361fff322e4b;000c18e52544b4824c67baa783d6e2ab8662716593e2f74a352d3777e45537a7b2434a747e63433558194a3e4584d9b83648b5a6793291dac7549a20ab7c46a87b68c5dabb3f3228aef2e3c5eb233a4d80bbe344d6dfff324875;000324874034364c7709c1f37610cf344d766132f466d6472e426767b172a4e6af34466dd5d31476cd912e4265dc51e3153df932466cf6332456cf97364a71fcb2f3a6afff161527;000e2dbc53a5f2e2c43d9aca69740d3129204410e0a0174a1a1b1177e0606007b27c7d777e6b5b5b3881a2a2a08b52224208e93d3f3991d92908b9500e0905c261d1716c8e000000cc2190f03cf5ebdab3d29fde9c2ffff8e1ba;000f8e1ba51afbe5b65ccf4dab2642f6e5b676bfadcac7a6ffe9bc81da48059859b08d68981a388659bdad93769f8af9378a6faa835dc85a17b53cc0a68668cfb927f6ed37150d0bdae222439de9131626e601c202dfff191d2c;0001116250771b1f2f0b21116261291d213137a161e303b61721333f124304142c202a3b4680e17274a31720304de172130555212e4259021304576b202f458cf2c384890b2f35409463e3c42981554e4ecc055383ffff402b3f;0003f2b3f5ab1a2348fff1c2954;0001d29544ad252f60992333360fff332f4a;000c18e524a8b5844a647aa793f67bb07b3f6afb487566e2583d2e71634314674a42548077e364d7b7b2292b457e659443f819a685648819e773e91dae78489b8a77c47a20ac7939a54bc8c59abb262436aef364e7ffff344b77;000354b7403435487106821335d09c3248730cf334b7747435486f5782a47745df2e456e6133749706471f325667b2135566af384b726e22e456fd912f476bdc51d3457e2c36496ff6332456cf97384c72fcb2b3570fff16162a;000e4e1bc034ffe9b0068f6d2ac09cfad9bd33dfadcb7371ffedc53a5bcb0943d95851454416e6b635df7e7a6f6139d9b93647a7a59f77ea7a6a181995938e8e9a4a29caefaba396c8ebfb39fcc2cbbb9fcf5fce4bdffff8e1ba;000f8e1ba5ccf6ddb4642f2d7af6f4fee3ba730f5d8ad7a6f2d5a97e2fde0b781db89b71859a0835b894ae8e68bd3a38561c85a27e57cc0a48161cfba08a79d37261c18d72181421dae22233ade9101324e241c1e2dfff171d29;00013192603b1a1f2c0b21319270ed191f2d37a161e2c3b61720303f123314242c202a3b4680d17264a317213051a1621315551f2c405902130447301e2e458cf29374794632343e9814844499bd534c4dcc0533940fff402b3f;0003e2b3f5df192349fff1c2954;0001c29559a433335ffff332f4a;000c18e525aba97e49613ad793c647b67f4c67bad7d5d6af54362f6e23d344871643527974a34497e77e242c5b7b25a51517e6a88a58819aa7b338b5a4765591da27c419eca7793ea54a4815ea87413027aef36507dfff314874;000364c7603424376109c374d790cf31497547435486f5442c4a7561334476f647172a4f67b3145686e23046718192f4869bbe30426ad9132486ddc5253c5edf922355ce2c354870f6332456cf97384c72fcb2c3770fff151627;000e2debb034ffe8b1068f6d2ac09cfad9bb103f9dfb3371fbe0b73d9fff4d05abfff0ca613fff9e067bfaf9e884dfdfcf09b8f3f9eaa20ffffeba54ffffe3a87fcefccaefffedc3cc2ffe8c0cf5fadfb9d5df8ddb8ffff8e1ba;000f8e1ba590f9dbb65ccf3d3af607f7dab6642ebcea867ebea27b6b9c3a78076bf3daad7e2fddfb781de5caa0859a1825b8cfaf8c66cc09e7c5ccfbae9884d3738332cd7214101ddae1f1f34de9101325e241f2131fff121825;000151a2803b1b202e077151b291641b202e37a161d2d3b6161f2f3f123314242c202a3b4680d17264a317213051a1520305901f2e4376b1e2f459463035429813837409bd4e494eb21544647dae4d3540fff3f2d3f;0003d2c3f5df192349fff1c2955;0001c295551d252f60a9735345cfff342f49;000c18e52578af7f4f5dfaf7c3f613b18146647a7805f67b4830376af3931546e2484e7871636496874a2b33457b2a7876b7e6a7793e819ab752d8b5a277519eca9753ca20b1885ea872a2c36abb3e5272aef304c79fff374d79;000263c660342537610683b4d7809c3349745df3148716471a2d5167b374b6d6e22d436e8192f4869aef2e4472b8b35496ebbe243657c2631496bdc52e4566df91f3159e2c2e4168e6032456bf97374b71fcb303a75fff111226;000d9d6b2034ffeab2068f7d3ad09cf9d9bc103f9dfb316bfcdebb33dfcdfba578fbd9a55dfeedbb6613f1e7ca67be6e5d49b8e0e8dca20e5e9d4a54f3edd2a87efe0baabbf1daaeaeff8dfb6ffff9e2bb;000f9e2bb555f6d9b25ccffeac967ef3d8af76bac966d7a6c0a87c7e2f6dab181dfce4bb859b2956d894a5855f90baf8d67c85a48158cc0a38260cfba9947cd372d261ed720a0a0edae181b25e241c202cf88171f2bfff101523;000141a271641b202f3b6141e2e3f12331404680f19284a317212f51a152030590212f4581d212f459462f37479812f33409f84f4a4cd374b3943fff3c2d41;0003b2d4161319244afff1c2a55;0001c2a55475232f5fa8535345bfff353048;000bf8d51578b07b4c5dfb28141613ad895264744332467b32385b6af3c4d886e23948727162f383f77eb2864d7b2aa7648881a17b3d9509f784c9b8af76399ecb37944a20a6805da543d342fabb344f76aef314d7bfff304672;0001c335c034364872068394b7509c3147725ab2a46705df344b736131f325a64725375b67b364a6cb572f4570b8b334768bbe1c2f49c262f476adc532496adf926385fe2c24375ee6034476df9734476cfcb333e7afff0f112c;000cecaa5034ffefb7068f8d5ae09cf8d7ba103f9dfb316bfcdebb578fedfb25dfefdfc5613f3edd7647edecde91df0ecd99ece4eee4a20e5ecdca54f1eed9abbf4e0bdb23f6e3b2d29fce1bbffff9e2bb;000f9e2bb51af2dbab555f9e6be590ddcaa75cc9e938067efbe8bd730ffe9bc7a6e5c99c81dfbe3b9894a07f598cfb08d67c85a27e56cc0ac8b67cfb88745cd37040100d72686961dae262b26de9101514e24202429fff0f1423;000151b280b21a1f2c37a151c2c3b61621303f1222f3f4681019284a316202f5551623365901f2e4381d202f479462c36499bd33353f9f84a464aa334d4749b5c4f4649fff3b2f42;000392e435441a2448fff1c2a55;0001c2a565b2263060a5f34345bfff353048;000be8c504dcb18049578ad7b385abb0803e5dfae895e6134b372d64734344d67b3e4f7a6af34466c6e230344174aa98b5e77ea878409b8a8763f9ecb08659a20806a55a542c2d38a873b4d6eabb314b73fcb354b75fff1f375e;0002940660343a507a0683247725443047735df31456a6131d305067b314970b57304473b8b34456abbe192c40bf21e304dc26354273cc22a4268dc533466ce2c1e3052e60304369e9434466df972e4765fcb374974fff101532;000b0a89b034fef3ca068f6d4a7103fadcbb578fee0b75abf5ddba613f2eeda647ececdd9b8e6eee2a87f6ecd3abbf1e4cbaeff3e1bab23f8e4b4ffff9e2bb;000f9e2bb4def1ddb0590eae4c85cc4e473860700000076beedbb17a6ffefbf81dfffbc7859e4c494894a47e508cfb08960c859d7f5acc0a78867cfb806546d37755d40d72988677dae150c10e2426212cfc4181a29fff0f1122;000181e2b03b1d212f37a151d2c3b616202f3f1242f3d42c17202f468111b295551521335cc1e2e4381d1e2f449812e36469bd2f333fa334b484dbd34c454afff383145;0003730455101a2448fff1b2a56;0001b2a564ad232f5fa7235345afff363147;000be8d51544af7f435abb78d645df5740326133735476473e4c7467b3948726af2f334a716ab885c74aa57942819a477459b8ad804c9ecb19067a2058483da54313748a873e5278aef304c70f97374d78fcb263d64fff233a61;000394f7709c3249755ab30476f5df2c3f646131a2e4d64730486ba872e476bb57314475b8b34466cbbe1a2c40bf2192944c26344470cc22a436adf9344667e601c2e55e94354770f972d4665fcb364d77fff111c3d;000726d69034fff8d5068f6d7a9103fadcbc544fce1b65abf3e1bc5dff5eed067be7eddea20e9ecdcabbf0ebd6b23f7e0b2c5afce1bbffff9e2bb;000f9e2bb555ecdaaf5ccf3eed8607575145642130f0367e2523157301d11087e26b604881d9e997d859bcb08f89494785290bb99b76c859e7f5dcfb9f815fd37bd9a73d72382f26dae00021ade9142136e6018233efff151727;0001a1f2c37a141c2b3f11f293842c121c2a555141f305cc1f2f437a61c2d449462733469f831333fa3345444ba6f4a464ac0e4a454cfff363248;00035314733d2126465df18244afff1b2a56;0001b2b56530242f5fa72353459fff373147;000c19459510b6894b544bc8d4f578bd96775ab5c43465df3e374a613404b7164738487167b2c304b6e2b5926e716b2804374ab17f3f984af814e9eca58868a20372c2ca543c4560abb304b77f63354b76fcb1d355bfff334a70;000354b755ab334a725df24375c6131d3051647364c6f6af2d456cb57304474b8b33466abbe1a2c42bf213233bc262d3e60c5a36486ae2c35466ce60213458e9424365bec8374b6fefc2d4568f972d4669fcb324b7efff1f3259;0003c3b3d034f5e7c9068fbe1b509cf7d9b219ffcdfba510fce1b7578f6e2b55dff5efcf67be4eede91deeecdb9ece7eddfa87ecebdaabbf1f0deaeff3e4c0b23f7dfb0c5afce1bbffff9e2bb;000f9e2bb590eeddb15ccfffad66079c99806420f0d0873024221f7a616120c7e23e3a388596c68618945853498cf342b2090b4c3d25981917556a33b1926fbd3a0805ed37a68560dae493933e242f2c30e60121423fff1a1c2b;0001b1f2e304131a2937a141c2c3b61a24333f118223142c101928468161f2e555141f305cc1e2e4376b1e2f457a61a2b419462531479f82f3341a6f49464ccc045444efff35354a;0003433492d62328475ab19254afff1b2b57;0001b2b574e5232f5fa14343459fff383146;000c59b61474c09859510be9767544d3a774578644b455ab2c2b4a5df424e72613394b6f6472c2e436afc799716e2b9864f881a98051950ab824e9b8bd986aa202c2830a54414f75a8731497ff63384e78f971e335bfff364c74;0003348745782f45715ab334a735df1c3055613263a5864732496da872e476bb57304373b8b334469bbe182c41bf2102336c5a344864cf52c4670e6033486ae94203455efc324c6af972d466cfcb294883fff324a79;000181c20034bbaf95068ffecc409cefd5ae0cff5dcbb137faddb319ffce0ba510fde1b9578f8e0b3613efeed96afe7eddda20eceedda54eae9d9abbf1edd8aeff2e2bdb23f8e1b2cf5fbe3bcffff9e2bb;000f9e2bb607eadfb3642d9d0ae73036332a7a60604007e2a29e9b81defeeea859f2f0eb894d9d9d58cf62615790b817f789810e0600aaa735f4ab97a7896ad379f7c5ade9ae8b71e244d3931e60191218e9b1e2232fff1a1c2c;0001b1f2e19f19202f304121a293b618223142c121c2b5901422365cc1c2c406071d2d427e21a2b41946243147a33323440a6f43424ab5c49464cfff34364b;00032354b5101a254afff1b2b57;0001b2b571181c2b581762637651d31d2c5956824305faf5373556fff383246;000c098604a8c7a46f510d6b68f5447e5c415782b29375ab40557c6132a314167bcb9d766afc0854d6e2b9854974aa98a5c950ae834d9b8b4966c9ec534332a20343444a543f4c7bf30374c75f9722395ffcb354b74fff334974;0003349745783349735ab2d456c5df192c526132f426364730476bb572f4373b8b334469bbe1c2c42bf2132335c26172a3dc5a30425dc8e334769d292b456fe6033476aec81e3250f30354a6bf632d4368fcb2b4782fff334c7c;000252c3a03467604f068ffeecd09cf3d7b0137fadeb933dfee1bc578fbddb45dff1e3c7613f4f0da647eeeedd9b8e6eee2a87f2ead0aeff4e0bab23f9e2b5ffff9e2bb;000f9e2bb5ccf4ddab6f4ffeec87a6bbb3a17e2534e4385936352e8940b0a0690b62645f9810b120d9bd20231da6f150d08ae56b5e52b97836744bd39f8160d72a68a6cdae7c6959de9291d16e24141015e601f2634fff1a1d2c;0001b1f2e3f1111b295901420346071c2d417a61d2e447e218293f981253247a332f3341aaa45454ed37424451fff33384e;00031374d3711f284974a17264dc261a2951d29313a55dc5353c57efc1c2b54fff1b2b58;0001b2b581061c2c581181f2f5b151344678176394c8019b36487c1d32333601f91d2d5a63526305eb2d383555fff393246;000be945f3a5cca37c40dc7b3654a8d0a5744dce2bf825442c2234578344a765ab3754775df33323a6136b5240647c69d786afb48955950b47b409b89e89689ec2d2e28a543d487df303a4d6ef631e3358f97304771fff324874;000324a734a83048715442e446a578334a715df1b2e5561332446ba202b476ea8731456ab232a4474b572a4574b8b34476bbbe1f2942c26182236c8e364568d292a446fdf92a4670e9435466befc222f51f3036456afff35486d;000384767034252939068c7baac09cffe9bd0cffad7a0137f6dabf16bf9dec419ffbddb733dfee1bc578fcdeb85dfefe1c2613f4f0d5647f1f0dc9b8e6ece1b23fce1bbffff9e2bb;000f9e2bb730f5d8a77a6ffedc67e2f8eac981dece4cd8948a8a798cf6f726490b4146389bd10160caaa271f19ae5362f29b5c887354b979e8158c0ea98261cfb9c7d5bd37ac8f69d726a5846dae180c10e2424212cfff1b202e;0001b202e2511a1f2e2c813182833f181e2c3b6131b2a590161f306071c2d3f7a61e2e4681d19283f8591f2d4390b1f2e44a6f343743aaa43444eb9747464ed37424552fff32394f;00031374e4a81a264ab8b192851bf2202d51cf5494b5ddc54e4f5fe60484b5ef631e2c54fff1b2c58;0001b2c580f31c2c591061f305c13e394d811763e52881ae3c50851e623346120c1d2d5b73b29315db65393653fff3a3345;000bb90573a5c7a27b474cf9f6e4a8e4b88d4dcb39878510322c2d5783d517f5ab2c354e5df594c4b613b7977467bad8242950ad7639984b88f5c9b87b68529ec25282fa203f4d6eefc3b4f71f6323395ef97374e77fff334975;000324a7357831496f5df1e305761335476e6472e456ba202b476ea8731456ab232a4474b8b34476bbbe1e2942c261b2335c5a1d2a42c8e314161cc232446bd292b446eec837476cefc27375cf301e3153f63334769fff33456f;0003a4b74034222a46068544f5009cf4e3c40cff8ddaa103f7daa716bf9debc578fbdfb65dfefe1c5613f3efd9647f0f0df67be9ecdd9b8e7ece1a20eeeddba87f0e1c0aeffae1bbffff9e2bc;000f9e2bc3b6fce9c57e2ecd5ac81dfef1d2859c8bca1894a29a828cfb8b4a0946b1b1999bd888674a6f26231dae50a0701b5c0a0000bd3a28461cc09f7e5bcfba88b71d375b3f2ed72140b0ddae1c222ede9212534fff1c212f;0001b202d216191f2e28d141a2851a141e2e590161f306071c2d3f7e21c2d4581d19283f9f82a3448a6f303441aaa40434dbd3464750fff31394f;00031384f4dc19274bb571a2951b8b1e2b51c2642465ac8e4e505fe60515261ec84e4f61f97233155fff1b2b57;0001b2c580f31c2c5910621325e13e3b508519b3e52881c1394d821f91f2f5c20c1d2d5b5eb25305eb52393653fff3b3445;000be8f533a5bc9a69441d09a604a8c3a4874dc3e33395103037595444157875783138535ab4a3a365dfa88c73647ac7a39950aa7837984b38c609b85547419ec2b334da20394d76ec8334b74f30223556f63344a6efff334975;000324a735442c4469578334a705ab1c34595df25385e61336496f6472e456ba202b476ea8731456ab57284372b8b33466bbbe1e2943bf21c2334c5a192438cc2344668d292c436cefc344768f631a2d4af97384964fff33466e;000324675034374973068181f3509c90867c0cffff1cd103f3d9aa206fddfbb544fce0b35abf3deb9613f3f1dd67be9edde9b8e6ebdfa20f1f0dba87f2dfbbabbf9e1b9ffff9e2bc;000f9e2bc468fbe8c77e2f5d9af859f6e3c2894b0a1878cfa09982a33b1af9aaaa858475ae5646459b2134352db5c514133b97aa8f77c49a57f4cc85a27f54cc0ac9072d3719080cd7222212fdae182538f88131c27fff1b202e;0001b202e2161a202f28d101525304181e2c37a131928590161f306421c2d407e21c2c4485917263c8941d2d44a6f2e3341aaa3f434fb97464751cfb434753fff313950;00030385057818264cb231a2952b571f2d51c264e5060ec8515362f304c4f61fff1d2d55;0001b2c580f31c2d5911825376413e374b7f1763d52891ae3a4e841e62233601f91e2e5b6b827315dbd53b3751fff3c3444;000c390513a5b8924c40dc58f67474c4ac774a84f49384dc2d3052510474e815783c34295aba1865b5dfad8456647b1764091da87642984ae8b5e9b8392e32a20354e82ec8354e77efc283c5df30293b5cf63394f73fff334975;000324a735442c446a578314a715ab162f5561337476cabb32446bb23294374b8b35476cbbe212b45bf21e2433c26222932c8e1c2a43cc22f4163cf532446ce942a456bf30354364f631e2646f97313854fcb2f3e55fff374e6c;0002d4677034344c810682e3e6109c28252a0cfcdbea5103ffeec7137f4d8af16bf8ddb7206fcdeb9474fee2ba544fce0b15abf3e1bc613f0eedd67be7ece0984e7ede29ece9eadaa20f3efd8a87f6dfb7abbfee1b6ffff9e2be;000f9e2be468f4e3b84a3ead6ac51af8ddb581df3dab5859f5e2c2894e9dec48cfa09d8790ba5a491a6fa5a185ae5b7b39eb21b2ae9bb5ca48b67b97a5855cc49a5795ac85af8a74cc080695dcfb140c0ed3720262ffff1b202e;0001b202e1db1a202f28d121726304171d2b33f1318283b6171d2d590161f306421c2d3f81d1e2c438591a293ea6f2d3443aaa3e4351bd3464853fff313a51;00030385051019274caef192a52b57263252bbe46495cc26505261efc515363f634c4f61fff213156;0001b2c571061c2d5a17634497c19b3145771d320325f1f91d2e5c6b827315dbb03b3751fff3d3544;000c2905240dbc854d441ca9c684a8282b384dc46508051042466e5442b26305788f744e5abbc8e54613ae774591da67440950ae7f3a9849b7d5a9b82620369ec364b78e94354b72ec833466defc1f365af63354c73fff334a75;000324a754dc2c48715783143675ab192b4d5df2f4066613314874abb2f4568b232a4372b8b36476dbf21a2334c261e262fc8e16243acf5324568ec826416aefc314870f30293854f632e2d34f97cfcac9fcb3b4651fff1b344d;000324d720342e4878068384b7909c2b304e0cf413639103eadabf137fee7b516bf7d8a919ff7dbb823afadebb474fee2ba544fbe0b35abf2e3bd5dff4edd167be9ece39b8e7ecdba20f2efdca87f4dfbeabbfae1b6ffff9e2be;000f9e2be42cf5e0b1468feefc44a3a08b644dee1cda651affe5bd859e6d3b0894fef7e190b98988a946a9a693ae5a29d84b21aca68eb5c9e855eb97a38152c0ea77d56c85a48a7acc02f2321cfb15161dd371f2633fff1b202e;0001b202d1db191f2d251141a282c8181e2c33f1217273b6161d2d5cc1520316421d2c4081d1e2d4389419293f8cf1e2e44a6f2e3545aaa3e4452bd3464a54fff313a50;00030395054418274daef182953b231f2c52bbe4a4d5ebf24f5161f30515364f97454b60fff253357;0001c2d5712b1c2e5b1762134611d31d2e5c66d26315dc203d384ffff3d3544;000bf8f523d9b6854940dc69251441a57e5647434262b4a83e436d4dc424f7b510282738578bc8f645abb17a4491da4723d950b0843f98480664e9b82124469ec314d7da202c4e70e943b4c73ec82a385cf30334d75fff324a75;0003249765442f466a578303e605ab1d29485df3345696132b4678abb2c4665b8b35466ebf2172538cc2192740cf52d3f5ed2934466adc52c4370e60304462efc2c4a75f30293a53f631e1c0ef97fffae1fcbdcdbcffff4e585b;000172736034334a6b09c37487e0cf282b4e1035a4f4d137f9ebbf16bffe3b319ff6d5b12d6fbe0ba510fce0b65abf0e2be5dff2ecd067bebece191deeebe19b8e7eddaa20ebe9dca54f6ede0abbf3e0b5aeffce3b9ffff9e2bc;000f9e2bc2c8f2e0b733ffde8d037af3ddc142cf9e0b24a3efd8b67e2f7ddaf859e6d6b3894f1e9d18cfedecdf90ba7a699946a4a189b21aaa58eb5c9f876ac0ea47d4fc49af916dc85736552cc00e0c0ccfb262631fff1b202e;0001b202d1291b202e251141a282c8191e2d30413182837a181d2d5cc151f306421e2d408591f2e458cf1b2a41a6f323948aaa404654b97474a55cfb444956fff313a51;00030395151018284daef182a53b231e2d53bbe494d5ebf24f5161f30515364f97454a60fff243357;0001c2e573ba1f3160d0040394cfff3e3643;000be8e513a5ba854240db895714414a3d394743039504a84154774dc29334b510635148544bd946d578b2804e5dfb07d4a91da3713d950af8849984624d3b9b8272b4f9ec365181e60354b73ec829385cefc354c74fff324a75;000324a7554431486c5ab1d2a495df37496e6132a4475abb2c4665b572f4072b8b33436abbe2a3b5abf218253ccc21b243bcf51f2c48d29334464ec827446fefc2e4a76f30283954f631e1d14f97f2ebd8fcbfae1bbffffcedc9;0008d8b7c0341e2e39068213a5f09c344f800cf3a4d79103272f461375a595616bf1e7ce19fffe5bf1d3f6d4ae2d6fbe0b9544fce1b55abf4e0bd67beaedde9ece8ecdca20e9e6d8a54f5ecddabbf3dfb5aeffce4bbffff9e2bc;000f9e2bc251f8e1b92c8efecd137afaebd53b6f1dfbe42cf8e0b37a6f6dcb38cfe3e4d990bcdcfc19469c9b7e981a9aa8caaaa79e89b21aea392b5ca28765c0ea57f58c49ac9073c853f3328cc0141318cfb222332fff1b202e;0001a1f2d0b21a1f2c1641217261db191f2d25113192828d1a1f2d30413192833f1a1f2e5cc151f306421d2d3f8941e2e458cf1b2a40a332e3748aaa444956b97484c57fff313a52;00030395151018284eaef182b54b57253154bbe44495dc26505262efc515364f634a4f62fff203158;0001b2d5944f203160c583f394dfff3f3643;000bf8f522a2bd8d513a5b684403d9bc95654412a2d474744051764dc3e3938510ab8f6e578b5824a91da47240950a887509844f40379b82b345c9ec375385a202d4c6fe60364c73e9427395fec82a3a5eefc374d79fff324a75;000324a74510284671544334b6f5ab202e4d5df37496e6132b4476abb2b4564b572f4173bbe2f405fbf218253ecf51b2238d5d364768dc528426be602f4463efc2c4975f30283954f631d1c12f97f5eedefcbf2d4a8ffff9daa6;000fff3cc034c6c5b10684d555909c202b4510347587713722374f16b4a4a4a19fe1d3b81d3ffeed2206f4d6b530afbe0bc578fde0b55abf7e0bc613f3f0db67be9ecdc9ece7ebdba54f5ecddabbf5e1b6aeffbe4bbffff9e2bc;000f9e2bc28defdeb92c8f0ecd237afbecd73b6f0dcbb42cfbe0b476bf7dbb38cfddded690be7e9e1946aaaa91981a2a1899bda8a68eb21ad9e8ab5ca48362bd3a67e55c499c856fc851e1611cfb1e2435e9b161c29fff1a1f2c;000191f2c0771a1f2d0ed131827129191f2d19f1a202d2c813192933f191e2d5cc15203167e1c2c4090b1f2e449f82e394da33303848a6f434854b5c4a4d58fff313a51;0003039514dc19284fb23192b55b571d2d54bf244495ec5a4f5262ec8515464f304a4f62fcb223258fff1b2e59;0001a2e5b53022315fbfb3e394efff403743;000bf8f523a5b590513d9967f5c40d352d394413f456d47440486d4a82b2d354dc86765d510b19261578b3824c8e9a57340950a185559844034329b82e38659ec335084a54364c66e2c354d78e94213359ec83b4b6efff324a74;000324a7354431486e5782433555ab2533525df37496d613284373abb2b4565b572d3f70bbe364664bf21b2b42c261a243bd291c243cd5d303f5fd912e446aefc2c4975f30283954f631d1b12f97f6efddfcbedd9b6fffedd4a9;000f1d9ab034ffe9be068fcefd509caea5a30cf4c4a5b1031d2943137314c6f19f403a2b1d3b3ac9c206fff4dd26ef7d7b7544fedeb45dff1e0c3613f8f3dc67beaeddd9ece6eadaa20eeece0a87f1e0c4aeffae3b9ffff9e2bc;000f9e2bc2c8f0e1c133ffdead73b6f7debd730fadab38cfdddfdb90beff1ec9819a98899bda9a596aaab0a086b21a08e72b5ca5825fbd3a67d55c0eb18d6bc49816c5ac85110d0ecc01c2532cfb1b2539e60161c29fff171d2a;000161c290ed1c212f19f141928555161e2f60714213367e1c2c3f90b212f459f82f394ca6f4d505bc494a4e5afff313a52;00030395254418284fb57192c56bbe233155c8e4c5062e2c515464ec84a4f63f97203159fff1a2e5c;0001a2f5d5eb24325ec90413a4cfff413842;000be8e4f371b889453a5af925c3d952434240d303261441434e7d4742d2e354dcbc9267510ad83508e9a4733b91da5753d9509a8553984322a299b8363b6d9ec334c83a54324d6ae2c354c76e60233963ec83c4f77fff324a73;000324a7351030456b544384a6d5781e2f535ab24355b5df344871bbe2d446ac26192137c5a1e273cd29192237d5d202f4bd91324567e60314172ec8284564efc304b72f3028385df631b1915f97f4f0d3fcbf2debcffff1d4b6;000f8dbb8068fcdeab0cff6eecf103a5a49a1374a4a5316b20335019f2345681d32b323c20685766423ae7d5af26efff3c82a2f9dfb52d6f1dbb43d9fce1b95abf4ddba613f7f4df67be9edde984e7ece3abbf9e2bdffffae3bd;000fae3bd730f8dab17a6ebdbba81de6e6d08cfdee0da90becece4946d6d7c59819697849bda6a591a6fb1a083ae5a48760bd3a37e58c0eb59477c850e0a0ecc01e2633e24181d2bfff191e2b;000191e2b0b21a1f2c16411162528d191f2d607151f3167e1d2c409462533479f8373e4ca334e535ebd34f515cfff313a52;000303a5251018294fbbe1a2c56c26233356cf5434a60dc54a4f62e60424860f631c2f59fff1a2f5d;0001a2f5e7162832597993b3d698092b3256d26433b4afff423842;000be8f522a2bd905633db88d48371c59e573d92a273840d484c834412a335847451503f4a8bba06d510bc8d558e9b2884b950aa98649842c24249b8393f6f9ec344982a54304f6ae2c314872e601e345ee94364873fff324a73;000324a7354438496c578182a4e5df3248726132a436dbbe2c456cbf2283a5ac26171f35cc21e2634d5d16233bd91293957dc5344566e60324074ec8294660efc2e496ef302b3a64f631b1816f97f2eed2fcbf2dfb0ffff1d6ae;000f9dbb909cf6d9ab0cff6dfb2103ffeece137f6e9d516ba8a5a919f4a536e1d322385320616344a23a2e41432a2eeddaf2d6fff1c0371f6dbb5578f8deb55dff6edd467be8eddf984eaebe2a20ede4bfabbfce1bcffff9e2bc;000f9e2bc730f9dbb176bf0d6b17e2f0edd28cfdee1da90bebece3946dadbc89819698829bda7a68fa33b3a78ea6fb4a283aaa9b8260ae5a98860b97a18158bd3a3815bc0eb09378c49423128c85151318cc0202737fff1a1f2c;0001a1f2c607151f3167e1d2c408591e2f459812a35479bd3139489f84e535fa33545762b5c53555efff313b52;0002f3a52544182950c5a1a2d57d912c3a5aec81c2f59fff1a305e;0001a305e3371e32627162932597614747787994e4b7e7be4a497a8092e355881c2c3356c7d423b4bfff433942;000cca25f30ac7a459371caaa6f3a52d322940d4648754412a2836474aba0754a8d4bb704dccda55e8e9caa75f91ddab86f950bfae78984281f1f9b83c41719ec334881a54314e6adf9374d77e60233963e943a4c76fff324a73;000324a7354436486a57815274a5df324770bbe2c446bbf2304261c26142137cf5222836d5d1b2239d911e2744dc52f3b5bdf9324362e60313f70ec8294662efc2e486ff302b3a65f631c181ff97f0ebd0fcbf4e6abfffefd9a4;000f8ddba103f6d8aa16bfff0c019fffeebb20661697523a2e3d6726e0f214f2a2212c492d67b7a7530adfd6ac33dfff4b8441fddcb4510fee0b9578f7e1be5dff8f2db67be8eddf984eceadea54f4e2b7abbfde0b7ffff8e1bb;000f8e1bb730fadbb276bf1d7b27e2f1edd181de5e6d18cfdce0d890bebede3946dcddca9819798839bda7a590a33aea289a6fb9a889aaaa18867b97a18157c0ea58a72c49271c16c85181b26cc01e2739d371c222efff1a1f2c;0001a1f2c607151f3167e1d2c408591f2f459462c394d9812c36479bd383f4d9f8595e69a33555862b97535660fff313a53;0002f3a525ab172951fff1a305f;0001a305f3241e31603a72f3c6041722325e4622032616f02832597162f365f74e4c4b7e799514e817e34c4a7a809383a6282e2c3355cee443c49fff443942;000dfba6e2d6e0bf6130adbc06c33df5d6973718e744f3a50e222f3d94c5a8440d2a2549441605044474eeda914a8ddc5658e9dfbb6c91df3d081950c8b883984231a1b9b83f4374df9344a74e2c1e355fe94374973fff324a73;000324a734743048735443445685781324485ab2b3d635df314670bf2334465c261e2a41c5a161f35cf5212533d911e223bdc5212944df92e405de2c31406bec8294663f3031406ef630d0a19f97c9c19dfcbfdedb4fffedd6a6;000f5dbb919ffcd9b5206ffeebb23adbcba326ea1aa962a26177782d627393f30a2b2b3033d5d4f493a5c7b49540df0dab94a8f9e1b9510f6d9af578eadbbd5dff2eedb647e9eee1984eaebe1a54f2e3b7abbfbe0bbffff8e1bb;000f8e1bb730f8dab17a6eddfbe7e2f0edd18cfdce0d990bebece3946dadbc89819698839bda7a690a33aba086a6fbba88aae5a3855cb97a17f55bd3af8d6cc0e8f7764c49150e0bc851b232ecc019273cd371c212cfff1a1f2c;0001a1f2c607151f3167e1d2c4081d1d2e459812f3c4f9bd3039499f8484f5da33595d68fff313b53;0002f3a52544182951fff1a3160;0001a31602ff1e3260394464e673df444c6644f21335e6f02832597032a335b73b4a4a7c74e4e4e817ab514e817e34f4c7d81c32365b82e2d3355ca3443c4afff453a41;000eccc762d6ecca6433df4dca33714c3a263a51c344e3d947558040d1c0f22441ae9770474fce48a4a8e1ca65544eac9858e9e5c06d91dfbd884950c7bc849841c16149b83f4572dc5374c75e2c213760e60354a74fff324a73;000324a7351033456a5443243665781023465ab2e42685df314870bbe294067bf2344667c5a141e35d9123253ddc51b2137df9213449e2c33416bec826425eefc2d476ff3032406ef630f0c1df97a19675fcbffecbeffff1d7ae;000f2d9b4137fadebf1d3f2deb626effebbb2d6fbe5c430ad4c6b833d9c99963718180753a57574664749990764dcb8aa8a578d1bfa15abeee3ca5dff1f1dc613e7eadb984e7ece4a20f0edd0a87f2dfb9aeffadfb9ffff8e1bb;000f7e1bb730f9dab076bf1d8b37e2f0ecd18cfdee0d790becece2946d4d5c09819799849bda8a893a33a89f85a6fb8a789aaab49b7aae5a0825ab21aa865db97a38057bd3af9070c0e695746c490b080ac851f2735fff1a1f2d;0001a1f2d607151f3267e1d2c3f8942130459f8333d4da33525864a6f595c66fff313b53;0002f3a53578182a52fff1a3160;0001a31602d91e32612ff26375f3494850693824d52694044b516847520325f6f028335971630386074e4d4d80799514e817e34e4b7b81c31365982e2d3455d13463d48fff453a41;000eaca7623ae4cc712d6f2bd5a30afcd67433dd1c1883711f1e1c3a5354b6f3d931396340d36281d441e1cb7a474eed16e8e9d9b35f91df3cf79950b5af72984191c129b83e4a6fdc537496fdf926375de60394c75fff324a73;00031497251034466a5442e40635781023465ab2c43695df2f486e6132843696472e486fbbe2a4167c26334762c5a13243dc8e172237d91222437df9172a31e60363d6fec82e4360f3035436df631c1c2efcbe8d1a7ffffbddb4;000f4d9b1103fbe0bb2a2f7dab5371fff2c9441f9e6bc578ffe2b85dfeff0da613e8eada716e5eee177eebeddd9b8e8ece0a54f4e9d1a87f3dbbcabbf9ddb7cf5fce1bbffff6e0b7;000f3e1b6730fadbac7a6eedebd7e2f0e9d18cfe2e1d290bf0eddd9819b9d879bda6aa92a33a3a48aa6fb3a98caaaaf9a7aae59d7f59b21ac865fb5caa8050b97a68058bd3ae937bc0e3f332cc490f1016c851e2532fff171f31;000171f310ed141c2a555161e2f60715213367e1d2c3f8591d2e459f8323d50a333c4453a6f565a67b97565862fff313b53;0002f3a53510182b52fff1a3161;0001b32612c71e32622ec293a60311414b673374c536a42a4c526847526365e48722335f7032833597283138617614b4b7c799504e807d14a497881c2d3455c90453d4afff473b41;000dcb5652d6dda64c30aedc36c33da08b5e371110f183a54d5a803d92b2a5040d55413b441e0c27b474d1ad55510d0ab4d8e9be984b91dd3ae629509990599841f211b9b8414e75d29344b7adf923355be60384b74fff324a73;0003149725103545685442b3b5c5780d1f405ab3043675df2e466dbf22b4063c26354866c5a263856c8e101f36cc21e263bdf9192731e2c1d2544e60343968ec82e435ff3036446ef63212138f9775705dfcbbca57dffff5d7ad;000f9deb6034f5d9b2103fbe0bb544fbddb1578f9ddb55dff0f0dd613e8eada716e6ede09b8e8ecdfa54f7edd2a87f6dfbeabbfaddb7ec8f8dfbafffefd8ac;000eedcac129ffeec51dbffecc0251efd8ad37af9deb6730f7ddab7a6ebdfbe7e2eeebd3894e0e1d690be9e6da946abaa94981a0a188a6fb7a688aaaa18a67b5ca77e53b97ab8762bd39b846dc0e190f0ac851f2637fff171f31;000171f310ed141c2a60715213367e1d2c3f8591d2e459462533499f8333f52a33343d4ea6f3f4654aaa545a67bd3545762fff313c53;0002f3a53544182a53fff1a3262;0001b32622b41d33632d927396031149516a3824d536a43d4c536948725365e49a21335f71628335979942436f8092c3455d00473e48fff473c41;000c3994f26ebc90552d6bf893930acda55933d7b67473711414253a54f587d3d926214840d563f3d441cba86a474b78e428e9a6813b91db5914e950857b4d9842324219b8404c74d91374a73df9283a61e2c394b73fff324a73;0003149724742946715103847685780f1d3c5ab2f41645df2e446cc262b4064c5a344566c8e182743cc2161f36cf520273cdf9212a32e2c1e2240e60242650e94343e5eec82f445bf303a4776f6321223ffcba78e6bfffdabb90;000ffe5bd034f5d9b1103fcdfbb544fce0b7578f6dfbc5dfeeefde613e7ebdc67bedebda716e7eddf9b8e8ecdda54f5eacda87f6debbabbfadeb6e94fadfb9f63eed6afffffff1c9;000f9ebc20eda59a7f164a1957a1dbb0a285216e3d4b1251fff5c728df2dcaf2c8f2d7af6f4f6ddb38cfeaebe2946a19f8aa33b0a282aaaa0835eb5ca17c57b97ae9070bd3705d4ac0e0b0302c491c1d28c851b2437fff171f31;000171f31077161e2e0b2101727164171f2d60714203267e1d2c3f8941e2e45a33344052a6f353e4eae5545a68c0e525662fff313c54;0002f3a54510182c53fff1b3262;0001b32632b41d33632d92c3c622ff464f693114b536b3824d536b44f4b516948729385f4ad213360cc8473e48fff483c41;000a883442d6af7e3530ab5934e3711519333a54d5a793d924224640d4c3836441b89b5e474a5833c510a183338e99c763991da985489507e754b9842021249b8404c75a202f4b69d91374a74dc522345ce2c384a70fff324a73;0003149724a82747735103848665441d2947578151c3c5ab323f6261329467467b2c446ac26293f67c5a35476bcc2152139df921282de601f1d47ec834485aefc2f4363f30384275f6327274af97514849fcbae9574fffaf8e63;000f1d7af034fee4be068f7d6b3103fddebb544ffe2b9578f3dbbb5abf2ead6613e7ecdf67beeebda9b8e8eddba20efebd4abbf9deb5df9fbdfb9e94f8dcb6ec8f1d8acefcf3daadf30ffebc1f63fff6cef97f4e6c5fff927e6b;0005f4c3b03b412e20077311d0c1db25130721636251728df9f0c9304f4d8af6b9f7dcb47a6ebe7d3859d9e1d28cfe2e4d290ba4a5929f8afa282a6fa28862b5ca07d5cb97a98e71bd338271ac0e171013c85182139fff171f31;000171f31077161e2e0b20f16260ed151e2b164181f2d60714203267e1d2c408941e2e45aaa374051b21525765fff313c55;0002f3b5426e213052578192b54fff1b3363;0001b33642b41e34642c72337622ff47506a3114b546b3824d546b44f4b526949a23345f7992a3458d26493f47fff493d41;000a07d412d6a37c3130aaa934833d7069503711115353a542577e3d92b2c4b40d49342f441b49360474a27f3d4dc9a7f3d91da38147950847753984221f289b83d4874d29334978d91304669dc51c3256df9384b73fff324a73;0003149724742747764dc31476b51033415f5441b233e578181f3b5ab303d5e5df30466d613284475c8e334363cc21d2943cf5171e35d2922283ce941a263befc324566f3037416cf632d3052f97393645fcbb2997cfffa88557;000bf9f78034fde4bd09cf8dbb54dcfde0b8544f2ddbc5abf5f1de5dfe6e8da613e8ecde984e8ece19eceeeddaa54efe0bcabbfcdfb6d5dfadfb8e60f2d8b1ec8fff1ceefcf9e8c9f30c5b9a0f974a3626fcb2e190dfff31190d;0003520160774630231db4832242511e0b0028d66553f2c8f6eac933ff2d8ae6b9f7dbb176befe8d9894e6e9d78cfb6b69e90ba1a1879bdb3a68aa339d835fb21a37e57b5caf8d73b97806758bd3120704c0e24232bfff171f30;000171f30077151d2d0b20e15250ed161e2c60714203267e1d2c409462433489812130459f82b3a4fae5384152b5c505764fff313c54;0002f3b5426e213052647172b56fff1b3364;0001b33642b41e34642d9293b633114a526b36f4d546c43d4d546a49a2234607732a355acb6483f48fff4a3d40;000a5814526ea37d532d6a17f2e30aa7934133d8274533711e19333a53c4e7c40d3d2a25441ac89654a89b7d32544a27c468e99b783e9508f7e5a9842a242c9b838406d9ec2f4977d29324877dc5243c5edf9364d77fff314972;0003149724742945764dc34486c5441d243c5781821395ab2c3d595df31486d61326427367b2c4468c5a284061c8e344666cc22b3856cf5161f38e94182838ec8172841efc314063f303b4265f972a2d49fcb998069fffb89463;000a2825a068ffebc309cf7dcb440dfee1bc510faddb6578f4f4e05dfe7e9da984e9ebe29ecefead4a54f3e1b2a87fae1b3cc2fce0b8df9f0d6aee60fff0c9e94dfd2afefc58453ff30341a11f63331507fcb43291cfff432a1f;000422a1f2514a342a28d180300304fffbd733feed5a742cf9dbba6b9f5d8ae730edeede7a6e0e1d7859eeefe38cfa2a0869bdb6a5899f8a38b6aae5a48256b5cad8d7bb97382421bd31a161bc0e1f2533c85151b26fff161e2e;000161e2e077151c2c0b20c13240ed171e2e60714203267e1d2c4090b2334499462230449812b394c9f82a394db213c4455b5c49515fb974e5563cfb4b515ffff313d55;0002f3b555ab182c55fff1b3465;0001b34652c71e35642d92237633244a536c36f4d556c42a4d546b48726376050a223460d4b4b4046fff4a3e40;000a683462a2a67e4e2d6a17b3630aa38a3d33d95825837133282e3a537456a3d9424d6940d2d252c4417a6550474ac8f5c4a89b7c3791d9d7b419509c8a5a98438302c9ec354b78d5d344a6fd911e3554df9344a75fff314972;0003149724742a45754dc344669510232d49578191f365ab2b38565df34476c61328417267b2c4468cc2334364d29151f37d5d1e263ae601e2834ec818263cefc222d4ff303b4167f63393e63f97212643fcb7c6956fffba9a70;000a68763034a98864068dec09809cffe6bd0cff7dbb3510fadbb4544fceed4613e8eedd91de6edd89b8efebd9a20efe2b5a87f9e0afd91f5d6b0df9ffedcfe2cd8c4aae6093785ae94724f35ec87a493af30996757fff7d5649;0007350410b23624152514a322d28d2d16112c8453623304fff7ce37af1d6a86b9f5d8ae730eae9db76be1dfcf81deceedf8949fa08b9bdb4a2889f8a38969ae59e7f59b21b1946fb97160b0ebd322222bc0e1d2533fff161e2e;000161e2e077141c2c0b20d14250ed161d2d60714203267e1d2c4090b26364a946212f419814652649bd4653649f8293749a6f334154b5c3f4757b974b5362cc04c5161fff313d55;0002f3b555101a2d54fff1b3465;0001b34662d91e35652ff2a3c6433747516b36f4d556d4044d556c4752e3e624d23c4764542223460cdb4a4047fff4b3e40;000a6834630aa0833b33da68f573715545333a527324f3d94452724413c3633474a08c654dca37d3491d9a783f950a38e549845247379b82b2f4e9ec354a72cf5344a77d5d31486dd911a3251dc5324a6ddf9344a74fff314972;0003149724742b45734dc31416451021284254422273c578181c335df37496f6132b4472c26284264cf5314364d2914233fd5d172135d911f2834df91f253de941e2933efc1f2647f633e446cf9721284dfcb5b4e43fffb39774;000a98d6d068ac875f09ce2c0960cfffe7bd137f3dab540dfee1bc510f9dcb5578f0efda91de6eedb9b8f3ebda9eceedebfa87f9dfb1cc2f9e1b8cf5f0daaed91ffefccdc5dac4a8df98f715ee2c6c402de94956652fff946251;0009462510778f6556129341c0c251472f2a28d331d172c83b2d1b304fdf0c837af2d8aa6b9f5d8ad730eae7d97e2e9ecd88599da08d9bdb5a0849f8a78967aaa9e7c5bae5ac8e6cb218a7355b5c1d1312c0e1a2436fff161e2e;000161e2e03b171f2f0b20f1627129161e2d60715203367e1d2c3f8cf27384e9462b38499814b57679bd515d6ca33303d4eaaa384457b5c3d4758bd34b5362d37484f60fff313d56;000303c564411b2d54613303d5b7b2192e59fff1b3566;0001b35672ff1f366535c434d6a3944a536c3f2454f6a44f2d3d6249a474f694e54b536a50a444d665302f3d6055523355fcb64a4047fff4c3f40;000a6834633da28a463718777533a52129413d938486b40d3f4d6744130343a4745847284a8ae8b4c4dca57c2e5449d804f91d9b7940950a38c4a9847366509b82526439ec374a70d29354c7ad91233a59dc5354d6ffff314972;0003149724a83247715101c253d54423293e578181d335df3344686132c426f67b2e4569cc2263f66cf52f4568d29273956d5d121f32d911e2531df91d263be941f2932f301f234cf63353b66f972d365dfcb3d322bfffa58d6e;000aa907209cae865d0cfe3c098103ffe7c216bf5dbb840dfee1bc510fbdeb7544ecdec3578f0eed991de5ede29b8f7eadda20f5ddb6bf2f9dfb7cc2f1d7add29fff4c9d5dd0c19fd91846c51dc56f482fe2c9b6b56fff985d4b;000975c490ed986a57164432a1919f352210251482f2828d301b122c8382a1a304fdeec737af2d7ab6b9f5daad7a6e9ebd781d989d859bdb69f83a33aa815dae5a78e6eb2139260fb5c161519b97202739cc015171ffff161e2e;000161e2e03b171f2f0b20f1627129161e2d60715213467e1d2d407a61e30458cf2a3b5090b27374a94637445498155606e9bd515c699f8545f6ca33485463a6f354254ae53b475bb973e4759c0e4a5262dae464d5efff313d56;000303c5640d1b2e544741f3054510323e5a5df37425e6e235415f819182f5afff1b3567;0001b35673241e36653a735456742a23376244f293b6248749516a4ad4d546b50a4c536a5422e3c60568233560d134c4146fff4d3f40;000a6834633da17d3c371ac8c543a55045483d9282f4b40d3b5173441374a694743130364a86e52334dcb98b525449b7e3c950a6803e9849a82599b8272c2c9ec314868a202f4c74d293b4e70d5d243959dc5354d74fff314972;0003149724a833486f4dc1d2c4b5101c243954422283a5781c22365ab222f485df35486a6132b4470cf52a3e65d29324466d5d1d2c44d91141f31dc5212938efc21283af301c2239f63252b48f97363c5bfcb22241cfff867b5f;000b39676034ae835c0cfad8966137fdeac219ff7dab2510fadfb6544f0dcb55abeeecd6613e6ecdf984e2e9e09ecf4ebdda54f7deb8c26f5e0b6c5aedd7aecc2fff2cfcf5d1c5aed29866e57d5d69412edc59f6a55fff99604e;000995f4d1649068581db381e1125144332a28d2e1c122c83d2a1c304fcefce37af2d8ac6b9f9d6a86f4eadbbc730f8faeb76be9e8d27a6b1b0987e29f9f87981b0a78c9f8a87e5eaaab0907bb21161408b5c212531fff171f30;000171f300b2111828129171f2c60713213267e1c2d407e22232478cf2e3f5390b2b394a9815d67739bd565f6ca33576170aaa3a4556ae53e4a5cbd3404a5bc0e475060cfb495060fff323e56;000303c563d91c2e5544121325451038435c74a36436084d182f5cfff1b3668;0001b366843d21366444f273a62475424d6849a4d546b50a4d536a5422f3d60568233561e194d4143e895d4c5aeae5c4c59f0c4e4042fff4d3f40;000a7844733da37e40371a782443a59d84663d9363031441314c7b4743846704a8352c394dc5d4329510a6864f5789c7d3f950a47c3a984a58a599b84646379ec223347a20375177d29374b68d5d233655dc5354c75fff314972;00031497247430486e4a82f43684dc1928435442227375781b21325ab212d455df344a6a61328456ec262c4262cc2284068d5d324261d91132238df920283af631e233bf97323752fcb232733fff4f4745;000ab917f068b98f611039f825a137c7a87e16bfbe0b719fffe6bf1d3f8dcb230afde0bd544f2ddb15abefedd8613e6ebe0984e4ebe3a54f7ddb6c26f3d9b2c5afff2cac8ee0d2b0cc28c7660cf5644532d5d9b6c56fff99624f;00098614e1298f5d4919f9b70631db54322721638201925145342c28d2a170f2c84c3728304fff0cf33ff1d7b26b9fedcb1730c7c9b576ba7a58e7a6a09f87946ada58e9bd9e7f5ca6fb38f74ae513100fb5c1e2233fff161e30;000151d300771018280ed171f2c60714213267e1c2d417e22333478942c3e5390b313e4e94656616e9815f6873a6f596271ae53d495ad37484f60fff323e57;000313c573d91c2f544dc38435d77e36446181920345c88118305dfff1b3668;0001b366943d2036654622b3d6349a49526a4bf4d546b50a475068555243660df34e4143e1952434ae51635162e89685569ed4655264f314e4040fff4e4040;000a88548371a07c403a5ac8a4e3d987755240d292e354412d446d4742e4881510413625544796d41578a38b4a9509d7a38984a185509b8786b4f9ec252a2ea203a4968a54334876cf5344a72d5d1f3352dc5354b74fff314972;0003149724412a446c47432476d4a82b3c5f4dc19253f51023283b5781d22305ab202a405df34486761329426bcc2284167d5d304363d91263956dc5112038e2c20263bf631f2439fcb2e3150fff1c172e;0003526260687e68450cfb29b75137b48a6316bb7916d19fe0c5a11d3ffe6bf26ef7dbae544f2ddb35abf0eed8716e5ece0984e7ede3a54f7dcb1bbef4dab2c26fce9c7c5aab8e71c8e6c452fcf5a27059dc5995f4cfff945c48;000935c471db92685b2163f22162513e2a2328d2713072c87c6644304fff7d033fedd3aa67ef6e0ba6b9e3cfa96f4ada5897309d9f88946b79b859819d7f639bd9b7d59a33aa8f6da6f52412caaa17100eb211c2741fff161e30;000161e300770f17270ed171f2c60715223267e1d2d417a62232478943142558cf2f3d4f90b404c5a946646e79aaa586270ae544505fb21404b5ddae464e60fff323e57;000313c573d91d305547434405c51038435e77e37446288118305dfff1b3669;0001b366a4622237634ad3e4a674d2424d68542233661de14e4143e0653454ce2c625161e51695669ee7685468f444e4140fff4e403f;000a885483a5a37c3a3d9aa8d5840d7768544412728344743343644dc384b6c5442b2f3a5784a42255ab86773c5dfa08c55613a68b529509b7e3b9b89f845e9ec43362da872c4a7dcf5354b74d5d1e3150d91354c71fff314972;0003149722d63048714412a436a47433476d4dc1a253f5102328395781f24325ab1b24395df3545656472b436ab232c4469d5d284061d912e4365df9171b35e2c22263df301f2634f9720273afcb272d43fff1f2034;00028232f09c2725220cf3d362e1379b7c5e19fae906f206f4dab223affe6bb544f2ddb35abf2efd9716e4ece09b8e9eddca54faddb2bbef8e6bebf2efe0bdc268a684cc5a764530c8ea06a58d29975d47e60ae705cfffae705c;000ab6e5a1299655421db9e6e5e251341e1428d1e0a012c8b8a67b304ffeec133fecd4a9642f4e0b767ed7cba56b9a59f7c730a9a89190bada4899819c7c599bdab8f749f8917d69a333d2e27a6f150d10aaa23242efff161e30;000171f310771018270ed171f2c60715223367e1d2d427a62334488943443568cf313c4d90b57626e94669717baaa5d6673ae5555f6db21434e5ed72474e60fff333e58;000313d573d91d2f554dc38445e77e37446284d1a315dfff1b376a;0001b376a44f2038684bf293c635302236645eb243762de14e4243df3514448e2c675567e3e695669ef9695567f44504143fff4f413f;000a785473d9a17c4740da88c5a441796a494742f302e4dc3346745443549755ab322c38647a1894c6afa38232984977c3c9b8a58757a20282a39a54354c78a87274781aef37476ccf5354b73d5d203353d91374e73fff304871;00030487140d2a436d4743346694a8192b494dc19253c5442225335ab141e345df324362647294267b232b4368d5d253e61d91294167dc52b3f64df91e2440e2c191e35e6020253bf971e2537fcb202831fff1c2126;0001e202d09c202a420cf0e13231032f2a291377e67521d38f714f206a3856126efae2b82a2ffeabf544f0ddb3984e5e8dba54faddb1b57f5dbafbbeffffd8bf28e7358c26572c15c5aa77360cc29a5c4cdc5dc9e89fffe6a28f;000e5a18e0b2d4998c19f985845216886252251240e0b28d3423152c8efdfad304f6dfb0607f7dfb467ea099756f4a6a78c8cf9a9a84946c1a172981a489659f81f1415a6f222335cc01d2032d37121526d721b1f30fff151d2f;000151d2f0770f17260b2161e2c60714213267e1c2d417a6233548859324256894303e508cf3f4b5890b68737d9f8697079ae55b6572b5c414d5ede9444c5ffff323e57;000303d573d91b2f554dc36435d74a36446284d18305dfff1a366a;0001b366a3111d386b66d25365fdce4e4142df3514348e2c675466e64695568ef9695566f444f4142f574e403ffff4f403e;000a484473a5a77a5440da18031441a890464748b78564a8483d4d4dc2c2e5e5ab3746656132b2d356af9e83476e2a58442984987a3c9ec867a54a2024272aa5431446babb2e4978cf5374c73d5d253656d9135496ffff304871;00030487140d29426e4412f46724743045604a816283d5441e27385ab111f355df2a3c596132f46666472841657162d4469dc52c4166df92d3b58e2c101c35e941f2635f971c253cfff20232f;0001c1e28103241b1b13788716216bb4967c23a7e634126e8e74512d6f4dcb630affecc53a5f5d5a8647e1e8e29b8fbebdb9ecefd9bdb57f4d9afb8bf3d8b2bbefffed8bf27d5c49c265d2e1dc5ab07765d29e4a38dfffdd9986;000dd9987129e3a09119fcd8e7f2168c634e25111000028d94826b2c8fff1c4304f2d6ab33ff0d4ab51af0d4aa590fcddb4607aa8f6c642b8a8878949e9a8490bb4ae939813227229bd131110a331c262fd37121627fff161e30;000151d2f03b0e15250b2151d2d555161e2f6071322346421b2c3f76b213247859324256894313d4a8cf59646c90b6d767da6f666d77b2156606eb5c465161b97414c5fde9444c5ffff333e57;000313d5740d1b2f5654436425e61337436071634426081918305dfff1b376a;0001b376b5d8233762de14e4142e0655454ce2c645262e51695568ef9675363f444f4140fff4f403e;000a58345441a87a444a8a1855851032383b5442736516133a487367b2d2d3f6af3f3a2e6e2645a3377ea98342984a077369ec96815da2022231ca542f4155a872f4b6ecf5354a70d29263552d5d243555d91374a70fff304870;00030487040d29426d4412f47724742b3f5b4a814243951021283d57820273a5ab131e345df26385661334496a6472940648192d4468dc5293d61df9334263e600e192fe941e2537f971d253bfff232634;0001e1f2b0cf262e391031914161373f2c2616baf937b23aa78b652a283674430aa489683a5fce8c1544f9dbb267be2e6de9b8f7e9d99ecedd9bcb8bf1d5afbbefbe7c3bf2dfd0b1c265f3620c8edaa190cc2e5a696fffd79985;000d79884129df948719fefad9e1dbd9a18f2164b21122516e584628dfbebcb304f0d4ab51afbdeb8555e7c7a35cc9c7b5a642baa7897e29a9a7e894abaa9a8cf7d7b6e90b2f2e299460a0b129f81e2833d72131628fff182032;000131b2e03b0b1222077141c2a5cc141f306421c2d3f76b23344781d3041548592f3d4e894404c578cf6b767d9bd6f767da6f686f79b215a6370b97424c5ee24424a5efff323e57;000313d574741b2f5661333415e6e22c3d5e7b218305cfff1b376a;0001b376a57a223763df34e4141e51655363e76685567ed4675363f314e4140fff4e403e;000a481443a59f8336441ad79494a8a47e2d5108b7e595782a2e4c5ab27366561330457471633324f77e5a4c3084d9c7d469509e81389b8927948a202a2d2ea54354960a872e4870cf5354b70d29212f4dd91364a6ffff304770;00030477040d2a426d4412f47724742739554a81323374dc1f293f57821263a5ab151f366133648696472b4064c5a2a4166dc5283c62e2c2e3d5de60121e39e94151e32ec8202635f971e233afff212636;0001e1e2c0cf20273813722151816b947e6819fad91631d3a0845c2a2b39573371816d4a474fae3bb578f6d5b06afe0e6d89b8f5ebd9a20efd9b1bbef1d4aebf2fce7c3c26e6d1b1c5ab19278c8ea07a61d91d59585fffeca593;000e9a390129da968419fbb7f691db81503e216906e5a251fbe4c52c8eed1a84a3f5dcb34dee2c6a1555a48462642b09f8776b9798827e2a8ab8f81da1a48c8597072648942d2f2d8cf0d0c149461e273ad72131728fff171f31;0000f162803b0d1425077181f2f5cc141f306421e2e4173021324681d3241528592e3b498945b676f8cf70797f90b6d747a98172777fa6f6a717bb5c545e6eb97465162bd3404d5fe24424a5efff323d57;000303c574dc192f5861323355981918305ffff1b376b;0001b376b5c5233662e064e4141e2c504245e89614f5deae604f5cf1f4e403ffff4f3f3e;000a17f4140da079454dc967638544a380535788871555ab4d443e5df2e2e3967b2b476e74a393b667e62f38468e950443d950484b429ec303450a20354667a87264767aef354070cf5344b6ed291d2c4ad91374a6ffff2f476f;0002f476f40d29436d4412e477247420314e4a819253a57822263b5ab1921385df1e2c4a6133243649502b4367e2c2f3f63e601c2a46e94151d32efc212434fff1d2337;000222232103282b361370e0a1316b75625219fb898701d3a1835f33db5977244189744f510e8d4b1578fee4b7716e2e2da984e2ded29b8f4ebd8a20ecd8b0bf2f0d1acc5afce2bed29d7b596f97da9c8afcbd29382fffa2695b;000a86f61129b5896e19fcba788216fde2bc28de9d0a93b6ebd0a742cf3dab2468e0c79e4a3b89e744de9f845c51a9d815d5ccaa9a836f499997e76ba8aa957a6a2a39881d272a2e859090c188cf1c243390b1e2536fff141c2d;0000f1729077161e2e5cc1520326421d2d3f6f42030447e230405081d2d3b4a859424e598946f79808cf6e767b981747a80a6f6c727db5c56606ebd3414d5fe6041495efff323e58;000303d57510182e5881918305c91d293c60a201a325ffff1b376b;0001b376b4bf20376689e303753cee4c4143e3e4e413fe9c524346ee74e413efff4e403d;000a07c384a8a07c47544a17635578a67f335aba685405df8a724b64737354d67b2c355b6e231446971629406077e31406991d293d719ec364375a54294365aef344261b572e436dcf534496dd291d2c49d9136496efff2f466e;0002f466e3d92b41694413247714741b29444a81d253957822263c5ab1a21385df1925436133341616af294165e2c2b4064e94172239ec8161d30f301f2434fff1e2238;0002224330341a1c291032b2a3a1370a091719fbc9a741d3a0825f40daf95704dc88704e5108a715054497805c5dfe2dabd613ededd56e2d7ded69b8ebe8d4a54efd7a8c5aedd1abd29f7dcb6f97eeceaefcbe5c9a9fffc1aa8c;000cbb69a164f6ddb8216e8cea7304ebcda43b6f2dab33f1dcc29d42cb59a754689f825c4de9e8964555ae9e8064297967e6f4a6a8927308e90847a62326257e20e101a859222538b211a2132b97121627c0e1b1e30fff111928;00011182803b161e2d5cc1521326071d2b3c6f42131467a62d3c4e81d333e4a859646e778946e777e981767b81aaa696f79c0e404b5fe60404a5ffff333f57;000313d5733d1e30567e619305b8b5354463950394865a87193361fff1b376b;0001b376b58d213762c33484045fff4e3f3c;000a47c4233d91773a40d93733d5ab8763305df8d6d41613886f4c6476e5f4967b47423e6af2c3240716263b6474a283e6777e314263c262a4368cc22a446acf5324a6cd291e2c49d5d253655d9135496ddc52d4469fff2f466e;0002f466e3a52b426744131446c4741b273f4a81d24385442125395df18203d613303d5b6472f40609502b4266e2c293f62e60283958e9418253fec8181f34fff1f2138;0001d2330068131e261032e293b13708061619fb9996f1d39e825c30aa88b67441a789644dcb2946e510b0906c5788d785a5df87775e67bc7c4b56e2e6ebe07e6d8dbcd9b8e4e5d19ece4dcbaa54f0d4a7e60ecd2acffff7ddb5;000f5dbb3164e8cda82c8eccda833ff3d9b437adec4a03b6b59a753f19d815c468a689644de95865f51aada280590969378642a3a59467e9b9a896b97a7766730161b2676b0d111a81d202431b97131728f88191d2efff0f1623;000131a2703b171e2b59013202f6071e2c3d6f42033467a62e3d4e7e22a384981d545f6a8596d767d946767c81a6f6e747cb97525c6bc0e404b5ee24414a5efff333e58;000313c5733d1d315677e18305c7e61d335c8b53b49659503b4a669b83b4966a54223760abb193362fff1b376b;0001b376b58d213662d384c4142fff4d3f3c;000725d3230a5e552e5785f55335df59522b6475a5a2d67b5e5e3a6af58583f7163d3a3e77e2438568812f4362abb304469b57263753bbe32486bbf22a4169cf5304966d291f2d4bd5d253555d9135486ddc52d4369fff2e456d;0002e456d3a52b426740d31436b4412d406947419253e5102025375df171e3c61329365364731436367b294064df9253d63e602d3f5de941d2a43ec8191f36efc1c2134f30161d2cf631c2232fff1e2037;0001d2431068171e2b1032824331370b091316b6f5f5119fb4936c1d39b7f5a2a2a689654a8a689655abae916d67b8373596af8778616e2978a7274ac0c2b77b2e3e6db8b5d2d8d29b8e2e2cfa54eed3a6ec8eed3aefffe9cea9;000e9ceaa251e8cda72c8efd8b8304d9c09e33fb0967237a9a7c573f1a686614a3997d584de93875f51aaaa580590a2a18d5cc94948a67e25242d6b914121d76b202634b5c15192abd31b1e30dae141829f88181c2dfff101825;000171e2c590131f305cc1b2a3a76b2c3b4b7a62937457e23f4b5981d656e78946787d82a6f6f747cc493f4b5ee24414a5ffff333f58;000303d572d61e3155647172d597b2192f5b8813946649843c49669ec374665a54233860abb193262fff1b376b;0001b376b2b41c396c5d8223661cc84a4042fff4d3f3c;00061633c1d36660445785f5f4567b5e5b2f74a59564977e47524c7b23c46438192f3a468e92c3565aef2a3553b573c4142b8b2b3542bf22d4364c8e284167cf5324765d29212f4dd5d243554d9136496ddc52c4369fff2d446c;0002d446c3a5293f6540d32446a4412d406747418243c5102126385ab1e253d5df151d3964731426267b293f64df9253c61e602d3f5de9425324cec8171d34efc1d2336f30161e2dfff1f2238;0001d233109c191c310cf24243810325222d13712131316b897c6819faa8b641d39c805c26ea487635aba6886367baa8f706afa88f6e7168f7a5d77e867b667b2938a7784ddad8cb8b5e6eae0984d5d8caa54edd1a6fffead0ab;000ead0ab19fe6cba6251f0d7b228dd8c0a02c8b09879304977c5a3b6a4805842c9c805c4a39e87674dea59d8551aa4a08f5cc20252860710161f6b91f22386f41f2437ae5192030b5c141929d371b1e30dae141829fff141b29;000151c2a5901722325cc1d2c3b67e1e2e4376b2937467a6313d497e255606a81d606971946787d829f8757a81aaa6a707ac493f4b5ee60404a5efff333f59;000313d582d61e31555ab182d5967b1e3562716182e5b7b2182f5c81920355c8b53746639503a49659b8364564a87193261fff1a376b;0001a386b51d2037648fc31374fd264b4041fff4c3e3c;000635c3a5444c4e2b6474e4b337164c4a287b2514d358e93c3f309503642379ec384036aef454636b57504a2fb8b494a3fbbe232c33c26304569c5a2b3f68cf5364565d29202f4cd5d233553d9135486ddc52c4368fff2d446b;0002d446b40d3143694412b3d6547417233c5442225395ab1e263d5df171f3c6131d2a4664730416167b283f64df9253d62e942c3953ec81f263cefc1a1f32f301d2434f63151c2cfcb1e2236fff1e2134;0001d23300681c223409c16192e0cf2423361031d1c24137282a2416b9c917919fa0815d3a5a58865647a4876474aae8e6b819867259881897e6d8b5948c7b91dccccc1950dcded59b8e7ead5a54e9cda1bbeead0acfffe8ceaa;000e8ceaa164e5caa61dbedd4b0216d6be9a251b0977328d957c5737aa680533f1ac8c6342ca188654688d7a5c4a36458414de443e3d51a29232955518151c59011161f6071d2735a33192030b21111928b97191b2dfff161d2a;000161d2a555141d2e5cc1d2b3b6b921304676b2a36447a647525d7e2555f668946c7379946787d82aaa6a717ac49404b5ee9b40495efff333f58;000313d5823a2133555ab172d5767b243b6a74a172e5b81918305c91d2e3f61a54183361fff1a376b;0001a376b51d2036647e32a3555d264b4041fff4c3e3b;000564f2f54451512f881595939b57595935bbe555a47bf2293035c26272d4fc5a353d6ec8e2d3b69cf5334662d2921304dd5d233353d9135476ddc52c4368fff2d4369;0002d436940d3142684412b3e6147419223d5441e25366131a21396472e3d5b67b2d4163df9263e63e942d3c59ec827314aefc161e33f301d2437f97171a2cfff1e2132;0001e22310cf1b212e10317131013757493816ba68c6e19f9e7e5b23a9e856574aa58562819ac8f6e8819f84648e983694a91d7d6c5a984958c7d9eccecab7a54e9dabcb57e1c7a5c26e7cda3c8ee2ceb9cf5e5cfa7fffe8cca9;000e7cca7077e3c99e164eacdb019fd2b5981dbab8e6f2169179562518e79562c8a8855933fa7896737a957c6342c342f2b4681d1f1f4a311181d590212436aaa1a2031b21111928b97191c2ed37191c2fdae121725fff151c29;000151c2951a151d315551620325901d293b6f4283346730242f3f7a649525b894697077981777c82aaa6a707ac49404b5ee9b404a5ffff343f59;000313e582062232555ab172e5867b1b335e716172e5bfff1a376b;0001a376b28e1c396c68024355dc58473e42fff4b3e3b;000615d3c950575534b2358573ab8b545331bbe595838bf2535544c262b2e35c5a26304ec8e31426bcc2243c6acf530476ed2923324ed5d253453d9134466cdc52b4166fff2c4368;0002c436840d3041674412c3f5e4741a213e5df1e253a613181e3464728365367b2f42656af2b3d5edf9253b60e942c3c5cec82e3b59efc1d273ff30192035f631f2538fcb171e2ffff1b1f31;00020223309c1b253a1031714111378d7c6c16bb3957619fa07d5730aa4846284da285628e9ab8d6a984957f659b883705aa207d6f57a54897a5eabbc1ac87b57f2dbbab8bf5d9bac26e1c796c8edfc6a5dc5e6ccaafffe4c9a4;000e2c79e0b2e3d2b20edddcba6129c6b28b164a4885f19f97754c216ab8a6528d9f82662c883736237a261c223b6140f1c4a31d253d5551d2032aaa192030b21111a29b5c191d2fd37191c2fdae101724de9171c29fff141c29;000141c294de161d2f5901e2a3d6b92530416f4242c3c76b3c4550894656d74981757a81aaa696f7ac49414c5fe9b404a60fff344059;000313e5826e1f3155647162d59fff1a376a;0001a376b57a203662b403e3943bb0554948c0d443c40fff4b3d3a;0005e5a3891d545531b5758533abbe56522ebf2585634c26565841c5a2b3534c8e26374dcc2294170cf52d4273d29273552d5d223150d9133456bdc52a4065fff2c4368;0002c436840d2e3e654412c3e5f4741a213e5df1e253b613191f3567b3043656af293c5dec82a3d5cf30192139f97212334fff171d30;0001c1f2f09c1b24390cf18212e1030c0d0f13749413a16b77624c19f9978561d3a3856426e9b7d5b91da5825d9b8a78c6ba209e8666a878a704fb23765e43b57756353bbebaa993c26ead5aecc2eed1a9d5ddfc39afffe1c8a0;000e6cea5077d5ba930b2c4a27d0eda8895e1299c805119f9a855f1db86755a28d31272b2c8181d2030413181d37a1c212e3f11f2436a6f181f2fae5101827b5c191d2fd37191c2fdae111825e24181d2afff141c29;000141c294de151d2f5551e2a3c67e242f3f6b9232a387303b40497a640494f894626a7098173787eaaa696f79c49424c5fe60414b60fff344059;000323e5823a203254474192e57fff1a376a;0001b376a4f81f3664b1a3d3944b2d403b43b7865574ebb06c5c51be864554dc33443c40fff4a3d3a;0005e5a3667b565330bf2585233c265a5737c5a565a42c8e2a3834cc2283b56cf5304468d5d1f2d4ed9132446adc52a4064fff2d4368;0002d43683d92d3e644412b3e5e4741a213e5441e26386131b213764716244067b2b3f62ec8273d5fefc293b59f3019263ff63181e2ffcb1c2336fff182033;0001a1b2c0cf1b27331030e13171377e7c7416b7b726319f6857441d36e5d4626ea589672d69f7f5faef9d835fb23a99376b574f3e36b8b060004bf22a2727c8e968978d29e8d5b7d91ecd6b1e94dbc09bfcbe4cda4fffdac49c;000c4ad8803ba9916e0b2926f510ed75593f129624f3b19f2b2a262160f17233041e262da6f171e2eae5121a29b5c191c2ed371a1d2fdae101623de9171c29fff141c29;000141c293f1131d2c4de161e305551e2b3d6071c2c3f642222d3f67e2328366f43d3c457a640464c8cf656b729bd70777daaa686e77c85404b5ee9b414a60fff344059;000313d5816b253454441192e56fff1a376a;0001b376a21e1b396c5c5213560b073b3943b1a413c43b656b5c52bc26f5e51bfb6c5b4fc45443c3ffff4a3b39;0005d5a3433d5856307b25a5537b57535a36bbe59553dc26585333c8e555b4bcc22b363ad292a3a57d5d1e2e4ed9132456adc5283f64fff2c4267;0002c42674412b3d6047419233e5781d25366131d2338647111d3a67b26385a6af2c3e5fec8223a5eefc2a3d5ff3025344ef631a1f32f971f202dfff1c2338;0001c1e2f0cf1b25321030c121813768686416ba9a89e23a68594130aa68767abb9d7c58aefa38a6ab237f6e5bb57312423bbe23283ec8e13101ccf5231e1adc5a6997ae2cd6c39ee94ecd3aff30edd4a6f97c2ac84fff7d664c;00068523d03b5941320b22121250ed161720164161a321db1e223825121242a3f11c1d35ae5131a2ad371a1d2fd72121626de9171c2afff141c29;000141c294a3141c2e51a1e293c6071f2b3e6422126386b93f3943730413b407a63f42498cf61686e9bd6e747aaaa676c76c49434c5ee9b414a60fff344058;000313d5823a203154441192e56fff1a376a;0001a376a50a1f3663af53a3842b073d3942b526a5b52be86e5d51c0d6b5b4fc45473e40c58433a3ffff483b39;0005c5b36bf25a5e3cc5a595b45c8e5f6053cc25c5b53cf5333435d5d21334fd912d456adc5254068e60303e5ffff2a4367;0002a43674412b3f644741d29434a81a20354dc1e273c647191e366af31405e6e229395d7162b3d6574a253b658192a3d5ddf92a3b5aec8223b5ef302e3d5af6321283ff971b1d31fff1c2436;0001d2438068131b2f0cf222733103161a21137242a2e16b929590206959b8d23a9397892d66b5a433a5a98264abba0845daef8f7c6fb23261e22cc2262539d910d0f1ae2c2e2a28ec87e755defc776e57f97352c26fff1b1621;0001a172912921263528d191d2c37a1c1f323f1181b2d4681c1f31a33191c2eae5131728b21181b2cd37191c2ed72101524de9181d2be60111725ed6171c29fff141c29;000141c29468111b2a4de1e293a5cc1e2b3f60720243467e3c38426f441383e7a63f3f478cf5d646a9bd6c7178a6f686c77c49414b5de60424b60fff333f58;000313d57206213254441182e56fff1a366a;0001a376a3491c386962321345daf53a3742b073d3942b4063564fb526a5a51bfb6d5d50c0d6b5b4fc45473e40c58423a3dfff483b39;0005e5d3e19f5c5d3e30a62644967b5d6044b575f624bc265d5f41cc260604dcf557564cd29252832d5d253044d912e4360df9283e63e2c304065fff2c4266;0002b426640d283e624412c4265474212c484a81b21374dc1e273b6131f243864719203567b19253c6af2f3e5a74a253b648192b3d5ddf9283a5ae94233c5ff302b3b5af6329344ef971b2238fff1b2236;0001b223709c171a2a103222531137080c1516b66686719f9f9c901d38a8b802d696938433d7064563716c5f4340da483654a8a07b59a87997f5eabba88d6aaef423430b2314101fb572b2734dc5232437ec80a0e28fff1c2632;0001d283228d181d2b2c81d20323b6181b2da33191c2eae5131728cfb181b2cd72101424dae171c29e24121725e60161b29fff141b29;000141b2942c141b2b468141c2c4a31d27384de1d2a3b5901e2c3d5cc1c263560727263164238343d6f442383c7e23f424890b5d656b9bd676d73aaa606670c493f495be60414a5ffff333e58;000303c561d3223253441182e55fff1a376a;0001a376a58d1f3560b073a3742b1a403b42b5265574fbe86c5b50c0d64554cc334b4241c5841393efff473a38;0006465471d35f63452d662654bc5a545536cc2545438cf55e5c46d5d202834d9130435ddc5273f63df92a4168e2c2a3b60e94314468ec8294065fff2c4065;0002b40654412c41654a81b22374dc1f283c5101c243667b1623366e22d3e5b77e253c61e94243c5ef632c3b59fcb182037fff1c2238;0001b22360681e243413714172916b27282f19f95968c26e898f8733d9597923a576765f40d7159454749b79604a8a58464510997e58a209a7c5ca879e866aabb7e664caef1d1515b23262837b57171826b8b222535fff1d2234;0001c2033251191e2b3041c1f313b6171a2c42c1c1f31ae5141829cc0171a2bde90f1422e24161b29fff141b29;000141b293f115192a4a31d283c555202b395cc1e242f607342f356b94037397e23e3f439465d646a9f862686faaa5b626bc0e3e4758e2441495dfff323d56;0002f3c5626e1e3053510172e56fff1a3669;0001a366942a1d376665b2333576a63c44596cb40475973b253353b1a3a3740b7864564fbc2695a50be864564cc20484041c4540393efff463938;0005e60415df545635cc2525233cf556563ed2950504cd5d242e37d912b4059dc5254062e2c2b3a5ee601d2849ec8344061fff2d3f64;0002b406440d283c604412b406347429344f4a81a20364dc1e273c6471d243667b1623316af1a293e6e22e3f5b74a263b61ec8243959f63283c5cf9724395afcb1b263ffff1a1f34;0001b21351371a1b3416b0c0c1b1d39c9d9a2068a8b853d994998a474675f4c4a86c5b46510a17e62544a484635ab9a7c5da5494795da879f8a73abb4d3a25b23939e9fb573a4145b8b0b111abbe1f2531bf2232536fff1d2130;0001e21303041c1f3037a16192b4681b1d2fcc017192cd720d1221de9191e2cfff141b29;000141b293b6131b293f1131c2b4681c293d51a1e28385901d202c5cc2b2c346b93f343881d3e3f4790b51585f9bd5a6068b214e5562bd33c4555e243f485bfff313b55;0002f3b543d91a2d53fff1a3669;0001a36693cc1c376763521335965b2d3a566934c505f6b851535f7034a4d5b74e253352b2d383641b9d564b48bc2554a47c203e383efff453937;000595b3b67b545330cc2525234cf554533ed29484a4bd5d212d39d912e445edc5233d60e60343e5ce941b2642ec816233defc263653f30314160fff2e3e65;0002b3f644412a3e624742c39544a81823384dc1d273b67b1a24336af1521366e2283a53716273e5b77e233c60f97243a5dfcb263450fff1a2339;00018203519f191a1e1d387898b20690908c3d9898e83441929b8d47494998a5106756485ab997d625df9d806367b957a5aa549d8065a8786725eabb4d3d2eaef929587b57909790b8b5a5f5fbbe0f1319c26252638fff1b232f;0001b222e3041b1d2f37a15182a3f1191e2fa6f191c2eae5141728cc0171b2ad370d1021dae171c29fff141b29;000141b293b6141b2b3f11d253551a202a385551c1f2a5cc302c336b93d313781d3c3b429464c545b9f8525861ae54a525fb5c3a4352e243c4559fff2f3a54;0002e395426e1e3052510172c56fff1a3669;0001a366935c1b37686352334566804e52606f052535e7164d505c74e2a3551761253251b9d3d393ffff443837;000575838cc2515031cf556563ed5d212c3ad9130415ddc5283d63e94334460efc0f2034f3018283df97314161fff2c3d64;0002b3d6440d273c604742d3e584a819293d5782023376471f23396af161f35716283e5b7b2243a60f9724375afcb2a3b57fff1e2c46;00017213916b1b213019f0707111d33d4045206999c9a23a86887f4dc9599915ab6f5e496479c7f60a20987655a54a58669a876a5541abb665951aef9a9b8fb237f8477b8b9b9e9abbe6e7473bf212171dc5a222636fff1c212f;0001c212f1db1c202f216161a282c81b1d2fa6f191c2eae5131627b21181a2cc85181d2acfb0d1220d37161b28fff141c29;000141c2933f131b2937a141c293b61f26353f11f28394a319283955520202b5902c28307303e343a8593a3b41981464d55a33484e58aaa424a57b21343e4ede93b4356fff2d3953;0002c3852544172c5674a172e5984d1e3664984172f5efff1a3668;0001a36683241b37686232033596352435566804f525f70351535e7164f515c74e2c3651761253251d5e43393bfff433736;000565634c5a525133cc24c4c2dcf5575540d29343636d5d24303cd912e415adc5283f61e942b395cec8304164efc303f58f3018283ff630f203af971e2e48fff2d3e5d;0002e3e6140d273c5f4742f3f5a4a81e2d444dc16203751020273b6471e24366e215243d71627395674a283e5df97233759fff2a3956;0001c294216b1e23321d305070d2066c6e7123a96989526e81837e57894968a647705b436e29b7d61a20957657a549f8368a87584633aef999c92b574c5048bbe979d99bf27c8183c2621252ac5a0c111ac8e202633fff1c212f;0001c212f1db1b202e2161519272c81e1f3233f1217273b6191e2faaa181b2dae5121426b5c171c2ac49181d2acc00e1322d37181d2afff141c29;000141c29304121a293b61d29384a31b283b51a1a1d2b55527243164230292d7303c323885937383e9f8414651aaa303948d723a4254fff2c3851;0002b385123a1f2f506e2162d587b2233b6984d263e6e9b817305dfff193667;0001936673371b37676231f33586482937566804c505d6cb50525e7164a4d5a74e283450761243251d4b41393bfff423636;000555431cc24e4e2ecf5514f3cd29292b35d912d3f5bdc5283e61e2c2b3959e60323f5de94243353ec81f2f53efc324264f302e3d5cf97102038fcb15253afff203047;000283652068313b650cf283c60441273a5d4742d3c5a4a825334e4dc1620385101f273c5782023346e213213774a2d3e5d77e27385afff273959;000263652068162034206161a2423a7e828626e8d91916139391866e26a543f77e9b8063a5490775da874c3f2dabb8f8c83b23969b97b575d615ab8b676b61bbe8b9288c26898f8cc5a383d3fc8e0a0f15cf5202335fff1b202e;0001b202e1db1a1e2d2161319262c81c1e3033f1316273b6191d2eaaa1a1d2eb21111225b5c181c2bc0e191e2cc49101523c850f1422cfb181b2afff141b29;000141b292c8101b2a33f1b293742c1826374a31d283c51a16192855524222e7303830368cf33363e981373e49a332b3442d37394152fff2c3750;0002a375023a1e2f506af162c5877e243c6b819263f6f8e9263f6f9b817315dfff193667;0001936683371b37676351f325765b283655693454a5b6b84c4f5d6f0494c5a74e233150c903e373cfff403636;00055522fcc250502fcf5424130d2929263dd5d333c58dc5253a5fdf92a3e5fe602b3854e9413233fec8273857efc2d3b6af30293664f63304060f972b3b52fcb1b2a3bfff162433;0001e2b3d068272d5109c2c3a5f0cf293d614742c3b5a4a82b38554dc1a243e5ab2023346af1b24376e2161e3571617233f74a2d3a597e6243a5bfff203759;0002436540681722352060f142323a1c202926e7e83892a2898d8e6af95928574a6557488199b7f5ca20997d5ea87514736abb92948ab238d918fb574c504abbe8c9385bf27e8578c5a959c99cc2070d16d29222537fff1b1f2e;0001b1f2e1641b202e1db191e2d2161319262c81b1c2f30414172837a1b1e30ae5191b2db210f1123b5c171c29bd3161a29c0e0f1523cc0171b29fff141b29;000141b29216121a2b3041b28374681b273b51a161b2a6072b262b730342e358cf31353d9bd262f3fc0e373f4edae373f50fff2b364f;0002a364f33d1b2d506af162c5777e243d6b8b5263f6f91d243d6d9ec172f5dfff193567;0001935673491b366665b2031566b8353e5673b223052c6b3c363cfff403536;00053502fb574d4e2bbbe504b33c5a4d4a24cc24d4e38cf52c2e2cd292f304cd5d303f60d911f3960dc5223f63df929405be60212839e941c273dec830405df302a3a63fcb2e3e5bfff24334d;000141f3809c2029401032c395619f2b3a664a82c3d594dc1c2a425101b24376131d223967b1b24306e21b2237716111a3474a25304f77e2e3d5d7e621395efff213559;00026365723a12162426e1b1f272a27b80842d690918f74a90918c7e662584588197795ba20978163a54665640a87555143abb90948bb237f827eb57464842b8b8f918bc5a80837ec8e959993cc2676b6ccf50e121ffff1a1f2e;0001a1f2e1db1a1f2e2161217242c81a1d2f30412162737a191c2ea6f181c2cae5181c2ab210f1423b97161b29bd30f1523c49161b2afff131a28;000131a281db121b2928d1d2b3942c1a283a5551c202b5cc19222e6b92c272e76b342f36946232c3caaa293343b5c363e4dd3738404ffff2a364d;0002a354d30a1c2d506af162c5777e233a69819263e6e8e9253d6d9b816305cfff193566;00019356650a1c335f6f0203152cb63c363bfff3e3434;00053502f6e24f4c2e74a5451337b2504d2bb574c4d2dc264f4a1fc5a4b4a21c8e525339cf5202635d292c3c65d91273f5fdf9212b38e2c393c42e60292c38ec82e4160efc293a54fcb293b58fff2e3f5d;0002b3b570341a273e068151f3309c1b273a1031b2b3c19f2d3f5923a273c5f4a82d3e5b5101822375781f2534716171f3574a1a244177e2b3958819223b5ffff24365a;0002836582a215191f2d66d707030a91949033d80837d7b29193898816c5a45a20a48770a544c3929abb9a9792aef8e8e8ab234b4c47b8b8f918cc8e80817acc2959793cf57a7f81d291e242bd5d0c101cd911f2235fff191f2e;000191f2e1db1c202e2161217252c81a1d2f3041115273b6191c2eae5191d2cb5c0b0f1eb97141a27c0e171c2afff131a28;000131a280ed101725216202a3733f14213237a1c293a42c1a283b4de1f212e51a2828335551a1c275cc1d2938730232430a33263040ae5363d4cbd3393f4dfff2b354d;00029354d3711a2c506e2162b5784d233b6a984162f5bfff193566;00019356658d1d325c96c2b3046ca33b353bfff3d3334;000524f2e6e2514e3174a3e3a2077e5250397e64b4a2db574c4830bf24a491cc5a4d5136cc21c2229cf5303d57d29253f6dd91232d3ddc52a2c2edf948433fe2c454242e6020242fe94313e59ec8293b5df302b3c56fff283960;0002c3b5f03431406006829355309c15213d1031c284016b1a2a3b2062b3e5c23a2a3c614a8293b5a4dc2a3a555101b27405441c24397161c233874a131d3477e24324e7b2283b59fff253657;00027365826e1f24332d60a0e1530a5e646733d8f95953717d7e7b84d90908591d6a563fa20786753a542f271aa87626057abb6d716daef555854b578e908bcc27d8078d298d928cd5d34393ad910b101ae2c1e2335fff191f2e;000191f2d1db1b1f2e251151a282c81a1d2f30412162837a191c2eaaa181d2bb210f1422b97171c2afff131a28;000131a281291e25333040b182937a1d2a3a46819263b4de1d1f2d51a2828325901a1d276071a293a9bd242d3eaaa363d49bd33b404dfff2b354b;0002a344c510162b5384d1b315d950162e5bfff193465;00019346549a1b3360809232f4dc6b39333bfff3c3334;000514f2e6e24f4c2f7164f4b2e74a3a382177e2f30267e64e4f378814c4b26b574f4530bbe4d4b24c2644493bc8e212a3acc2343f53d291f3345d5d283237dc5514b35df9514f3ee2c2a3130e60212f3de94313f5cfff2d3961;0002b335309c262b37103181e2e16b2028421d31a244523a2834542a22a3c604dc2b3a5954419233c6131d273474a18213477e17243a7b22a3b5781922385bfff253653;0002435560cf283351137191f332a21a223130a070e1933d5b62693719597943a57d7e7a84d7f847f8e99696919507476639b86f6e5caef80857fb2393938eb8b747571bf28d8e8acf57b8070d5d909492d911a1d22fff191f2d;000191f2d1db191e2c2511218252c81a1d3030414172937a1a1c2ea33171c2bae5111624b5c171c29fff131a28;000131a282c8101a29304111a2b33f1d263946818263c4de1b1e2b51a2a283155525222960719202e7301d283b981232b3ba33333a46b973c414bfff2b354b;0002a344b544162b54fff193464;00019346435c1a356481c232f4cd713b3438fff3b3133;000514e2e6e24b482b74a514f397b23032237e632331f84d4a492c8b5504d30b8b504e2bbbe47492cbf22f332bc26272d3cc8e2e3659cc226304dcf5283440d91524b29df9474d3be2c1a2b2fe942f3d5af972e3d5afff272f41;00032363c0684240300cf474d37103404437137282c2c16b1a1c2d1d323274223a1f273426e1f2b3b2a21e315230a2a3d5f4dc2839595102937555441a25406131c273367b1f223977e121f337e6293c5b819223659fff253552;00024355433d070e183a592949040d7b7d7b8818689828e961605c9508c918dabb8b8d86b2341413fb5760625dbbe4a4b47c26868884d297b7f72d5d959996d9136383bdc51b1e24df98e929ce2c383b46e600b1016fff191f2d;000181f2d1db191e2c2511217252c81a1d3030413172937a191c2e9f8181c2aa6f0f1422ae5171c2bfff131a28;000131a282c8111929304131b2d33f1f293b3b61a25354a31b25384de171b2851a2a293159024222767e201f2d76b1d25368cf222938b5c3d414bfff2c344a;0002a344a5ab152b54fff183464;0001834645eb1c3058d00393338fff393033;0004f4d2d74a4a48277b2504f3084d34302b9504b4929a874e4a32b233f422dbbe1d262cc26313747c8e383935cf54d4c34d5d49481ddc54f4b2ddf940443de2c1d2b3ae60293b57efc273a61f30293d61f97232d35fff43443f;0004b4a3e0684a49250cf4a45311374d4e3019f2124271d31a1c322062226402d619283e3712939573a52939594742237595102b3b5657817233a67b1e253474a1d24367b2121f387e6273652819283956fff263454;0002634543710d11183d98288878818e8f8b8b5494a469508e8f8d98460615d9ec8a8b86abb909287b23232628b578f9391bbe888c87c26494d4ac8e8a8c8dd5d8e948fdc5000103df97c8083e2c919699ec80e131efff1a1f2f;0001a1f2c1db181f2d216171e2c2510e16232c81b1d3033f13172837a181b2d4de171d2d981181c2b9f8121725aaa171b2afff131a27;000131a2828d141a2b2c80f172633f1d2a3b37a1826364a31c27344de141d2851a242932590252028730282530bd340444cfff2b344a;0002b334a647142a54fff183363;0001833635551b315b8b1242e48cee373238fff382f33;0004f4c2d7b24b482a81952503191d373828a202d322bb57303035bbe3f423ecc24c4a21d2945482cd91494522dc5504d34e2c1c293ee602e3f60e9429395aefc2e385ef3029304ef63293036f97404437fcb4b4b35fff48462f;00048422e09c4b472f13744452719f4749401d323252a20614192723a1f27372a2242a3933d1b24393d927355344129395a5442838545781c2a415ab18233577e1e253a7b2131e367e61828408192b3a56881233758fff263454;0002634543a50c101c441868c8b84d8f908c8b55455518e992938f9845d5e5a9ec8d8f8babb90928bb23323635b578e9290c8e4e5050cc2808482d5d848a88d916d7271dc5010303e2c848a86e94838a83f30191c21fff1b2332;000192232216191f2e2511018252c81b1d3033f13172837a181b2d946181c2b9bd0f1422a6f171c2bfff131a27;000131a2728d141a2b2c80f172633f1d293b37a1826364a31b27354de151f2c55527272f5902520286422520297e2342e3898131333bb9742464dfff2c3449;0002a3449647142a54fff183363;0001833634f81a315c854222d49d71373136fff372f32;0004e4c2e77e4c49318194b4a218e94e4c369ec47462daef4d4b35bf24c4a22cf5494538d91494522dc5514c37df92f3133e2c1d2941e602f3f64e9428385eec82e3d5fefc282c44f302e2e37f63494a3ffcb47441efff4c4523;0004d442916b47442b1d346493b206181d1e23a1f27362a21e212f30a262a3b3d91b263c4a82b35595442a395657826354f5ab1824376131e26317161e24327b21b23387e6141e3484d2b3b5c8812334568b528395afff253353;00024325240d0309144a88288858198a8c8988141423e8b58c8d8a9508c8d8a984585a579ec8e908dabb828381b23313533b578c8f8cc5a898d89cc2454847d29838887d91767b7cdc5111616e607e857befc898c87fff0c141e;000111a280771a2332216171e2c28d1016252c81b1d3033f14182837a191c2e8cf171c2b9461116249f8171c2bfff121927;00012192725115192a2c80e172633f1b28384a319263751a181c2a55525252e64226202776b30252d81d372d3598133333baaa3e4349bd3464950fff2c3348;0002b33494dc162a50fff183262;00018336251d1a305ac6b332f38fff362e31;0004d4a2faef4c4725b5748462dc264e4728d2945472dd91494522dc5514c34df92b2e2ce2c1f2b40e602d3d5ee9428385bec8283756efc25282af304b4a3cf97474527fff4c462b;0004b452e19f4645271d34b4d352062b312b23a222b3f26e353d5c2d6161f3133d20293c4411e25355102837585782938565df19223774a202232819161f3684d27375988128375aec8263555f30172745f97233452fff263455;000243353441090f1d5108087837e683848084d3f403d9508b8c889ec7f807ea20303131a548b8d8ca873a3b3baef808383b232e3330b578a8d89cc27f8581cf5464e4ad5d89908edc51b1f21e2c313631e60858a81fff4d5554;0002f373903b151d210770a111d19f1b212f25119202e28d1218262c81a1d2f33f14172837a181b2d4a3181b2d81d171c2a90b111624a33161b2afff121927;0001219272c80f172730410192c33f1926364681624384de1c263951a181d2c59027232967e27212881d362d3698134333bb97484b51cc0464952fff2c3349;0002b32482a21c2b4b647142a53fff183261;00018326146219315db402d2d3bfff352d30;0004c4930a874a472fb57494826c264b462dd2943472ad914a4624dc54e4c35df92a2e2de2c1e2a3fe602e3d5ee942e3d60ec8182641efc3a3d2ff304c4c30f6347472dfff4a4630;0004a463019f4945241d34d4b2d23a1d253226e2b36552a22b395a2d62b385730a1b274033d1620353a52229394dc1c243a5ab2e37525df1f26406131e213b819171f338812a3857ec8253353f3020304ff970f1e3efff202d47;00027335047419202d5ab8385827e6858785819424542881888986950878a879b84b4d4a9ec8c8e8ba20565956aef7c807cb23333831b5782857ecf5888882d5d4d504dd918a8e8bdc517191adf93d4345f631f2d32fff787d75;0007f837e0b24a515a12921273116412182319f0f1521251161b2b28d0c11223041c1f3133f1315273b6171d2c81d171b2a894111724946161c2afff121927;00012192728d131a283040c162533f1a253537a1a27374de1a25385551b1b2759024212a67e262128894382f3998135333ab97494d53d37454751fff2c3347;0002a3247647142952fff173260;00018326047519305c841202c48cdb322e36fff332c30;0004b482fd5d474624d91474324dc54e4c39df92c3133e2c1d2940e60324061e94293558ec817203befc464634f3049492afff49462d;00049462d13745463019f4a44221d34e492a20643413223a1d232a26e29364f30a2d3b543711c23343d9252c395441e24355df272c446471c23377e61d233284d131f388b52c3c568e9223352f63273455fcb152137fff111c2e;0001925394a8141a244dc3b424b578353a366138185807b28187857e64e525084d878a879508286849b84145409ec858a85aef7e827ab233b403ab57737872d299a9994d911a1d20ec836496bf6331475ef970f1c25fff7e7d75;00070726a0b27b827d0ed7d837f129757b7a216353a4428d272a362c80f0f203041a1c2d37a1017253b618202d3f1141c2a730181c2b8591218258cf171b2afff121927;0001219272c8121a273040a122133f171f3137a1c25394de1824375901c1d296f4282128859362d379bd35353cae543474dbd34a4c54d37454751fff2b3146;0002a31474a816284efff173160;00017316043d19315cbd52d2c38fff322b30;00049462ed5d484626d91454120dc54c4a32e2c1b2637e6032405ce94273252ec8171f38efc484a37f304a4a2cf6345452cfff49452d;00049452d13745453019f4943241d34b472a20646453a23a1b202e26e29364f2a2263c4d3713039543d9060e20441212c325ab1b233884d1b2339881141e368b524304c8e92a395591d213351f97243252fcb25344bfff192638;000111d3023a26324e4dc1017225444a51545df2d323467b7e817f77e8186857e6404341819848784984777a789b83b3e3b9ec7c807baef848886b23414546b8b808380cc2838880d5d26303adc53d4969fcb262d32fff7d807c;0007576721297077701db797f78251767d7428d8388852c854555e30406091233f181e2937a1018253b6161d2b468171d2d76b171c2b7e2111724859171b2afff121927;0001219272c8141a2c3040a112433f0c122637a1b20373b61b26373f11624325551c25335cc1b1e296f4272128894362e379bd33333bb21454950b9741444dbd3494c53cfb464851fff2a3146;00029304654415284ffff17305f;00017305f49a19305a8c4202a44e06352f33fff30292f;00048452dd2946432dd91494320df940453be2c192530e602e3c53e942c3652ec8171d35efc454734f3048492bfff48452d;00048452d1d34a452c20644433b23a1d223126e2c38562a22a3b5b30a24314f33d1c24423712126413a5383c513d965697840d40444f4410b121b4a827293c4dc20253584d1d24368b5141f358e925334d91d273653fff23334d;0001d29415101016265ab464b5367b393d3e74a8389887b22d33317e6797d7b9847e827f9b83b3f3c9ec717570a207b7f78aef848786b234a4c4eb8b81857fc8e7f8383cf5203037d91384968f97354961fcb19242ffff5d6164;0007c7e7d03b7074710ed73777028d6b6f682c87f83803043d424333f040b1137a0e16213f1171e2f730171b2a7a611162481d161a29fff111826;0001219272c81419293040d122237a1b202c3b6151e2b3f11826335901a25346421d1f28894342d369bd31313ab2141454db5c3b3f47bd3474951cfb44464ffff293145;000282f4557815284ffff17305d;00017305e5b2192d54d962f2b33e19453b39e9c302a30fff2f292f;00047432cd2946422ed9149421edc5464425df9454a3de2c27323be60202c41e94343d56ec81b2135efc40412df30494a2cfff47442d;00047452d19f4742241d34e493023a252a3c26e2b36592a21a28502d61a274530a2b36463719398933a5b0b6ab40dbdc0ba4418486854742628354a80d10244dc2328398811d23338e9121f3691d25344e950253551fff1f2f51;00025314e068181c2c2d62533495441117265ab393f4c6e235393974a5b616077e2b302f7b2656b697e67a7e7c9848084819b8464a46a207f837caef80827fb57444842b8b7d8278c267f8683c8e32343cd29354766fff30353d;00082848303b6d706f2167175742c86f73683047a7f7a33f393f4237a040a123b6121b283f1171e306f4161b2a76b1015237e2171b2afff111826;0001219272c8171b263040f141b33f1c202337a383c3b3b61c242c3f1111d2d4681a25346071925346b91d1d29894312a349f830313aaaa383b44b21363a43b9742454cc0e44464dfff282f44;000272f4464713274ffff16305d;00016305d5fd192c52d712d2a33d96332e34dce473d3be2c4a403ce64453b39eae2f2930fff2e282f;00046422bd2945412bd91484122df942402de2c42453fe60202932e9427334bec823324defc2e3328f30484a32f6343442dfff484426;0004844261d344422f2061c1e1e23a12162c2a2595a672d68b8e9430aa9abad33dbabbb83d9a5a79a40da6a99a441b5b7a9474b1b2b34a855565f4dc0c101a544222a3c8e917203391d15213695023314a984263550fff212f52;000212f4f5ab0a15236132936466e231384271631363f74a0709127b27f83829506e716998480827e9b85154539ec4b4e4ea207e8181b23757675b57373732b8b73726dbf27d8083c5a202a39cc2354862f972e4660fff131d2c;00073787a0776d716c28d6f746f304686e6833f7d838337a464a503b60408133f1191e2d6f4161b297300e13217a6171c2bfff121826;0001318262c8151a2833f13161737a373a323b6393d37468171e274de19243659018243676b201e298cf322a34aaa30323cb5c3d4048c0e40414afff272f43;000262e4367b13274ffff162f5c;000162f5c42a182f597731b2949d5e2c2932d83312d33dbb473e3ce19493f3ce76463c39ec12d282ffff2c272e;00045422cd2943402edc5474025e6040423ce942c3338ec8242e39efc232a2cf6341443cfff48462d;0004a472e10348472a16b3c3a1f19f3e3c282064b4d4c26ea5a8ae2a2b4b4b233da3a4a13d9a8a9a3441a3a59c474a8a9a14a8bbbebc4dc808386510171b235440f1625578222a3d950121f3398424324c9ec253353fff212f4f;00021304f103141a2c2d6212f4a5df121f3064735455977e2936458e97778759847576769ec39393ba207c7d7fabb6d6e6bb237c7e75b572f2e27b8b6e6d69bbe848584bf22d3237c26222d3bc5a38495ffcb314763fff1a273b;0003a414803b7f827f0776b6e6a0ed6e72702516d7270304676e6933f6a6f6f37a75797e3b6161a223f110142142c1a1e2d6b9161a296f410152376b161b2afff121826;0001218262c813182933f11131637a31332c3f13839324de161e2c5901a24337a61d1f2d9f8272833ae5343740bd33b3d46cfb3b3c46fff262e42;000252e4254414264cfff162e5b;000162f5b5b2182b52d5e2a2831d83332e33da9443b3ade1483e3ce76463c3aeae302b31ed42b282efff2b262e;00043402ad29434031df9463f25e94474433f30272a33f6328292bf9732322efff353527;0003535240684245321033b3a1f1374949361d3acada7206b4b6af2a2a2a39d441a8a9a64a89ea2994dcb2b7b2510a3a6a85443f43495780a10195df21283a984111d339ec27334fc8e21304bcc214213cd2926334efff212f4b;0001f2f4c0cf222f4716b151c2b2a2131e3430a212e4940d151b306130b182b67b31425a8812b34439b87e81779ec31332aa20676860a547c7e76aef70746cb23848980b57474b44bf22a353fc263a495ac8e29405ffff33435c;00018223203b40494f077787d7d0b2696d6b2516c706f33f656b6837a767a7b3b644494f3f1060a1342c1a1f2b67e161a296b9111624730161a2afff131826;0001318262c813172a33f10121737a2c2e2a3b638382e5901c1e2a76b1a233290b20212fc0e383a42fff262c41;000242c4261313274dfff162e5a;000162e5a3f2172e58af5232738b522e3349bb0262836cb62c2938d5e292731d83302c32dbb453c3be3e463d3be76443a39ec12b272efff29252d;000423f29e94423f27efc424438fff434132;000444332068353a2609c41422e1379ea19516babafa72069fa29b441a5a6a34dc9fa199544b6b8b65786d6e715ab0e121b61320293e9b8141d32a20263350c5a22304ccc2151e35cf5252d44d291c2640d5d24324efff212e49;0001f2e4a10325304a19f151c253d9222d48441141b2f6470e17296af35455e6e2283b5684d31415d9502430349b86168639ec555952a202f322ca54626661aef404a50b234b565fb5739444eb8b0f1722c26324258fff30405f;00034415903b17253707752595d0b2797b780ed666b6a19f6b706e33f646a673b66d73733f112171d42c0f1520468181e2d6b9111624730151a28fff141826;0001418261db1116242c814172c30416162733f1010193b636372f3f133332942c35382e4a3262b2751a282b2c67e1b1d2881d1e1f2bc0e34353ffff252c40;000242b405ab13264bfff162e59;000162e593a7172e58ae2222637b5230354cb7830344abc2252635c33262634cb6373248d26282632d71282630dce433a3ae3e453c3ae64423938eae2a262efff28242d;000403d27a203f3d26e9442422cf30404121f9746432bfff3c3925;000403e2b03450513f09c99998f0cfa9a7a416b9ca1985449b9d94578b4b6b45ab8d90945df1f232e6130e152564722293a9ec151c31a54253050c5a21304ccc213192ccf59095a7d292a3044d5d111e37d91223250fff202e48;000202e49137212e4a19f171c2d26e151d2433d141b2e40d222e47474141c326131b1d2b67b0c14256e23442588192b3e4f91d2d42629b8252f3f9ec2e3641a20101622a872d364bb8b33455fc261b2a43c8e344055fff2d3e5e;0002e3e5a03b30405a077141c250b25b5e5b0ed73767512965686628d6a6c6a37a6167633b67177763f142484b42c030812468191f2e642161a2967e1116246f4161928fff141826;0001418261db11162430416192b33f10111b3b633352f4683235304de272a26607222023730221c26c0e30323bfff242b3f;000232a4067b12254cfff152d58;000162d58404162d56af5222537b522e3349bc2232534c33272636c6b38334acb63c3650cee3a344bd262b2836d4b272530d96282630de13b3436e19403838e9c28252efff27232c;0003f3c27b8b3e3d25efc47432cf973a3824fcb454434fff646457;0008b8d82034a2a59c068a7aaa21039c9d98578999a955abaaacab5dfa2a4a761334353a6470c0d1a67b23243ba20161b2fa8726304ac8e203048cc2050e1ccf585878bd29a7a9a8d5d2a2f37d91101935dc5223156fff1f2d48;0001f2d4816b202d47206121c293a5141b2a4411c2d484a8111c3167b141d2e6af09142671633415777e283b559ec314058a202c3b51a54152237abb3b4459aef2f3e53c262f3f56c5a1f2d42c8e212e40cc2323f53fff2a3d56;000293c5603b2d405a0772a384b0b21b212b0ed6b6d711646566611db646b6928d6b696637a626a623b6636a643f16a717042c161c214680c121d4a3171e2e607161a2967e1015226f4161a28fff131825;00012172519f1417251db090d1b21611172228d12182c33f13141f37a1a1c1e3b631332e3f12f302a4683435314de292a2967e221d247a6221c259812b2630c492d2f39fff23293e;00022293e64712254bfff152c57;000152c5744f162c54af5212436b65262a3dc0d232433c6b3a344ecc83b354fd003a344bd4b262430e192f2b31e8927242dfff26232c;0003d3a25e94434229efc3a3727f303a382af634f4e40fcb9c9b92fffa6a69f;000a2a39e068989a974419d9e9d5ab969897613abacad647494b5467b090b1c6af222434a5412192eaef232f4ac8e23324dcc20e1929cf553585ad29b0b1add5d9a9e9cd91404953dc5061429df91e2d49e2c212f4cfff1e2d47;0001e2d4719f222d44206121d2d3711a1c263d913182a474202d434dc111c2f6af131b2b6e20b1223716222e4274a2e3f58a54303e53a87142236aef324055bf2283c54c5a36455ac8e1a283acf52c415fd29283b59fff2a3c54;0002a3c5403b283b540773143560b21826330ed373d451297473771db5f656a28d6668633b65f66613f16a706f42c4e5458468060b134a3161c294de171b2b6071519286421015236b9171b2afff131825;00012172519f1518222160c12192511218222c812162b37a15161b3b62f312c46832332e67e231d23cc02b2d37fff21283c;00020283c4dc132447fff152c56;000152c56151152c561e61d335e256152c55c0d222332c6b39344dcee3a344dd13353046d4b242430fff25222b;0003c3a25e60404128e94383921ec83f3f2befc595750f30807f7bf639f9e99f97a4a39efff989895;0009899965ab9a9c995df9496926139a9c98647aaaeaf67b4d51596af0b0f186e2202532abb131c30aef202a3eb23242e46c261e2c43c8e202f4fcc2132138cf5282e35d29989a96d919da49fdf9111b33e6025314cfff1e2c47;0001d2c462061f2b3e23a121c2c26e141b2a441131c2d4a8212c41510101a317160f152774a25314577e2f3c50a202a3951a87304057abb16253cb23313f54c5a2e3e56c8e2d3a50cc217263dcf5293e56d292d4058fff283b54;000283b540b22b3f500ed11192012935333319f625f5e1db6c6f6d2516066633b66267653f15c626142c6f75764682e33374a3080d144de1a1f2e6421016236b9161a28fff131825;00013182516413192619f0f10131db3536342161c1f212510f131a28d13182530413152a37a11131c3b62c2e2b4a332322f51a292928642221e23cfb282b36fff20273b;00020273b647122449fff152c55;000152c5513e162c551892137631e6243b6728e152b55c20222332c6b36324acc839334dcee38324bd4b23232ffff24202b;0003b3924d293c3c2ddf93f4029e2c383a25e6038382be94605f56ec890908aefca0a19ef309ea19df63969895fff999a96;000999a9661392958c64793989267baaadb16af4a4e556e2090e1a716202435aef141a2bb57252e46cc2222d4dcf50d1222d29767577d5d9f9f98d918b8d88dc59ba1a2df9777f89e2c272f3de600e192aec822314dfff1e2c46;0001d2b462061f2b402a2141a294741218275101f253f578111a2774a0f162577e2933467b22d3c53a54253750a872b3e57abb283b56aef132136b23313d4fc8e33455ecc2142236cf5121d2ad29293545e942b3e5afff283b52;000293c53077253c5a0b23247610ed12191d129443e2d16451482a19f3730181db3e3d2d2165d5f56251696b6d2c862645f3f15d6062468656b6b4a31115184de0b0f1f51a1a1d31642121624fff131725;0001317251291419281640b112019f1817161db3938312162a2c292510d101328d14172433f15172637a10111d3b6282a283f13032274a330312d642221e229bd29242efff1e2639;0001e263a4dc122345fff142a54;000142a54118152b54176243b671f9253c682442439652a1152a53c33212231c7d302d43cb6343048d3822222ffff23202b;000393825dc53d3f2bdf9363726e2c47483ce6081827ce949f9e9defc929391fff969792;00096979264791948e67b9295946afa6aaab6e22f34397160f142174a1f2438b23141b2eb8b1f2b43cc2222e4dcf5151c34d29343542d5d9f9ea1dc58a8b85df9959995e2c949a9be94172131ec8141f36f3022304cfff1d2b45;0001d2b4523a1e2a402d6131a295441f253777e1017277b22835497e62a3b53a87253851abb30435caef152238b23182437b5736445abbe25324cc8e29374dcc2181f2ccf51f2125d29686c70d5d484f54df926323ffff273959;0002539560772236550b22a3a510ed14171b129463d2716462532c19f5b4b2221637322225145434428d6a6b6d3045e625d42c5b5f5d4686469694a3565b5d4de0f131f51a090c1b555181b2b60711152567e151a28fff141625;0001316260ed1317231290c111c164171a2419f31312a21634352e2511518172c813162933f16182737a0f111d3f132332a42c2c2e264de2f302c555262625642231e227e2221c249bd29232efff1c2537;0001c2538613122347fff142a53;000142a53106142a53151243965244253a662692338632b4152a52c45202130cb6272637d1321212efff221f2a;000373826d5d3c3c2bdc5343527df95c5c51e2c93948be60989a95e948f908cfff939490;00093949067b8e8c8a6afa1a29d6e28285847160a0f1774a1c223377e1c2239b8b111a2ebf2252c47cf51e2a48d290a132cd5d636875d919ea09bdc58a8a7ee609a9c9de9483878fec8434855efc141c30f971f2f4efff1c2a45;0001c2a4426e1b2a3e2d6111a2b5781e203477e1117267b2111a2b7e629374aa872e3d53aef18232fb232d383eb5716232db8b2e3844cc2696c6dcf5383937d29434443d5d727570efc344349f30101924f97252a37fff272b34;0002930330b233372f0ed3f3d2b129534a2d19f58451b216594d2d2513d371e28d3535262c861676133f5b5e6037a5f6364468595e5d4a361666a4de5f646851a31343855510131c5900c101c5cc11152467e141a27fff141627;0001316290771217280ed0c10171643334321db31312221636372d28d0e11192c813172733f18192837a0f131c3f131312c42c2c2d294de2e302b642221d2281d211b239bd27232dfff1b2436;0001c2436647122246fff142952;0001429520f3142952151243a6520c233a652692439642b4152951fff201e2a;000373725cf53c3b2ad5d373729d913b3c2edc56f6f64df99a9a91e608e908bfff91928e;00091928e6af8c8e896e29fa4a271634393e74a0c121f77e1f25388b51c222f91d0c111a9841b212ebbe13192cc5a24304ad5d161f30d917d8486dc5949895df9878689e60858883ec8959c97efc798182f63131b2ffff1f2c49;0001e29477b20e16268192a384ba542e3b50abb1f2839aef555e5fb236f7770b57292f2db8b3b413fbbe6c7270bf25e6261cf5686b6ad292b2e2dd91636863e605a625eec875766fefc3e3d35f302b2617f63554e2ffff56491f;0005749210b25b4c2519f4f471a2515c4e2128d473c1b2c832312b30462616033f62626737a5c5d624de5a5d5951a6569655555356555cc14171e6070c111a642171b28a6f111624fff121429;00014182a07710151e0b213181e12933352e19f3130252163233292512b2e2a28d11131933f18192937a10131e3f12f302a42c2b2c2751a2e2e2b642211d2181d211b239f827222dfff1b2435;0001b233667b112246fff132950;0001329510f314295013e23386423123396427c2237612c7142950fff1f1e29;000363625cf53c3a2bd2935352ad5d3e3e34d9178786fdc59a9a92df98d8d88e2c8b8b88ec88f908efff8f908c;0008f908c6af8688846e29da39e716676c6d74a050a1477e1f25358b50f141d8e92c2f3491d818488950161a1fc260e1423cc2223049d91212a38dc5838990df9969597ec883887ef3094999cf637e808bfcb151c2efff121e32;0001e29407e60f152584d2d394d9ec2b3a53a541c2433abb616668b235a5d5bb57646767b8b2b2e30bf2626466c265a5b5dd29636763d5d303531dc5646864e2c585d56e94656a62ec836332fefc2f2a20f30564e38fff54461c;00055451f0b25a431b1db51472325155441c28d5a4b272c83f3b2430435312633f6361603b65a5c5e51a575954555595b575906569685cc4d5052607090d1464214182267e151926fff131527;000090e1a03b0d141b077080d100b22528270ed3638321292e2f2425130332d28d16191c33f17182737a0f121d3f12e2f2951a2d2d2a67e211b217e21f1a229f826222dfff1a2334;0001a23355df112144fff132850;0001329500f31429501512338632692338622c714284ffff1e1d29;000353625cc23c3b28cf5373425d293c3c36d5d787671d91999893dc5888883ec88d8e8cfff8d8e8a;0008d8e8a6af8385816e2969a93716787e7d74a030a1277e1d24338811e23328b503070f91dacafad984060a119b81c2130c26151616c5a606366cc20c182cd29222a50dc51f2232df9797874e2c999892f97979597fff424f56;0001b263330a21253c3a51519268190b13228812b394c984293c549ec1a253ca87626662b8b5c605fbbe2f3333bf25a5f5ec26606463d5d616462d912f3232df9616363e60636665e94292c2bec8393318efc5b502cfff564421;00054452228d50441d2c8554d263043f392033f2f2d2437a5f625f3f1575b595cc595b5c6071214196b9151729b5c111623f4d141927fff0a0e19;00022272e03b494f520773c423f0b21e201c0ed33322b129302e242162d2f2325130342c28d1c20202c80e131b30415192737a10131e3b62224273f12e2e2942c292a2551a2d2e2b642201c217e21f1a22a3326222cfff1a2234;0001a2235613112144fff13284f;00013284f10614284f1512237612562337612b414284dfff1e1c28;000343526c8e393a2acc2353626cf5373a2dd2970716ed5d939390d91888885dc5868784fff8a8b89;0008a8b896e29394967167b7e8374a070b1377e1d222e8b51c1e238e98c8d8995091918e98434373a9b8070c179ec1d2436bf21c1d2ac2606070ec5a747671c8e9a9e95cf51d2135d9128304cdf9131c22e608e9394fff909495;000838788068333b420cf101b2f1371c2a4984d08141f8b52839559b81316239ec50535ba2066696baef585b53b8b636460bf22f3331c265f6360d5d5d645ad915a5f5adc5232624e2c6b6e68e60282e24ec8594e28fff544421;0005444212c84f431d30453492533f3c351a37a3330233b65e5d5c3f15e5f6642c55585c4a3565c4f5905457585cc5d62676071c1e276420c0f1b67e151a28b97111720ed6141728f4d090d19f880e111afff454b4e;0004f55580775255550b23839360ed2627201293131262162a2d212512e342a2c80e131a33f17182637a11121f3b62526283f12d2e2842c292a255552c2d2b6421f1c21859201c23a3326222dfff1b2234;0001b2234647102143fff13274d;00013274d10613274d16321365f21e22376125620345d2a114274dfff1c1b28;000333426c5a373928cc2323426cf55a5d53d298e908dd5d838582dc58a8c88e60878885f308c8d8cfff868785;0008788876e2909295716797b8174a0c0f188191e25358810a0e158b56c6e718e98e8e8b984898b8c9b82529309ec080f1ba201b2332c260c0d20c8e8d9283cf5808383d5d191e36d91121a2ee2c101b2dec8939290fff828180;0008484810688b908c137131b301d31f2c453d913172a84d0e16228b5232d3d91d292a22984444233a203b352caef5d605fbbe606264c26323635c5a626662d5d54584fd915f635edf931322ee60352e13e94574e29fff524421;00052442130450411c33f5348233b62e2a1e3f14b494b42c5e60634a35059555904f55555cc5c616564206091567e151a28e60131726ed6090d18f1210131af88494d50fc4505656fff4b5152;000484d4e0b24f514f0ed2c2e28129292b221642f30241db2a2d1d2513134302c80e121f30417192833f13142037a17191f3b62c2d2c42c292a265552c2d2a642201d21a3327232dfff1b2333;0001b2334647102042fff12264c;00012264c12b13274c18920335c1e621365f2311f325b28e13264bfff1b1b27;000333327c8e333428cc243443acf57c7e78d298e908dd5d878885d91737472dc56a6b68df96c6d6ae94636462f636f706ffcb868786fff8c8d8c;0008687856af7b7e7a6e297999b74a090d1777e24273684d10141a88166696c8b58f90919b8898c8f9ec2e3237a20080d18a541c222fc5a12161fc8e797e77d298b8e8bd5d7c8184dc51a202ce94181d30efc83858afff84827f;00083827e10385898719f19273a1d30c192c26e1d2a4184d18192c8810f0f168e943422f95054441fabb31301dbf2656867c263b3e3cc5a363a35c8e616660d91535d5ddc5666f70e2c100d06e605a5031e9451421cfff504221;00050422033f4e401a37a5145203b64a42243f12e2a1942c35352f46856585d4a3565a644de5055545904e52515cc555b5b6074a4f526420a0e166b9151928de9131824e600c1018e9b15191ff124a4d4ef4d525455fff484c4d;0004b4e500774a4d4a0b24f524f0ed44474412920211f1642e2f2b1db2d31222162a2e2728d0d11202c813162933f12141b37a292b283b62c2e285552b2d2b67e222124aaa27252dfff1c2333;0001b2334510111f3ffff12254b;00012254b15113264b1e61c2f5626913254afff1a1a27;000323228950333324c8e35362ccf5949692d5d5a5b58d91646563dc57c7d7ce2c838481ec8858683f3080817ff637b7d7bfcb636462fff686968;0008182814418b8c8c474696a684dc8b8c8a6af8d94906e27f8385716171c247e60e111d81922252c8818b8c8a9ec8c8f8da540c1118c5a060b16cc2919290cf57a7b74d918b8f8be2c1a1f30efc1d2333f63828485fff7d7e79;0007d7f7b16b88898a19f7a7f8423a121b2d2d61f2a3f44113182688115131e8b51d1d148e949462eabb4e461eb8b322e24c26676965c5a343735c8e3d4340cc25c615ed2944473edf93d3b33e2c262218e944f472afff4f4220;0004f422037a4e3e1e3f15146254682b26204a34f4d4e4de5b5e5f51a5055545904e524e6075a60616421f232967e090e186b9161a27cc0111622d370a0e1adae141821de90b0f16e24202429e60424547e9b4d4f50fff494c4e;000494c4c0b2484b480ed5255531292c2e2f1641d1f2119f2a2b2c2161114162510c111730416172333f28292b37a2c2d265902b2c296072625249bd2b272cfff1d2434;0001c2334613102040fff12254a;00012254a44f132448fff191927;000323228950323323c26353629c5a2f3025c8e4a4a43cc2898985cf560625fd29575856d5d7d7e7cd91878885e2c7f807dfcb868786fff707271;0005758570688688874418b8c8a4a83d3e3e4dc91939267b878d8b6e222272d7b214161d819888a8ca208b8f8cabb0b0f1ac8e080b17cf58f8e90d29797875df9898a85e941a2233f30151c2ef631d222efcb7b7f7ffff858986;00082858416b79787620682838923a6b6f7a2a21721342d60f192d33d1c283c441121925881191a298b50c0c0e91d504823b2351441dbf2322e23c5a40423fc8e101416cc22a2c26e2c52442ce942f2814ec84d4123fff4e4120;0004e411f42c4f4321468473c224a32f271851a585d5f5904d524f607535a56642464b4c67e060a126f4141726c4911161fcc0080d15cfb13171dd373a4147dae4b5051de9222727e24313433e60585c58e9b434743fff4a4c4c;0004c4e4d0ed4f5153129282b2f164090b1219f13132528d0b11163042b2e3037a2a2b235902b2c2a60727272467e30302b76b302f29fff1e2534;0001d25346af0f1f40fff122449;0001224493cc132448fff181926;000313126bf2353626c5a303128c8e52514bcf5656664d29868785d917c7d7bf307f8081fcb7c7d7cfff848685;0008384820684e504e0cf8788864748789894dc5758595df7a7b7d64758595f6af090a1374a3132377e6898b8ca87838585b2312141ecc20d1116cf5696b6bd298b8d8bdf9747972e60868886efc1f2230fcb1d2536fff3b424b;00061656a06884847f20676787626e8384852a2797b7f33d13192b3d91b283c4740f19258811a1c248b50e10178e922232191d766a42984483b1abf2524328c8e242011cf557482be604f4629ec8272213efc463f27fff4c3d24;0004c3f2042c493c1c4a35042234de302c1a51a31312b55558575b5cc49514c6074b5445642535c4d6b909071c6f418162bcfb0d1419d37242b30d72444a4adae555a57de93d4340e24161b19e60515950fff494d4d;0004145460ed14141d12911101a19f1517262160d101925113161928d2426242c82c2f2933f292a255cc2b2c2960724262367e3b37316b937332b81d39352efff1f2534;0001e2534510101e3dfff122448;000122448635162242866131d37fff171826;000313126bf2343427c5a37382fc8e494945cc2737371cf5828482d29787a77fff7b7c7c;0007a7b790687b7c7b09c5758560cf5859571378485834a88586865106a6b6b6474e505274a818383a87777976aef838487bbe0f121cc8e1b1e2ecf5100f20d5d828486e60777a76ec8838585efc76797cf631e252ffff162230;000161f280cf73757113782847f26e74746d30a7e81833a50d172740d1b263c5441318228811719238e9090c0f91d675d319507d723ca20483b16c8e4f4522cf52b2112d294c4127e94504326efc2c2213f304f4228fff4c3c25;0004c3c21468483b1d4de4b452151a3330185552c2a245905050525cc515556607484f4967e5458576b92121276f4090916730171926d37090e17d7210141ddae232732de9262a34e240d1119e6021252cf12292e34fff12191f;0000d141b0ed1216201db0f131a2512c2f2c2c8292b235cc2c2d2a64227272167e3e3b33fff1f2534;0001f25356470f1e3efff112347;0001123475a012203f5fd20294c648232a4e6de121e3bfff161725;000303025bbe323325c2633342ac5a43443dc8e7a7a76cc27d7e7dcf5767776fff7a7b7a;000797a7909c8283811034d4e4d16b7e807e4a876777664783848377e757673aef747774b57828485b8b787b7cc262e3337d29010211d5d12131adc55c5f5ce2c696c69e945d5f5bec8737671f30818382f63717675fff172037;0001822360cf1a1f2d19f6d706c20681817c30a70726d3717b7f8140d13182d51012171e8b5181c288e90508129507a703aa20706136abb4a3e19cc2514326d292b2312d914c4224ec84f4327efc362b16f634d4126fff4b3d1b;0004b3c1a4de473c1251a4c431e5902927205cc5151526424a4e4d6b95557536f4282a2d730080c1376b1318207a6151824c49131820c85070b14cc01f232ccfb1e222bd370d111ad720b0e1ade90a0c1ce24111423fff0e141e;0000f151f0ed0c111b129141823164282d3719f2e31351db1b1f1f2162b2f2c28d292b226072a2d2864222231e67e3a362e6b9433d336f43f3a2e8593f3a31fff1f2634;0001f25345ab0f1d3cfff112346;00011234657a12203f5d8242c50648282d53693242a4d6f0121d3afff161625;0002f2f24a54303123bf234342ac262e2f27c5a5e5f59c8e807f7dcc2747475fff777878;00077787709c7576751037e7f7d1375f5f5e16b52535119f6e706e1d37f807f23a767776b57737573bf27d8080c5a747879d91393c40df94c5250e606f716eec8767671f63727573f977b7f7ffcb787b7dfff616469;0003a3e480341f243319f11161e2a26767693d982848840d71757b4740f17208e9090d1d91d2b2519950776d469b86f6224a8774653bb8b463919cf54e432cd5d2d2210d914a3f24efc443b22f301b130bf63393120fff443a14;000493c1a51a47381d555493e26590302b1b5cc2c2c25607555756642484b4d67e494b4b6b94b4d496f456585776b090e157e2151928c4911161fc850b0f17cc01d2128cfb4d5257d3742474adae1e2324e2410151cfff11161d;000161b2207724272d12942444719f4a4d4d1db2c2e2e21620231f2512b2d254a32828246072a2e2a64224252167e312c266b9463f366f4403a2f859403b32fff1f2534;0001e24345ab0f1d3bfff112244;000112244568111f3e5b2242b505eb272d526a6262c4f703111d39fff151624;0002f3028bf2303026c2635362ec5a6e6f6ac8e797a78cc2727273fff747675;0007476740cf7274721037475741377d7e7d16b74767419f4e4f4e1d35253522067a7b7a23a7c7d7c26e737473abb757575bf26f7170d917e8182ec8727370f976f7172fff787770;0007b7d790346c71720cf19222e19f1b243623a0b0e1c441272d3047411171d91d1b1515950706646b57726233c26473a1ad29504328d91302912dc54e4626ec8342f20efc403c31f30292625f632f2a29f97534e4afff393525;0003933232514c3d1a51a4a361b590453e275cc2826166424f504f6b94749497304e535376b4345497a61c1f277e20a0d18859141926c0e121520cc0090d15cfb0d1016d724a504fde94e5550e600b0d12e9b3e4244fff424647;0004549490b2474a471644042401db44464821624272628d2a2c264a3272824607292d2a67e2723206b9423b34fff1e2433;0001d23336470e1c3bfff112143;000112143555111f3d5a0242b4f5c5262d526a6262c50716111c38fff141524;00040403e0d22e2f2813b2c2e23a0c2f3023bb032342abe52d2d27c1a403f39c4e747671fff737473;00073747313770727019f7e807f1d3484a492063a3b3a23a67686726e7c7e7c2d6717371fff6f6f70;0006c6e6d09c73797516b1e263219f151d304410f132281913182791d1511159506a6440bbe736338c26695a36c8e4a3e1ccf5463516d5d443f28d91131007dc52d2917f305a5b57f63313132f9739393bfcb5a5b5bfff4f4f4d;0004c4f481db38301942c483e225903e38285cc23201664251534f7304546447a650525381d191e23859090e1690b121925cc0121723d37070b18d7210141bde9464c4de24424748e600a0d0fe9b4c504ff4d414442fff434645;00042444419f3e42431db4446482163639392511d202028d292b294a32628246422a2b2967e2422206f4413c337303d372d8cf3c3832fff1c2232;0001b22335100f1c39fff102142;00010214255b111e3d5a6252b50662262c506c0262b4e71e111c38fff131524;00047484909e45464520d2a2d23bb0313229be52b2b25c1a4c4c45c4e757773c826e706ffff717271;00071727119f7273721d357595820652535223a3c3d3c26e494a492a27072712d677787730a6e706ffff6f706f;0006e706f13776777526e1c1f2e33d0f12278b514182791d130f11950675f3c9846d642dc5a716538d294b4324d5d1b190fd9131302edc51c191ddf94b474be2c565355efc4a4a46f63545454f97303132fcb333434fff535452;0004849440ed4d515133f39352b3b6403e353f139372e42c201e1959024272c5cc0b1017607363b3f64250545667e45484781d494d4f8cf13191d90b0d1219d37131823dae080c16e241c2027e60090c11ed6474a4bfff414345;00041434419f3e42411db4144422164a4d4a25122262228d2123202c82a2a27555252724642292b2967e2524236b92a28246f43c3732fff1a2031;0001920315440e1b38fff102041;000102041548101d3c56e14203e5a6242a4e62a252b4f6c0252a4d71e101b37fff131523;0004446471704447442aa2f302a3482c2d26b7c2e2f23bb031322abe52a2a24c1a565650c4e757773c826b6c6bfff6e706f;0006e706f19f7072711d351525223a595a5a2a23c3d3c2d65e5f5e30a7779783716b6d6cfff6c6e6d;0006c6e6e2067376723d92020294a80f131d8b515192991d131011950655f3ac5a695c2ccc2726534cf5686034d2936321dd5d494a40d9171736ddc5414143df9212124e2c50514fe94434c48f97535556fcb323334fff343635;00052555303b474a492c84a4a4933f52545737a484b513b62e32393f121262e590242e405cc222c3c607131a2864241464e81d4345448944a4d4d9bd171b22a6f090d18ae5121624dae141825e9b0b0e15f4d313437fff444744;0004648461db3f42442511316172c82728266422728276b92322226f433302d7e236322efff181f30;000171e3067b0e1b39fff101f40;00010204055b101d3b5cc252b4e6ad252a4c6f9141d3971e101b36d6e131627da6191d30df11a1f33e62131525fff121423;00044464527643454437c32312d4832d2d22be52d2d27c1a5f6059c4e70726ec82686a69fff6c6d6d;0006c6d6d19f6e6f6e1d34f505023a50515126e5759592a25253532d63b3d3c30a46484733d6f70703717273723a56a6b6bfff6a6c6a;0006a6c6c4746d70784a81c1f294dc0a0d19510161b2a8b514192491d13111295064603a984695f28c8e6e5e2dcf5453c2ed29676458d5d73746ed91686a6adc5777676e2c242220e605a5b57ec8454948fcb535556fff2d2f32;00032353803b5154580774648482514347472c84e515337a191d293f1242d3e5cc212c40642191f2967e4a4f526f4444645981464b49a6f32363eaaa151823ae50b0e1ab21141724d370a0f1be9b151723f8810101bfff1d1e23;00023242a0772e2f350ed2d2e3419f181a251db090b182160b0c1725135383f2c820212230429292859024252467e2728296b92322237302f2e2a8cf2f2e2efff161c2f;000151c2f5780e1a37fff0f1f3f;0000f1f3f56e0f1c3a5cc23294c604242a4d69b23294b70b0f1a3591910182f9772023329d510182dd22121526d5b131628da61b2035df11b2035e291a1f33e87121424fff111323;00043454431e4243434fc2b2d23ba22e2e27bd72e2e29c0d656562c426d6f6dc77676969fff6a6b6b;0006a6b6b19f6b6c6c1d34e504f2a25051512d656585833d3537373a573747440d686969fff686a69;000686a694416364674747a7c804dc050812510151c297b2181b287e6070b1184d4a4a3d88107080d91d191513950685e41c266f602bc8e453f28cf56f6d6cdc5656263df9787576e2c383536e94737171f304a4c4bfff4e5052;00028292c03b35363a0775053520b24548461db4346462514e5250304161e293b6242e3e607212d3f642131b2b67e292d366b94e50526f4434444aaa45484eb21090b15b5c141821cfb0d1119d372d3237de911151cfff0c0f1a;0000a0d190ed070a1619f14161d2163d3f4425140434628d393a3d2c81f212330427282767e2527286f42323227302a2a288942b2a2bfff141b2e;000131b2dfff0f1e3e;0000f1e3e5870f1b385f921284964423294b6902026477010f1a3492410182e9822527349e110172cd58111526d90191e32ddc1a1f35e4d1a1f33e98111424fff111323;00041444342841434159c2a2c23ba22d2c27bd730302dc0d676767c426a6b6bc77666767fff686969;00068696919f6a6b6b1d34e4f4e33d50515137137383a3a53b3c3e3d961636340d707272441686969474666767fff666868;00066686744160606347476777c4dc040810510161c297b2171a267e605061384d5f5d4088106030d8b516192c8e9050c1a91d2b23199506e6143bbe686030c26483d20cc2686d6fe2c6b6e6ce60363838ec86a6c6afff494a4a;000484a4b03b2224260b24d505121645494d28d181d27304232f3d6071f2b3e67e1319266b94044496f4454848a6f3d4142ae5494b50b211b1e25b5c090d15cfb13171bd37484d4fe2434393de9b10141bed61e222afff1e2429;0001f242a0b224292f19f4042432513a3c3e28d3f41432c8292b2c30421222133f292b2837a2426226b92425256f420212176b282727894262729fff131b2c;000131b2dfff0f1e3d;0000f1e3d5ad0f1b376441c23426c80f1a349240f172e9821c20309ce10172cd45111426d90191e33dc91a1f34e4d191e33e98111424fff111322;0004043424d73f42415e52a2b26b5e312f27b932b2a25bc9343430bff696969c6b636565fff666868;00066686816b65666619f696b6b1d34e50502064b4c4c23a4e505033d494a4a3715e5f5f3a56062623d93a3c3c40d4c4d4d4416a6b6b4746b6c6c4a8646566fff656666;0006566664746a6c714a81518204dc0c111a7b2171c247e604061581941442584d5c5a3a8810b05138e90d0f1191d5a5135950665a35b57675d2fbbe3c3723c5a746c73e2c666867e605e605fe94303232ec8666867fff606261;0005a5c5b03b54565507727282a0ed4a4c4b1293f453e19f4a524d216151c2728d252e426b91c242d6f4484d4fae5434648b21404346b5c0d1118cc00b1019cfb161c20d37424749e24464a4ae9b202425ed64e5153fff414544;0004145441db3a3d3f28d3d3f412c834363730421222237a2729246b92525266f420212276b272728fff131a2c;000131a2cfff0f1d3c;0000f1d3cd67101425db3181d32e381a1e33eaa111323fff101222;0003f42422fc3e42423a0383c3c4e83f424162f292a23b4e2f2e26b84292923bbb373633bf2696969c5f626364fff646566;00064656616b62646419f6769691d352545520648494a23a4e4f4f30a4c4d4d33d4547483715153533a56c6e6e3d9696b6b40d4f50514413d3f3f4a86a6c6d510636464fff626464;0006264643d95e5f5e441706f724a80a0d1577e151b227e600000c81946483184d3f38268810300088e94e4e3291d675c33aef685a31b8b1d2123bbe1b202ebf2414457d91676569e606c6a69ec8353636efc696b6bfff5f615f;0006164610776465640b2292a2c129575b5d19f1a20261db141e27251222e4167e212b3b6b9121e2a7304a4b49b21464948b97060a13bd3121620cc00b0f17cfb191e21d37414847e24414443e9b1c201fed6464848fff3b3e3e;0003b3e3e2c83b3e3f30423242473020212276b252728fff131a2c;000131a2cfff0e1c3a;0000e1c3bd8a101324e23181d32e95101324fff0f1222;0003e41413073d413f3ad3438364533c403f5303d4040645292b24b062b2a20b3e2f2e27b75262621bac393836be4696969c52616263fff626364;00062636416b5f616119f65666720647484923a4b4c4d30a4a4b4c33d4445463714f51523a56566673d95e5f6040d68696a44162636447447494a4a84445464dc5c5d5d510696a6b544616363578606262fff606262;00060626209c6365650cf474849137686a6a3d9696a6940d5b5b5b4740c0d1477e060b1b7e644474b8190b0b0c8b5585331a87625633aef332f27b8b344b60d5d323e46e946e716eec8464747efc3f403ff30686969fff62635f;00061635e0b26d6d6c0ed2d2f331294649531641d222f1db2833442511929346b91d2b386f4151c2276b46494ab21454945b5c303438b97060911bd3121620cc0090e15d37434848e243f4242e9b1d1f1fed6454747fff3c3f41;0003c3e412c83a3d3e30430313233f1e201e37a2527246f42224257301e202276b24262881d252629fff131a2c;000131a2cfff0e1c39;0000e1c3a0e60f1c391581d263b1b80f1c39d610f1324e2113182ae930f1223fff0f1121;0003d40403113d403f3ba3336364623c3f3e57a3c3f3e693292a26af52b2920b2d2f2d27b65262521b9d3a3a38bd5676768c0d5e5f60fff606262;00060626219f6162631d35d5e5f20645474730a494b4c33d4445463714d4e4f3a56465663d95d5f5f40d5d5f5f4746668684a858595a4dc4142435104b4c4d5446365665ab5d5f5ffff5e6060;0005f606009c6264641033739381d365686933d65686840d0e111974a0508167b26064617e66c6e6b84d241f1d8815a503c9ec645328a872d312bb23344860e9437424eec8393a3eefc0c0a0df3059595cf6369696afff46494b;0003d44460b2464b4f0ed30363c1290006121643846583041926376f41e293673012192576b3238427a6404549b213f4243b97060912bd3131620cc00e1019cfb3a3d42e243e4141e6037393ae9b1a1d1ded6444546fff3b3e3e;0003c3e3f304383c3d33f21232637a2023256f42224267301e1f227a626282bfff131a2c;000131a2cfff0e1b39;0000e1b380d3111c37120232a3d15a252b3d1e10e1c38fff0f1121;0003b3e3e31c3c3e3f3c73436374723a3d3d5c73c3f3f6aa2a2a25ae32a2920b1c2e2c26b55262521b8e3c3c39bc6656566bff5b5d5efff5e6061;0005e60611d36062622064b4c4d23a46474830a48494b33d4244453714b4d4d3a56263643d95c5e5e4745a5c5d4dc6365665104d4e4f5443e3f405ab6466676135c5d5efff5d5f5f;0005d5f5e10360626219f2022252a23d3f453a5080c1a4411519266e20c111877e6262637e655575781966676a84d25262c8811517158b5373b2b9505b4c28a202d3534abb2e4667e2c324557f3016202af63263440fff283a4a;000283d4e0ed28364412916253619f33455a2c82e41523b61a25386f41e283776b1219237a632383f7e241454890b3f4343b21202227b5c111419cc00e1118cfb33363bd373d4143e60383a3be9b181b1ced6414343fff3a3d3e;0003b3d3e30437393b33f32353737a1e21243f124262476b1f20247a627292dfff141b2c;000131a2cfff0e1b38;0000e1b380c1101b3710e242a3c16f252b3d196232a3c1e30f1b37fff0e1121;0003b3d3e2f83a3d3e36e3335364583a3c3d5b63b3e3e6db262824af82d2b26b32252420b6d3d3d3bba8636464be2595b5cfff5c5e5f;0005c5e5f19f5a5b5d1d360616223a41434426e48494a30a46484a33d404143371494a4c3a56062623d95a5c5c4dc595b5c5106061635445b5d5e5784344465ab3f40415df585a5b6136163646475a5b5dfff5b5d5d;0005b5d5d16b61636323a3233375440c101d6471519217165d5e617e657575881960626784d414750881151f2b8b531404c8e923323c91d2d3031a20304556e2c2b4155efc344a58f302b3e4df63162535fcb354759fff304458;0002b405612934485d19f1c2e441db32445933f2e425442c1c273a7301d29367a611172181d4042478cf4042429461a1c22ae521222bb5c0e111ac85262931cfb15191dd723f4243e60383b3ce9b16181aed63f4142fff3a3d3d;0003a3c3d33f36393b3b61f20213f124252373021232676b1d1e227a625272b7e226282cfff141a2c;000141a2cfff0d1a37;0000d1a370b00d1a3611124293c186242a3c1e80e1a36fff0d1021;000393c3d296393b3c34b3133343c4373a3b5a53b3d425e23a3c406d2252824ad22c2b25b0e252420b4b3e3e3db87626263bc358595afff5a5c5d;0005a5c5d1d35c5e5f20657585a23a42444530a46474a33d404143371484a4b3a55e5f613d9585b5a510585a5b5786263655ab5052535df37393a6134547496476163646af585a5bfff595b5b;000595b5b16b56585926e6262643d95d5d5d510393a43544393b4167b5b5c5f6af5e5e6174a54565781958585884d5b62658811c28338b52b3c518e933476191d2e4258a542c4050efc2a3d4ff63344455fcb162636fff304150;0002f415216435465a19f18293d2163245583f12e41534de1c273776b1e29377e2151a2481d393c438cf41434394612141a981282a2fcc01d2025d37111419d72333638dae3e4141e60383a3be9b16191aed63e4041fff383b3c;000383b3c33f32353737a35383b3b62123243f121222073022232776b1e1f237e227282dfff141b2c;000141a2c5df0c1630fff0d1a35;0000d1a360c50e1a3511420273a16223293b1ec0d1a36fff0d1021;000383b3c26c383a3c2e931333436537393b5d13a3e3e6c9262825aaa2b2a24ae8242320b645f6062ba257575afff595a5c;000595a5c2065a5b5d23a46474926e42434530a44454833d3e404237147484a3a55c5d5f3d95759595785557595df6264666132f313464728292d67b5355576af6062636e256585a716565759fff57595a;00057595a2d65555565445c5d5d67b55555781955555384d5c6060881414b528b51926378e92e3f53950283f4ef632b3d50f97324455fcb253848fff112333;0002e4452164303f501db1b2c3c2162e40524682e40525901826367a61e273881d181c298593f404a90b3e3f419461d202598117191fcfb323539d721e2023dae343638e243c3e40e60353839e9b16191bed63e4042fff373a3b;000373a3b37a3235393b62c2e303f11f211f7a62021257e226282dfff141a2b;000141a2bfff0d1935;0000d19350db0e19341661d25381c90e1934fff0d1020;000373a3b20036393b2803134355c03b3c3e700262723a7f2b2924abf242321b3f5e5e60b7f565759fff56585a;00056585a1d35456582065a5b5d26e3e404230a43454733d3d3e413714546483a55a5b5c3d95557585ab5354575df5d5f6261345474a6471e202367b3133346af3b3c3e6e2595b5d74a545557fff565658;00056565884d515458881575c628e91c283291d2d4354984293d51f97283b4dfcb304455fff1e3142;00017293a03b3043541643042551db1425382163043575552b3c506421722317e21e263881d1217268943c3f42946393b409bd27292eae53b3c3ed373d3d3fd72393b3ddae212326e243c3e41e9b1f2124ed63b3d40fff363939;0003539393b63033343f126282642c2123227a62124277e226282cfff141a2b;000141a2b5100c152efff0d1834;0000d1834155121b34fff0d1020;00037393b15036393a1d6313334582393c3d60833373868e262725a3a292823a7d232320b045c5d5fb47535557fff555658;0005556581d353555720657585b23a52545626e3d3e4130a41434633d3b3d403714345473a5585a5b5ab5253575df57595d6134b4d5064722242767b46484a6af3133356e22c2e30716494a4d74a5c5d5f7b2535456fff545456;0005454568815052568b5575b5f8e93d434991d1525319502a3c4a984304051b572a3c4ffff2e3d51;0000e192d03b323f520b222374f16424334519f1922322162331425902b3d516072b3a4c6b91723357e21d283581d161d288591f252b8943c41438cf3438359bd3a3c3fd72393a39dae363838de9232524e60393b3afff363635;0003537353f130312f42c2b2c2bfff141a2a;000141a2a4dc0c152cfff0d1832;0000d1833fff0c1020;0003537390d8303234555363b3c62d2728266742626249d2282622a1a22221faaa5b5b5daf2515356fff535557;0005355571d351535523a55575926e40424533d3c3e403714143453a555575a5ab5051555df55575a6135152566471f202367b3e3f416e23c3d3f7162a2b2e74a37383a77e5355577b25557597e6505254fff525355;0005253558b54f51528e9575a5c91d3f484f9501c27309b82f3e4ff97283a4dfcb314153fff273445;00001081603b2c3441077343d480b23038411293b40471db55565c21647494f2511a1a2228d3d41492c83c474f3b627334167e2a3a4c7301923357e21e263381d191f2a85922272e8943b3e448cf34373b981343636fff373632;000373632fff141a2a;000141a2a40d0d152bfff0d1732;0000d1732fff0c0f20;000333638414363b3d5f625262191927252196922211fa095a5b5da5a505255fff525356;00052535620650525423a54565826e4446482a23c3d4130a3e404433d3b3c3f3714042443a55456583d95052545ab4e50546135354586471f202467b3d3f417163d3f4174a31323577e2e2f327b246484b7e6525457fff515254;0005152548e94c4e5091d5357599504e5459984232d379ec2b3d4ff6326394cf972b3d4efcb21303efff242e39;000353a4003b2e32350774b50520b251555519f4b4b4c1db4a4c4d21652545728d2b2f342c84f5557304484d5037a494d5255532393f5cc1f252b607262d336f42d3136730292a2f81d262728894373938fff3a3831;0003a3732fff141a2a;00014192a5100c142bfff0c1731;0000c1731fff0c0f21"

-- Roblox chỉ giữ được số gradient khác nhau có hạn, vượt quá thì khung hiện màu trắng.
-- Giữ độ nét gốc (hàng 2px) ở chỗ nhiều chi tiết, gộp các hàng gần giống nhau ở chỗ phẳng.
-- WALL_MERGE: mỗi cột một chuỗi, mỗi ký tự (hệ 36) là số hàng dùng chung một dải.
local WALL_MERGE = "111111313192253312115431211111111111111111111111111111111111111111111111111111111111111111111111111111111111131112222111115413111111112111231233312111;81111111111121111111111111111111111111111111111111113111111132432532333311133313222333353332211211111111111111111111111111111111111111111111112;4111111111111111111111111111111111113221111111111111111111111111111111111111111111111111113111111111111111113111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111;12333133111111111111111111111111111123323232111111111111111111111111111111111111111111211321111111111111111111111111118a1111121111111111111111111111111111111111111111;5a413333112111313211321111111111111111111111111111232333396332223313533231335233331321214111453;76a385977577262b111611b15324c55a5857a4;112235247152231332311352452335457416231511124185114544533434633322111"

local function drawWall(parent)
	local canvas = create("Frame", {
		Size = UDim2.fromOffset(WINDOW_WIDTH, WINDOW_HEIGHT),
		Position = UDim2.fromOffset(BEZEL, BEZEL),
		BackgroundTransparency = 1,
		ZIndex = 0,
		Parent = parent,
	})

	local strips = string.split(WALL_DATA, ";")
	local segments = #WALL_CUTS - 1
	local height = WINDOW_HEIGHT / WALL_ROWS

	-- thu đầu dải ở 4 góc cho bo tròn
	local function insetAt(row)
		local y = (row + 0.5) * height
		local d = math.max(WALL_RADIUS - y, y - (WINDOW_HEIGHT - WALL_RADIUS), 0)
		return math.ceil(WALL_RADIUS - math.sqrt(math.max(WALL_RADIUS ^ 2 - d ^ 2, 0)))
	end

	for column, sizes in ipairs(string.split(WALL_MERGE, ";")) do
		local row = 0
		for code in string.gmatch(sizes, ".") do
			local count = tonumber(code, 36)
			local inset = math.max(insetAt(row), insetAt(row + count - 1))
			local left = math.max(WALL_CUTS[column], inset)
			local right = math.min(WALL_CUTS[column + 1], WINDOW_WIDTH - inset)
			local strip = strips[(row + (count - 1) // 2) * segments + column]

			local points = {}
			for at, r, g, b in string.gmatch(strip, "(%x%x%x)(%x%x)(%x%x)(%x%x)") do
				local color = Color3.fromRGB(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16))
				table.insert(points, ColorSequenceKeypoint.new(tonumber(at, 16) / 4095, color))
			end
			local frame = create("Frame", {
				Position = UDim2.fromOffset(left, row * height),
				Size = UDim2.fromOffset(right - left + 0.5, count * height + 0.5),
				BackgroundColor3 = Color3.new(1, 1, 1),
				ZIndex = 0,
				Parent = canvas,
			})
			create("UIGradient", { Color = ColorSequence.new(points), Parent = frame })
			row += count
		end
	end
end

---Một vòng sóng nước lan ra rồi tan.
local function ripple(parent, position, from, to, delayTime, duration, alpha, thickness, color)
	task.delay(delayTime, function()
		if not parent.Parent then
			return
		end

		local ring = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = position,
			Size = UDim2.fromOffset(from.X, from.Y),
			BackgroundColor3 = color,
			BackgroundTransparency = 0.92,
			ZIndex = 1,
			Parent = parent,
		})
		addCorner(ring)
		local edge = addStroke(ring, color)
		edge.Thickness = thickness
		edge.Transparency = alpha

		local grow = tweenService:Create(ring, TweenInfo.new(duration, Enum.EasingStyle.Sine), {
			Size = UDim2.fromOffset(to.X, to.Y),
			BackgroundTransparency = 1,
		})
		tweenService
			:Create(edge, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Transparency = 1,
				Thickness = 0.5,
			})
			:Play()
		grow.Completed:Connect(function()
			ring:Destroy()
		end)
		grow:Play()
	end)
end

---Lớp chứa sóng, cắt đúng theo góc bo của khung cha.
local function waterLayer(parent, radius, z)
	local layer = create("CanvasGroup", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = z,
		Parent = parent,
	})
	addCorner(layer, radius)
	return layer
end

---Viên trạng thái trên đầu màn hình: logo, tên hub, việc đang làm
function Menu:buildIsland()
	-- điểm neo: kéo thì dời điểm này, viên nước dao động quanh nó
	local anchor = create("Frame", {
		Position = UDim2.new(0.5, 0, 0, 30),
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 1,
		ZIndex = 20,
		Parent = self.screenGui,
	})
	local island = createText("TextButton", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(52, 52),
		BackgroundColor3 = Color3.fromRGB(8, 8, 11),
		BackgroundTransparency = 0.04,
		Text = "",
		AutoButtonColor = false,
		ClipsDescendants = true,
		ZIndex = 2,
		Parent = anchor,
	})
	addCorner(island)
	local rim = addStroke(island, GLASS_COLOR)
	rim.Transparency = 0.85

	local content = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(236, 52),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = island,
	})
	local water = waterLayer(island, UDim.new(1, 0), 3)

	makeLogo({
		Position = UDim2.fromOffset(11, 11),
		Size = UDim2.fromOffset(30, 30),
		ZIndex = 21,
		Parent = content,
	})
	createText("TextLabel", {
		Position = UDim2.fromOffset(52, 8),
		Size = UDim2.fromOffset(170, 18),
		Font = Enum.Font.GothamBold,
		Text = HEADLINE,
		TextSize = 15,
		TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 21,
		Parent = content,
	})
	createText("TextLabel", {
		Position = UDim2.fromOffset(52, 28),
		Size = UDim2.fromOffset(14, 16),
		Text = "▷",
		TextColor3 = Color3.fromRGB(94, 224, 170),
		ZIndex = 21,
		Parent = content,
	})
	local clip = create("Frame", {
		Position = UDim2.fromOffset(70, 28),
		Size = UDim2.fromOffset(152, 16),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 21,
		Parent = content,
	})
	self.islandStatus = createText("TextLabel", {
		Size = UDim2.fromOffset(152, 16),
		Text = "",
		TextSize = 12,
		TextColor3 = Color3.fromRGB(170, 176, 190),
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 21,
		Parent = clip,
	})

	-- lò xo: rộng, cao, lệch ngang, lệch dọc (rộng 52 -> 236 là hiệu ứng mở đầu)
	local function spring(value, target, stiffness, damping)
		return { value = value, target = target, speed = 0, stiffness = stiffness, damping = damping }
	end
	self.island, self.islandContent = island, content
	self.springs = {
		width = spring(52, 236, 220, 14),
		height = spring(52, 52, 320, 10),
		x = spring(0, 0, 260, 11),
		y = spring(0, 0, 260, 11),
	}

	-- chạm xuống: mặt nước bị ấn, sóng lan ra 4 phía
	self:connect(island.InputBegan, function(input)
		local inputType = input.UserInputType
		if inputType ~= Enum.UserInputType.MouseButton1 and inputType ~= Enum.UserInputType.Touch then
			return
		end

		local corner, size = island.AbsolutePosition, island.AbsoluteSize
		local x = math.clamp(input.Position.X - corner.X, 0, size.X)
		local y = math.clamp(input.Position.Y - corner.Y, 0, size.Y)

		local springs = self.springs
		springs.width.speed += 200
		springs.height.speed -= 100
		springs.x.speed -= (x / size.X - 0.5) * 100
		springs.y.speed -= (y / size.Y - 0.5) * 100
		rim.Transparency = 0.25
		tweenService:Create(rim, TweenInfo.new(0.6), { Transparency = 0.85 }):Play()

		for wave = 0, 2 do
			-- sóng trong, tâm ở đúng chỗ ngón tay
			ripple(water, UDim2.fromOffset(x, y), Vector2.new(6, 6), Vector2.new(size.X * 0.7, size.X * 0.7),
				wave * 0.11, 0.75, 0.35 + wave * 0.18, 2, Color3.fromRGB(170, 215, 255))
			-- sóng ngoài, toả đều trên dưới trái phải
			ripple(anchor, UDim2.fromOffset(0, 0), size, size + Vector2.new(36 - wave * 8, 24 - wave * 5),
				wave * 0.09, 0.55, 0.4 + wave * 0.2, 1.6 - wave * 0.3, BLUE_COLOR)
		end
	end)

	-- chạm để mở / đóng hub, kéo để dời chỗ
	self:bindMove(island, anchor)
	self:connect(island.Activated, function()
		if not self.moved then
			self.root.Visible = not self.root.Visible
		end
	end)
end

---Lò xo của viên nước + chữ trạng thái dài thì chạy ngang
function Menu:updateIsland(deltaTime)
	local springs = self.springs
	local step = math.min(deltaTime, 1 / 20) / 4
	for _ = 1, 4 do
		for _, s in pairs(springs) do
			s.speed += ((s.target - s.value) * s.stiffness - s.speed * s.damping) * step
			s.value += s.speed * step
		end
	end
	local width = springs.width.value
	self.island.Size = UDim2.fromOffset(math.max(width, 44), math.max(springs.height.value, 40))
	self.island.Position = UDim2.fromOffset(springs.x.value, springs.y.value)
	self.islandContent.Position = UDim2.new(0, math.max((width - 236) / 2, 0), 0.5, 0)

	local label = self.islandStatus
	local text = doingJob and (doingJob .. " · " .. doing) or doing
	if label.Text ~= text then
		label.Text = text
		self.islandSince = os.clock()
	end
	local textWidth = label.TextBounds.X + 4
	label.Size = UDim2.fromOffset(math.max(textWidth, 152), 16)
	local overflow = math.max(textWidth - 152, 0)
	local offset = 0
	if overflow > 0 then
		local cycle = overflow / 30 + 2
		offset = math.clamp(((os.clock() - self.islandSince) % cycle - 1) * 30, 0, overflow)
	end
	label.Position = UDim2.fromOffset(-offset, 0)
end

---Gán ảnh và chờ xem Roblox có tải được không
local function tryImage(picture, image)
	picture.Image = image
	local loaded = false
	pcall(function()
		game:GetService("ContentProvider"):PreloadAsync({ picture }, function(_, status)
			loaded = status == Enum.AssetFetchStatus.Success
		end)
	end)
	return loaded
end

---Lớp tối mờ dần để chữ dễ đọc trên ảnh
local function addShade(parent, rotation, from)
	local shade = create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = BACKGROUND_COLOR,
		ZIndex = 0,
		Parent = parent,
	})
	addCorner(shade, UDim.new(0, 36))
	create("UIGradient", {
		Rotation = rotation,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(from, 1),
			NumberSequenceKeypoint.new(1, 0.2),
		}),
		Parent = shade,
	})
end

---Ảnh từ asset; không tải được thì dùng hình vẽ sẵn
local function loadPicture(root)
	local picture = create("ImageLabel", {
		Position = UDim2.fromOffset(BEZEL, BEZEL),
		Size = UDim2.fromOffset(WINDOW_WIDTH, WINDOW_HEIGHT),
		BackgroundColor3 = BACKGROUND_COLOR,
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 0,
		Parent = root,
	})
	addCorner(picture, UDim.new(0, 36))

	local loaded = tryImage(picture, IMAGE_ID)
	if not loaded then
		-- ID có thể là Decal: lấy ID ảnh nằm bên trong
		local ok, objects = pcall(function()
			return game:GetObjects(IMAGE_ID)
		end)
		if ok and objects[1] and objects[1]:IsA("Decal") then
			loaded = tryImage(picture, objects[1].Texture)
		end
	end

	if not root.Parent then
		return
	end
	if loaded then
		addShade(picture, 0, 0.45)
		addShade(picture, 90, 0.6)
	else
		warn("Không tải được ảnh " .. IMAGE_ID .. ", dùng hình vẽ sẵn")
		picture:Destroy()
		drawWall(root)
	end
end

---Build the picture, marquee and glass panel.
function Menu:buildBackground()
	self.window.BackgroundTransparency = 1
	-- đặt ngoài CanvasGroup để ảnh không bị mờ
	if IMAGE_ID == "" then
		drawWall(self.root)
	else
		task.spawn(loadPicture, self.root)
	end

	self.marquee = createText("TextLabel", {
		Font = Enum.Font.GothamBlack,
		TextSize = MARQUEE_SIZE,
		TextTransparency = 0.82,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 2,
		Parent = self.window,
	})
end

---Build the titles and link buttons.
function Menu:buildInfo()
	local labels = {
		{ text = TITLE, x = 56, y = 20, size = 15 },
		{ text = HEADLINE, y = 300, size = 28 },
		{ text = SUBTITLE, y = 332, size = 12, color = MUTED_COLOR },
	}

	for _, info in ipairs(labels) do
		createText("TextLabel", {
			Size = UDim2.fromOffset(320, info.size + 6),
			Position = UDim2.fromOffset(info.x or 24, info.y),
			Font = Enum.Font.GothamBold,
			Text = info.text,
			TextSize = info.size,
			TextColor3 = info.color,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 4,
			Parent = self.window,
		})
	end

end

---Build a single wheel item.
function Menu:createItem(index, name)
	local item = { name = name, width = 170 }

	item.pill = createText("TextButton", {
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 6,
		Parent = self.window,
	})
	addCorner(item.pill)
	item.stroke = addGlass(item.pill, 0.88)

	item.icon = createText("TextLabel", {
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.fromOffset(36, 36),
		Position = UDim2.new(0, 5, 0.5, 0),
		BackgroundTransparency = 0,
		Font = Enum.Font.GothamBold,
		Text = name:sub(1, 1),
		Parent = item.pill,
	})
	addCorner(item.icon)

	item.title = createText("TextLabel", {
		Size = UDim2.fromOffset(115, 16),
		Font = Enum.Font.GothamBold,
		Text = name,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = item.pill,
	})

	item.status = createText("TextLabel", {
		Size = UDim2.fromOffset(130, 14),
		Position = UDim2.fromOffset(50, 26),
		Text = "Chạm lần nữa để mở",
		TextSize = 11,
		TextColor3 = MUTED_COLOR,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = item.pill,
	})

	self:bindWheel(item.pill)
	self:connect(item.pill.Activated, function()
		if self.dragged then
			return
		end

		if self.selected ~= index then
			return self:select(index)
		end

		self:openPanel(index)
	end)

	return item
end

---Build the arc, ticks and items.
function Menu:buildWheel()
	for index = 1, TICK_COUNT do
		self.ticks[index] = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(9, 1),
			BackgroundColor3 = MUTED_COLOR,
			BackgroundTransparency = 0.45,
			ZIndex = 4,
			Parent = self.window,
		})
	end

	self.dot = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(8, 8),
		Position = UDim2.fromOffset(ARC_X - 10, WHEEL_Y),
		BackgroundColor3 = ACCENT_COLOR,
		ZIndex = 5,
		Parent = self.window,
	})
	addCorner(self.dot)

	local dragArea = create("TextButton", {
		Size = PANEL_SIZE,
		Position = PANEL_POSITION,
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 5,
		Parent = self.window,
	})
	self:bindWheel(dragArea)

	for index, name in ipairs(ITEM_NAMES) do
		self.items[index] = self:createItem(index, name)
	end
end

---Build the drag handle, search and window buttons.
function Menu:buildHeader()
	local handle = create("TextButton", {
		Size = UDim2.fromOffset(372, WINDOW_HEIGHT),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 3,
		Parent = self.window,
	})
	self:bindMove(handle, self.root)

	-- Second handle for the empty strip above the wheel.
	local topHandle = create("TextButton", {
		Size = UDim2.fromOffset(180, 56),
		Position = UDim2.fromOffset(372, 0),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 7,
		Parent = self.window,
	})
	self:bindMove(topHandle, self.root)

	makeLogo({
		Size = UDim2.fromOffset(30, 30),
		Position = UDim2.fromOffset(20, 16),
		ZIndex = 4,
		Parent = self.window,
	})

	local searchBox = createText("TextBox", {
		Size = UDim2.fromOffset(160, 32),
		Position = UDim2.fromOffset(390, 14),
		PlaceholderText = "Tìm...",
		Text = "",
		ClearTextOnFocus = false,
		Visible = false,
		ZIndex = 8,
		Parent = self.window,
	})
	addCorner(searchBox)
	addGlass(searchBox, 0.82)

	self:connect(searchBox:GetPropertyChangedSignal("Text"), function()
		local query = searchBox.Text:lower()
		if query == "" then
			return
		end

		for index, item in ipairs(self.items) do
			if item.name:lower():find(query, 1, true) then
				return self:select(index)
			end
		end
	end)

	local searchButton = self:createCircleButton("", 558, function()
		searchBox.Visible = not searchBox.Visible
	end)

	local lens = create("Frame", {
		Size = UDim2.fromOffset(10, 10),
		Position = UDim2.fromOffset(9, 9),
		BackgroundTransparency = 1,
		ZIndex = 9,
		Parent = searchButton,
	})
	addCorner(lens)
	addStroke(lens, TEXT_COLOR).Thickness = 1.5

	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(7, 2),
		Position = UDim2.fromOffset(20, 20),
		Rotation = 45,
		BackgroundColor3 = TEXT_COLOR,
		ZIndex = 9,
		Parent = searchButton,
	})

	self:createCircleButton("–", 596, function()
		self.root.Visible = false
	end)

	self:createCircleButton("×", 634, function()
		self:destroy()
	end)
end

---Select an item and refresh the marquee.
---@param index number
function Menu:select(index)
	index = math.clamp(index, 1, #self.items)

	if index == self.selected then
		return
	end

	self.selected = index

	local unit = self.items[index].name:upper() .. "   ·   "
	local bounds = textService:GetTextSize(unit, MARQUEE_SIZE, Enum.Font.GothamBlack, Vector2.new(10000, 100))

	self.marqueeWidth = bounds.X
	self.marquee.Text = unit:rep(MARQUEE_REPEAT)
	self.marquee.Size = UDim2.fromOffset(bounds.X * MARQUEE_REPEAT, 60)
end

---Return the horizontal curve offset for a height on the arc.
local function arcOffset(dy)
	return ARC_RADIUS - math.sqrt(ARC_RADIUS ^ 2 - dy ^ 2)
end

---Return the text color of an item.
---@return Color3
local function textColor(index, weight)
	if RGB_TEXT then
		return Color3.fromHSV((os.clock() * RGB_SPEED + index * 0.13) % 1, 0.55, 1)
	end

	return BLUE_COLOR:Lerp(ACCENT_COLOR, weight)
end

---Animate the wheel every frame.
---@param deltaTime number
function Menu:update(deltaTime)
	self:updateIsland(deltaTime)
	local camera = workspaceService.CurrentCamera
	local viewport = camera.ViewportSize

	-- Keep the window inside small phone screens.
	self.scale.Scale = math.min(1, viewport.X * 0.92 / (WINDOW_WIDTH + BEZEL * 2), viewport.Y * 0.76 / (WINDOW_HEIGHT + BEZEL * 2))
		* self.openValue.Value

	self.scroll += (self.selected - self.scroll) * (1 - math.exp(-12 * deltaTime))
	self.marqueeOffset = (self.marqueeOffset + 30 * deltaTime) % self.marqueeWidth
	self.marquee.Position = UDim2.fromOffset(-self.marqueeOffset, 56)

	local shift = (self.scroll * ITEM_SPACING) % TICK_SPACING

	for index, tick in ipairs(self.ticks) do
		local dy = (index - math.ceil(TICK_COUNT / 2)) * TICK_SPACING - shift
		tick.Position = UDim2.fromOffset(ARC_X + arcOffset(dy) - 4, WHEEL_Y + dy)
		tick.Rotation = -math.deg(math.asin(dy / ARC_RADIUS))
	end

	for index, item in ipairs(self.items) do
		local offset = index - self.scroll
		local dy = offset * ITEM_SPACING

		item.pill.Visible = math.abs(dy) < 150
		if not item.pill.Visible then
			continue
		end

		local weight = math.clamp(1 - math.abs(offset), 0, 1)
		local fade = math.clamp(math.abs(offset) * 0.32 - 0.15, 0, 0.85)

		-- Stretch the selected drop while it is moving.
		local stretch = math.min(math.abs(self.selected - self.scroll), 1) * weight

		item.pill.Position = UDim2.fromOffset(ITEM_X + arcOffset(dy), WHEEL_Y + dy)
		item.pill.Size = UDim2.fromOffset(
			130 + (item.width - 130) * weight - 18 * stretch,
			46 + 6 * weight + 16 * stretch
		)
		item.pill.BackgroundColor3 = GLASS_COLOR:Lerp(BLUE_COLOR, weight)
		item.pill.BackgroundTransparency = math.min(1, 0.9 + 0.1 * fade - 0.22 * weight)
		item.stroke.Transparency = math.clamp(fade - 0.1 * weight, 0, 1)

		item.icon.BackgroundColor3 = GLASS_COLOR:Lerp(ACCENT_COLOR, weight)
		item.icon.BackgroundTransparency = (0.85 + 0.15 * fade) * (1 - weight)
		item.icon.TextTransparency = fade

		item.title.Position = UDim2.new(0, 50, 0.5, -8 - 8 * weight)
		item.title.TextTransparency = fade

		local color = textColor(index, weight)
		item.title.TextColor3 = color
		item.status.TextColor3 = color:Lerp(TEXT_COLOR, 0.5)
		item.icon.TextColor3 = color:Lerp(BACKGROUND_COLOR, weight)

		if weight > 0.5 then
			item.icon.BackgroundColor3 = color
			self.marquee.TextColor3 = color
			self.dot.BackgroundColor3 = color
		end
		item.status.TextTransparency = 1 - weight
	end

	self:refreshPanel()
end

-- ================= Bảng chức năng kính lỏng =================
function Menu:buildPanel()
	local panel = createText("TextButton", {
		Size = UDim2.fromOffset(648, 346),
		Position = UDim2.fromOffset(16, 58),
		Text = "",
		AutoButtonColor = false,
		Visible = false,
		ZIndex = 20,
		Parent = self.window,
	})
	addCorner(panel, UDim.new(0, 26))
	local stroke = addGlass(panel, 0.1)
	stroke.Thickness = 1.5
	panel.BackgroundColor3 = BACKGROUND_COLOR:Lerp(BLUE_COLOR, 0.16)
	local spin = TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1)
	tweenService:Create(stroke:FindFirstChildOfClass("UIGradient"), spin, { Rotation = 415 }):Play()

	local sheen = create("Frame", {
		Size = UDim2.new(1, 0, 0.45, 0),
		BackgroundColor3 = GLASS_COLOR,
		Parent = panel,
	})
	addCorner(sheen, UDim.new(0, 26))
	create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.86, 1), Parent = sheen })

	-- Kéo thanh tiêu đề của bảng để di chuyển menu.
	self.panelHandle = createText("TextButton", {
		Size = UDim2.new(1, -60, 0, 48),
		Text = "",
		ZIndex = 2,
		Parent = panel,
	})
	self:bindMove(self.panelHandle, self.root)

	self.panelTitle = createText("TextLabel", {
		Size = UDim2.new(1, -90, 0, 24),
		Position = UDim2.fromOffset(20, 14),
		Font = Enum.Font.GothamBold,
		TextSize = 20,
		Text = "",
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Parent = panel,
	})

	local close = createText("TextButton", {
		Size = UDim2.fromOffset(32, 32),
		Position = UDim2.new(1, -46, 0, 10),
		Text = "×",
		TextSize = 20,
		ZIndex = 4,
		Parent = panel,
	})
	addCorner(close)
	addGlass(close, 0.84)
	self:connect(close.Activated, function()
		panel.Visible = false
		self.openIndex, self.statusLabel = nil, nil
	end)

	self.list = create("ScrollingFrame", {
		Size = UDim2.new(1, -32, 1, -88),
		Position = UDim2.fromOffset(16, 52),
		BackgroundTransparency = 1,
		ScrollBarThickness = 3,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ZIndex = 3,
		Parent = panel,
	})
	create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = self.list })
	create("UIPadding", {
		PaddingTop = UDim.new(0, 2),
		PaddingBottom = UDim.new(0, 2),
		PaddingLeft = UDim.new(0, 2),
		PaddingRight = UDim.new(0, 8),
		Parent = self.list,
	})

	self.panel = panel
end

function Menu:row(text, detail)
	self.order = self.order + 1
	local row = createText("TextButton", {
		Size = UDim2.new(1, 0, 0, 38),
		Text = "",
		AutoButtonColor = false,
		LayoutOrder = self.order,
		Parent = self.list,
	})
	addCorner(row, UDim.new(0, 14))
	addGlass(row, 0.9)
	createText("TextLabel", {
		Size = UDim2.new(0.62, -14, 1, 0),
		Position = UDim2.fromOffset(14, 0),
		Text = text,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = row,
	})
	local value = createText("TextLabel", {
		Size = UDim2.new(0.38, -62, 1, 0),
		Position = UDim2.fromScale(0.62, 0),
		Text = detail or "",
		TextColor3 = ACCENT_COLOR,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = row,
	})
	return row, value
end

function Menu:addToggle(key)
	local reason = missing(key)
	local row, value = self:row(LABELS[key], reason and ("Thiếu: " .. reason) or "")

	local track = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Size = UDim2.fromOffset(42, 22),
		Position = UDim2.new(1, -12, 0.5, 0),
		Parent = row,
	})
	addCorner(track)
	local knob = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.fromOffset(18, 18),
		Position = UDim2.new(0, 2, 0.5, 0),
		BackgroundColor3 = TEXT_COLOR,
		Parent = track,
	})
	addCorner(knob)

	local function paint()
		local on = config.toggles[key] == true
		track.BackgroundColor3 = on and ACCENT_COLOR or GLASS_COLOR
		track.BackgroundTransparency = on and 0 or 0.75
		tweenService:Create(knob, TweenInfo.new(0.15), { Position = UDim2.new(0, on and 22 or 2, 0.5, 0) }):Play()
	end

	row.Activated:Connect(function()
		local failed = setFeature(key, not config.toggles[key])
		value.Text = failed and ("Thiếu: " .. failed) or ""
		paint()
	end)
	paint()
end

function Menu:addButton(text, detail, callback)
	local row, value = self:row(text, detail)
	row.Activated:Connect(function()
		callback(value)
	end)
end

function Menu:addSelector(text, options, current, choose)
	self:addButton(text, tostring(current) .. "  ›", function()
		if #options == 0 then
			return
		end
		local index = table.find(options, current) or 0
		choose(options[index % #options + 1])
		self:openPanel(self.openIndex)
	end)
end

-- Một hàng gồm 4 nút Z X C V cho một loại vũ khí
function Menu:addKeys(weapon)
	local row = self:row("Skill " .. weapon, "")
	for index, key in ipairs(SKILL_KEYS) do
		local id = weapon .. "_" .. key
		local button = createText("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Size = UDim2.fromOffset(28, 26),
			Position = UDim2.new(1, -10 - (#SKILL_KEYS - index) * 32, 0.5, 0),
			Text = key,
			AutoButtonColor = false,
			Parent = row,
		})
		addCorner(button, UDim.new(0, 8))
		local function paint()
			local on = config.skills[id] and config.skillTaps[id]
			button.BackgroundColor3 = on and ACCENT_COLOR or GLASS_COLOR
			button.BackgroundTransparency = on and 0 or 0.75
		end
		button.Activated:Connect(function()
			if not config.skillTaps[id] then
				self:recordSkill(weapon, key)
				return
			end
			config.skills[id] = not config.skills[id] or nil
			paint()
		end)
		paint()
	end
end

function Menu:addText()
	self.order = self.order + 1
	return createText("TextLabel", {
		Size = UDim2.new(1, 0, 0, 18),
		AutomaticSize = Enum.AutomaticSize.Y,
		Text = "",
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		LayoutOrder = self.order,
		Parent = self.list,
	})
end

-- Ẩn menu, chờ người dùng chạm vào một vật trong game.
function Menu:pick(callback)
	if self.picking then
		return
	end

	self.root.Visible = false
	self.picking = userInputService.InputBegan:Connect(function(input, processed)
		local kind = input.UserInputType
		if processed or (kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch) then
			return
		end

		self.picking:Disconnect()
		self.picking = nil

		local ray = workspaceService.CurrentCamera:ScreenPointToRay(input.Position.X, input.Position.Y)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { localPlayer.Character }
		local result = workspaceService:Raycast(ray.Origin, ray.Direction * 2000, params)

		self.root.Visible = true
		if not (result and callback(result.Instance)) then
			self.notice = "Chưa chọn được, thử chạm lại đúng vật đó."
		end
		if self.openIndex then
			self:openPanel(self.openIndex)
		end
	end)
end

local function addBoss(object)
	local model = object:FindFirstAncestorOfClass("Model")
	while model and not model:FindFirstChildOfClass("Humanoid") do
		model = model:FindFirstAncestorOfClass("Model")
	end

	if model and not playersService:GetPlayerFromCharacter(model) then
		local position = model:GetPivot().Position
		config.bosses[model.Name] = { position.X, position.Y, position.Z }
		return true
	end
	return false
end

local function pickChest(object)
	local parent = object.Parent
	if parent ~= workspaceService and parent:IsA("Model") and #parent:GetDescendants() <= 30 then
		object = parent
	end
	if GENERIC_NAMES[object.Name] then
		return false
	end

	config.chestName, chestScan = object.Name, 0
	return true
end

local PAGES = {
	-- 1. Trạng Thái
	function(menu)
		menu.statusLabel = menu:addText()
	end,

	-- 2. Farm
	function(menu)
		menu:addToggle("autoFarm")
		menu:addToggle("farmAura")
		menu:addToggle("autoStat")
		menu:addSelector("Cộng stat vào", GAME.statNames, config.stat, function(value)
			config.stat = value
		end)
		menu:addToggle("infEnergy")
		menu:addToggle("infSoru")
		menu:addToggle("noCooldown")
		menu:addButton("Dò dữ liệu Soru / cooldown", Extra.note, function(label)
			label.Text = "Đang dò..."
			task.wait(0.1)
			local ok, result = pcall(Extra.probe)
			Extra.note = ok and result or "Lỗi dò"
			menu:reopen(ok and result or ("Lỗi dò: " .. tostring(result)))
		end)
	end,

	-- 3. Setting Farm
	function(menu)
		menu:addSelector("Delay đánh (giây)", { 0.15, 0.2, 0.3, 0.4, 0.5 }, config.attackDelay, function(value)
			config.attackDelay = value
		end)
		menu:addToggle("instantFarm")
		menu:addToggle("autoSkill")
		menu:addText().Text = "Bấm ô Z X C V để ghi chiêu, bấm lần nữa để tắt/bật"
		for _, weapon in ipairs(WEAPONS) do
			menu:addKeys(weapon)
		end
		menu:addSelector("Giãn cách skill (giây)", { 0.5, 1, 2, 3 }, config.skillDelay, function(value)
			config.skillDelay = value
		end)
		menu:addButton("Thử skill ngay", "", function()
			menu:testSkills()
		end)
		menu:addButton("Xoá chiêu đã ghi (ghi lại)", "", function()
			config.skills, config.skillTaps, tapMode = {}, {}, nil
			menu:reopen("Đã xoá")
		end)
		menu:addToggle("bypassTp")

		local quests = { "Auto" }
		for _, quest in ipairs(GAME.quests) do
			table.insert(quests, quest.name)
		end
		menu:addSelector("Nhiệm vụ / đảo (Auto = theo cấp)", quests, config.quest, function(value)
			config.quest = value
			activeQuest, questFails = nil, 0
		end)
		menu:addSelector("Vũ khí đánh", WEAPONS, config.weapon, function(value)
			config.weapon = value
		end)
		menu:addButton("Gán tool đang cầm cho " .. config.weapon, config.weaponTools[config.weapon] or "tự chọn", function(label)
			local character = localPlayer.Character
			local tool = character and character:FindFirstChildOfClass("Tool")
			if tool then
				config.weaponTools[config.weapon] = tool.Name
				label.Text = tool.Name
			else
				label.Text = "Cầm tool trước"
			end
		end)

		menu:addToggle("safeHp")
		menu:addSelector("Bay lên khi máu dưới (%)", { 20, 30, 40, 50 }, config.lowHp, function(value)
			config.lowHp = value
		end)
		menu:addSelector("Độ cao bay lên (Y)", { 50, 100, 200 }, config.safeHeight, function(value)
			config.safeHeight = value
		end)
	end,

	-- 4. Get Item
	function(menu)
		menu:addToggle("autoBoss")
		menu:addToggle("autoSaber")
		menu:addButton("Thêm boss (bấm rồi chạm vào boss)", "+", function()
			menu:pick(addBoss)
		end)

		local names = {}
		for name in pairs(bossList()) do
			table.insert(names, name)
		end
		table.sort(names)

		for _, name in ipairs(names) do
			local text = name
			for _, entry in ipairs(GAME.bosses) do
				if entry.name == name and entry.level then
					text = name .. " (cấp " .. entry.level .. ")"
				end
			end
			menu:addButton(text, config.bossOff[name] and "Bỏ qua" or "Đánh", function(label)
				config.bossOff[name] = not config.bossOff[name] or nil
				label.Text = config.bossOff[name] and "Bỏ qua" or "Đánh"
			end)
		end
	end,

	-- 5. Fruit + Chest
	function(menu)
		menu:addToggle("autoFruit")
		menu:addToggle("instantFruit")
		menu:addToggle("autoChest")
		menu:addToggle("instantChest")
		menu:addButton("Chọn chest (bấm rồi chạm vào chest)", chestName() or "tự động", function()
			menu:pick(pickChest)
		end)

		for _, item in ipairs({
			{ name = "roll", toggle = "autoRoll", field = "rollMinutes", options = { 10, 30, 60, 120 } },
			{ name = "shop", toggle = "autoShop", field = "shopMinutes", options = { 5, 10, 20, 30 } },
		}) do
			local title = item.name == "roll" and "roll" or "đổi quà"
			menu:addToggle(item.toggle)
			menu:addButton("Ghi lệnh " .. title, actionCalls(item.name) and "đã ghi" or "chưa ghi", function()
				menu:recordAction(item.name)
			end)
			menu:addSelector("Lặp " .. title .. " mỗi (phút)", item.options, config[item.field], function(value)
				config[item.field] = value
			end)
			menu:addButton("Thử " .. title .. " ngay", "", function(label)
				if not actionCalls(item.name) then
					label.Text = "Chưa ghi"
					return
				end
				runAction(item.name)
				label.Text = "Đã gửi"
			end)
		end
	end,

	-- 6. Config
	function(menu)
		menu:addToggle("autoWebhook")
		local hookRow = menu:row("Link webhook", "")
		local saved = "•••••• đã lưu"
		local box = createText("TextBox", {
			Size = UDim2.new(0.55, 0, 1, -10),
			Position = UDim2.new(0.45, -10, 0, 5),
			PlaceholderText = "Dán link vào đây",
			Text = Hook.valid(config.webhookUrl) and saved or "",
			Parent = hookRow,
		})
		box.FocusLost:Connect(function()
			local url = (box.Text:gsub("%s", ""))
			if Hook.valid(url) then
				config.webhookUrl = url
				box.Text = saveConfig() and saved or "Không lưu được file"
			else
				box.Text = url == saved:gsub("%s", "") and saved or "Link không đúng"
			end
		end)
		menu:addSelector("Gửi mỗi (phút)", { 2, 5, 10, 30 }, config.hookMinutes, function(value)
			config.hookMinutes = value
		end)
		menu:addButton("Gửi thử webhook", Hook.note, function(label)
			label.Text = "Đang gửi..."
			local ok, result = pcall(Hook.send)
			Hook.note = ok and result or tostring(result)
			label.Text = Hook.note
		end)
		menu:addSelector("Config đang dùng", profiles.names, profiles.current, loadConfig)
		menu:addButton("Save config", "", function(label)
			label.Text = saveConfig() and "Đã lưu" or "Không lưu được"
		end)
		menu:addButton("New config", "", function()
			menu.notice = newConfig() and ("Đã tạo " .. profiles.current) or "Không ghi được file."
			menu:openPanel(menu.openIndex)
		end)
	end,

	-- 7. Fix Lag
	function(menu)
		for _, name in ipairs(LAG_ORDER) do
			local text = "Fix lag " .. name
			if name == "Tắt" then
				text = "Tắt fix lag"
			elseif name == "Ultimate" then
				text = "Ultimate (ẩn hết block, map xám)"
			end
			menu:addButton(text, config.fixLag == name and "● đang dùng" or "", function()
				applyFixLag(name)
				menu:openPanel(menu.openIndex)
			end)
		end
	end,
}

function Menu:openPanel(index)
	self.openIndex, self.order, self.statusLabel = index, 0, nil
	for _, child in ipairs(self.list:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end

	self.panelTitle.Text = self.items[index].name
	if self.notice then
		self:addText().Text = self.notice
		self.notice = nil
	end

	PAGES[index](self)
	self.panel.Visible = true
end

function Menu:refreshPanel()
	if not self.openIndex then
		return
	end

	self.panelTitle.TextColor3 = textColor(self.openIndex, 1)
	if not self.statusLabel then
		return
	end

	local lines = {
		"Đang làm: " .. doing,
		"Vũ khí: " .. config.weapon .. " (" .. (config.weaponTools[config.weapon] or "tự chọn") .. ")",
		"Cấp: " .. tostring(GAME.getLevel() or "?"),
		"Nhiệm vụ: " .. tostring(readBoard() or "chưa có"),
		"Fix lag: " .. config.fixLag,
		"Skill: " .. skillNote,
		"Roll: " .. (actionNote.roll or "chưa chạy"),
		"Đổi quà: " .. (actionNote.shop or "chưa chạy"),
		"",
		"Đang bật:",
	}
	local count = 0
	for _, key in ipairs(LABEL_ORDER) do
		if config.toggles[key] then
			count = count + 1
			table.insert(lines, "• " .. LABELS[key])
		end
	end
	if count == 0 then
		table.insert(lines, "• chưa bật gì")
	end
	self.statusLabel.Text = table.concat(lines, "\n")
end

---Create a new menu.
function Menu.new()
	local self = setmetatable({}, Menu)
	self.connections = {}
	self.items = {}
	self.ticks = {}
	self.selected = 0
	self.scroll = 1
	self.marqueeOffset = 0
	self.marqueeWidth = 1
	self.dragged = false

	self.screenGui = create("ScreenGui", {
		Name = "PotentMenu",
		ResetOnSpawn = false,
		AutoLocalize = false,
		DisplayOrder = 100,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = playersService.LocalPlayer:WaitForChild("PlayerGui"),
	})

	self.root = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(WINDOW_WIDTH + BEZEL * 2, WINDOW_HEIGHT + BEZEL * 2),
		Position = UDim2.fromScale(0.5, 0.5),
		Parent = self.screenGui,
	})
	addCorner(self.root, UDim.new(0, 36 + BEZEL))
	self.scale = create("UIScale", { Parent = self.root })

	local rim = addGlass(self.root, 0.78)
	rim.Thickness = 2

	-- Spin the highlight around the rim.
	local info = TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1)
	tweenService:Create(rim:FindFirstChildOfClass("UIGradient"), info, { Rotation = 415 }):Play()

	self.window = create("CanvasGroup", {
		Size = UDim2.fromOffset(WINDOW_WIDTH, WINDOW_HEIGHT),
		Position = UDim2.fromOffset(BEZEL, BEZEL),
		BackgroundColor3 = BACKGROUND_COLOR,
		Parent = self.root,
	})
	addCorner(self.window, UDim.new(0, 36))
	addStroke(self.window, GLASS_COLOR).Transparency = 0.6

	self:buildBackground()
	self:buildInfo()
	self:buildWheel()
	self:buildHeader()
	self:buildPanel()
	self:buildIsland()
	self:select(1)
	self.openValue = create("NumberValue", { Value = 0.2, Parent = self.screenGui })
	tweenService:Create(self.openValue, TweenInfo.new(0.45, Enum.EasingStyle.Back), { Value = 1 }):Play()
	startAutomation(self)

	self:connect(runService.RenderStepped, function(deltaTime)
		self:update(deltaTime)
	end)

	self:connect(userInputService.InputBegan, function(input, processed)
		if processed or input.KeyCode ~= TOGGLE_KEY then
			return
		end

		self.screenGui.Enabled = not self.screenGui.Enabled
	end)

	return self
end

---Disconnect everything and remove the menu.
function Menu:destroy()
	stopAutomation(self)

	for _, connection in ipairs(self.connections) do
		connection:Disconnect()
	end

	table.clear(self.connections)
	self.screenGui:Destroy()
end

local function tween(object, duration, goal, style, direction)
	local info = TweenInfo.new(duration, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out)
	tweenService:Create(object, info, goal):Play()
end

---Intro "xé không gian": vết nứt đỏ -> khe nứt bung ra -> logo AX + Anxel Hub -> khép lại.
---Vẽ hoàn toàn bằng Frame trên sân khấu 1024x576, tự co theo màn hình.
function Menu.playRift(gui)
	local W, H = 1024, 576
	local CX, CY = W / 2, H / 2
	local RED = Color3.fromRGB(225, 24, 42)
	local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
	local rng = Random.new(7)

	local function seq(points)
		local keys = {}
		for i, p in ipairs(points) do
			keys[i] = NumberSequenceKeypoint.new(p[1], p[2])
		end
		return NumberSequence.new(keys)
	end
	-- Dùng chung vài dải gradient, Roblox giới hạn số gradient khác nhau.
	local SOFT = seq({ { 0, 1 }, { 0.5, 0 }, { 1, 1 } })
	local TIP = seq({ { 0, 1 }, { 0.45, 0.15 }, { 1, 0 } })
	local EDGE = seq({ { 0, 0.75 }, { 0.12, 0 }, { 0.88, 0 }, { 1, 0.75 } })
	local CORE = ColorSequence.new({
		ColorSequenceKeypoint.new(0, RED),
		ColorSequenceKeypoint.new(0.22, Color3.fromRGB(120, 4, 26)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 0, 14)),
		ColorSequenceKeypoint.new(0.78, Color3.fromRGB(120, 4, 26)),
		ColorSequenceKeypoint.new(1, RED),
	})

	local function box(parent, x, y, w, h, color, alpha, z, rot, round)
		local f = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(x, y),
			Size = UDim2.fromOffset(w, h),
			BackgroundColor3 = color,
			BackgroundTransparency = alpha or 0,
			Rotation = rot or 0,
			ZIndex = z or 1,
			Parent = parent,
		})
		if round then
			addCorner(f, UDim.new(round, 0))
		end
		return f
	end
	local function fade(frame, sequence, rot, color)
		create("UIGradient", { Transparency = sequence, Rotation = rot or 0, Color = color, Parent = frame })
	end
	local function line(parent, x1, y1, x2, y2, thick, color, alpha, z)
		local dx, dy = x2 - x1, y2 - y1
		return box(parent, (x1 + x2) / 2, (y1 + y2) / 2, math.sqrt(dx * dx + dy * dy) + 2, thick, color, alpha, z,
			math.deg(math.atan2(dy, dx)))
	end
	local function layer(z)
		local f = box(nil, CX, CY, W, H, BLACK, 1, z)
		return f
	end

	local back = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = BLACK, ZIndex = 50, Parent = gui })
	local stage = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(W, H),
		BackgroundTransparency = 1,
		ZIndex = 51,
		Parent = gui,
	})
	local fit = create("UIScale", { Parent = stage })

	-- 1. Khe nứt: từng cột, mép răng cưa động
	local rift = layer(1)
	rift.Parent = stage
	local COLS = 72
	local colW = W / COLS
	local columns = {}
	for i = 1, COLS do
		local x = (i - 0.5) * colW
		local glow = box(rift, x, CY, colW + 0.5, 0, RED, 0.82, 1)
		local core = box(rift, x, CY, colW + 0.8, 0, WHITE, 0, 2)
		fade(core, EDGE, 90, CORE)
		columns[i] = { x = x, glow = glow, core = core }
	end

	-- 2. Vệt lửa sáng lúc vừa bung
	local lava = {}
	for i = 1, 16 do
		local f = box(rift, rng:NextNumber(170, 860), CY + rng:NextNumber(-55, 55), rng:NextNumber(70, 190),
			rng:NextNumber(18, 52), i % 3 == 0 and Color3.fromRGB(255, 232, 196) or Color3.fromRGB(255, 52, 40), 1, 3,
			rng:NextNumber(-22, 22), 0.5)
		fade(f, SOFT)
		lava[i] = f
	end
	local embers = {}
	for i = 1, 28 do
		local size = rng:NextNumber(4, 15)
		local f = box(rift, 0, 0, size * 1.4, size, i % 3 == 0 and RED or Color3.fromRGB(255, 196, 24), 1, 4,
			rng:NextNumber(0, 90), 0.35)
		embers[i] = { f = f, x = rng:NextNumber(80, W - 80), y = rng:NextNumber(-70, 70), v = rng:NextNumber(-45, 45) }
	end

	-- 3. Vết nứt zigzag chạy từ giữa ra hai bên
	local crack = {}
	local crackLayer = layer(5)
	crackLayer.Parent = stage
	for _, side in ipairs({ -1, 1 }) do
		local px, py = CX + side * 40, CY
		for step = 1, 11 do
			local nx = CX + side * (40 + step * 36)
			local ny = step == 11 and CY or CY + (step % 2 == 0 and 1 or -1) * rng:NextNumber(8, 20 + step * 2.5)
			local parts = {
				line(crackLayer, px, py, nx, ny, 18, RED, 0.8, 1),
				line(crackLayer, px, py, nx, ny, 8, RED, 0.15, 2),
				line(crackLayer, px, py, nx, ny, 3, BLACK, 0, 3),
			}
			table.insert(crack, { at = math.abs(nx - CX), parts = parts })
			px, py = nx, ny
		end
	end

	-- 4. Trang trí: thẻ bài, tơ đỏ, ngôi sao
	local deco = layer(6)
	deco.Parent = stage
	local decoScale = create("UIScale", { Parent = deco })

	for _, c in ipairs({ { 110, 140, 30 }, { 915, 440, 30 } }) do
		local card = box(deco, c[1], c[2], 190, 78, Color3.fromRGB(120, 8, 24), 0.35, 1, c[3], 0.1)
		fade(card, TIP, c[1] < CX and 0 or 180)
	end
	for _, s in ipairs({
		{ 150, 215, 340, 150 }, { 340, 150, 512, 135 }, { 150, 175, 420, 130 },
		{ 532, 445, 700, 440 }, { 700, 440, 870, 380 }, { 600, 470, 900, 420 },
	}) do
		fade(line(deco, s[1], s[2], s[3], s[4], 2, RED, 0, 2), SOFT)
	end
	local stars = {}
	for _, s in ipairs({ { 340, 132, 62 }, { 712, 448, 62 }, { 428, 338, 46 } }) do
		local holder = box(deco, s[1], s[2], 1, 1, WHITE, 1, 4, -12)
		local r = s[3]
		fade(box(holder, 0, 0, 7, r * 2.2, WHITE, 0, 1, 0, 0.5), SOFT, 90)
		fade(box(holder, 0, 0, r * 1.6, 7, WHITE, 0, 1, 0, 0.5), SOFT)
		box(holder, 0, 0, 14, 14, WHITE, 0.1, 2, 45)
		table.insert(stars, create("UIScale", { Parent = holder }))
	end
	local cards = {}
	for _, c in ipairs({ { 516, 160, 18, true }, { 532, 420, 18, false } }) do
		local card = box(deco, c[1], c[2], 96, 126, Color3.fromRGB(70, 4, 16), 0, 3, c[3], 0.08)
		addStroke(card, Color3.fromRGB(235, 120, 130)).Thickness = 2
		box(card, 48, 63, 84, 114, RED, 0.65, 1, 0, 0.06)
		local ring = box(card, 48, c[4] and 78 or 48, 44, 44, BLACK, 0.3, 2, 0, 0.5)
		addStroke(ring, WHITE).Thickness = 2
		box(ring, 22, 22, 50, 3, WHITE, 0, 1, 45)
		box(ring, 22, 22, 50, 3, WHITE, 0, 1, -45)
		createText("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(48, c[4] and 26 or 100),
			Size = UDim2.fromOffset(90, 24),
			Rotation = c[4] and 180 or 0,
			Font = Enum.Font.Garamond,
			Text = "Anxel",
			TextSize = 24,
			TextColor3 = WHITE,
			ZIndex = 2,
			Parent = card,
		})
		table.insert(cards, { f = card, x = c[1], y = c[2], r = c[3] })
	end

	-- 5. Hai bàn tay bấu mép khe nứt {x, đầu, cuối, rộng, nghiêng}
	local hands = {}
	for h, data in ipairs({
		{ dir = -1, rot = 90, { 643, 147, 204, 38, 38 }, { 697, 64, 218, 38, 5 }, { 740, 42, 220, 40, 0 },
			{ 784, 78, 214, 38, -5 }, { 824, 132, 210, 34, -12 } },
		{ dir = 1, rot = -90, { 198, 374, 450, 38, 14 }, { 240, 368, 505, 40, 6 }, { 285, 364, 542, 40, 0 },
			{ 330, 368, 518, 38, -6 }, { 392, 382, 442, 36, -42 } },
	}) do
		local hand = layer(7)
		hand.Parent = stage
		for _, f in ipairs(data) do
			local x, y, long = f[1], (f[2] + f[3]) / 2, f[3] - f[2]
			box(hand, x, y, f[4] + 14, long + 10, RED, 0.86, 1, f[5], 0.5)
			fade(box(hand, x, y, f[4], long, RED, 0, 2, f[5], 0.5), TIP, data.rot)
		end
		hands[h] = { f = hand, dir = data.dir }
	end

	-- 6. Tên: logo AX bên trái + Anxel Hub
	local row = layer(8)
	row.Parent = stage
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 24),
		Parent = row,
	})
	local logo = makeLogo({ Size = UDim2.fromOffset(0, 0), LayoutOrder = 1, Parent = row })
	local title = createText("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 130),
		LayoutOrder = 2,
		Font = Enum.Font.Garamond,
		RichText = true,
		Text = 'A<font size="72">NXEL</font> H<font size="72">UB</font>',
		TextSize = 96,
		TextColor3 = Color3.fromRGB(246, 232, 236),
		TextTransparency = 1,
		Parent = row,
	})
	local outline = addStroke(title, Color3.fromRGB(70, 0, 14), Enum.ApplyStrokeMode.Contextual)
	outline.Thickness = 3
	outline.Transparency = 1

	local function clamp01(v)
		return math.clamp(v, 0, 1)
	end
	local function backOut(v)
		local u = v - 1
		return 1 + u * u * (2.7 * u + 1.7)
	end

	local start = os.clock()
	local shown, hidden = false, false
	while gui.Parent do
		local t = os.clock() - start
		if t >= 3.8 then
			break
		end
		local view = workspaceService.CurrentCamera.ViewportSize
		fit.Scale = math.min(view.X / W, view.Y / H)

		local closing = clamp01((t - 3.2) / 0.4)
		local open = backOut(clamp01((t - 0.45) / 0.35)) * (1 - closing * closing)

		for i, col in ipairs(columns) do
			local u = (col.x - CX) / (W / 2)
			local shape = math.max(0, 1 - u * u) ^ 0.75
			local jag = 1 + math.noise(i * 0.43, t * 1.6) * 0.7
			local tall = math.max(0, 205 * shape * jag * open)
			local mid = CY + u * 18 + math.noise(i * 0.19, t * 0.9) * 22
			col.core.Position = UDim2.fromOffset(col.x, mid)
			col.core.Size = UDim2.fromOffset(colW + 0.8, tall)
			col.glow.Position = UDim2.fromOffset(col.x, mid)
			col.glow.Size = UDim2.fromOffset(colW + 0.5, tall * 1.3)
		end

		local heat = t < 0.45 and 0 or 1 - clamp01((t - 0.6) / 0.6)
		for _, f in ipairs(lava) do
			f.BackgroundTransparency = 1 - heat * 0.9
		end
		for i, e in ipairs(embers) do
			local x = (e.x + e.v * t) % W
			e.f.Position = UDim2.fromOffset(x, CY + e.y * (1 - ((x - CX) / CX) ^ 2))
			e.f.BackgroundTransparency = open > 0.9 and clamp01(0.45 + math.noise(i, t * 5) * 1.4) or 1
		end

		local reach = closing > 0.6 and 440 * (1 - (closing - 0.6) / 0.4) or 440 * clamp01((t - 0.1) / 0.32)
		local showCrack = t < 0.68 or closing > 0.6
		for _, piece in ipairs(crack) do
			local visible = showCrack and piece.at <= reach
			for _, part in ipairs(piece.parts) do
				part.Visible = visible
			end
		end

		local alive = open > 0.05
		deco.Visible = alive
		decoScale.Scale = 0.45 + 0.55 * open
		for i, s in ipairs(stars) do
			s.Scale = 0.85 + 0.25 * math.sin(t * 6 + i * 2)
		end
		for i, c in ipairs(cards) do
			c.f.Position = UDim2.fromOffset(c.x, c.y + math.sin(t * 2.4 + i * 3) * 6)
			c.f.Rotation = c.r + math.sin(t * 1.7 + i) * 4
		end
		for _, hand in ipairs(hands) do
			hand.f.Visible = alive
			hand.f.Position = UDim2.fromOffset(CX, CY - hand.dir * 90 * (1 - open) + math.sin(t * 3 + hand.dir) * 3)
		end

		if not shown and t >= 0.62 then
			shown = true
			tween(logo, 0.45, { Size = UDim2.fromOffset(136, 136) }, Enum.EasingStyle.Back)
			tween(title, 0.5, { TextTransparency = 0 })
			tween(outline, 0.5, { Transparency = 0.15 })
		end
		if not hidden and t >= 3.2 then
			hidden = true
			tween(logo, 0.3, { Size = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			tween(title, 0.3, { TextTransparency = 1 })
			tween(outline, 0.3, { Transparency = 1 })
		end
		task.wait()
	end

	stage:Destroy()
	tween(back, 0.35, { BackgroundTransparency = 1 })
	task.delay(0.4, function()
		back:Destroy()
	end)
end

-- Intro bằng ảnh khung hình đã up lên Roblox: chạy được trên máy không phát được video.
-- Thứ tự: 1..10 là tấm khung hình (2 cột x 4 hàng), 11 là chữ tiêu đề.
Menu.INTRO_IMAGES = {
	"rbxassetid://140015534190617",
	"rbxassetid://80578830330377",
	"rbxassetid://93298300617188",
	"rbxassetid://77053882349134",
	"rbxassetid://107033263980960",
	"rbxassetid://120346746668253",
	"rbxassetid://79539768076093",
	"rbxassetid://101907887284426",
	"rbxassetid://133343507207172",
	"rbxassetid://94847251768271",
	"rbxassetid://134631886623161",
}
Menu.INTRO_AUDIO = "" -- dán ID âm thanh vào đây, "" = không có tiếng

Menu.INTRO_FPS = 30
Menu.INTRO_SHEET_FPS = 20 -- nhịp gốc của khung trong ảnh, dùng để canh chữ tiêu đề
Menu.INTRO_SHEETS = 8 -- 8 = 64 khung; 10 = đủ như bản cũ (76 khung)
Menu.INTRO_WARMUP = 0.6 -- giây màn đen để ảnh nạp nét, còn nhoè thì tăng 1
Menu.INTRO_SCALE = 0.85 -- 1 = đầy màn hình; nhỏ hơn thì đỡ bị phóng to nên nét hơn
Menu.INTRO_HD = "" -- dán "rbxassetid://..." của AnxelIntroHD.png vào đây
Menu.INTRO_HD_AT = 1.2 -- giây bắt đầu chuyển sang ảnh nét
Menu.INTRO_HOLD = 0.3 -- giây giữ khung cuối
Menu.INTRO_MAX_WAIT = 1 -- giây tối đa chờ ảnh trước khi bỏ qua
Menu.INTRO_FIRST_FRAME = 0 -- 1 = bỏ khung đầu tiên của tấm 1
Menu.INTRO_RIFT_FALLBACK = true -- false = chưa tải kịp thì vào thẻ key luôn

---false = ảnh chưa tải kịp, dùng intro vẽ bằng Frame.
function Menu.playFrames(gui)
	local began = os.clock()
	local stage = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(1024, 576),
		BackgroundTransparency = 1,
		ZIndex = 51,
		Parent = gui,
	})
	local fit = create("UIScale", { Parent = stage })

	-- Tấm nào cũng giữ đúng cỡ hiển thị: thu nhỏ 2x2 thì Roblox chỉ giữ bản mờ,
	-- lúc phóng to lại sẽ nhoè vài khung. Đổi tấm bằng ZIndex, che bằng nền đen.
	local function park(sheet)
		sheet.ZIndex = 1
	end
	local function show(sheet)
		sheet.ZIndex = 3
	end

	local sheets = {}
	for i = 1, Menu.INTRO_SHEETS do
		sheets[i] = create("ImageLabel", {
			BackgroundTransparency = 1,
			Image = Menu.INTRO_IMAGES[i],
			ImageRectSize = Vector2.new(512, 256),
			Position = UDim2.fromOffset(0, 32),
			Size = UDim2.fromOffset(1024, 512),
			ImageTransparency = 0.995,
			ZIndex = 1,
			Parent = stage,
		})
	end
	local boxX, boxY, boxW, boxH = 511, 295, 698, 147
	local title = create("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(boxX, boxY),
		Size = UDim2.fromOffset(boxW, boxH),
		BackgroundTransparency = 1,
		Image = Menu.INTRO_IMAGES[#Menu.INTRO_IMAGES],
		ImageTransparency = 0.99,
		ZIndex = 5,
		Parent = stage,
	})

	-- ảnh nét cho đoạn cảnh đã đứng yên (không nằm trong list: tải lỗi thì intro vẫn chạy)
	local hd = Menu.INTRO_HD ~= "" and create("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(512, 288),
		Size = UDim2.fromOffset(1024, 512),
		BackgroundTransparency = 1,
		Image = Menu.INTRO_HD,
		ImageTransparency = 0.995,
		ZIndex = 4,
		Parent = stage,
	})

	local list = { title }
	for _, sheet in ipairs(sheets) do
		table.insert(list, sheet)
	end
	local done, failed = false, false
	task.spawn(function()
		pcall(function()
			game:GetService("ContentProvider"):PreloadAsync(list, function(_, status)
				failed = failed or status == Enum.AssetFetchStatus.Failure
			end)
		end)
		done = true
	end)
	local function ready()
		if done and not failed then
			return true
		end
		for _, image in ipairs(list) do
			if not image.IsLoaded then
				return false
			end
		end
		return true
	end

	-- chờ ngắn, game vẫn đang hiện (không che đen)
	while gui.Parent and not ready() and not failed and os.clock() - began < Menu.INTRO_MAX_WAIT do
		task.wait()
	end
	if not gui.Parent then
		return true
	end
	if not ready() then
		warn(string.format("[Anxel] Ảnh intro chưa sẵn sau %.2fs%s", os.clock() - began, failed and " (tải lỗi)" or ""))
		stage:Destroy()
		return false
	end
	warn(string.format("[Anxel] Ảnh intro sẵn sau %.2fs", os.clock() - began))

	local back = create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		ZIndex = 50,
		Parent = gui,
	})
	pcall(function()
		runService:Set3dRenderingEnabled(false)
	end)

	-- nền đen che các tấm chờ, cho chúng một lúc để nạp bản nét
	local cover = create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = stage,
	})
	for _, sheet in ipairs(sheets) do
		sheet.ImageTransparency = 0
	end
	task.wait(Menu.INTRO_WARMUP)

	local sound = create("Sound", { Volume = 0.6, Parent = gui })
	if Menu.INTRO_AUDIO ~= "" then
		sound.SoundId = Menu.INTRO_AUDIO
		sound:Play()
	end

	local frames = math.min(Menu.INTRO_SHEETS * 8, 76)
	local elapsed = Menu.INTRO_FIRST_FRAME / Menu.INTRO_FPS
	local length = frames / Menu.INTRO_FPS + Menu.INTRO_HOLD
	local active, last, shown = nil, -1, 0
	local ok, problem = pcall(function()
		while gui.Parent and elapsed < length do
			local index = math.min(math.floor(elapsed * Menu.INTRO_FPS + 0.25), frames - 1)
			-- chỉ đụng vào UI khi sang khung mới: đúng 30 lần mỗi giây
			if index ~= last then
				last = index
				shown += 1
				local view = workspaceService.CurrentCamera.ViewportSize
				fit.Scale = math.min(view.X / 1024, view.Y / 576) * Menu.INTRO_SCALE

				local sheet, cell = sheets[index // 8 + 1], index % 8
				sheet.ImageRectOffset = Vector2.new((cell % 2) * 512, (cell // 2) * 256)
				if sheet ~= active then
					show(sheet)
					if active then
						park(active)
					end
					active = sheet
				end

				-- chữ tiêu đề giữ đúng nhịp thiết kế cũ
				local t = index / Menu.INTRO_SHEET_FPS
				local k = math.clamp((t - 0.56) / 0.3, 0, 1)
				k = k * k * (3 - 2 * k)
				if t > 2.55 and t < 3.05 then
					k *= 0.72 + 0.18 * math.sin(t * 55)
				end
				local zoom = 1 + 0.035 * math.max(0, 1 - (t - 0.56) / 3)
				title.ImageTransparency = 1 - math.max(k, 0.01)
				title.Size = UDim2.fromOffset(boxW * zoom, boxH * zoom)
			end
			if hd and hd.IsLoaded and elapsed > Menu.INTRO_HD_AT then
				hd.ImageTransparency = 1 - math.clamp((elapsed - Menu.INTRO_HD_AT) / 0.25, 0.005, 1)
				local grow = 1 + 0.03 * math.clamp((elapsed - Menu.INTRO_HD_AT) / (length - Menu.INTRO_HD_AT), 0, 1)
				hd.Size = UDim2.fromOffset(1024 * grow, 512 * grow)
			end
			elapsed += math.min(runService.Heartbeat:Wait(), 0.1)
		end
	end)
	pcall(function()
		runService:Set3dRenderingEnabled(true)
	end)
	if ok then
		warn(string.format("[Anxel] Intro hiện %d/%d khung", shown, frames - Menu.INTRO_FIRST_FRAME))
	else
		warn("[Anxel] Intro lỗi: " .. tostring(problem))
	end

	-- mờ thẳng vào thẻ key, thẻ bung ra bên dưới trong lúc mờ
	for _, sheet in ipairs(sheets) do
		if sheet ~= active then
			sheet.Visible = false
		end
	end
	cover:Destroy()
	tween(back, 0.25, { BackgroundTransparency = 1 })
	tween(title, 0.25, { ImageTransparency = 1 })
	if hd then
		tween(hd, 0.25, { ImageTransparency = 1 })
	end
	if active then
		tween(active, 0.25, { ImageTransparency = 1 })
	end
	task.delay(0.3, function()
		sound:Destroy()
		stage:Destroy()
		back:Destroy()
	end)
	return true
end

---Intro + key kính lỏng. true = đúng key, false = đóng bảng.
local function keyGate()
	local playerGui = playersService.LocalPlayer:WaitForChild("PlayerGui")
	local lighting = game:GetService("Lighting")
	local oldGui, oldBlur = playerGui:FindFirstChild("AnxelKey"), lighting:FindFirstChild("AnxelBlur")
	if oldGui then
		oldGui:Destroy()
	end
	if oldBlur then
		oldBlur:Destroy()
	end

	local gui = create("ScreenGui", {
		Name = "AnxelKey",
		ResetOnSpawn = false,
		AutoLocalize = false,
		IgnoreGuiInset = true,
		DisplayOrder = 200,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = playerGui,
	})
	local blur = create("BlurEffect", { Name = "AnxelBlur", Size = 0, Parent = lighting })
	-- hiệu ứng xé không gian, chạy xong mới hiện thẻ key
	if not Menu.playFrames(gui) and Menu.INTRO_RIFT_FALLBACK then
		Menu.playRift(gui)
	end
	if not gui.Parent then
		blur:Destroy()
		return false
	end
	tween(blur, 0.6, { Size = 18 })

	-- Thẻ nhập key kính nước
	local card = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(340, 226),
		Parent = gui,
	})
	addCorner(card, UDim.new(0, 28))
	local rim = addGlass(card, 0.25)
	card.BackgroundColor3 = BACKGROUND_COLOR
	rim.Thickness = 2
	local spin = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1)
	tweenService:Create(rim:FindFirstChildOfClass("UIGradient"), spin, { Rotation = 415 }):Play()

	local camera = workspaceService.CurrentCamera
	local fit = math.min(1, camera.ViewportSize.X * 0.92 / 340, camera.ViewportSize.Y * 0.85 / 226)
	local pop = create("UIScale", { Scale = fit * 0.6, Parent = card })
	tween(pop, 0.4, { Scale = fit }, Enum.EasingStyle.Back)

	-- nền: bong bóng nổi lên
	local water = waterLayer(card, UDim.new(0, 28), 1)
	for index, info in ipairs({ { 0.1, 26 }, { 0.27, 12 }, { 0.48, 34 }, { 0.66, 16 }, { 0.82, 28 }, { 0.93, 10 } }) do
		local bubble = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(info[1], 1.15),
			Size = UDim2.fromOffset(info[2], info[2]),
			BackgroundColor3 = BLUE_COLOR,
			BackgroundTransparency = 0.86,
			Parent = water,
		})
		addCorner(bubble)
		local rise = TweenInfo.new(4 + index % 3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, index * 0.45)
		tweenService:Create(bubble, rise, { Position = UDim2.fromScale(info[1] + 0.05, -0.15) }):Play()
	end

	-- chạm vào đâu trên thẻ thì gợn sóng ở đó
	local function splash(layer, host, input, reach, color)
		local inputType = input.UserInputType
		if inputType ~= Enum.UserInputType.MouseButton1 and inputType ~= Enum.UserInputType.Touch then
			return
		end
		local offset = Vector2.new(input.Position.X, input.Position.Y) - host.AbsolutePosition
		local at = UDim2.fromScale(offset.X / host.AbsoluteSize.X, offset.Y / host.AbsoluteSize.Y)
		for wave = 0, 2 do
			ripple(layer, at, Vector2.new(6, 6), Vector2.new(reach, reach), wave * 0.12, 0.8, 0.35 + wave * 0.18, 2, color)
		end
	end
	card.InputBegan:Connect(function(input)
		splash(water, card, input, 260, Color3.fromRGB(170, 215, 255))
	end)

	local badge = create("Frame", {
		Position = UDim2.fromOffset(20, 18),
		Size = UDim2.fromOffset(48, 48),
		ZIndex = 2,
		Parent = card,
	})
	addCorner(badge)
	addGlass(badge, 0.85)
	makeLogo({
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(34, 34),
		Parent = badge,
	})
	createText("TextLabel", {
		Position = UDim2.fromOffset(80, 20),
		Size = UDim2.fromOffset(200, 24),
		Font = Enum.Font.GothamBlack,
		Text = HEADLINE,
		TextSize = 20,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 2,
		Parent = card,
	})
	createText("TextLabel", {
		Position = UDim2.fromOffset(80, 45),
		Size = UDim2.fromOffset(200, 18),
		Text = "Nhập key để tiếp tục",
		TextSize = 12,
		TextColor3 = MUTED_COLOR,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 2,
		Parent = card,
	})
	local close = createText("TextButton", {
		Position = UDim2.fromOffset(292, 18),
		Size = UDim2.fromOffset(30, 30),
		Text = "×",
		TextSize = 20,
		ZIndex = 2,
		Parent = card,
	})
	addCorner(close)
	addGlass(close, 0.86)

	local box = createText("TextBox", {
		Position = UDim2.fromOffset(20, 82),
		Size = UDim2.fromOffset(300, 46),
		PlaceholderText = "Nhập key...",
		PlaceholderColor3 = Color3.fromRGB(150, 164, 196),
		Text = "",
		TextSize = 15,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		ZIndex = 2,
		Parent = card,
	})
	addCorner(box, UDim.new(0, 16))
	local boxStroke = addGlass(box, 0.86)

	local confirm = createText("TextButton", {
		Position = UDim2.fromOffset(20, 140),
		Size = UDim2.fromOffset(300, 46),
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = ACCENT_COLOR,
		BackgroundTransparency = 0.05,
		ZIndex = 2,
		Parent = card,
	})
	addCorner(confirm, UDim.new(0, 16))
	local confirmWater = waterLayer(confirm, UDim.new(0, 16), 1)
	local confirmText = createText("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		Text = "Xác nhận",
		TextSize = 15,
		Font = Enum.Font.GothamBold,
		TextColor3 = BACKGROUND_COLOR,
		ZIndex = 2,
		Parent = confirm,
	})
	local press = create("UIScale", { Parent = confirm })
	confirm.InputBegan:Connect(function(input)
		splash(confirmWater, confirm, input, 420, Color3.new(1, 1, 1))
		press.Scale = 0.95
		tween(press, 0.45, { Scale = 1 }, Enum.EasingStyle.Elastic)
	end)

	local status = createText("TextLabel", {
		Position = UDim2.fromOffset(20, 194),
		Size = UDim2.fromOffset(300, 22),
		Text = "Key phân biệt chữ hoa / thường",
		TextSize = 12,
		TextColor3 = MUTED_COLOR,
		ZIndex = 2,
		Parent = card,
	})

	-- đang gõ thì đẩy thẻ lên để bàn phím không che
	local function home()
		return UDim2.fromScale(0.5, box:IsFocused() and 0.32 or 0.5)
	end
	box.Focused:Connect(function()
		boxStroke.Color = BLUE_COLOR
		boxStroke.Thickness = 2
		tween(card, 0.25, { Position = home() })
	end)

	local result
	local shaking = false
	local function submit()
		if result ~= nil or shaking then
			return
		end
		local typed = box.Text:match("^%s*(.-)%s*$")
		if typed == ACCESS_KEY then
			result = true
			confirm.BackgroundColor3 = Color3.fromRGB(110, 235, 140)
			confirmText.Text = "✓ Đúng key"
			status.Text = "Đang mở menu..."
			status.TextColor3 = Color3.fromRGB(110, 235, 140)
			return
		end

		shaking = true
		status.Text = typed == "" and "Chưa nhập key" or "Sai key, thử lại nhé"
		status.TextColor3 = Color3.fromRGB(255, 120, 120)
		boxStroke.Color = Color3.fromRGB(255, 105, 105)
		local base = home()
		for _, offset in ipairs({ -12, 10, -7, 5, -2, 0 }) do
			tween(card, 0.05, { Position = base + UDim2.fromOffset(offset, 0) })
			task.wait(0.05)
		end
		shaking = false
	end

	box.FocusLost:Connect(function(enter)
		boxStroke.Color = GLASS_COLOR
		boxStroke.Thickness = 1
		if enter then
			submit()
		end
		-- chờ một nhịp để cú chạm vào nút Xác nhận kịp ăn trước khi thẻ dời đi
		task.delay(0.3, function()
			if card.Parent and not shaking then
				tween(card, 0.25, { Position = home() })
			end
		end)
	end)
	confirm.Activated:Connect(submit)
	close.Activated:Connect(function()
		result = false
	end)

	-- gui bị xoá (chạy lại script) thì coi như false
	while result == nil and gui.Parent do
		task.wait()
	end

	if result then
		task.wait(0.15)
		tween(pop, 0.2, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		task.wait(0.2)
	end

	gui:Destroy()
	blur:Destroy()
	return result == true
end

---Replace any previous menu with a new one.
-- Thông báo chào khi hub bật: logo AX + lời cảm ơn
local function welcome(menu)
	local card = create("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Size = UDim2.fromOffset(320, 76),
		Position = UDim2.new(1, 340, 0, 72),
		BackgroundColor3 = BACKGROUND_COLOR,
		BackgroundTransparency = 0.08,
		ZIndex = 20,
		Parent = menu.screenGui,
	})
	addCorner(card, UDim.new(0, 16))
	addStroke(card, GLASS_COLOR)
	makeLogo({
		Size = UDim2.fromOffset(48, 48),
		Position = UDim2.fromOffset(14, 14),
		ZIndex = 21,
		Parent = card,
	})
	createText("TextLabel", {
		Size = UDim2.new(1, -84, 1, -16),
		Position = UDim2.fromOffset(74, 8),
		Text = "Cảm ơn đã tin tưởng Anxel Hub",
		TextWrapped = true,
		ZIndex = 21,
		Parent = card,
	})
	tween(card, 0.45, { Position = UDim2.new(1, -16, 0, 72) }, Enum.EasingStyle.Back)
	task.delay(5, function()
		tween(card, 0.3, { Position = UDim2.new(1, 340, 0, 72) })
		task.delay(0.35, function()
			card:Destroy()
		end)
	end)
end

local function initializeScript()
	if shared.PotentMenu then
		shared.PotentMenu:destroy()
		shared.PotentMenu = nil
	end

	if not keyGate() then
		return warn("Chưa nhập đúng key, script không chạy")
	end

	shared.PotentMenu = Menu.new()
	welcome(shared.PotentMenu)
	Hook.start(shared.PotentMenu)
end

---This is called when initialization errors.
---@param error string
local function onInitializeError(error)
	warn("Failed to initialize.")
	warn(error)
	warn(debug.traceback())
end

xpcall(initializeScript, onInitializeError)
