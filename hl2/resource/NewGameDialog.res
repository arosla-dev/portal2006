"Resource/NewGameDialog.res"
{
	"NewGameDialog"
	{
		"ControlName"		"CNewGameDialog"
		"fieldName"		"NewGameDialog"
		"xpos"		"276"	[$WIN32]
		"ypos"		"284"	[$WIN32]
		"wide"		"600"	[$WIN32]
		"tall"		"296"	[$WIN32]
		"xpos"		"180"	[$X360]
		"ypos"		"280"	[$X360]
		"wide"		"775"	[$X360]
		"tall"		"280"	[$X360]
		"chapterypos"		"90"	[$X360]
		"scrollslow"		"0.2"	[$X360]
		"scrollfast"		"0.1"	[$X360]
		"centerbgtall"		"190"	[$X360]
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"		"0"
		"settitlebarvisible"		"1"	[$WIN32]
		"settitlebarvisible"		"0"	[$X360]
		"title"		"#GameUI_NewGame"
		"paintbackground"			"1"	[$X360]
	}
	"Next" [$WIN32]
	{
		"ControlName" 		"Button"
		"fieldName"		"Next"
		"xpos" 		"500"
		"ypos"		"200"
		"wide"		"72"
		"tall"		"24"
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"		"4"
		"labelText"		"#GameUI_Next"
		"textAlignment"		"west"
		"dulltext"		"0"
		"brighttext"		"0"
		"wrap"		"0"
		"Command"		"next"
		"Default"		"0"
	}
	"Prev" [$WIN32]
	{
		"ControlName"		"Button"
		"fieldName"		"Prev"
		"xpos"		"24"
		"ypos"		"200"
		"wide"		"72"
		"tall"		"24"
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"0"
		"enabled"		"1"
		"tabPosition"		"3"
		"labelText"		"#GameUI_Prev"
		"textAlignment"		"west"
		"dulltext"		"0"
		"brighttext"		"0"
		"wrap"		"0"
		"Command"		"Prev"
		"Default"		"0"
	}
	"Play" [$WIN32]
	{
		"ControlName"		"Button"
		"fieldName"		"Play"
		"xpos"		"363"
		"ypos"		"252"
		"wide"		"124"
		"tall"		"24"
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"		"1"
		"labelText"		"#GameUI_StartNewGame"
		"textAlignment"		"west"
		"dulltext"		"0"
		"brighttext"		"0"
		"wrap"		"0"
		"Command"		"Play"
		"Default"		"1"
	}
	"Cancel" [$WIN32]
	{
		"ControlName"		"Button"
		"fieldName"		"Cancel"
		"xpos"		"500"
		"ypos"		"252"
		"wide"		"72"
		"tall"		"24"
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"		"2"
		"labelText"		"#GameUI_Cancel"
		"textAlignment"		"west"
		"dulltext"		"0"
		"brighttext"		"0"
		"wrap"		"0"
		"Command"		"Close"
		"Default"		"0"
	}
	"divider"	[$WIN32]
	{
		"ControlName"		"Divider"
		"fieldName"		"divider"
		"xpos"		"24"
		"ypos"		"34"
		"wide"		"548"
		"tall"		"2"
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"		"0"
	}
	"Div"	[$WIN32]
	{
		"ControlName"		"Divider"
		"fieldName"		"Div"
		"xpos"		"24"	[$WIN32]
		"ypos"		"236"	[$WIN32]
		"wide"		"548"	[$WIN32]
		"tall"		"2"		[$WIN32]
		"xpos"		"10"	[$X360]
		"ypos"		"10"	[$X360]
		"wide"		"775"	[$X360]
		"tall"		"280"		[$X360]
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"		"0"
	}
	"LeftArrow"		[$X360]
	{
		"ControlName" 		"Label"
		"fieldName"		"LeftArrow"
		"xpos" 		"15"
		"ypos"		"150"
		"wide"		"32"
		"tall"		"32"
		"autoResize"	"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"labelText"		"#GameUI_Icons_LEFTCURSOR"
		"textAlignment"	"center"
		"dulltext"		"0"
		"brighttext"	"0"
		"wrap"			"0"
		"font"			"GameUIButtons"
	}
	"RightArrow"	[$X360]
	{
		"ControlName" 		"Label"
		"fieldName"		"RightArrow"
		"xpos" 		"730"
		"ypos"		"150"
		"wide"		"32"
		"tall"		"32"
		"autoResize"	"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"labelText"		"#GameUI_Icons_RIGHTCURSOR"
		"textAlignment"	"center"
		"dulltext"		"0"
		"brighttext"	"0"
		"wrap"			"0"
		"font"			"GameUIButtons"
	}
	"ChapterTitleLabel"	[$X360]
	{
		"ControlName"	"Label"
		"fieldName"		"ChapterTitleLabel"
		"xpos"		"0"
		"ypos"		"15"
		"wide"		"795"
		"tall"		"40"
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"textAlignment"		"center"
		"dulltext"		"0"
		"brighttext"		"0"
		"wrap"		"0"
		"font"		"ChapterTitle"
	}
	"ChapterTitleLabel2"	[$X360]
	{
		"ControlName"	"Label"
		"fieldName"		"ChapterTitleLabel2"
		"xpos"		"0"
		"ypos"		"15"
		"wide"		"795"
		"tall"		"40"
		"autoResize"		"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"textAlignment"		"center"
		"dulltext"		"0"
		"brighttext"		"0"
		"wrap"		"0"
		"font"		"ChapterTitle"
	}
	"ControllerMap" [$X360]
	{
		"ControlName"	"CControllerMap"
		"fieldName"		"ControllerMap"

		"button"
		{
			"name"		"KEY_XBUTTON_A"
			"command"	"play"
			"text"		"#GameUI_StartNewGame"
			"icon"		"#GameUI_Icons_UIBUTTONA"
		}
		"button"
		{
			"name"		"KEY_XBUTTON_B"
			"command"	"close"
			"text"		"#GameUI_Close"
			"icon"		"#GameUI_Icons_UIBUTTONB"
		}
		"button"
		{
			"name"		"KEY_XSTICK1_RIGHT"
			"command"	"next"
		}
		"button"
		{
			"name"		"KEY_XBUTTON_RIGHT"
			"command"	"next"
		}
		"button"
		{
			"name"		"KEY_XSTICK1_LEFT"
			"command"	"prev"
		}
		"button"
		{
			"name"		"KEY_XBUTTON_LEFT"
			"command"	"prev"
		}
	}
}
