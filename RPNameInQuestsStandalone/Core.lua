RPNameInQuestsStandaloneAddon = LibStub("AceAddon-3.0"):NewAddon("RPNameInQuestsStandaloneAddon", "AceEvent-3.0", "AceConsole-3.0")
RPNameInQuestsStandaloneAddon.AceGUI = LibStub("AceGUI-3.0")
--RPNameInQuestsStandaloneAddon.LibSerialize = LibStub("LibSerialize")
--RPNameInQuestsStandaloneAddon.LibDeflate = LibStub:GetLibrary("LibDeflate")
local L = LibStub("AceLocale-3.0"):GetLocale("RPNameInQuestsStandaloneAddonLocale")
local AC = LibStub("AceConfig-3.0")
local ACD = LibStub("AceConfigDialog-3.0")

RPNameInQuestsStandaloneAddon.RaceToChange = UnitRace("player")
RPNameInQuestsStandaloneAddon.ClassToChange = UnitClass("player")

function RPNameInQuestsStandaloneAddon:OnInitialize()

	self.db = LibStub("AceDB-3.0"):New("RPNameInQuestsStandaloneDB", RPNameInQuestsStandaloneAddon:GenerateDefaultDB(), true)
	
end

function RPNameInQuestsStandaloneAddon:OnEnable()

		
	self:RegisterChatCommand("rpname", "SlashCommand")

	if (not self:IsTRP3ModuleEnabled()) then
		
		self:GenerateOptions()
		AC:RegisterOptionsTable("RPNameInQuestsStandaloneAddon_Options", self.optionsData)
		self.optionsFrame = ACD:AddToBlizOptions("RPNameInQuestsStandaloneAddon_Options", L["RPNAME_ADDONNAME_SHORT"])
		
		self:SetUpAddonCompartment()

		local eventRegisterArray = {
			"ITEM_TEXT_READY",
			"UNIT_NAME_UPDATE",
			"ADDON_LOADED",
			"PLAYER_ENTERING_WORLD",
			"PLAYER_LOGOUT",
			"GOSSIP_SHOW",
			"CHAT_MSG_TEXT_EMOTE",
			"MAIL_INBOX_UPDATE",
			"KNOWN_TITLES_UPDATE"
		}
		
		for _, thisEvent in pairs(eventRegisterArray) do
			if (C_EventUtils.IsEventValid(thisEvent) and self[thisEvent]) then
				self:RegisterEvent(thisEvent)
			end
		end
		
		-- Minimap Button
		--self.LDBIcon:Register("AWI", self.LDB, self.db.global.minimapButton)
		
		
		if (self:IsModern()) then
			-- Some allied races use a different race name in quest text rather than their full race name
			local thisPlayerRaceName, thisPlayerRaceFile, thisPlayerRaceID = UnitRace("player")
			
			local thisActualRaceInfo = {}
			
			if (thisPlayerRaceID == 28) then -- Highmountain Tauren
				thisActualRaceInfo = C_CreatureInfo.GetRaceInfo(6)
			end
			
			if (thisPlayerRaceID == 30) then -- Lightforged Draenei
				 thisActualRaceInfo = C_CreatureInfo.GetRaceInfo(11)
			end
			
			if (thisPlayerRaceID == 31) then -- Zandalari Troll
				thisActualRaceInfo.raceName = strtrim(string.sub(thisPlayerRaceName, string.find(thisPlayerRaceName, " [^ ]*$"))) --RPNameInQuestsStandaloneAddon.RaceToChange:match("(%w+)(.*)")
			end
			
			if (thisPlayerRaceID == 34) then -- Dark Iron Dwarf
				thisActualRaceInfo = C_CreatureInfo.GetRaceInfo(3)
			end
			
			if (thisPlayerRaceID == 36) then -- Mag'har Orc
				 thisActualRaceInfo = C_CreatureInfo.GetRaceInfo(2)
			end
			
			if (thisPlayerRaceID == 95 or thisPlayerRaceID == 96) then -- Skyborne
				 thisActualRaceInfo.raceName = strtrim(string.sub(thisPlayerRaceName, string.find(thisPlayerRaceName, " [^ ]*$")))
			end
			
			if (thisActualRaceInfo.raceName ~= nil) then
				self.RaceToChange = thisActualRaceInfo.raceName
			end
			
		end
		
		
		
		-- Hooks
		
		-- Quests, Dialog, Gossip Etc.
		if (self.db.global.questText.textModQuestDialog == true) then
		
			-- If Kerzo Classic Quest Log is Installed
			if (C_AddOns.IsAddOnLoaded("Kerzo Classic Quest Log")) then
				GetQuestLogQuestTextRPNameQuestText = GetQuestLogQuestText
				GetQuestLogQuestText = function(...) 
					local questDescription, questObjectives = GetQuestLogQuestTextRPNameQuestText(...)
					if (C_AddOns.IsAddOnLoaded("totalRP3") and (KerzosQuestLog and KerzosQuestLog.cfg and KerzosQuestLog.cfg.HabilitarIntegracionTRP3 == true)) then
						-- Do not modify Quest Text if Kerzo's modification is enabled
						return questDescription, questObjectives
					else
						return RPNameInQuestsStandaloneAddon.API:CompleteRename(questDescription), questObjectives
					end
					
				end
			end
			
			-- Regular Quest Window
			if (QuestInfo_Display) then
				hooksecurefunc("QuestInfo_Display", function()
					local thisQuestDescription = QuestInfoDescriptionText:GetText()
					if (thisQuestDescription ~= nil) then
						QuestInfoDescriptionText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(thisQuestDescription))
					end
				end)
			end
			
			
			-- Classic
			if (QuestLog_UpdateQuestDetails) then
				hooksecurefunc("QuestLog_UpdateQuestDetails", function()
					local thisQuestDescription = QuestLogQuestDescription:GetText()
					if (thisQuestDescription ~= nil) then
						QuestLogQuestDescription:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(thisQuestDescription))
					end
				end)
			end

			
			
			if ((self.db.global.advanced.qtModMethod == 1 and not RPNameInQuestsStandaloneAddon.API:QuestTextAddonDetected()) or self.db.global.advanced.qtModMethod == 2) then
				-- Use Hooks
				
				-- Gossip Text
				--[[hooksecurefunc(C_GossipInfo, "GetText", function()
					pcall(function()
						if (not InCombatLockdown()) then
							
						end
					end)
				end)]]
				
				-- Quest Description Text
				hooksecurefunc(QuestInfoDescriptionText, "SetText", function()
					pcall(function()
						if (not InCombatLockdown()) then
							local questDescription;
							if ( QuestInfoFrame and QuestInfoFrame.questLog ) then
								questDescription = GetQuestLogQuestText();
							else
								questDescription = GetQuestText();
							end
							QuestInfoDescriptionText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(questDescription))
						end
					end)
				end)
				
				-- Greeting Text
				hooksecurefunc(GreetingText, "SetText", function()
					pcall(function()
						if (not InCombatLockdown()) then
							GreetingText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(GetGreetingText()));
						end
					end)
				end)
				
				-- Quest Progress Text
				hooksecurefunc(QuestProgressText, "SetText", function()
					pcall(function()
						if (not InCombatLockdown()) then
							QuestProgressText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(GetProgressText()));
						end
					end)
				end)
				
				-- Quest Reward Text
				hooksecurefunc(QuestInfoRewardText, "SetText", function()
					pcall(function()
						if (not InCombatLockdown()) then
							QuestInfoRewardText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(GetRewardText()));
						end
					end)
				end)
				

			else
				-- Function Replacement
						
				-- Get Gossip Text
				RPNameInQuestsStandaloneAddon.C_GossipInfoGetTextHook = C_GossipInfo.GetText
				C_GossipInfo.GetText = function (...)
					local thisGossipText = RPNameInQuestsStandaloneAddon:C_GossipInfoGetTextHook()
					return RPNameInQuestsStandaloneAddon.API:CompleteRename(thisGossipText)
				end
				

				-- Get Greeting Text
				RPNameInQuestsStandaloneAddon.GetGreetingTextHook = GetGreetingText
				GetGreetingText = function (...)
					local thisGreetingText = RPNameInQuestsStandaloneAddon:GetGreetingTextHook()
					return RPNameInQuestsStandaloneAddon.API:CompleteRename(thisGreetingText)
				end


				-- Get Quest Text
				RPNameInQuestsStandaloneAddon.GetQuestTextHook = GetQuestText
				GetQuestText = function (...)
					local thisQuestText = RPNameInQuestsStandaloneAddon:GetQuestTextHook()
					return RPNameInQuestsStandaloneAddon.API:CompleteRename(thisQuestText)
				end


				-- Get Quest Progress Text
				RPNameInQuestsStandaloneAddon.GetProgressTextHook = GetProgressText
				GetProgressText = function (...)
					local thisProgressText = RPNameInQuestsStandaloneAddon:GetProgressTextHook()
					return RPNameInQuestsStandaloneAddon.API:CompleteRename(thisProgressText)
				end



				-- Get Quest Reward Text
				RPNameInQuestsStandaloneAddon.GetRewardTextHook = GetRewardText
				GetRewardText = function (...)
					local thisRewardText = RPNameInQuestsStandaloneAddon:GetRewardTextHook()
					return RPNameInQuestsStandaloneAddon.API:CompleteRename(thisRewardText)
				end


				-- Gossip Options
				RPNameInQuestsStandaloneAddon.GetGossipOptions = C_GossipInfo.GetOptions
				C_GossipInfo.GetOptions = function (...)
					local thisGossipOptions = RPNameInQuestsStandaloneAddon:GetGossipOptions()
					for key, value in pairs(thisGossipOptions) do		
						thisGossipOptions[key]["name"] =  RPNameInQuestsStandaloneAddon.API:CompleteRename(thisGossipOptions[key]["name"])
					end
					return(thisGossipOptions)
				end
				
			end
			
		
			
		end --eo QuestDialog
		
		
		--Cinematic Subtitles
		hooksecurefunc(SubtitlesFrame, "AddSubtitle", function(...)
			if not RPNameInQuestsStandaloneAddon.API:ShouldNotEditText() then
				if (self.db.global.questText.textModNPCSpeech == true) then
					SubtitlesFrame.Subtitle1:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(SubtitlesFrame.Subtitle1:GetText()))
				end
			end
		end)

		

		
		-- Mail Window
		-- /Interface/FrameXML/MailFrame.lua
		if (self.db.global.questText.textModMailbox == true) then
			if (OpenMail_Update) then 
				hooksecurefunc("OpenMail_Update", function()
					if not RPNameInQuestsStandaloneAddon.API:ShouldNotEditText() then
						-- Retail
						if (RPNameInQuestsStandaloneAddon:IsModern()) then
							if ( not OpenMailFrame_IsValidMailID()) then
								return;
							else
								local bodyText, stationeryID1, stationeryID2, isTakeable, isInvoice, isConsortium = GetInboxText(InboxFrame.openMailID);
								
								if(bodyText) then
									OpenMailBodyText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(bodyText), true);
								end
							end
						else
							-- Classic
							if ( not InboxFrame.openMailID ) then
								return;
							else
								local bodyText, stationeryID1, stationeryID2, isTakeable, isInvoice = GetInboxText(InboxFrame.openMailID);
								
								if(bodyText) then
									OpenMailBodyText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(bodyText), true);
								end
							end
						end
					end

				end)
			end
		
		end
		
		
		-- Chat Filters
		local function ChatFilterFunc(self, thisEvent, thisMessage, thisNPC, thisLanguage, thisChannel, thisNPC2, ...)
		
			if (canaccessvalue and (not canaccessvalue(thisMessage) or not canaccessvalue(thisNPC))) then
				return --false, thisMessage, thisNPC, ...
			end

			if (C_ChatInfo and C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown()) then
				return --false, thisMessage, thisNPC, ...
			end
		
			if (RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true)) then
				return --false, thisMessage, thisNPC, ...
			end
			
			local thisNewMessage = RPNameInQuestsStandaloneAddon.API:CompleteRename(thisMessage)
			local thisNewNPC = RPNameInQuestsStandaloneAddon.API:RPNameRename(thisNPC)
			if (RPNameInQuestsStandaloneAddon.db.global.questText.textModNPCSpeech == true) then
				if (thisEvent == "CHAT_MSG_MONSTER_SAY" or thisEvent == "CHAT_MSG_MONSTER_YELL" or thisEvent ==  "CHAT_MSG_MONSTER_PARTY") then
					pcall(function () 
						RPNameInQuestsStandaloneAddon:ModSpeechBubbles()
					end) 
					
				end
			end
			
			--[[if (thisNPC2) then
				print(thisNPC2)
			end]]

			return false, thisNewMessage, thisNewNPC, thisLanguage, thisChannel, thisNPC2, ...
		
		end
		
		-- NPC Speech
		if (self.db.global.questText.textModNPCSpeech == true) then
			-- 12.0.0 Should be changed to ChatFrameUtil.AddMessageEventFilter
			ChatFrame_AddMessageEventFilter("CHAT_MSG_MONSTER_SAY", ChatFilterFunc) -- NPC /s Chat
			ChatFrame_AddMessageEventFilter("CHAT_MSG_MONSTER_YELL", ChatFilterFunc) -- NPC /y Chat
			ChatFrame_AddMessageEventFilter("CHAT_MSG_MONSTER_PARTY", ChatFilterFunc) -- NPC /p Chat
			ChatFrame_AddMessageEventFilter("CHAT_MSG_MONSTER_WHISPER", ChatFilterFunc) -- NPC /w Chat
			ChatFrame_AddMessageEventFilter("CHAT_MSG_MONSTER_EMOTE", ChatFilterFunc) -- NPC /e Chat
			ChatFrame_AddMessageEventFilter("CHAT_MSG_PING", ChatFilterFunc)
			ChatFrame_AddMessageEventFilter("CHAT_MSG_BG_SYSTEM_HORDE", ChatFilterFunc)
			ChatFrame_AddMessageEventFilter("CHAT_MSG_BG_SYSTEM_ALLIANCE", ChatFilterFunc)
			ChatFrame_AddMessageEventFilter("CHAT_MSG_BG_SYSTEM_NEUTRAL", ChatFilterFunc)
			ChatFrame_AddMessageEventFilter("CHAT_MSG_SKILL", ChatFilterFunc)
			ChatFrame_AddMessageEventFilter("CHAT_MSG_OPENING", ChatFilterFunc)
			ChatFrame_AddMessageEventFilter("CHAT_MSG_TRADESKILLS", ChatFilterFunc)
			ChatFrame_AddMessageEventFilter("CHAT_MSG_RAID_BOSS_EMOTE", ChatFilterFunc) -- NPC Boss /e Chat
			ChatFrame_AddMessageEventFilter("CHAT_MSG_RAID_BOSS_WHISPER", ChatFilterFunc) -- NPC Boss /w Chat
			ChatFrame_AddMessageEventFilter("CHAT_MSG_TEXT_EMOTE", ChatFilterFunc) -- Player /emote
			ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", ChatFilterFunc) -- System Messages
			
			
			-- Raid Boss Emote
			--[[hooksecurefunc("RaidNotice_AddMessage", function(noticeFrame, ...)
				noticeFrame.slot1:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(noticeFrame.slot1:GetText()))
				noticeFrame.slot2:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(noticeFrame.slot2:GetText()))
			end)]]
		
		end
		
		
		if ((RPNameInQuestsStandaloneAddon:IsModern()) and (self.db.global.questText.textModNPCSpeech == true)) then
		
			--Talking Head
			hooksecurefunc(TalkingHeadFrame, "PlayCurrent", function(self)
				if not RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
					C_Timer.After(0.3, function()
						--Talker Text
						self.TextFrame.Text:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(self.TextFrame.Text:GetText()))
					end);
				end
			end)
			
			-- Adventure Map
			C_AddOns.LoadAddOn("Blizzard_AdventureMap")
			hooksecurefunc(AdventureMapQuestChoiceDialog, "RefreshDetails", function(self)
				if not RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
					local _, descriptionText, _ = C_AdventureMap.GetQuestInfo(self.questID);
					if descriptionText then
						self.Details.Child.DescriptionText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(descriptionText));
					end
				end
			end)
					
		end
	
	end
	
	
	self:CreateTRPAPIAliases()

end


function RPNameInQuestsStandaloneAddon:SlashCommand(input, editbox)
	if (not self:IsTRP3ModuleEnabled()) then
		Settings.OpenToCategory(self.optionsFrame.name)
	else
		TRP3_API.navigation.openMainFrame();
		TRP3_API.navigation.page.setPage("trp3_rpnameinquests_config");
	end
end

function RPNameInQuestsStandaloneAddon:GetPlayerOOCName()
	
	if (RegionalUniqueNamesEnabled and RegionalUniqueNamesEnabled()) then
		return (string.join((Constants and Constants.CharacterNameSeparatorConsts and Constants.CharacterNameSeparatorConsts.CHARACTERNAME_SURNAME_SEPARATOR) or " ", self:GetPlayerOOCFirstName(), self:GetPlayerOOCLastName()))
	else
		return (self:GetPlayerOOCFirstName())
	end

end

function RPNameInQuestsStandaloneAddon:GetPlayerOOCFirstName()
	
	local thisFirstName, _ = UnitNameUnmodified("player")
	return (thisFirstName)
	
end

function RPNameInQuestsStandaloneAddon:GetPlayerOOCLastName()
	
	local _, thisLastName
	if (RegionalUniqueNamesEnabled and RegionalUniqueNamesEnabled()) then
		_, thisLastName = UnitNameUnmodified("player")
		return (thisLastName)
	end
	
end


-- Speech Bubbles
-- with Code Modified from https://www.wowinterface.com/forums/showpost.php?p=336696&postcount=2
function RPNameInQuestsStandaloneAddon:ModSpeechBubbles()

	if (not self:IsTRP3ModuleEnabled()) then
		--Slight timer so the bubble has chance to fade in
		C_Timer.After(.05, function()
			if not RPNameInQuestsStandaloneAddon.API:ShouldNotEditText(true) then
				for _, bubble in pairs(C_ChatBubbles.GetAllChatBubbles()) do -- This -should- only affect NPC speech bubbles, player speech bubbles are protected
					for i = 1, bubble:GetNumChildren() do
						local child = select(i, select(i, bubble:GetChildren()))
						if(child) then
							if (child:GetObjectType() == "Frame") and (child.String) and (child.Center) then
								for i = 1, child:GetNumRegions() do
									local region = select(i, child:GetRegions())
									if (region:GetObjectType() == "FontString") then
									
										local thisBubbleText = region:GetText()
										
										region:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(thisBubbleText))
										
										--Resize bubble to accomodate new text
										if (region:GetStringWidth() >= region:GetWrappedWidth()) then
											region:SetWidth(region:GetWrappedWidth())
										else
											--region:SetWidth(region:GetStringWidth())
											region:SetWidth(region:GetWrappedWidth())
										end
										
										
									end
								end
							end
						end
					end
				end
			end
		end)
	end
end


function RPNameInQuestsStandaloneAddon:ITEM_TEXT_READY(event, arg1, arg2)

	if (self.db.global.questText.textModTextItems) then

		local creator = ItemTextGetCreator();
		if ( creator ) then
			creator = "\n\n"..ITEM_TEXT_FROM.."\n"..creator.."\n";
			ItemTextPageText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(ItemTextGetText())..creator);
		else
			ItemTextPageText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(ItemTextGetText()));
		end
	
	end

end

function RPNameInQuestsStandaloneAddon:MAIL_INBOX_UPDATE(event, arg1, arg2)

	if not (OpenMail_Update) then	
		if ( not InboxFrame.openMailID ) then
			return;
		else
			local bodyText, stationeryID1, stationeryID2, isTakeable, isInvoice = GetInboxText(InboxFrame.openMailID);
			
			if(bodyText) then
				OpenMailBodyText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(bodyText), true);
			end
		end
	end

end


function RPNameInQuestsStandaloneAddon:GOSSIP_SHOW(event, arg1, arg2)

	if ((self.db.global.advanced.qtModMethod == 1 and not RPNameInQuestsStandaloneAddon.API:QuestTextAddonDetected()) or self.db.global.advanced.qtModMethod == 2) then

		pcall(function()
					
			if (not InCombatLockdown()) then
			
				for _, thisChildFrame in GossipFrame.GreetingPanel.ScrollBox:EnumerateFrames() do
					local thisChildFrameData = thisChildFrame:GetElementData()
					local thisButtonX = thisChildFrameData.buttonType
					
					if (thisButtonX == GOSSIP_BUTTON_TYPE_TITLE) then
						thisChildFrame.GreetingText:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(thisChildFrame.GreetingText:GetText()))
						thisChildFrame:Setup(RPNameInQuestsStandaloneAddon.API:CompleteRename(thisChildFrame.GreetingText:GetText()))
					elseif (thisButtonX == GOSSIP_BUTTON_TYPE_OPTION) then
						thisChildFrame:SetText(RPNameInQuestsStandaloneAddon.API:CompleteRename(thisChildFrame:GetText()))
						thisChildFrame:Resize();
					end
				
				end
			
			end
		
		end)
		
	end

end

