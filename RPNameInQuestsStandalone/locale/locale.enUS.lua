local L = LibStub("AceLocale-3.0"):NewLocale("RPNameInQuestsStandaloneAddonLocale", "enUS", true, true)

WOWLABS_MAINLINE = WOWLABS_MAINLINE or "Mainline"

L["RPNAME_ADDONNAME"] = "RP Name in Quest Text - Standalone"
L["RPNAME_ADDONNAME_SHORT"] = "RP Name in Quest Text"
L["RPNAME_OPT_TITLE_DESC"] = "Customise what NPCs call your character in Quest Text and dialog."
L["RPNAME_OPT_CUSTOM"] = "Custom (*)"


L["RPNAME_OPT_GROUP_CHARACTER"] = "Character Settings"
L["RPNAME_OPT_GROUP_CHARACTER_DESC"] = "Change Character Specific Settings."
L["RPNAME_OPT_GROUP_CHARACTER_DESC2"] = "What Name, Race and Class should NPCs refer to %s as?"
L["RPNAME_OPT_GROUP_CHARACTERNAME"] = "%s's Settings"


L["RPNAME_OPT_NAMEFORMAT"] = "Name Format"
L["RPNAME_OPT_NAMEFORMAT_DESC"] = "Select what Name NPCs should refer you to as."
L["RPNAME_OPT_NAMEFORMAT_CUSTOM"] = "Custom Name"
L["RPNAME_OPT_NAMEFORMAT_CUSTOM_DESC"] = "Enter the name you want NPCs to refer you to as."

L["RPNAME_OPT_RACEFORMAT"] = "Race Format"
L["RPNAME_OPT_RACEFORMAT_DESC"] = "Select what Race NPCs should refer you to as."
L["RPNAME_OPT_RACEFORMAT_CUSTOM"] = "Custom Race"
L["RPNAME_OPT_RACEFORMAT_CUSTOM_DESC"] = "Enter the Race you want NPCs to refer you to as."

L["RPNAME_OPT_CLASSFORMAT"] = "Class Format"
L["RPNAME_OPT_CLASSFORMAT_DESC"] = "Select what Class NPCs should refer you to as."
L["RPNAME_OPT_CLASSFORMAT_CUSTOM"] = "Custom Class"
L["RPNAME_OPT_CLASSFORMAT_CUSTOM_DESC"] = "Enter the Class you want NPCs to refer you to as."

L["RPNAME_OPT_NAMEPUNC"] = "Only modify Character Name adjacent to punctuation"
L["RPNAME_OPT_NAMEPUNC_DESC"] = "If checked, your character name will only be modified in quest text if it is next to a full stop, comma, question mark, or exclamation mark.\n\nFor example, if your character name is 'The', then 'Thank you for the help, The!' would be replaced, as the exclamation mark is next to your character name, but 'The situation is dire.' would not."

L["RPNAME_OPT_GROUP_ADDON"] = "Addon Settings"
L["RPNAME_OPT_GROUP_ADDON_DESC"] = "Change Account Wide Settings for this addon."

L["RPNAME_OPT_GROUP_TEXTMODIFY"] = "Text to Modify"
L["RPNAME_OPT_GROUP_TEXTMODIFY_DESC"] = "Select which text this addon should modify to include your selected Name/Race/Class."

L["RPNAME_TEXTMODIFY_QUESTTEXT_TITLE"] = "Quest Text / Gossip"
L["RPNAME_TEXTMODIFY_QUESTTEXT_HELP"] = "If checked, this addon will modify all text that appears in quest dialogues, including Quest Text, Gossip Text and Gossip Options."

L["RPNAME_TEXTMODIFY_NPCSPEECH_TITLE"] = "NPC Speech (/say, /yell, /emote etc)"
L["RPNAME_TEXTMODIFY_NPCSPEECH_HELP"] = "If checked, this addon will modify speech from NPCs including Says, Yells, Emotes, Talking Heads, and Cinematic/Cutscene Subtitles.\n\nDoes not affect speech from other players."

L["RPNAME_TEXTMODIFY_TEXTITEMS_TITLE"] = "Text Items (Books, Letters, Plaques etc)"
L["RPNAME_TEXTMODIFY_TEXTITEMS_HELP"] = "If checked, this addon will modify text items such as Books, Letters and other text items you can find in the world or use from your bags."

L["RPNAME_TEXTMODIFY_MAILBOX_TITLE"] = "Mailbox"
L["RPNAME_TEXTMODIFY_MAILBOX_HELP"] = "If checked, this addon will modify most mail in your Mailbox.\n\nDoes not affect mails that use a template, for example, Auction House invoices."

L["RPNAME_TEXTMODIFY_RCPUNC_TITLE"] = "Only modify Race/Class adjacent to punctuation"
L["RPNAME_TEXTMODIFY_RCPUNC_HELP"] = "If checked, your Race or Class will only be modified in quest text if it is next to a full stop, comma, question mark, or exclamation mark.\n\nFor example, 'How are you, %s?' would be replaced, as the question mark is next to your class name, but 'How could a %s defeat me?' would not."

L["RPNAME_OPT_GROUP_ADVANCED"] = "Advanced Settings"
L["RPNAME_OPT_GROUP_ADVANCED_DESC"] = "Additional Settings for Advanced users."

L["RPNAME_ADVANCED_QTMETHOD_TITLE"] = "Quest Text Modification Method"
L["RPNAME_ADVANCED_QTMETHOD_HELP"] = "Determines how the addon modifies quest text.\n\nFunction Hook uses secure hooks onto Blizzard's Quest Text functions that should allow you to talk to NPCs while in Combat, but may not be compatible with other Quest Text addons.\n\nFunction Replacement is more compatible with other addons, but may give you the inability to talk to NPCs during combat."

L["RPNAME_ADVANCED_QTMETHOD_OPT1"] = GX_ADAPTER_AUTO_DETECT .. " (%s)"
L["RPNAME_ADVANCED_QTMETHOD_OPT2"] = "Function Hook"
L["RPNAME_ADVANCED_QTMETHOD_OPT3"] = "Function Replacement"

L["RPNAME_ADVANCED_ALTMETHOD_TITLE"] = "Use alternate method to insert RP Name into Quest Text"
L["RPNAME_ADVANCED_ALTMETHOD_HELP"] = "If your Character Name does not appear in quest text as expected, try enabling this option.\nThis will use a slightly different method to add/replace your Character's Name in text which may fix the issue."