local _, addon = ...

-- Add one numbered entry per achievement. Keep criteriaIDs in pet type order (1-10).
-- criteriaNeeded is the win requirement per family. Omit npcIDs for PvP.
-- Use isNumericalCriteria for counters and minInterface for future releases.
addon.achievementInfo = {
    -- #001 Family Familiar
    {
        achievementID = 9696,
        criteriaIDs = { 9692, 9689, 9691, 9695, 9688, 9693, 9690, 9687, 9686, 9694 },
        npcIDs = { 98270, 99210, 105674, 97804, 99182, 104970, 107489, 104553, 97709, 99150, 105250, 99035, 99077, 106552, 105455 },
        criteriaNeeded = 12,
    },
    -- #002 Family Fighter
    {
        achievementID = 12100,
        criteriaIDs = { 12096, 12093, 12095, 12099, 12092, 12097, 12094, 12091, 12089, 12098 },
        npcIDs = { 128007, 128009, 128011, 128013, 128014, 128017, 128019, 128021, 128023, 128008, 128010, 128012, 128015, 128016, 128018, 128020, 128022, 128024 },
        criteriaNeeded = 18,
    },
    -- #003 Family Brawler
    {
        achievementID = 12290,
        criteriaNeeded = 10,
        criteriaIDs = { 12289, 12287, 12286, 12285, 12284, 12283, 12282, 12281, 12280, 12279 },
        isNumericalCriteria = true,
    },
    -- #004 Family Battler
    {
        achievementID = 13279,
        criteriaIDs = { 13281, 13272, 13274, 13278, 13271, 13275, 13273, 13270, 13280, 13277 },
        npcIDs = { 139489, 140461, 140880, 141046, 141292, 141529, 141814, 141945, 142096, 142234, 140315, 140813, 141002, 141077, 141479, 141799, 141879, 142054, 142114 },
        criteriaNeeded = 15,
    },
    -- #005 Family Exorcist
    {
        achievementID = 14879,
        criteriaIDs = { 14874, 14871, 14873, 14877, 14870, 14875, 14872, 14869, 14868, 14876 },
        npcIDs = { 173129, 173130, 173131, 173257, 173263, 173267, 173315, 173324, 173331, 173372, 173377 },
        criteriaNeeded = 9,
    },
    -- #006 Family Familiar of Dragon Isles
    {
        achievementID = 16512,
        criteriaIDs = { 16508, 16505, 16507, 16511, 16504, 16509, 16506, 16503, 16501, 16510 },
        npcIDs = { 197417, 197102, 197336, 196264, 196069, 197350, 197447, 189376 },
        criteriaNeeded = 8,
    },
    -- #007 Family Battler of Zaralek Cavern
    {
        achievementID = 17934,
        criteriaIDs = { 17915, 17890, 17905, 17918, 17883, 17916, 17904, 17882, 17881, 17917 },
        npcIDs = { 201004, 204792, 204926, 204934 },
        criteriaNeeded = 4,
    },
    -- #008 Family Battler of Khaz Algar
    {
        achievementID = 40980,
        criteriaIDs = { 40162, 40157, 40161, 40165, 40156, 40163, 40158, 40155, 40154, 40164 },
        npcIDs = { 223446, 223444, 223442, 223443 },
        criteriaNeeded = 4,
    },
    -- #009 Family Battler of Undermine
    {
        achievementID = 41551,
        criteriaIDs = { 41547, 41544, 41546, 41550, 41541, 41548, 41545, 41543, 41542, 41549 },
        npcIDs = { 237701, 237703, 237712, 237718 },
        criteriaNeeded = 4,
    },
    -- #010 Family Battler of Northrend
    {
        achievementID = 60956,
        criteriaIDs = { 60950, 60944, 60949, 60954, 60943, 60952, 60948, 60951, 60942, 60953 },
        npcIDs = { 66635, 66638, 66675, 66636, 66639 },
        criteriaNeeded = 5,
    },
    -- #011 Family Battler of Eastern Kingdoms
    {
        achievementID = 61040,
        criteriaIDs = { 61035, 61032, 61034, 61028, 61031, 61036, 61033, 61030, 61029, 61037 },
        npcIDs = { 64330, 65648, 65651, 65655, 63194, 65656, 66478, 66512, 66515, 66520, 66518, 66522 },
        criteriaNeeded = 12,
    },
    -- #012 Family Battler of Kalimdor
    {
        achievementID = 61051,
        criteriaIDs = { 61047, 61044, 61046, 61050, 61043, 61048, 61045, 61042, 61041, 61049 },
        npcIDs = { 66126, 66135, 66136, 66137, 66372, 66352, 66412, 66422, 66436, 66442, 66452, 66466 },
        criteriaNeeded = 12,
    },
    -- #013 Family Battler of Outland
    {
        achievementID = 62460,
        criteriaIDs = { 62472, 62469, 62471, 62475, 62468, 62473, 62470, 62467, 62466, 62474 },
        npcIDs = { 66550, 66552, 66557, 66553, 66551 },
        criteriaNeeded = 5,
    },
    -- #014 Family Battler of Cataclysm
    {
        achievementID = 62461,
        criteriaIDs = { 62482, 62479, 62481, 62488, 62478, 62483, 62480, 62477, 62476, 62487 },
        npcIDs = { 66819, 66815, 66822, 66824 },
        criteriaNeeded = 4,
    },
    -- #015 Family Battler of Pandaria
    {
        achievementID = 63410,
        criteriaIDs = { 63406, 63403, 63405, 63409, 63402, 63407, 63404, 63401, 63399, 63408 },
        npcIDs = { 66733, 66734, 66738, 66739, 66918, 66730, 66741, 68462, 68463, 68464, 68465 },
        criteriaNeeded = 11,
        minInterface = 120200,
    },
}

local groups = addon.achievementInfo
local interface = select(4, GetBuildInfo())
local byID = {}

addon.notableNPCs = {}

for i = #groups, 1, -1 do
    local group = groups[i]

    if group.minInterface and interface < group.minInterface then
        table.remove(groups, i)
    else
        byID[group.achievementID] = group

        for _, npcID in ipairs(group.npcIDs or {}) do
            addon.notableNPCs[npcID] = group.achievementID
        end
    end
end

setmetatable(groups, { __index = byID })
