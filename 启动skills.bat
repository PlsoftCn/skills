@echo off
chcp 65001 >nul
title mattpocock/skills 启动台
cd /d "%~dp0"

:menu
cls
echo ==========================================
echo   mattpocock/skills  本地启动台
echo ==========================================
echo   源码目录: %~dp0
echo.
echo   [1] 打开源码目录（资源管理器）
echo   [2] 打开技能清单（skills 文件夹）
echo   [3] 查看安装命令说明
echo   [4] 查看当前版本信息
echo   [5] 从上游拉取更新（仅源码版）
echo   [0] 退出
echo.
set /p choice=请输入序号并回车: 

if "%choice%"=="1" ( start "" "%~dp0" & goto menu )
if "%choice%"=="2" ( start "" "%~dp0skills" & goto menu )
if "%choice%"=="3" ( call :install & goto menu )
if "%choice%"=="4" ( call :info & goto menu )
if "%choice%"=="5" ( call :update & goto menu )
if "%choice%"=="0" exit /b
goto menu

:install
cls
echo === 在 AI 编程工具中安装这些技能（任选一种）===
echo.
echo Claude Code:
echo   claude plugin install mattpocock-skills@claude-plugins-official
echo.
echo Codex:
echo   codex plugin marketplace add mattpocock/skills
echo   codex plugin add mattpocock-skills@mattpocock
echo.
echo Gemini CLI:
echo   gemini skills install https://github.com/mattpocock/skills.git --path skills/engineering
echo   gemini skills install https://github.com/mattpocock/skills.git --path skills/productivity
echo.
echo 其他 agent / 想要可编辑副本:
echo   npx skills@latest add mattpocock/skills -a cursor
echo.
echo 提示: 本机直连 github.com 可能超时，命令行安装前请确认网络或代理。
pause
goto :eof

:info
cls
git log -1 --format="最新提交: %%h  %%ad  %%s" --date=iso
git branch --show-current
git remote -v
echo.
echo 技能文件数量:
dir /s /b skills\SKILL.md | find /c /v ""
pause
goto :eof

:update
cls
echo 正在从上游拉取更新...
git fetch upstream
git merge upstream/main
echo.
echo 完成。离线备份目录不做同步，保持冻结快照。
pause
goto :eof
