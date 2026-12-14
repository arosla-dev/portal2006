@echo off

if %1"" == "" goto Usage
if %2"" == "" goto Usage


set GAMEROOT=%1
set MDLROOT=%1\%2\models
set MDLLOGFILE=%GAMEROOT%\mdl_refresh_thumbs.log


:GetLatest
@echo Get the latest content
@echo Get the latest content > %MDLLOGFILE%
@echo ---------------------------------------------- >> %MDLLOGFILE%
REM pause
p4 sync %GAMEROOT%\... >> %MDLLOGFILE%


:OpenForEdit
@echo - >> %MDLLOGFILE%
@echo Check out all the JPEGs
@echo Check out all the JPEGs >> %MDLLOGFILE%
@echo ---------------------------------------------- >> %MDLLOGFILE%
REM pause
dir /b /s /a-d %MDLROOT%\*.jpg | p4 -x - edit >> %MDLLOGFILE%


:BuildThumbs
@echo - >> %MDLLOGFILE%
@echo Build new JPEGs
@echo Build new JPEGs >> %MDLLOGFILE%
@echo ---------------------------------------------- >> %MDLLOGFILE%
REM pause
set VPROJECT=%1\%2
perl %GAMEROOT%\bin\mdlupdatethumbs.pl %MDLROOT% >> %MDLLOGFILE%


:AddNew
@echo - >> %MDLLOGFILE%
@echo Add any JPEGs that were missing
@echo Add any JPEGs that were missing >> %MDLLOGFILE%
@echo ---------------------------------------------- >> %MDLLOGFILE%
REM pause
dir /b /s /a-d %MDLROOT%\*.jpg | p4 -x - add >> %MDLLOGFILE%


:RevertUnchanged
@echo - >> %MDLLOGFILE%
@echo Revert unchanged thumbnails
@echo Revert unchanged thumbnails >> %MDLLOGFILE%
@echo ---------------------------------------------- >> %MDLLOGFILE%
REM pause
p4 revert -a -c default //.../*.jpg >> %MDLLOGFILE%


:ShowLogFile
notepad %MDLLOGFILE%
goto End


:Usage
@echo -------------------------------------------------------
@echo Populates the default Perforce changelist with updated
@echo model thumbnail JPEGs.
@echo Usage: mdl_refresh_thumbs ^<gameroot^> ^<modname^>
@echo    Ex: mdl_refresh_thumbs d:\dev\main\game episodic
@echo -------------------------------------------------------


:End

