@echo off

if "%1" == "" goto Usage

if "%2" == "" goto CopyBSPNoRename
del /F /Q %VPROJECT%\maps\%2.bsp
copy \\fileserver\bugs\%1\*.bsp %VPROJECT%\maps\%2.bsp /Y
xcopy \\fileserver\bugs\%1\*.bsp %VPROJECT%\maps\%2.bsp /R /Y /F
attrib +r %VPROJECT%\maps\%2.bsp
goto DoneCopyBSP

:CopyBSPNoRename
::
:: This is silly. Copy can't overwrite readonly files, xcopy prompts
:: if the destination file does not exist. Doing both works though.
::
copy \\fileserver\bugs\%1\*.bsp %VPROJECT%\maps /Y
xcopy \\fileserver\bugs\%1\*.bsp %VPROJECT%\maps /R /Y /F

:DoneCopyBSP
del /F /Q %VPROJECT%\SAVE\%1.sav
copy \\fileserver\bugs\%1\*.sav %VPROJECT%\SAVE\%1.sav /Y
xcopy \\fileserver\bugs\%1\*.sav %VPROJECT%\SAVE\%1.sav /R /Y /F

goto End

:Usage
@echo Usage: copybug [bug id] [optional: bsp name, no extension]
@echo        Copies the bug savegame and bsp into your VPROJECT tree, renaming the
@echo        BSP to the given name if specified.
:End
