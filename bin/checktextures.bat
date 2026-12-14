@echo off
pushd .
setlocal


set scratch=%1
set projectName=%2
set test=%3


echo %projectName%


set ssdir=\\hl2vss\hl2vss


rem Setup config stuff based on which game they're checking textures on.
if /i "%projectName%" == "hl2" goto HL2Mode
if /i "%projectName%" == "cstrike" goto CStrikeMode
goto InvalidModeSpecified


:HL2Mode
set ssbasedir=hl2
set vssMaterialSrcDir=%ssbasedir%/materialsrc
set vssBinDir=hl2/release/dev/bin
set vssGameBinDir=hl2/release/dev/hl2/bin
goto StartTheProcess


:CStrikeMode
set ssbasedir=hl1ports
set vssMaterialSrcDir=%ssbasedir%/materialsrc/cstrike
set vssBinDir=hl2/release/dev/bin

set vssGameBinDir=hl1ports/release/dev/cstrike/bin
goto StartTheProcess


:InvalidModeSpecified
echo CheckTextures.bat [scratch directory] [game (hl2, cstrike, etc)]
echo    You can set the CT_COPYFROM environment variable if you want it to
echo    copy binaries and scripts from your local bin directory on your HD
echo    instead of getting them out of VSS (useful while iterating on the
echo    scripts and exes it uses).
goto end


:StartTheProcess



rem Setup the scratch directory.

	if "%scratch%" == "" goto NoScratchDir
	if exist %scratch% rd /s /q %scratch%
	mkdir %scratch%
	if not exist %scratch% goto CantCreateScratchDir


	rem This directory can be set while testing so you can test one subdirectory under materials
	rem instead of the whole material tree.	
	set CheckTexturesSubDir=
 	if /i "%test%" == "test" set CheckTexturesSubDir=\console


rem Set working folders..

	mkdir %scratch%\%projectName%\materialsrc
	echo -


rem Get the sources

	mkdir %scratch%\%projectName%\materialsrc%CheckTexturesSubDir%
	
	echo ----------------------------------------------
	echo - Getting material sources...
	echo ----------------------------------------------
	
	ss get $/%vssMaterialSrcDir%%CheckTexturesSubDir% -R -I- -GL%scratch%\%projectName%\materialsrc%CheckTexturesSubDir%


rem Get the bin directory

	mkdir %scratch%\bin
	cd /d %scratch%\bin
	ss get $/%vssBinDir% -I- -GL%scratch%\bin

	mkdir %scratch%\%projectName%\bin
	ss get $/%vssGameBinDir% -R -I- -GL%scratch%\%projectName%\bin

rem Get the target to compare to and the binaries to build with.

	mkdir %scratch%\%projectName%_content_tree\%projectName%\materials%CheckTexturesSubDir%
	
	echo ----------------------------------------------
	echo - Getting content tree...
	echo ----------------------------------------------
	
	ss get $/%ssbasedir%/release/dev/%projectName%/materials%CheckTexturesSubDir% -R -I- -GL%scratch%\%projectName%_content_tree\%projectName%\materials%CheckTexturesSubDir%

	rd /s /q %scratch%\%projectName%_content_tree\%projectName%\materials\models\obsolete
	rd /s /q %scratch%\%projectName%_content_tree\%projectName%\materials\obsolete


rem ****** For testing.. copy some of the bins from the local hard drive over instead of 
rem ****** using the ones from SS.
	
	if not "%CT_COPYFROM%" == "" echo *** Copying scripts from local drive.

	if not "%CT_COPYFROM%" == "" del /f %scratch%\bin\buildalltextures.pl
	if not "%CT_COPYFROM%" == "" copy %CT_COPYFROM%\buildalltextures.pl %scratch%\bin

	if not "%CT_COPYFROM%" == "" del /f %scratch%\bin\difftextures.pl
	if not "%CT_COPYFROM%" == "" copy %CT_COPYFROM%\difftextures.pl %scratch%\bin

	if not "%CT_COPYFROM%" == "" del /f %scratch%\bin\vtfdiff.exe
	if not "%CT_COPYFROM%" == "" copy %CT_COPYFROM%\vtfdiff.exe %scratch%\bin

	if not "%CT_COPYFROM%" == "" del /f %scratch%\bin\vtf2tga.exe
	if not "%CT_COPYFROM%" == "" copy %CT_COPYFROM%\vtf2tga.exe %scratch%\bin

	if not "%CT_COPYFROM%" == "" del /f %scratch%\bin\vtex.exe
	if not "%CT_COPYFROM%" == "" copy %CT_COPYFROM%\vtex.exe %scratch%\bin

	if not "%CT_COPYFROM%" == "" del /f %scratch%\bin\tgamse.exe
	if not "%CT_COPYFROM%" == "" copy %CT_COPYFROM%\tgamse.exe %scratch%\bin

	if not "%CT_COPYFROM%" == "" del /f %scratch%\bin\tgadiff.exe
	if not "%CT_COPYFROM%" == "" copy %CT_COPYFROM%\tgadiff.exe %scratch%\bin

rem build all of the textures that are in the target

:build
	set vproject=%scratch%\%projectName%
	echo "vproject=%vproject%"
	cd /d %scratch%\bin
	buildalltextures.pl %scratch% %scratch%\%projectName%_content_tree


rem Now diff the textures.

:difftextures
	set vproject=%scratch%\%projectName%
	cd /d %scratch%\bin
	difftextures.pl %scratch% %scratch%\%projectName%_content_tree $/%ssbasedir%/release/dev



goto end


:CantCreateScratchDir

echo Unable to create scratch directory %scratch%.
goto end


:NoScratchDir

echo checktextures.bat: first argument must be a scratch directory (like c:\texturebuild).
goto end


:end

popd
