@echo off
chcp 65001 >nul
echo ========================================
echo 启动前端服务 (Vue)
echo ========================================
echo.

cd /d %~dp0
cd ..

REM 检查Node.js环境
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到Node.js环境，请先安装Node.js
    echo [提示] 下载地址: https://nodejs.org/
    echo [提示] 建议安装Node.js 14.x或更高版本
    pause
    exit /b 1
)

REM 检查npm环境
npm -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到npm环境
    pause
    exit /b 1
)

echo [信息] Node.js版本:
node -v
echo [信息] npm版本:
npm -v
echo.

REM 检查node_modules是否存在
if not exist "node_modules" (
    echo [信息] 未找到node_modules目录，正在安装依赖...
    echo [提示] 首次安装可能需要较长时间，请耐心等待...
    call npm install
    if %errorlevel% neq 0 (
        echo [错误] 依赖安装失败，请检查网络连接或使用国内镜像
        echo [提示] 可以使用: npm install --registry=https://registry.npmmirror.com
        pause
        exit /b 1
    )
)

echo.
echo [信息] 正在启动前端开发服务器...
echo [提示] 前端服务将运行在: http://localhost:80
echo [提示] 后端API地址: http://localhost:8080
echo [提示] 按 Ctrl+C 可以停止服务
echo.

REM 启动前端服务
call npm run dev

pause

