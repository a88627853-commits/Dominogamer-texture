@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Instalacja tekstur dgroom

set "SRC=%~dp0materials\dgroom"
if not exist "%SRC%\*.vtf" goto :nosource

set "GMOD="
set "STEAM="
for /f "tokens=2,*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "STEAM=%%B"
if not defined STEAM goto :ask
set "STEAM=%STEAM:/=\%"
call :check "%STEAM%"
if defined GMOD goto :install

rem Gra moze byc w innej bibliotece Steam (np. na dysku D:)
if not exist "%STEAM%\steamapps\libraryfolders.vdf" goto :ask
for /f "usebackq tokens=1,*" %%A in ("%STEAM%\steamapps\libraryfolders.vdf") do if /i "%%~A"=="path" call :check "%%~B"
if defined GMOD goto :install

:ask
echo Nie znalazlem Garry's Mod automatycznie.
echo Wklej sciezke do folderu GarrysMod, np. D:\SteamLibrary\steamapps\common\GarrysMod
set /p "GMOD=Sciezka: "
if not defined GMOD goto :fail
set "GMOD=%GMOD:"=%"
if not exist "%GMOD%\garrysmod\" goto :badpath

:install
set "DST=%GMOD%\garrysmod\materials\dgroom"
echo Garry's Mod: "%GMOD%"
if not exist "%DST%\" mkdir "%DST%"
if not exist "%DST%\" goto :fail
copy /Y "%SRC%\*.vmt" "%DST%\" >nul
if errorlevel 1 goto :fail
copy /Y "%SRC%\*.vtf" "%DST%\" >nul
if errorlevel 1 goto :fail
echo.
echo GOTOWE. Tekstury sa w: "%DST%"
echo Jesli Hammer byl otwarty, zamknij go i uruchom ponownie.
goto :end

:check
set "P=%~1"
set "P=%P:\\=\%"
if exist "%P%\steamapps\common\GarrysMod\garrysmod\" set "GMOD=%P%\steamapps\common\GarrysMod"
exit /b

:nosource
echo Brak folderu materials\dgroom obok tego pliku.
echo Najpierw rozpakuj caly ZIP, a potem uruchom ten plik z rozpakowanego folderu.
goto :end

:badpath
echo W tym folderze nie ma podfolderu "garrysmod". Sprawdz sciezke i uruchom plik ponownie.
goto :end

:fail
echo Nie udalo sie skopiowac tekstur.
echo Sprobuj: prawy przycisk na pliku, "Uruchom jako administrator".

:end
echo.
pause
