> [!NOTE]
> Are you a [Total RP 3](https://github.com/Total-RP/Total-RP-3) User? Download the [TRP3 version of this addon](https://github.com/NinerBull/tRP3_RPNameInQuests) for enhanced functionality! 

![Example Settings](https://cdn.wago.io/gallery/JXdbotoyOx7cdBgBsDZ8aUxdt0H9gnlc68WS7Gn0.jpg)


# RP Name in Quest Text Standalone
An addon for World of Warcraft!

## About
This addon enhances questing immersion by letting you choose what Name, Race and Class NPCs call you in Quest Text!

## Features
*   Replaces your Character's First Name with your Last Name, Full Name or a Custom Name in Quests, Gossip Text, and Says/Yells/Emotes from NPCs!
*   Optionally, replace your Race and Class Name (e.g. `Orc / Warrior`) with a custom Race and Class (e.g. `Ogre / Brawler`) in the same text.

## Compatibility
* **Midnight** - 12.1.7
* **MoP Classic** - 5.5.4
* **TBC Classic** - 2.5.6
* **Forever** - 1.60.1
* **Classic Era** - 1.15.9

## Installation
Download the latest version from one of the places below, and unzip it in your `<warcraft>\<_version_>\Interface\Addons` folder if installing manually.
* [CurseForge](https://www.curseforge.com/wow/addons/rpnameinquests)
* [WoWInterface](https://www.wowinterface.com/downloads/info27421-RPNameinQuestTextStandalone.html)
* [Wago](https://addons.wago.io/addons/rpnameinquests)
* [GitHub](https://github.com/NinerBull/RPNameInQuestsStandalone/releases/latest)
* Or put `https://github.com/NinerBull/RPNameInQuestsStandalone` into your favourite Addon Manager

## Configuration
Once installed, a new section will be added into the Addon Settings window.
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
* `RPNameInQuestsStandaloneAddon.API:ReturnRPName()` - Returns the character's currently chosen Quest Text Name. 
* `RPNameInQuestsStandaloneAddon.API:ReturnRPRace()` - Returns the character's currently chosen Quest Text Race. 
* `RPNameInQuestsStandaloneAddon.API:ReturnRPClass()` - Returns the character's currently chosen Quest Text Class. 

### Rename Functions
* `RPNameInQuestsStandaloneAddon.API:RPNameRename(textToRename)` - Returns a string, replacing the character's OOC Name with their chosen Quest Text Character Name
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
	* `name` - If the character's Name is being modified from their OOC name to another name.
	* `class` - If the character's Class is being modified from their OOC class to another class.
	* `race` - If the character's Race is being modified from their OOC race to another race.


## :warning: Caveats
WoW's API only seems to give quest text/dialogue that already has your character's OOC Name/Class/Race in it. It does not have placeholders such as `<name>` or `<race>`.
Due to this, the addon works by doing a find/replace for your OOC Info, and replaces it with your IC info, when enabled.

**Unfortunately this has the side effect that ANY text whether intended for your character or not can be replaced,** which will be much more apparent with Custom Class/Race enabled. _This is reduced by ticking the "Only modify Race/Class adjacent to punctuation" option, which is enabled by default._

For example, let's say you are an **Orc OOC**, but have your IC Race set as **Ogre**, and you have the **Use Custom Class option Enabled**.

Right-clicking on Overlord Najoi in Orgrimmar, he will normally say "We be horde, all of us. Tauren, **orc**, troll, an' all da rest. Never forget dat we in dis together."

But if you have Custom Race enabled in this addon, he'll say "We be horde, all of us. Tauren, **Ogre**, troll, an' all da rest. Never forget dat we in dis together.", which is unintended.
