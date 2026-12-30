local addonName, addon = ...

local win = addon.window
local title = "Pet Family Familiar Helper"
local db, category, lastTarget

function PFFH_Toggle()
    if win:IsShown() then
        win:Hide()
    else
        addon.show()
    end
end

local map = CreateFrame("Button", nil, Minimap)

map:Hide()
map:SetSize(31, 31)

map:SetFrameStrata("MEDIUM")

map:SetFrameLevel(Minimap:GetFrameLevel() + 10)

map:RegisterForClicks("AnyUp")
map:RegisterForDrag("LeftButton")

local icon = map:CreateTexture(nil, "BACKGROUND")

icon:SetSize(23, 23)
icon:SetPoint("CENTER")
icon:SetTexture([[Interface\Icons\Icon_PetFamily_Beast]])

local mask = map:CreateMaskTexture()

mask:SetAllPoints(icon)
mask:SetTexture([[Interface\CharacterFrame\TempPortraitAlphaMask]], "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")

icon:AddMaskTexture(mask)

local ring = map:CreateTexture(nil, "BORDER")

ring:SetSize(53, 53)
ring:SetPoint("TOPLEFT")
ring:SetTexture([[Interface\Minimap\MiniMap-TrackingBorder]])

map:SetHighlightTexture([[Interface\Minimap\UI-Minimap-ZoomButton-Highlight]], "ADD")

local function position()
    local radius = Minimap:GetWidth() / 2 + 5
    map:ClearAllPoints()
    map:SetPoint("CENTER", Minimap, "CENTER", radius * math.cos(db.angle), radius * math.sin(db.angle))
end

map:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
        local x, y = GetCursorPosition()
        local cx, cy = Minimap:GetCenter()
        local scale = Minimap:GetEffectiveScale()

        db.angle = math.atan2(y / scale - cy, x / scale - cx)

        position()
    end)
end)

map:SetScript("OnDragStop", function(self)
    self:SetScript("OnUpdate", nil)
end)

map:SetScript("OnClick", function(_, key)
    if key == "RightButton" and IsShiftKeyDown() then
        db.position = nil
        win:ClearAllPoints()
        win:SetPoint("CENTER", UIParent, "CENTER")
    elseif key == "RightButton" then
        Settings.OpenToCategory(category:GetID())
    else
        PFFH_Toggle()
    end
end)

map:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText(title)
    GameTooltip:AddLine(addon:GetLocalizedString("INFO"), 1, 1, 1)
    GameTooltip:Show()
end)

map:SetScript("OnLeave", function()
    GameTooltip:Hide()
end)

local function apply()
    for i = #UISpecialFrames, 1, -1 do
        if UISpecialFrames[i] == "PFFHWindow" then
            table.remove(UISpecialFrames, i)
        end
    end

    if not db.keep then
        table.insert(UISpecialFrames, "PFFHWindow")
    end

    position()

    map:SetShown(db.minimap == true)
end

local function options()
    local panel = CreateFrame("Frame", nil, UIParent)

    panel:Hide()

    local heading = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")

    heading:SetPoint("TOPLEFT", 16, -16)
    heading:SetText(title .. "  " .. C_AddOns.GetAddOnMetadata(addonName, "Version"))

    local intro = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")

    intro:SetPoint("TOPLEFT", 16, -40)
    intro:SetText(addon:GetLocalizedString("DESCRIPTION"))

    local boxes = {}

    local function refresh()
        for key, box in pairs(boxes) do
            box:SetChecked(db[key] == true)
        end

        boxes.once:SetEnabled(db.auto)
        boxes.once.Text:SetFontObject(db.auto and GameFontNormal or GameFontDisable)
    end

    for i, item in ipairs({
        { "keep",     addon:GetLocalizedString("KEEP") },
        { "lock",     addon:GetLocalizedString("LOCK") },
        { "auto",     addon:GetLocalizedString("AUTO") },
        { "once",     addon:GetLocalizedString("ONCE") },
        { "hideTips", addon:GetLocalizedString("HIDE") },
        { "minimap",  addon:GetLocalizedString("MINIMAP") },
    }) do
        local key = item[1]
        local box = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")

        boxes[key] = box

        box:SetSize(24, 24)
        box:SetPoint("TOPLEFT", key == "once" and 50 or 32, -80 - 30 * (i - 1))

        box.Text:SetText(item[2])

        box:SetScript("OnClick", function(self)
            db[key] = self:GetChecked() and true or false
            lastTarget = nil
            apply()
            refresh()
        end)
    end

    panel:SetScript("OnShow", refresh)
    category = Settings.RegisterCanvasLayoutCategory(panel, title)

    Settings.RegisterAddOnCategory(category)
end

local function targetChanged()
    if not db.auto or InCombatLockdown() then
        return
    end

    local guid = UnitGUID("target")

    if (issecretvalue and issecretvalue(guid)) or not guid then
        return
    end

    local id = tonumber((select(6, strsplit("-", guid))))
    local group = addon.achievementInfo[addon.notableNPCs[id]]

    if not group or (db.once and lastTarget == id) then
        return
    end

    lastTarget = id

    if select(4, GetAchievementInfo(group.achievementID)) then
        return
    end

    local name = UnitName("target")

    if issecretvalue and issecretvalue(name) then
        return
    end

    local rows, counts = addon.read(group)

    for _, row in ipairs(rows) do
        if row.name == name then
            for col, count in ipairs(counts) do
                if count < group.criteriaNeeded and not row[col] then
                    addon.show(group)
                    return
                end
            end

            return
        end
    end

    -- Some localized criteria use a different spelling from the unit.
    addon.show(group)
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_LOGIN" then
        PetFamilyFamiliarHelperDB = PetFamilyFamiliarHelperDB or {}
        db = PetFamilyFamiliarHelperDB
        addon.db = db

        addon.restorePosition()

        if db.auto == nil then
            db.auto = true
        end

        db.angle = db.angle or 2.4

        options()
        apply()

        print("|cff00ccff[PFFH]|r: v" ..
            C_AddOns.GetAddOnMetadata(addonName, "Version") ..
            addon:GetLocalizedString("LOADED"))

        SLASH_PFFH1 = "/pffh"

        if not C_AddOns.IsAddOnLoaded("FamilyFamiliarHelper") then
            SLASH_PFFH2 = "/ffh"
        end

        SlashCmdList.PFFH = function(msg)
            if msg == "options" then
                Settings.OpenToCategory(category:GetID())
            else
                PFFH_Toggle()
            end
        end

        self:RegisterEvent("PLAYER_TARGET_CHANGED")
        self:RegisterEvent("CRITERIA_UPDATE")
        self:RegisterEvent("ACHIEVEMENT_EARNED")
    elseif event == "PLAYER_TARGET_CHANGED" then
        targetChanged()
    elseif win:IsShown() and not addon.pending then
        addon.pending = true

        C_Timer.After(.15, function()
            addon.pending = nil
            if win:IsShown() then
                addon.show(addon.current)
            end
        end)
    end
end)
