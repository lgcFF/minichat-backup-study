@echo off
REM 用法: build.bat <SolutionRelPath> [Configuration] [Platform]
REM 例:   build.bat server\StatusServer\StatusServer.sln Debug x64

setlocal
set "VCVARS=D:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
set "SLN=%~1"
set "CFG=%~2"
set "PLAT=%~3"
set "TOOLSET=%~4"
if "%CFG%"=="" set "CFG=Debug"
if "%PLAT%"=="" set "PLAT=x64"
if "%TOOLSET%"=="" set "TOOLSET=v143"

cd /d "%~dp0.."
call "%VCVARS%" >nul
if errorlevel 1 (
    echo [build.bat] vcvars64 初始化失败
    exit /b 1
)

echo [build.bat] Building "%SLN%"  Configuration=%CFG% Platform=%PLAT% Toolset=%TOOLSET%
msbuild "%SLN%" /p:Configuration=%CFG% /p:Platform=%PLAT% /p:PlatformToolset=%TOOLSET% /m /nologo
exit /b %errorlevel%
