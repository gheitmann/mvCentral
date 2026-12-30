@echo off
cls
Title Creating MediaPortal mvCentral Installer

if "%programfiles(x86)%XXX"=="XXX" goto 32BIT
    :: 64-bit
    set PROGS=%programfiles(x86)%
    goto CONT
:32BIT
    set PROGS=%ProgramFiles%
:CONT

IF NOT EXIST "%PROGS%\Team MediaPortal\MediaPortal\" SET PROGS=C:

:: Get version from DLL
FOR /F "tokens=*" %%i IN ('..\MPE\Tools\sigcheck.exe /accepteula /nobanner /n "..\mvCentral\bin\Release\mvCentral.dll"') DO (SET version=%%i)

:: Temp xmp2 file
copy /Y ..\MPEI\mvCentral.xmp2 ..\MPEI\mvCentralTemp.xmp2

:: Build MPE1
IF EXIST "..\MPEI\mvCentral_update.xml" DEL /Q "..\MPEI\mvCentral_update.xml"
IF EXIST "..\MPEI\mvCentral-*.mpe1" DEL /Q "..\MPEI\mvCentral-*.mpe1"
"%PROGS%\Team MediaPortal\MediaPortal\MPEMaker.exe" ..\MPEI\mvCentralTemp.xmp2 /B /V=%version% /UpdateXML

:: Stage outputs for artifact upload
IF NOT EXIST ..\MPEI\Release MD ..\MPEI\Release
MOVE /Y "..\MPEI\mvCentral-*.mpe1" ..\MPEI\Release\ >NUL
IF EXIST "..\MPEI\mvCentral_update.xml" COPY /Y "..\MPEI\mvCentral_update.xml" ..\MPEI\Release\mvCentral.xml >NUL

:: Cleanup
del /Q ..\MPEI\mvCentralTemp.xmp2
