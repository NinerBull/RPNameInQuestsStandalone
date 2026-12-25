local L = LibStub("AceLocale-3.0"):GetLocale("RPNameInQuestsStandaloneAddonLocale")

-- Aliases for the TRP3 version of the addon. Only does something if the TRP3 RP Name addon is not installed/enabled.
function RPNameInQuestsStandaloneAddon:CreateTRPAPIAliases()

	if (not RPNameInQuestsStandaloneAddon:IsTRP3ModuleEnabled() and not (TRP3RPNameInQuests and TRP3RPNameInQuests.API)) then

		TRP3RPNameInQuests = {
			API = {}
		}
		
		function TRP3RPNameInQuests.API:ShouldNotEditText(strict)
			return RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(strict)
		end
		
		function TRP3RPNameInQuests.API:IsEncounterInProgress()
			return RPNameInQuestsStandaloneAddon.API:IsEncounterInProgress()
		end
		
		function TRP3RPNameInQuests.API:QuestTextAddonDetected()
			return RPNameInQuestsStandaloneAddon.API:QuestTextAddonDetected()
		end

		function TRP3RPNameInQuests.API:GetFullRPName(getFullName)
			return RPNameInQuestsStandaloneAddon.API:GetFullRPName(getFullName)
		end
		
		function TRP3RPNameInQuests.API:RPNameRename(textToRename, renameFullName)
			return RPNameInQuestsStandaloneAddon.API:RPNameRename(textToRename, renameFullName)
		end
		
		function TRP3RPNameInQuests.API:ReturnRPName(renameFullName)
			return RPNameInQuestsStandaloneAddon.API:ReturnRPName(renameFullName)
		end
		
		function TRP3RPNameInQuests.API:ReturnRPNameUnit(thisUnit, withTitle)
			return RPNameInQuestsStandaloneAddon.API:ReturnRPNameUnit(thisUnit, withTitle)
		end
		
		function TRP3RPNameInQuests.API:RPRaceRename(textToRename)
			return RPNameInQuestsStandaloneAddon.API:RPRaceRename(textToRename)
		end
		
		function TRP3RPNameInQuests.API:ReturnRPRace()
			return RPNameInQuestsStandaloneAddon.API:ReturnRPRace()
		end
		
		function TRP3RPNameInQuests.API:RPClassRename(textToRename)
			return RPNameInQuestsStandaloneAddon.API:RPClassRename(textToRename)
		end
		
		function TRP3RPNameInQuests.API:ReturnRPClass()
			return RPNameInQuestsStandaloneAddon.API:ReturnRPClass()
		end
		
		function TRP3RPNameInQuests.API:CompleteRename(textToRename)
			return RPNameInQuestsStandaloneAddon.API:CompleteRename(textToRename)
		end
		
		function TRP3RPNameInQuests.API:IsTextModifierEnabled(thisTextModifier)
			return RPNameInQuestsStandaloneAddon.API:IsTextModifierEnabled(thisTextModifier)
		end
		
		function TRP3RPNameInQuests.API:IsUsingModifiedTextForType(thisTextType)
			return RPNameInQuestsStandaloneAddon.API:IsUsingModifiedTextForType(thisTextType)
		end

		-- For DialogueUI
		function TRP3_RPNameInQuests_CompleteRename(textToRename)
			return RPNameInQuestsStandaloneAddon.API:CompleteRename(textToRename)
		end
		

	end

end