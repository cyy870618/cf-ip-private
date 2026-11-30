@echo off
chcp 936 >nul
setlocal
REM ============================================================
REM  kgcfip ���ز��� Agent - Windows �����ű�
REM ============================================================
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
    echo.
    echo [����] ����δ��⵽ Node.js��
    echo.
    echo ���Ȱ�װ Node.js 16 ����߰汾��
    echo     https://nodejs.org/
    echo.
    echo ��װ��ɺ��������б��ű���
    echo.
    pause
    exit /b 1
)

for /f "tokens=*" %%v in ('node -v') do set "NODEVER=%%v"
echo.
echo   kgcfip ���ز��� Agent
echo   Node.js %NODEVER% �Ѿ���
echo   ����Ŀ¼��%CD%
echo.
echo   ��ʱ�� Ctrl+C ֹͣ����
echo ============================================================
echo.

echo   �����������������ն���ʾ�Ķ˿ڣ�Ĭ�� 15888����
echo   ����ҳ�˽�"���ط���˿�"��Ϊһ�£��ٵ�"������"���ɡ�
echo ============================================================
echo.

if "%~1"=="" (
    node agent.js
) else (
    node agent.js %*
)

echo.
echo ============================================================
pause
