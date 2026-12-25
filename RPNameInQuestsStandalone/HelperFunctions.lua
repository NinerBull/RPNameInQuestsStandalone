local L = LibStub("AceLocale-3.0"):GetLocale("RPNameInQuestsStandaloneAddonLocale")

function RPNameInQuestsStandaloneAddon:ToBoolean(str)
	local bool = false
	if (str == "true" or str == true) then
		bool = true
	end
	return bool
end


function RPNameInQuestsStandaloneAddon:IsRetail() -- Retail
	return (WOW_PROJECT_ID == WOW_PROJECT_MAINLINE) or false
end

function RPNameInQuestsStandaloneAddon:IsForever() -- Forever
	return (WOW_PROJECT_ID == WOW_PROJECT_CAMELOT) or false
end

function RPNameInQuestsStandaloneAddon:IsModern() -- Mainline, either Retail or Forever
	return (self:IsRetail() or self:IsForever())
end

function RPNameInQuestsStandaloneAddon:IsMainline() -- Alias for above
	return (self:IsModern())
end

function RPNameInQuestsStandaloneAddon:IsClassicAny() -- Not Retail or Forever
	return (not self:IsModern()) or false
end

function RPNameInQuestsStandaloneAddon:IsClassicProgression() -- MoP Classic
	return (WOW_PROJECT_ID == WOW_PROJECT_MISTS_CLASSIC) or false
end

function RPNameInQuestsStandaloneAddon:IsClassicWrath() -- Wrath Classic
	return (WOW_PROJECT_ID == WOW_PROJECT_WRATH_CLASSIC) or false
end

function RPNameInQuestsStandaloneAddon:IsClassicTBC() -- TBC Classic
	return (WOW_PROJECT_ID == WOW_PROJECT_BURNING_CRUSADE_CLASSIC) or false
end

function RPNameInQuestsStandaloneAddon:IsClassicVanilla() -- Era
	return (WOW_PROJECT_ID == WOW_PROJECT_CLASSIC) or false
end

function RPNameInQuestsStandaloneAddon:IsClassicEra() -- Era
	return (WOW_PROJECT_ID == WOW_PROJECT_CLASSIC) or false
end

function RPNameInQuestsStandaloneAddon:IsUsingGamepadUI()
	return(InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled() == true)
end

function RPNameInQuestsStandaloneAddon:IsTRP3ModuleEnabled()
	if (C_AddOns.IsAddOnLoaded("tRP3_RPNameInQuests")) then
		return(TRP3_API and TRP3_API.module.isModuleLoaded("trp3_rpnameinquests"))
	end
end

function RPNameInQuestsStandaloneAddon:IsCommonCharName()
	return (UnitNameUnmodified("player") == "The" 
		or UnitNameUnmodified("player") == "An" 
		or UnitNameUnmodified("player") == "It"
		or UnitNameUnmodified("player") == "Mr"
		or UnitNameUnmodified("player") == "Mrs"
		or UnitNameUnmodified("player") == "Miss"
		or UnitNameUnmodified("player") == "Sir"
		or UnitNameUnmodified("player") == "Lord"
		or UnitNameUnmodified("player") == "Lady"
		or UnitNameUnmodified("player") == "Count"
		or UnitNameUnmodified("player") == "Countess"
		or UnitNameUnmodified("player") == "Seer"
	)
end
