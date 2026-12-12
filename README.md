> [!NOTE]
> Are you a [Total RP 3](https://github.com/Total-RP/Total-RP-3) User? Get the [TRP3 version of this addon instead](https://github.com/NinerBull/tRP3_RPNameInQuests), for enhanced functionality! 

# RP Name in Quest Text - Standalone
An addon for World of Warcraft!

## About
This addon enhances questing immersion by letting you choose what Name, Race and Class NPCs call you in Quest Text!

## Features
* Replaces your Character's First Name name (e.g. `Bestwarreu`) with your Last Name, Full Name or a Custom Name in Quests, Gossip Text, and Says/Yells/Emotes from NPCs! 
* Optionally, replace your OOC Race and Class Name (e.g. `Orc / Warrior`) with a custom Race and Class (e.g. `Ogre / Brawler`) in the same text.

## Installation
Download the latest version below, and unzip it in your `<warcraft>\<_version_>\Interface\Addons` folder if installing manually.

## Configuration
Once installed, a new section will be added into Total RP 3's Config Window.
You can access it via one of the following:

* From the Addon Settings, under 'RP Name in Quest Text'.
* Typing `/rpname` in chat.
* Clicking the "RP Name in Quest Text" option from the Addon Compartment (Retail/Forever Only)

From here, you'll have multiple options to select from. Note that these options are Character Specific.

* Select how NPCs should address you when they say your Name. (This is your character's First Name by default.)
* Select what Race NPCs call you. (This is your character's Race by default.)
* Select what Class NPCs call you. (This is your Character's Class by default.)

You can also select which text this addon modifies. Turn on/off as desired.

## API
You can use the following functions in your own addons to make use of this addon's data.

### Return Functions
* `RPNameInQuestsStandaloneAddon.API:ReturnRPName(renameFullName)` - Returns the character's currently chosen Quest Text RP Name. If `renameFullName` is `true`, it will give the full RP Name (Title + First Name + Last Name)
* `RPNameInQuestsStandaloneAddon.API:ReturnRPRace()` - Returns the character's currently chosen Quest Text RP Race. 
* `RPNameInQuestsStandaloneAddon.API:ReturnRPClass()` - Returns the character's currently chosen Quest Text RP Class. 
* `RPNameInQuestsStandaloneAddon.API:ReturnRPNameUnit(unit, withTitle)` - Returns a string with the unit's RP Name, or their regular name if they do not have a TRP3 profile. `unit` should be a valid unit stringID, e.g. `"player"` or `"target"`. If `withTitle` is `true`, it will also provide the target's RP Title.

### Rename Functions
* `RPNameInQuestsStandaloneAddon.API:RPNameRename(textToRename, renameFullName)` - Returns a string, replacing the character's OOC Name with their chosen Quest Text Character Name. If `renameFullName` is `true`, it will search for the full RP Name (Title + First Name + Last Name).
* `RPNameInQuestsStandaloneAddon.API:RPClassRename(textToRename)` - Returns a string, replacing the character's OOC Class with their chosen Quest Text Class Name.
* `RPNameInQuestsStandaloneAddon.API:RPRaceRename(textToRename)` - Returns a string, replacing the character's OOC Race with their chosen Quest Text Class Name.
* `RPNameInQuestsStandaloneAddon.API:CompleteRename(textToRename)` - Returns a string, replacing the character's OOC Name, Class and Race with their chosen Quest Text formatting settings.

### Modifier Settings Functions
* `RPNameInQuestsStandaloneAddon.API:IsTextModifierEnabled(thisTextModifier)` - Returns a boolean to determine if the addon is currently modifying a certain type of text content. `thisTextModifier` can be a string containing one of the following:
	* `questdialog` - Quest Text / Gossip Text / Quest Log
	* `npcspeech` - NPC Speech, such as /say and /yell
	* `textitems` - Text Items, such as books and plaques
	* `mailbox` - Mailbox items such as letters
* `RPNameInQuestsStandaloneAddon.API:IsUsingModifiedTextForType(thisTextType)` - Returns a boolean to determine if the addon is modifying the player's Name, Class or Race. `thisTextType` can be a string containing one of the following:
	* `name` - If the character's Name is being modified from their OOC name to their TRP3 name (or a custom name)
	* `class` - If the character's Class is being modified from their OOC class to their TRP3 class (or a custom class)
	* `race` - If the character's Race is being modified from their OOC race to their TRP3 class (or a custom race)


## :warning: Caveats
WoW's API only seems to give quest text/dialogue that already has your character's OOC Name/Class/Race in it. It does not have placeholders such as `<name>` or `<race>`.
Due to this, the addon works by doing a find/replace for your OOC Info, and replaces it with your IC info, when enabled.

**Unfortunately this has the side effect that ANY text whether intended for your character or not can be replaced,** which will be much more apparent with Custom Class/Race enabled. _This is reduced by ticking the "Only modify Race/Class adjacent to punctuation" option, which is enabled by default._

For example, let's say you are an **Orc OOC**, but have your IC Race set as **Ogre**, and you have the **Use Custom Class option Enabled**.

Right-clicking on Overlord Najoi in Orgrimmar, he will normally say "We be horde, all of us. Tauren, **orc**, troll, an' all da rest. Never forget dat we in dis together."

But if you have Custom Race enabled in this addon, he'll say "We be horde, all of us. Tauren, **Ogre**, troll, an' all da rest. Never forget dat we in dis together.", which is unintended.
