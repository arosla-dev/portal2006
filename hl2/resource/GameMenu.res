"GameMenu"
{
	"1"
	{
		"label" "#GameUI_GameMenu_ResumeGame"
		"command" "ResumeGame"
		"OnlyInGame" "1"
	}
	"2"
	{
		"label" "#GameUI_GameMenu_NewGame"
		"command" "OpenNewGameDialog"
		"notmulti" "1"
	}
	"3"	[$WIN32]
	{
		"label" "#GameUI_GameMenu_CustomMaps"
		"command" "OpenCustomMapsDialog"
		"notmulti" "1"
	}
	"4"	[$WIN32]
	{
		"label" "#GameUI_GameMenu_LoadGame"
		"command" "OpenLoadGameDialog"
		"notmulti" "1"
	}
	"5"	[$WIN32]
	{
		"label" "#GameUI_GameMenu_SaveGame"
		"command" "OpenSaveGameDialog"
		"notmulti" "1"
		"OnlyInGame" "1"
	}
	"6"	[$WIN32]
	{
		"label" "#GameUI_GameMenu_Friends"
		"command" "OpenFriendsDialog"
	}
	"7"
	{
		"label" "#GameUI_GameMenu_Options"	[$WIN32]
		"label" "INVERT LOOK"				[$X360]
		"command" "OpenOptionsDialog"	[$WIN32]
		"command" "OpenOptionsMenu"		[$X360]
	}
	"8"
	{
		"label" "#GameUI_GameMenu_Quit"
		"command" "Quit"			[$WIN32]
		"command" "QuitNoConfirm"	[$X360]
	}
}

