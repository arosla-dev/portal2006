@echo off

setlocal
REM set mpi=
set mpi=-mpi
set vvisflags=

REM ****************
REM COMPILE.BAT
REM ****************
if "%1" == "" goto usage

REM ****************
REM PROLOGUE
REM ****************
set content=%vproject%\..\..\content\hl2
attrib -R %vproject%\maps\%1.bsp
if "%2" == "-lightonly" goto :lightonly
if "%2" == "-cubemapsonly" goto :cubemapsonly
if "%2" == "-fastvis" set vvisflags=-fast

REM ****************
REM VBSP
REM ****************
%vproject%\..\bin\vbsp -xbox -allowdebug -threads 1 %content%\maps\%1
if "%2" == "-bsponly" goto :finished

REM ****************
REM VVIS
REM ****************
%vproject%\..\bin\vvis -allowdebug -threads 1 %mpi% %vvisflags% %content%\maps\%1

REM ****************
REM VRAD
REM ****************
:lightonly
if "%2" == "-nolight" goto :skiplight
%vproject%\..\bin\vrad -xbox -allowdebug -threads 1 %mpi% %content%\maps\%1
:skiplight

REM ****************
REM EXTRACT AND BUILD CUBEMAPS
REM ****************
:cubemapsonly
if exist %vproject%\materials\maps\%1 del %vproject%\materials\maps\%1\*.* /Q /F
REM extract and delete cubemaps from xbox map
%vproject%\..\bin\bspzip -extractcubemaps %content%\maps\%1 %vproject%\ -allowdebug
%vproject%\..\bin\bspzip -deletecubemaps %content%\maps\%1 -allowdebug
REM extract and overwrite cubemaps from pc map
if exist %vproject%\..\hl2\maps\%1.bsp %vproject%\..\bin\bspzip -extractcubemaps %vproject%\..\hl2\maps\%1.bsp %vproject%\ -allowdebug
%vproject%\..\bin\makextf -s %vproject%\materials\maps\%1\*.vtf

REM ****************
REM EPILOGUE
REM ****************
:finished
copy %content%\maps\%1.bsp %vproject%\maps\%1.bsp
REM attrib +R %vproject%\maps\%1.bsp
goto end

REM ****************
REM USAGE
REM ****************
:usage
echo.
echo "usage: compile <mapname> [-bsponly/-nolight/-lightonly/-cubemapsonly]"
goto :end

REM ****************
REM END
REM ****************
:end

