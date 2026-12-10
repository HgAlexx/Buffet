local _, ns = ...

--[[
    Special char must be escaped for:
    - ThousandSeparator
    - Patterns
--]]

-- Imports
local Utility = ns.Utility

if Utility.IsCataclysm and GetLocale() == "zhCN" then
    -- Local namespace
    local Locales = {}

    Locales.ThousandSeparator = ","

    Locales.KeyWords = {}
    Locales.KeyWords.Use = "使用"
    Locales.KeyWords.Restores = "恢复"
    Locales.KeyWords.Heals = "恢复"
    Locales.KeyWords.ConjuredItem = "魔法制造"
    Locales.KeyWords.Health = "生命值"
    Locales.KeyWords.Life = "生命"
    Locales.KeyWords.Damage = "生命值"
    Locales.KeyWords.Mana = "法力值"
    Locales.KeyWords.WellFed = "进食充分"
    Locales.KeyWords.OverTime = "每秒恢复"
    Locales.KeyWords.Bandage = "急救"
    Locales.KeyWords.FoodAndDrink = "保持坐姿"

    Locales.Patterns = {}
    Locales.Patterns.OverTime = { "在(%d+)秒内", "持续(%d+)秒", "在(%d+)秒" }

    Locales.Patterns.Bandage = {
        {
            pattern = "在([%d%.]+)秒.-恢复[^%d,]*([%d,%.]+)点生命值",
            healthIndex = 2,
            manaIndex = nil,
            pct = false
        },
    }

    Locales.Patterns.HealthAndMana = {
        -- "Restores X health and Y mana" and the reverse order
        {
            pattern = "([%d,%.]+)点生命值和([%d,%.]+)点法力值",
            healthIndex = 1,
            manaIndex = 2,
            pct = false
        },
        {
            pattern = "([%d,%.]+)点法力值和([%d,%.]+)点生命值",
            healthIndex = 2,
            manaIndex = 1,
            pct = false
        },
        -- Range form: X to Y health ... A to B mana (ExtractValue averages the two)
        {
            pattern = "([%d,%.]+)到([%d,%.]+)点生命值.-([%d,%.]+)到([%d,%.]+)点法力值",
            healthIndex = { 1, 2 },
            manaIndex = { 3, 4 },
            pct = false
        },
        {
            pattern = "([%d,%.]+)到([%d,%.]+)点法力值.-([%d,%.]+)到([%d,%.]+)点生命值",
            healthIndex = { 3, 4 },
            manaIndex = { 1, 2 },
            pct = false
        },
        -- Percentage form
        {
            pattern = "([%d,%.]+)%%的生命值和法力值",
            healthIndex = 1,
            manaIndex = 1,
            pct = true
        },
    }

    Locales.Patterns.Health = {
        -- "Restores X to Y health" (health potions)
        {
            pattern = "([%d,%.]+)到([%d,%.]+)点生命值",
            healthIndex = { 1, 2 },
            manaIndex = nil,
            pct = false
        },
        -- "Restores X health over N sec" (food/bandages: duration first, value second)
        {
            pattern = "在([%d%.]+)秒.-恢复[^%d,]*([%d,%.]+)点生命值",
            healthIndex = 2,
            manaIndex = nil,
            pct = false
        },
        -- "Restores X health" (instant)
        {
            pattern = "恢复([%d,%.]+)点生命值",
            healthIndex = 1,
            manaIndex = nil,
            pct = false
        },
    }

    Locales.Patterns.Mana = {
        -- "Restores X to Y mana" (mana potions)
        {
            pattern = "([%d,%.]+)到([%d,%.]+)点法力值",
            healthIndex = nil,
            manaIndex = { 1, 2 },
            pct = false
        },
        -- "Restores X mana over N sec" (drinks)
        {
            pattern = "在([%d%.]+)秒.-恢复[^%d,]*([%d,%.]+)点法力值",
            healthIndex = nil,
            manaIndex = 2,
            pct = false
        },
        -- "Restores X mana" (instant)
        {
            pattern = "恢复([%d,%.]+)点法力值",
            healthIndex = nil,
            manaIndex = 1,
            pct = false
        },
    }

    -- Export
    ns.Locales = Locales
end
