local _, addon = ...

local win = CreateFrame("Frame", "PFFHWindow", UIParent, "BasicFrameTemplate")

addon.window = win

win:Hide()

local visibleRows, rowHeight = 5, 50
local overviewHeight = 30 + visibleRows * rowHeight

win:SetSize(460, overviewHeight)
win:SetPoint("CENTER")

win:SetFrameStrata("FULLSCREEN_DIALOG")
win:SetToplevel(true)

win:SetScript("OnShow", function(self)
    self:Raise()
end)

win:SetClampedToScreen(true)
win:EnableMouse(true)
win:SetMovable(true)

win:RegisterForDrag("LeftButton")

-- Keep the title bar in place when the detail view changes height.
function addon.restorePosition()
    local pos = addon.db.position

    if type(pos) == "table" and type(pos.x) == "number" and type(pos.y) == "number" then
        win:ClearAllPoints()
        win:SetPoint("TOPLEFT", UIParent, "TOPLEFT", pos.x, pos.y)
    end
end

local moving = false
win:SetScript("OnDragStart", function(self)
    if addon.db.lock and not IsShiftKeyDown() then
        return
    end

    self:StartMoving()

    moving = true
end)

local function finishDrag(self)
    if not moving then
        return
    end

    moving = false

    self:StopMovingOrSizing()
    self:SetUserPlaced(false)

    local left, top = self:GetLeft(), self:GetTop()

    if left and top then
        addon.db.position = { x = left - UIParent:GetLeft(), y = top - UIParent:GetTop() }
        addon.restorePosition()
    end
end

win:SetScript("OnDragStop", finishDrag)
win:SetScript("OnHide", finishDrag)

local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontNormal")

title:ClearAllPoints()
title:SetPoint("TOP", -6, -5)

local function label(parent, font, point, x, y)
    local f = parent:CreateFontString(nil, "OVERLAY", font)
    f:SetPoint(point, x, y)
    return f
end

local function art(parent, layer, path, w, h, point, x, y)
    local t = parent:CreateTexture(nil, layer)

    if path then
        t:SetTexture("Interface\\" .. path)
    end

    t:SetSize(w, h)
    t:SetPoint(point or "CENTER", x or 0, y or 0)

    return t
end

local function hint(button, id, overview)
    button:SetScript("OnEnter", function(self)
        if overview and addon.db.hideTips then
            return
        end

        local link = GetAchievementLink(id)

        if link then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink(link)
            GameTooltip:Show()
        end
    end)

    button:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)
end

-- Merge by localized opponent name because the order can differ between families.
function addon.read(group)
    local rows, index, counts, score = {}, {}, {}, 0
    local numeric = group.isNumericalCriteria

    for col, id in ipairs(group.criteriaIDs) do
        local wins = 0
        local quantity = numeric and (select(4, GetAchievementCriteriaInfo(id, 1)) or 0)

        for i = 1, numeric and group.criteriaNeeded or GetAchievementNumCriteria(id) do
            local name, done

            if numeric then
                name, done = "Battle #" .. i, i <= quantity
            else
                local text, _, earned = GetAchievementCriteriaInfo(id, i)
                name, done = text, earned
            end

            if name and name ~= "" then
                if not index[name] then
                    index[name] = { name = name }
                    rows[#rows + 1] = index[name]
                end
                index[name][col] = done
                if done then wins = wins + 1 end
            end
        end

        counts[col] = wins
        score = score + math.min(group.criteriaNeeded, wins)
    end

    if not numeric then
        table.sort(rows, function(a, b)
            return a.name < b.name
        end)
    end

    return rows, counts, score
end

local list = CreateFrame("Frame", nil, win)

list:SetAllPoints()

local grid = CreateFrame("Frame", nil, win, "InsetFrameTemplate")

grid:SetPoint("TOPLEFT", 5, -25)
grid:SetWidth(448)
grid:Hide()

local marble = art(grid, "BACKGROUND", [[FrameGeneral\UI-Background-Marble]], 448, 200)

marble:ClearAllPoints()
marble:SetAllPoints()
marble:SetDrawLayer("BACKGROUND", 2)

marble:SetHorizTile(true)
marble:SetVertTile(true)

local cards, lines, totals = {}, {}, {}

local framePath = [[AchievementFrame\UI-Achievement-]]
local check = [[Interface\RaidFrame\ReadyCheck-Ready]]

local function card(group)
    local b = CreateFrame("Button", nil, list, "TooltipBorderBackdropTemplate")

    b:SetSize(432, rowHeight)
    b:SetBackdropBorderColor(.5, .5, .5)
    b:SetBackdropColor(0, 0, 0, 0)

    art(b, "BACKGROUND", framePath .. "Parchment-Horizontal", 426, 44):SetTexCoord(0, 1, 0, .25)

    local ribbon = art(b, "ARTWORK", framePath .. "Borders", 422, 20, "TOP", 0, -4)

    ribbon:SetTexCoord(0, 250 / 256, 169 / 256, 189 / 256)
    ribbon:SetAlpha(.8)

    b.caption = label(b, "GameFontHighlightMedium", "TOP", 0, -4)
    b.caption:SetSize(328, 20)

    b.icon = art(b, "ARTWORK", nil, 30, 30, "LEFT", 10, 0)

    art(b, "ARTWORK", nil, 28, 28, "RIGHT", -11, 0):SetColorTexture(.1, .1, .1, 1)

    for _, side in ipairs({ "LEFT", "RIGHT" }) do
        art(b, "OVERLAY", framePath .. "IconFrame", 46, 46, side, side == "LEFT" and 2 or -2, 0):SetTexCoord(0, .5625, 0,
            .5625)
    end

    b.percent = label(b, "GameFontHighlight", "RIGHT", -5, 0)
    b.percent:SetWidth(38)

    local bar = CreateFrame("StatusBar", nil, b)

    bar:SetSize(200, 12)
    bar:SetPoint("BOTTOM", 0, 10)

    bar:SetStatusBarTexture([[Interface\TargetingFrame\UI-StatusBar]])
    bar:SetStatusBarColor(0, .6, 0)

    art(bar, "BACKGROUND", nil, 200, 12):SetColorTexture(0, 0, 0, .4)

    for _, piece in ipairs({ { -99, 14, 0, .0625 }, { 0, 184, .0625, .812 }, { 99, 14, .812, .8745 } }) do
        art(bar, "OVERLAY", framePath .. "ProgressBar-Border", piece[2], 22, "CENTER", piece[1], 0):SetTexCoord(piece[3],
            piece[4], 0, .75)
    end

    b.bar, b.value = bar, label(bar, "GameFontHighlightSmall", "CENTER", 0, 0)

    b:SetHighlightTexture([[Interface\Buttons\UI-Listbox-Highlight2]], "ADD")

    hint(b, group.achievementID, true)

    b:SetScript("OnClick", function()
        addon.show(group)
    end)

    return b
end

for i, g in ipairs(addon.achievementInfo) do
    cards[i] = card(g)
end

local limit = math.max(0, #cards - visibleRows)

local scroll = CreateFrame("Slider", nil, list)

scroll:SetOrientation("VERTICAL")
scroll:SetSize(16, visibleRows * rowHeight - 4)
scroll:SetPoint("TOPRIGHT", -5, -27)

scroll:SetMinMaxValues(0, math.max(1, limit))
scroll:SetValueStep(1)

scroll:SetObeyStepOnDrag(true)
scroll:SetShown(limit > 0)

local track = scroll:CreateTexture(nil, "BACKGROUND")

track:SetAllPoints()
track:SetColorTexture(0, 0, 0, .65)

scroll:SetThumbTexture([[Interface\Buttons\UI-ScrollBar-Knob]])
scroll:GetThumbTexture():SetSize(20, 32)

-- Keep the newest group at the top and preserve the offset when returning.
local offset

local function layout(_, value)
    local first = math.floor(value + .5)

    if first == offset then
        return
    end

    offset = first

    for i, button in ipairs(cards) do
        local row = #cards - i - offset
        if row >= 0 and row < visibleRows then
            button:ClearAllPoints()
            button:SetPoint("TOPLEFT", 4, -25 - row * rowHeight)
            button:Show()
        else
            button:Hide()
        end
    end
end

scroll:SetScript("OnValueChanged", layout)
scroll:SetValue(0)

layout(scroll, 0)

list:EnableMouseWheel(true)

list:SetScript("OnMouseWheel", function(_, delta)
    scroll:SetValue(math.max(0, math.min(limit, offset - delta)))
end)

local back = CreateFrame("Button", nil, grid)

back:SetSize(80, 26)
back:SetPoint("TOPLEFT", grid, "BOTTOMLEFT", 0, -3)

back:SetNormalTexture([[Interface\Buttons\UI-Silver-Button-Up]])
back:SetPushedTexture([[Interface\Buttons\UI-Silver-Button-Down]])

back:GetNormalTexture():SetTexCoord(0, .625, 0, .8125)
back:GetPushedTexture():SetTexCoord(0, .625, 0, .8125)

back:SetNormalFontObject(GameFontNormal)
back:SetHighlightFontObject(GameFontHighlight)

back:SetText(BACK)

back:SetScript("OnClick", function()
    addon.show()
end)

local total = grid:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")

total:SetPoint("TOPRIGHT", grid, "BOTTOM", -66, -8)
total:SetText(TOTAL or "Total")

for col = 1, 10 do
    local button = CreateFrame("Button", nil, grid)

    button:SetSize(28, 28)
    button:SetPoint("TOPRIGHT", grid, "BOTTOMRIGHT", -2 - 28 * (10 - col), -2)

    art(button, "ARTWORK", "PetBattles\\PetIcon-" .. PET_TYPE_SUFFIX[col], 28, 28):SetTexCoord(.4921875, .796875,
        .50390625, .65625)

    button.count = label(button, "GameFontNormalLargeOutline", "CENTER", 0, 0)

    totals[col] = button
end

local function newLine(i)
    local line = CreateFrame("Button", nil, grid)

    line:SetSize(437, 20)
    line:SetPoint("TOPLEFT", 5, -6 - 20 * (i - 1))

    line.text = label(line, "GameFontHighlight", "LEFT", 4, 0)

    line.text:SetSize(162, 20)
    line.text:SetWordWrap(false)
    line.text:SetJustifyH("LEFT")

    line:SetHighlightTexture([[Interface\Buttons\UI-Listbox-Highlight2]], "ADD")

    for col = 1, 10 do
        line[col] = art(line, "ARTWORK", "Icons\\Pet_Type_" .. PET_TYPE_SUFFIX[col], 22, 22, "RIGHT", -28 * (10 - col), 0)
    end

    return line
end

function addon.show(group)
    addon.current = group

    list:SetShown(not group)
    grid:SetShown(group ~= nil)

    if group then
        local rows, counts = addon.read(group)

        title:SetText((select(2, GetAchievementInfo(group.achievementID))))

        grid:SetHeight(11 + 20 * #rows)
        win:SetHeight(69 + 20 * #rows)

        for i, row in ipairs(rows) do
            local line = lines[i] or newLine(i)

            lines[i] = line

            line:Show()

            line.text:SetText(row.name)

            for col = 1, 10 do
                line[col]:SetAlpha(row[col] and 1 or .125)
            end
        end

        for i = #rows + 1, #lines do
            lines[i]:Hide()
        end

        for col, id in ipairs(group.criteriaIDs) do
            local complete = select(4, GetAchievementInfo(id))

            totals[col].count:SetText(complete and "|T" .. check .. ":18|t" or counts[col])

            hint(totals[col], id)
        end
    else
        title:SetText("Pet Family Familiar Helper")
        win:SetHeight(overviewHeight)

        for i, g in ipairs(addon.achievementInfo) do
            local _, name, _, done, _, _, _, _, _, icon = GetAchievementInfo(g.achievementID)
            local _, _, score = addon.read(g)
            local maximum = g.criteriaNeeded * 10

            if done then
                score = maximum
            end

            local b = cards[i]
            b.caption:SetText(name or tostring(g.achievementID))
            b.icon:SetTexture(icon or 134400)

            b.bar:SetMinMaxValues(0, maximum)
            b.bar:SetValue(score)

            b.value:SetText(score .. " / " .. maximum)
            b.percent:SetText(done and "|T" .. check .. ":28|t" or math.floor(score * 100 / maximum) .. "%")
        end
    end

    win:Show()
end
