local L = LibStub("AceLocale-3.0"):GetLocale("RPNameInQuestsStandaloneAddonLocale")
RPNameInQuestsStandaloneAddon.LDBIcon = LibStub:GetLibrary("LibDBIcon-1.0")


function RPNameInQuestsStandaloneAddon:SetUpAddonCompartment()

	if (not RPNameInQuestsStandaloneAddon:IsTRP3ModuleEnabled()) then

		-- LDB for Titan Panel
		RPNameInQuestsStandaloneAddon.LDB = LibStub:GetLibrary("LibDataBroker-1.1"):NewDataObject(L["RPNAME_ADDONNAME_SHORT"], {  
			type = "data source",  
			text = L["RPNAME_ADDONNAME_SHORT"],  
			label = L["RPNAME_ADDONNAME_SHORT"],
			version = C_AddOns.GetAddOnMetadata("RPNameInQuestsStandalone", "Version"),
			notes = L["RPNAME_OPT_TITLE_DESC"],
			icon = C_AddOns.GetAddOnMetadata("RPNameInQuestsStandalone", "IconTexture"), 
			OnClick = function() 
				RPNameInQuestsStandaloneAddon:SlashCommand()
			end,
			OnTooltipShow = function(tooltip)
				tooltip:SetText(L["RPNAME_ADDONNAME"])
				tooltip:AddLine(L["RPNAME_OPT_TITLE_DESC"])
			end
		});


		-- Addon Compartment
		if (AddonCompartmentFrame) then

			AddonCompartmentFrame:RegisterAddon({
				text = L["RPNAME_ADDONNAME_SHORT"],
				icon = C_AddOns.GetAddOnMetadata("RPNameInQuestsStandalone", "IconTexture"),
				notCheckable = true,
				
				func = function(button)
					RPNameInQuestsStandaloneAddon:SlashCommand()
				end,
				
				funcOnEnter = function(button)
					if (RPNameInQuestsStandaloneAddon.db.global.hasDoneFirstTimeSetup == true) then

						if (not RPNameInQuestsStandaloneAddon.Tooltip) then
							RPNameInQuestsStandaloneAddon.Tooltip = CreateFrame("GameTooltip", "RPNameInQuestsStandaloneAddon.Tooltip_Compartment", UIParent, "GameTooltipTemplate")
						end
						
						RPNameInQuestsStandaloneAddon.Tooltip:SetOwner(button, "ANCHOR_LEFT");
						
						RPNameInQuestsStandaloneAddon.Tooltip:SetText(L["RPNAME_ADDONNAME"])
						RPNameInQuestsStandaloneAddon.Tooltip:AddLine(L["RPNAME_OPT_TITLE_DESC"])
						
						RPNameInQuestsStandaloneAddon.Tooltip:Show()
					
					end
				end,
				
				funcOnLeave = function(button)
					if (RPNameInQuestsStandaloneAddon.db.global.hasDoneFirstTimeSetup == true) then
						RPNameInQuestsStandaloneAddon.Tooltip:Hide()
					end
				end,
			})

		end

	end

end