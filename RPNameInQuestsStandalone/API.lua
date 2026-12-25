local L = LibStub("AceLocale-3.0"):GetLocale("RPNameInQuestsStandaloneAddonLocale")

RPNameInQuestsStandaloneAddon.API = {}

function RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(strict)

	local shouldPrevent = false
	
	if (RPNameInQuestsStandaloneAddon.API:IsEncounterInProgress()) then
		shouldPrevent = true
	end
			
	--Should we not try to edit text right now?
	if (shouldPrevent == true) 
	or (C_ChatInfo and C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown()) then
		return true
	else
		return false
	end
	
end


function RPNameInQuestsStandaloneAddon.API:IsEncounterInProgress()

	if IsEncounterInProgress then
		return IsEncounterInProgress()
	elseif C_InstanceEncounter and C_InstanceEncounter.IsEncounterInProgress then
		return C_InstanceEncounter.IsEncounterInProgress()
	else
		return false
	end

end


function RPNameInQuestsStandaloneAddon.API:QuestTextAddonDetected()
	-- List addons here that use functions such as GetQuestText 
	-- https://www.townlong-yak.com/globe/wut/#q:GetQuestText
	return (
		C_AddOns.IsAddOnLoaded("BelphiesQuestLog") or
		C_AddOns.IsAddOnLoaded("Immersion") or
		C_AddOns.IsAddOnLoaded("Interaction") or
		C_AddOns.IsAddOnLoaded("LoreJournal") or
		C_AddOns.IsAddOnLoaded("GossipChatter") or
		C_AddOns.IsAddOnLoaded("GossipTTS") or
		C_AddOns.IsAddOnLoaded("MidnightUI") or
		C_AddOns.IsAddOnLoaded("Queso") or
		C_AddOns.IsAddOnLoaded("QuestHistory") or
		C_AddOns.IsAddOnLoaded("QuestSpeaker") or
		C_AddOns.IsAddOnLoaded("QuestTTS") or
		C_AddOns.IsAddOnLoaded("ScrollingQuestText") or
		C_AddOns.IsAddOnLoaded("Skits") or
		C_AddOns.IsAddOnLoaded("Storyline") or
		C_AddOns.IsAddOnLoaded("StoryQuest") or
		C_AddOns.IsAddOnLoaded("BravUI") or
		C_AddOns.IsAddOnLoaded("TypeToMe") or 
		C_AddOns.IsAddOnLoaded("TypeToMeClassic")
	)
	
end


function RPNameInQuestsStandaloneAddon.API:GetFullRPName(getFullName)

	getFullName = getFullName or false
	
	if (getFullName) then
		if (RPNameInQuestsStandaloneAddon.db.char.whichRPNameText ~= "") then
			return RPNameInQuestsStandaloneAddon.db.char.whichRPNameText
		else
			return RPNameInQuestsStandaloneAddon:GetPlayerOOCName()
		end
	else
		if (RPNameInQuestsStandaloneAddon.db.char.whichRPName == 2) then
			return RPNameInQuestsStandaloneAddon:GetPlayerOOCLastName() or RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()
		elseif (RPNameInQuestsStandaloneAddon.db.char.whichRPName == 3) then
			return (RPNameInQuestsStandaloneAddon:GetPlayerOOCName())
		elseif (RPNameInQuestsStandaloneAddon.db.char.whichRPName == 99) then
			return (RPNameInQuestsStandaloneAddon.db.char.whichRPNameText or RPNameInQuestsStandaloneAddon:GetPlayerOOCName())
		else
			return RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()
		end
	end

end


--Rename Character
function RPNameInQuestsStandaloneAddon.API:RPNameRename(textToRename, renameFullName)

	local renameFullName = renameFullName or false
		
	if (canaccessvalue and not canaccessvalue(textToRename)) then
		return textToRename
	end
	
	if RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
		return textToRename
	end

	local thisTextToReturn = textToRename
	
	--rename char
	local thisCharName = RPNameInQuestsStandaloneAddon.API:GetFullRPName(renameFullName)
			
	if (thisCharName == "") then
		--empty, do nothing
		thisCharName = RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()
	else
	
		if (RPNameInQuestsStandaloneAddon.db.global.advanced.altRPNameReplacement == true) then
			if (textToRename) then
				
				if (RPNameInQuestsStandaloneAddon.db.char.namePunctuation == true) then
				
					--textToRename = textToRename:gsub(string.upper(", " .. RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()),string.upper(", " .. thisCharName))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ","),string.upper(thisCharName .. ","))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%."),string.upper(thisCharName .. "."))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%?"),string.upper(thisCharName .. "?"))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "!"),string.upper(thisCharName .. "!"))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ";"),string.upper(thisCharName .. ";"))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ":"),string.upper(thisCharName .. ":"))
				
					--textToRename = textToRename:gsub(", " .. RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName(),", " .. thisCharName)
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "," ,thisCharName .. ",")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%." ,thisCharName .. ".")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%?" ,thisCharName .. "?")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "!" ,thisCharName .. "!")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ";" ,thisCharName .. ";")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ":" ,thisCharName .. ":")
				
				else
					
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()), string.upper(thisCharName))
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName(), thisCharName)
				
				end
			
				
			end
		
		else
		
			if (RPNameInQuestsStandaloneAddon.db.char.namePunctuation == true) then
			
				if (textToRename and not(string.find(textToRename, string.upper(thisCharName)  .. "%A"))) then
				
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ","),string.upper(thisCharName .. ","))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%."),string.upper(thisCharName .. "."))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%?"),string.upper(thisCharName .. "?"))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "!"),string.upper(thisCharName .. "!"))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ";"),string.upper(thisCharName .. ";"))
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ":"),string.upper(thisCharName .. ":"))
				
				end
				
				if (textToRename and not(string.find(textToRename, thisCharName  .. "%A"))) then
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "," ,thisCharName .. ",")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%." ,thisCharName .. ".")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "%?" ,thisCharName .. "?")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. "!" ,thisCharName .. "!")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ";" ,thisCharName .. ";")
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName() .. ":" ,thisCharName .. ":")
				end
			
			else
				
				if (textToRename and not(string.find(textToRename, string.upper(thisCharName)  .. "%A"))) then
					textToRename = textToRename:gsub(string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()), string.upper(thisCharName))
				end
				if (textToRename and not(string.find(textToRename, thisCharName  .. "%A"))) then
					textToRename = textToRename:gsub(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName(), thisCharName)
				end
			
			end
		
		end
		
	end
	thisTextToReturn = textToRename

	return thisTextToReturn
	
end


-- Return RP Name
function RPNameInQuestsStandaloneAddon.API:ReturnRPName(renameFullName)

	renameFullName = renameFullName or false

	return RPNameInQuestsStandaloneAddon.API:GetFullRPName(renameFullName)
	
end

-- Purposely Blank
function RPNameInQuestsStandaloneAddon.API:ReturnRPNameUnit(thisUnit, withTitle)
	thisUnit = thisUnit or "player"
	return UnitName(thisUnit)
end


--Rename Race
function RPNameInQuestsStandaloneAddon.API:RPRaceRename(textToRename)

	if (canaccessvalue and not canaccessvalue(textToRename)) then
		return textToRename
	end
	
	if RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
		return textToRename
	end
	
	local thisTextToReturn = textToRename
	local thisRaceName = RPNameInQuestsStandaloneAddon.API:ReturnRPRace()
	
	--If not OOC Race Name
	if (RPNameInQuestsStandaloneAddon.db.char.customRaceName ~= 1) then
		
		if (RPNameInQuestsStandaloneAddon.db.global.questText.textModRaceClassPunctuation == true) then
		
			thisTextToReturn = thisTextToReturn:gsub(", " .. RPNameInQuestsStandaloneAddon.RaceToChange,", " .. thisRaceName)
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.RaceToChange .. "," ,thisRaceName .. ",")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.RaceToChange .. "%." ,thisRaceName .. ".")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.RaceToChange .. "%?" ,thisRaceName .. "?")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.RaceToChange .. "!" ,thisRaceName .. "!")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.RaceToChange .. ";" ,thisRaceName .. ";")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.RaceToChange .. ":" ,thisRaceName .. ":")
			
			thisTextToReturn = thisTextToReturn:gsub(string.lower(", " .. RPNameInQuestsStandaloneAddon.RaceToChange),string.lower(", " .. thisRaceName))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.RaceToChange .. ","),string.lower(thisRaceName .. ","))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.RaceToChange .. "%."),string.lower(thisRaceName .. "."))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.RaceToChange .. "%?"),string.lower(thisRaceName .. "?"))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.RaceToChange .. "!"),string.lower(thisRaceName .. "!"))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.RaceToChange .. ";"),string.lower(thisRaceName .. ";"))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.RaceToChange .. ":"),string.lower(thisRaceName .. ":"))
			
			thisTextToReturn = thisTextToReturn:gsub(string.upper(", " .. RPNameInQuestsStandaloneAddon.RaceToChange),string.upper(", " .. thisRaceName))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.RaceToChange .. ","),string.upper(thisRaceName .. ","))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.RaceToChange .. "%."),string.upper(thisRaceName .. "."))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.RaceToChange .. "%?"),string.upper(thisRaceName .. "?"))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.RaceToChange .. "!"),string.upper(thisRaceName .. "!"))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.RaceToChange .. ";"),string.upper(thisRaceName .. ";"))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.RaceToChange .. ":"),string.upper(thisRaceName .. ":"))
		
		else
		
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.RaceToChange,thisRaceName)
			
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.RaceToChange),string.lower(thisRaceName))
			
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.RaceToChange),string.upper(thisRaceName))
		
		end

	end
	
	return thisTextToReturn
	
end


function RPNameInQuestsStandaloneAddon.API:ReturnRPRace()
	
	if RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
		return UnitRace("player")
	end
	
	if (RPNameInQuestsStandaloneAddon.db.char.customRaceName ~= 1 and RPNameInQuestsStandaloneAddon.db.char.customRaceNameText ~= "") then
		return RPNameInQuestsStandaloneAddon.db.char.customRaceNameText
	else
		return UnitRace("player")
	end
	
end


--Rename Class
function RPNameInQuestsStandaloneAddon.API:RPClassRename(textToRename)
 
	if (canaccessvalue and not canaccessvalue(textToRename)) then
		return textToRename
	end
 
	if RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
		return textToRename
	end

	local thisTextToReturn = textToRename
	local thisClassName = RPNameInQuestsStandaloneAddon.API:ReturnRPClass()

	--If not OOC Class Name
	if (RPNameInQuestsStandaloneAddon.db.char.customClassName ~= 1) then
	
		if (RPNameInQuestsStandaloneAddon.db.global.questText.textModRaceClassPunctuation == true) then
			--Replace text next to punctuation
			
			thisTextToReturn = thisTextToReturn:gsub(", " .. RPNameInQuestsStandaloneAddon.ClassToChange,", " ..thisClassName)
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.ClassToChange .. ",",thisClassName .. ",")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.ClassToChange .. "%.",thisClassName .. ".")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.ClassToChange .. "%?",thisClassName .. "?")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.ClassToChange .. "!",thisClassName .. "!")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.ClassToChange .. ";",thisClassName .. ";")
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.ClassToChange .. ":",thisClassName .. ":")
		
			thisTextToReturn = thisTextToReturn:gsub(string.lower(", " .. RPNameInQuestsStandaloneAddon.ClassToChange),string.lower(", " .. thisClassName))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.ClassToChange .. ","),string.lower(thisClassName .. ","))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.ClassToChange .. "%."),string.lower(thisClassName .. "."))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.ClassToChange .. "%?"),string.lower(thisClassName .. "?"))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.ClassToChange .. "!"),string.lower(thisClassName .. "!"))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.ClassToChange .. ";"),string.lower(thisClassName .. ";"))
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.ClassToChange .. ":"),string.lower(thisClassName .. ":"))
			
			thisTextToReturn = thisTextToReturn:gsub(string.upper(", " .. RPNameInQuestsStandaloneAddon.ClassToChange),string.upper(", " .. thisClassName))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.ClassToChange .. ","),string.upper(thisClassName .. ","))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.ClassToChange .. "%."),string.upper(thisClassName .. "."))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.ClassToChange .. "%?"),string.upper(thisClassName .. "?"))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.ClassToChange .. "!"),string.upper(thisClassName .. "!"))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.ClassToChange .. ";"),string.upper(thisClassName .. ";"))
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.ClassToChange .. ":"),string.upper(thisClassName .. ":"))
				
		else
		
			thisTextToReturn = thisTextToReturn:gsub(RPNameInQuestsStandaloneAddon.ClassToChange,thisClassName)
			
			thisTextToReturn = thisTextToReturn:gsub(string.lower(RPNameInQuestsStandaloneAddon.ClassToChange),string.lower(thisClassName))
			
			thisTextToReturn = thisTextToReturn:gsub(string.upper(RPNameInQuestsStandaloneAddon.ClassToChange),string.upper(thisClassName))
		
		end

	end

	return thisTextToReturn

end
	
	
--Return Class Name
function RPNameInQuestsStandaloneAddon.API:ReturnRPClass()
 
	if RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
		return UnitClass("player")
	end

	if (RPNameInQuestsStandaloneAddon.db.char.customClassName ~= 1 and RPNameInQuestsStandaloneAddon.db.char.customClassNameText ~= "") then
		return RPNameInQuestsStandaloneAddon.db.char.customClassNameText
	else
		return UnitClass("player")
	end

end


--Complete Rename Function
function RPNameInQuestsStandaloneAddon.API:CompleteRename(textToRename)
	
	if (canaccessvalue and not canaccessvalue(textToRename)) then
		return textToRename
	end

	if RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
		return textToRename
	end

	local thisRenamedText = textToRename or ""
	
	--CharacterName
	if (RPNameInQuestsStandaloneAddon.db.char.whichRPName ~= 1) then
	
		-- Find out if TRP3 Name is a short version of OOC Name
		lengthOfOOCName = string.len(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName())
		lengthOfTRP3Name = string.len(RPNameInQuestsStandaloneAddon.API:RPNameRename(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName(), true))
		
	
		if (lengthOfTRP3Name >= lengthOfOOCName) then
			if (strmatch(thisRenamedText, RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()) and (not (strmatch(thisRenamedText, RPNameInQuestsStandaloneAddon.API:ReturnRPName(true))))) then
				thisRenamedText =  RPNameInQuestsStandaloneAddon.API:RPNameRename(thisRenamedText)
			end
			
			if (strmatch(thisRenamedText, string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName())) and (not (strmatch(thisRenamedText, RPNameInQuestsStandaloneAddon.API:ReturnRPName(true))))) then
				thisRenamedText =  RPNameInQuestsStandaloneAddon.API:RPNameRename(thisRenamedText, false, true)
			end
			
		else
			if (strmatch(thisRenamedText, RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName())) then
				thisRenamedText =  RPNameInQuestsStandaloneAddon.API:RPNameRename(thisRenamedText)
			end
			if (strmatch(thisRenamedText, string.upper(RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()))) then
				thisRenamedText =  RPNameInQuestsStandaloneAddon.API:RPNameRename(thisRenamedText, false, true)
			end
		end
	end
	
	--ClassName
	if (RPNameInQuestsStandaloneAddon.db.char.customClassName ~= 1) then
		thisRenamedText = RPNameInQuestsStandaloneAddon.API:RPClassRename(thisRenamedText)
	end
	
	--RaceName
	if (RPNameInQuestsStandaloneAddon.db.char.customRaceName ~= 1) then
		thisRenamedText = RPNameInQuestsStandaloneAddon.API:RPRaceRename(thisRenamedText)
	end

	
	return thisRenamedText

end



-- Return true or false if this type of text is being modified by this addon.
function RPNameInQuestsStandaloneAddon.API:IsTextModifierEnabled(thisTextModifier)
	
	thisTextModifier = tostring(thisTextModifier) or ""
	
	if (string.lower(thisTextModifier) == "questdialog") then
		return RPNameInQuestsStandaloneAddon.db.global.questText.textModQuestDialog
	elseif (string.lower(thisTextModifier) == "npcspeech") then
		return RPNameInQuestsStandaloneAddon.db.global.questText.textModNPCSpeech
	elseif (string.lower(thisTextModifier) == "textitems") then
		return RPNameInQuestsStandaloneAddon.db.global.questText.textModTextItems
	elseif (string.lower(thisTextModifier) == "mailbox") then
		return RPNameInQuestsStandaloneAddon.db.global.questText.textModMailbox
	else
		RPNameInQuestsStandaloneAddon:Print("IsTextModifierEnabled: Should be one of the following strings: 'questdialog','npcspeech','textitems','mailbox'.")
		return
	end
		
end


-- Return true or false if the player's name, race or class is being modified by this addon. False if the player's OOC name/race/class is being used, true if using the addon data.
function RPNameInQuestsStandaloneAddon.API:IsUsingModifiedTextForType(thisTextType)
	
	thisTextType = tostring(thisTextType) or ""
	
	if (string.lower(thisTextType) == "name") then
		return RPNameInQuestsStandaloneAddon.db.char.whichRPName == 1 and false or true
	elseif (string.lower(thisTextType) == "class") then
		return RPNameInQuestsStandaloneAddon.db.char.customClassName == 1 and false or true
	elseif (string.lower(thisTextType) == "race") then
		return RPNameInQuestsStandaloneAddon.db.char.customRaceName == 1 and false or true
	else
		RPNameInQuestsStandaloneAddon:Print("IsUsingModifiedTextForType: Should be one of the following strings: 'name','class','race'.")
		return
	end
		
end