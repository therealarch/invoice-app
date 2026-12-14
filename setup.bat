@echo off
cd /d "%~dp0"
where winget >nul 2>nul || (echo winget is missing. Install "App Installer" from the Microsoft Store, then run this again. & goto :end)
where node >nul 2>nul || winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
where rustup >nul 2>nul || if not exist "%USERPROFILE%\.cargo\bin\rustup.exe" winget install -e --id Rustlang.Rustup --accept-package-agreements --accept-source-agreements
echo Installing C++ Build Tools. This is a large download.
winget install -e --id Microsoft.VisualStudio.2022.BuildTools --accept-package-agreements --accept-source-agreements --override "--wait --passive --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
winget install -e --id Microsoft.EdgeWebView2Runtime --accept-package-agreements --accept-source-agreements
set "PATH=%PATH%;%ProgramFiles%\nodejs;%USERPROFILE%\.cargo\bin"
rustup default stable-msvc || goto :fail
call npm install || goto :fail
call npm run dev || goto :fail
goto :end
:fail
echo Setup stopped. Restart the computer and run setup.bat again. If it still fails, copy the error above.
:end
pause
