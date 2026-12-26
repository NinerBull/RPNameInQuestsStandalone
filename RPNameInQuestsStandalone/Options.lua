local L = LibStub("AceLocale-3.0"):GetLocale("RPNameInQuestsStandaloneAddonLocale")

function RPNameInQuestsStandaloneAddon:GenerateDefaultDB()

	local defaults = {
		global = {
			questText = {
				textModQuestDialog = true,
				textModNPCSpeech = true,
				textModTextItems = true,
				textModMailbox = true,
				textModRaceClassPunctuation = true,
			},
			interface = {
				unitFrameRPName = false,
				paperDollRPName = false,
				partyFrameRPName = false,
				zoneNameRPName = false,
			},
			advanced = {
				unitSurnameOwn = false,
				altRPNameReplacement = false,
				qtModMethod = 1
			}
			
		},
		char = {
			whichRPName = 1,
			whichRPNameText = "",
			whichRPNameInterface = "",
			customClassName = 1,
			customClassNameText = "",
			customRaceName = 1,
			customRaceNameText = "",
			namePunctuation = (RPNameInQuestsStandaloneAddon:IsCommonCharName())
		}
	}

	return defaults

end



function RPNameInQuestsStandaloneAddon:GenerateOptions()

	local thisCheckboxWidth = 1.6
	local thisCheckboxWidth2 = 1.68
	
	local nameChoiceDropdown
	
	if ((RegionalUniqueNamesEnabled and RegionalUniqueNamesEnabled())) then
		nameChoiceDropdown = {
			[1] = self:GetPlayerOOCFirstName(),
			[2] = self:GetPlayerOOCLastName(),
			[3] = self:GetPlayerOOCName(),
			[99] = L["RPNAME_OPT_CUSTOM"],
		}
	else
		nameChoiceDropdown = {
			[1] = self:GetPlayerOOCFirstName(),
			[99] = L["RPNAME_OPT_CUSTOM"],
		}
	end
	
	
	RPNameInQuestsStandaloneAddon.optionsData = {
		type = "group",
		name = L["RPNAME_ADDONNAME"],
		handler = RPNameInQuestsStandaloneAddon,
		childGroups = "tab",
		args = {
			desc = {
				type = "description",
				fontSize = "small",
				order = 10,
				width = "full",
				name = L["RPNAME_OPT_TITLE_DESC"]
			},
			rvDec0 = {
				type = "description",
				fontSize = "small",
				order = 11,
				width = "full",
				name = " "
			},
			charSettings = {
				type = "group",
				name = L["RPNAME_OPT_GROUP_CHARACTER"],
				desc = L["RPNAME_OPT_GROUP_CHARACTER_DESC"],
				order = 20,
				args = {
					charSettingsInner = {
						type = "group",
						name = string.format(L["RPNAME_OPT_GROUP_CHARACTERNAME"], self:GetPlayerOOCName()),
						order = 10,
						get = "GetCharSetting",
						set = "SetCharSetting",
						inline = true,
						args = {
							desc = {
								type = "description",
								fontSize = "small",
								order = 10,
								width = "full",
								name = string.format(L["RPNAME_OPT_GROUP_CHARACTER_DESC2"], self:GetPlayerOOCName())
							},
							whichRPName = {
								type = "select",
								name = L["RPNAME_OPT_NAMEFORMAT"],
								width = 1,
								order = 20,
								desc = L["RPNAME_OPT_NAMEFORMAT_DESC"],
								style = "dropdown",
								values = nameChoiceDropdown
							},
							whichRPNameText = {
								type = "input",
								order = 30,
								hidden = "ShouldCustomNameBeHidden",
								name = L["RPNAME_OPT_NAMEFORMAT_CUSTOM"],
								desc = L["RPNAME_OPT_NAMEFORMAT_CUSTOM_DESC"]
							},
							namePunctuation = {
								type = "toggle",
								order = 40,
								width = "full",
								name = L["RPNAME_OPT_NAMEPUNC"],
								desc = L["RPNAME_OPT_NAMEPUNC_DESC"]
							},
							rtDiv1 = {
								type = "description",
								name = "",
								order = 50,
								width = "full",
							},
							customRaceName = {
								type = "select",
								name = L["RPNAME_OPT_RACEFORMAT"],
								width = 1,
								order = 60,
								desc = L["RPNAME_OPT_RACEFORMAT_DESC"],
								style = "dropdown",
								values = {
									[1] = UnitRace("player"),
									[99] = L["RPNAME_OPT_CUSTOM"],
								}
							},
							customRaceNameText = {
								type = "input",
								order = 70,
								hidden = "ShouldCustomRaceBeHidden",
								name = L["RPNAME_OPT_RACEFORMAT_CUSTOM"],
								desc = L["RPNAME_OPT_RACEFORMAT_CUSTOM_DESC"]
							},
							rtDiv2 = {
								type = "description",
								name = "",
								order = 80,
								width = "full",
							},
							customClassName = {
								type = "select",
								name = L["RPNAME_OPT_CLASSFORMAT"],
								width = 1,
								order = 90,
								desc = L["RPNAME_OPT_CLASSFORMAT_DESC"],
								style = "dropdown",
								values = {
									[1] = UnitClass("player"),
									[99] = L["RPNAME_OPT_CUSTOM"],
								}
							},
							customClassNameText = {
								type = "input",
								order = 100,
								hidden = "ShouldCustomClassBeHidden",
								name = L["RPNAME_OPT_CLASSFORMAT_CUSTOM"],
								desc = L["RPNAME_OPT_CLASSFORMAT_CUSTOM_DESC"]
							},
						}
					}
				}
			},
			addonSettings = {
				type = "group",
				name = L["RPNAME_OPT_GROUP_ADDON"],
				desc = L["RPNAME_OPT_GROUP_ADDON_DESC"],
				order = 25,
				args = {
					questText = {
						type = "group",
						name = L["RPNAME_OPT_GROUP_TEXTMODIFY"],
						desc = L["RPNAME_OPT_GROUP_TEXTMODIFY_DESC"],
						order = 30,
						get = "GetQuestTextSetting",
						set = "SetQuestTextSetting",
						inline = true,
						args = {
							desc = {
								type = "description",
								fontSize = "small",
								order = 10,
								width = "full",
								name = L["RPNAME_OPT_GROUP_TEXTMODIFY_DESC"]
							},
							textModQuestDialog = {
								type = "toggle",
								order = 20,
								width = "full",
								name = L["RPNAME_TEXTMODIFY_QUESTTEXT_TITLE"],
								desc = L["RPNAME_TEXTMODIFY_QUESTTEXT_HELP"]
							},
							textModNPCSpeech = {
								type = "toggle",
								order = 30,
								width = "full",
								name = L["RPNAME_TEXTMODIFY_NPCSPEECH_TITLE"],
								desc = L["RPNAME_TEXTMODIFY_NPCSPEECH_HELP"]
							},
							textModTextItems = {
								type = "toggle",
								order = 40,
								width = "full",
								name = L["RPNAME_TEXTMODIFY_TEXTITEMS_TITLE"],
								desc = L["RPNAME_TEXTMODIFY_TEXTITEMS_HELP"]
							},
							textModMailbox = {
								type = "toggle",
								order = 50,
								width = "full",
								name = L["RPNAME_TEXTMODIFY_MAILBOX_TITLE"],
								desc = L["RPNAME_TEXTMODIFY_MAILBOX_HELP"]
							},
							textModRaceClassPunctuation = {
								type = "toggle",
								order = 60,
								width = "full",
								name = L["RPNAME_TEXTMODIFY_RCPUNC_TITLE"],
								desc = L["RPNAME_TEXTMODIFY_RCPUNC_HELP"]
							},
						}
					},
					advanced = {
						type = "group",
						name = L["RPNAME_OPT_GROUP_ADVANCED"],
						desc = L["RPNAME_OPT_GROUP_ADVANCED_DESC"],
						order = 40,
						get = "GetAdvancedSetting",
						set = "SetAdvancedSetting",
						inline = true,
						args = {
							--[[head = {
								type = "header",
								name = L["RPNAME_OPT_GROUP_ADVANCED"],
								order = 0,
								width = "full",
							},
							desc = {
								type = "description",
								fontSize = "small",
								order = 10,
								width = "full",
								name = L["RPNAME_OPT_GROUP_ADVANCED_DESC"]
							},]]
							qtModMethod = {
								type = "select",
								name = L["RPNAME_ADVANCED_QTMETHOD_TITLE"],
								width = "double",
								order = 20,
								desc = L["RPNAME_ADVANCED_QTMETHOD_HELP"],
								style = "dropdown",
								values = {
									[1] = string.format(L["RPNAME_ADVANCED_QTMETHOD_OPT1"], RPNameInQuestsStandaloneAddon.API:QuestTextAddonDetected() and L["RPNAME_ADVANCED_QTMETHOD_OPT3"] or L["RPNAME_ADVANCED_QTMETHOD_OPT2"]),
									[2] = L["RPNAME_ADVANCED_QTMETHOD_OPT2"],
									[3] = L["RPNAME_ADVANCED_QTMETHOD_OPT3"],
								},
							},
							altRPNameReplacement = {
								type = "toggle",
								order = 30,
								width = "full",
								name = L["RPNAME_ADVANCED_ALTMETHOD_TITLE"],
								desc = L["RPNAME_ADVANCED_ALTMETHOD_HELP"]
							},
						}
					}
				}
			}
		}
	}


end

-- RPNameInQuestsStandaloneAddon.db.char.whichRPName


-- for documentation on the info table
-- https://www.wowace.com/projects/ace3/pages/ace-config-3-0-options-tables#title-4-1
function RPNameInQuestsStandaloneAddon:GetCharSetting(info)
	return self.db.char[info[#info]]
end

function RPNameInQuestsStandaloneAddon:SetCharSetting(info, value)
	self.db.char[info[#info]] = value
end

function RPNameInQuestsStandaloneAddon:ShouldCustomNameBeHidden(info, value)
	return (self.db.char.whichRPName ~= 99)
end

function RPNameInQuestsStandaloneAddon:ShouldCustomRaceBeHidden(info, value)
	return (self.db.char.customRaceName ~= 99)
end

function RPNameInQuestsStandaloneAddon:ShouldCustomClassBeHidden(info, value)
	return (self.db.char.customClassName ~= 99)
end

function RPNameInQuestsStandaloneAddon:GetQuestTextSetting(info)
	return self.db.global.questText[info[#info]]
end

function RPNameInQuestsStandaloneAddon:SetQuestTextSetting(info, value)
	self.db.global.questText[info[#info]] = value
end

function RPNameInQuestsStandaloneAddon:GetAdvancedSetting(info)
	return self.db.global.advanced[info[#info]]
end

function RPNameInQuestsStandaloneAddon:SetAdvancedSetting(info, value)
	self.db.global.advanced[info[#info]] = value
end