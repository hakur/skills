@echo off
setlocal EnableExtensions

rem 将本目录下包含 SKILL.md 的技能文件夹链接到当前用户的 .agents\skills。
set "SCRIPT_DIR=%~dp0"
set "TARGET=%USERPROFILE%\.agents\skills"
set "FOUND=0"
set "LINKED=0"
set "SKIPPED=0"
set "FAILED=0"

if not defined USERPROFILE (
    echo [ERROR] USERPROFILE is not defined.
    exit /b 1
)

if exist "%TARGET%\." goto target_ready
if exist "%TARGET%" (
    echo [ERROR] Target exists but is not a directory: "%TARGET%"
    exit /b 1
)

echo [INFO] Creating skill directory: "%TARGET%"
mkdir "%TARGET%"
if errorlevel 1 (
    echo [ERROR] Failed to create skill directory: "%TARGET%"
    exit /b 1
)

:target_ready
if not exist "%TARGET%\." (
    echo [ERROR] Skill directory is not accessible: "%TARGET%"
    exit /b 1
)

for /d %%D in ("%SCRIPT_DIR%*") do (
    if exist "%%~fD\SKILL.md" (
        set /a FOUND+=1
        call :link_skill "%%~fD"
    )
)

echo.
echo Summary: found=%FOUND%, linked=%LINKED%, skipped=%SKIPPED%, failed=%FAILED%.
if "%FOUND%"=="0" (
    echo [ERROR] No skill directories containing SKILL.md were found.
    exit /b 1
)
if not "%FAILED%"=="0" exit /b 1
exit /b 0

:link_skill
rem 仅在目标不存在时创建目录联接，已有目录、文件或链接一律不覆盖。
set "SOURCE=%~1"
set "SKILL_NAME=%~nx1"
set "DESTINATION=%TARGET%\%SKILL_NAME%"

if exist "%DESTINATION%\." (
    echo [SKIP] Already exists, left unchanged: "%DESTINATION%"
    set /a SKIPPED+=1
    exit /b 0
)
if exist "%DESTINATION%" (
    echo [SKIP] Destination is a file, left unchanged: "%DESTINATION%"
    set /a SKIPPED+=1
    exit /b 0
)

mklink /J "%DESTINATION%" "%SOURCE%" >nul
if errorlevel 1 (
    echo [ERROR] Failed to link: "%SOURCE%"
    set /a FAILED+=1
    exit /b 1
)

echo [LINKED] "%DESTINATION%" -^> "%SOURCE%"
set /a LINKED+=1
exit /b 0
