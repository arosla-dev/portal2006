@echo off
if "%1" == "" goto usage

call copybug.bat %2 %3 %4 %5

@d:
@cd %VPROJECT%\..
start %VPROJECT%\..\hl2.exe -game %1 -tempcontent -allowdebug -internalbuild -sw -nocdaudio -width 1280 -height 720 +load %2
goto end

:usage
@echo Usage: runbug [game] [bug id] [optional bsp name, no extension]
@echo        Copies the bug savegame into your VPROJECT tree, renaming the
@echo        BSP to the given name if specified. If the nodegraph needs to be
@echo        rebuilt, restart the map and then load the savegame named [bug id].

:end
