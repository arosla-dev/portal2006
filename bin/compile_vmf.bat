@echo off

echo %1

IF %1 == -fast (
SHIFT
GOTO fast
)

IF %1 == -onlyents (
SHIFT
GOTO onlyents
)

IF %1 == -nompi (
SHIFT
GOTO nompi
)

IF %1 == -final (
SHIFT
GOTO final
)


:normal
IF %1"" NEQ "" (

@echo -
@echo -
@echo ----MPI COMPILE----------------------------------------------------------
time /T
@echo -
@echo -

REM Nuke the bsp so we don't waste time waiting for vvis or vrad if vbsp fails
del /F %1.bsp

%VPROJECT%\..\bin\vbsp %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vvis -mpi -mpi_waittime 12 %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vrad -mpi -mpi_waittime 12 %1
copy /Y %1.bsp %VPROJECT%\maps

@echo -
@echo -
time /T
@echo ----END MPI COMPILE------------------------------------------------------
@echo -
@echo -

SHIFT
GOTO normal
)
GOTO end



:final
IF %1"" NEQ "" (

@echo -
@echo -
@echo ----MPI COMPILE----------------------------------------------------------
time /T
@echo -
@echo -

REM Nuke the bsp so we don't waste time waiting for vvis or vrad if vbsp fails
del /F %1.bsp

%VPROJECT%\..\bin\vbsp %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vvis -mpi -mpi_waittime 12 %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vrad -final -staticproppolys -staticproplighting -both -mpi -mpi_waittime 12 %1
copy /Y %1.bsp %VPROJECT%\maps

@echo -
@echo -
time /T
@echo ----END MPI COMPILE------------------------------------------------------
@echo -
@echo -

SHIFT
GOTO normal
)
GOTO end



:fast
IF %1"" NEQ "" (

@echo -
@echo -
@echo ----FAST COMPILE---------------------------------------------------------
time /T
@echo -
@echo -

REM Nuke the bsp so we don't waste time waiting for vvis or vrad if vbsp fails
del /F %1.bsp

%VPROJECT%\..\bin\vbsp %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vvis -fast -mpi -mpi_waittime 12 %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vrad -mpi -mpi_waittime 12 %1
copy /Y %1.bsp %VPROJECT%\maps

@echo -
@echo -
time /T
@echo ----END FAST COMPILE-----------------------------------------------------
@echo -
@echo -

SHIFT
GOTO fast
)
GOTO end



:onlyents
IF %1"" NEQ "" (

@echo -
@echo -
@echo ----ONLYENTS COMPILE-----------------------------------------------------
time /T
@echo -
@echo -

copy /Y %VPROJECT%\maps\%1.bsp .
%VPROJECT%\..\bin\vbsp -onlyents %1
copy /Y %1.bsp %VPROJECT%\maps

@echo -
@echo -
time /T
@echo ----END ONLYENTS COMPILE-------------------------------------------------
@echo -
@echo -

SHIFT
GOTO onlyents
)
GOTO end



:nompi
IF %1"" NEQ "" (

@echo -
@echo -
@echo ----NOMPI COMPILE--------------------------------------------------------
time /T
@echo -
@echo -

REM Nuke the bsp so we don't waste time waiting for vvis or vrad if vbsp fails
del /F %1.bsp

%VPROJECT%\..\bin\vbsp %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vvis %1
copy /Y %1.bsp %VPROJECT%\maps

%VPROJECT%\..\bin\vrad %1
copy /Y %1.bsp %VPROJECT%\maps

@echo -
@echo -
time /T
@echo ----END NOMPI COMPILE----------------------------------------------------
@echo -
@echo -

SHIFT
GOTO nompi
)
GOTO end


:end

