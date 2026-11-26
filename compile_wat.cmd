@echo off
rem compile_wat.cmd -- Build the Cell Toolkit with Open Watcom.
rem Run from the project root (where Makefile.wat lives).
rem Generates compile.log in the project root.

rem Configure the Open Watcom environment if not already set up.
if "%WATCOM%" == "" set WATCOM=C:\WATCOM
set PATH=%WATCOM%\binp;%WATCOM%\bin;%WATCOM%\bat;%PATH%
set INCLUDE=%WATCOM%\h;%WATCOM%\h\os2;%INCLUDE%
set LIB=%WATCOM%\lib386;%WATCOM%\lib386\os2;%LIB%

echo.
echo === Cell Toolkit 0.7b -- Open Watcom 32-bit OS/2 build ===
echo.

wmake -f Makefile.wat clean < NUL
wmake -f Makefile.wat %1 %2 %3 < NUL > compile.log 2>&1
if errorlevel 1 goto buildfail

type compile.log
echo.
echo === Build complete ===
echo   dll\cell.dll          -- Cell Toolkit 32-bit PM library DLL
echo   lib\cell.lib          -- Cell Toolkit import library
echo   sample\entry.exe      -- split view sample
echo   sample\multibar.exe   -- toolbar sample
echo   sample\nbsample.exe   -- notebook sample
echo   sample\simple.exe     -- list + MLE split view sample
echo   sample\status.exe     -- status bar sample
goto buildend

:buildfail
type compile.log
echo.
echo *** Build FAILED -- see compile.log ***

:buildend
