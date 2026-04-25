@echo off
chcp 936 >nul
title FinQA - Finance AI QA System
color 0A

echo ========================================================
echo        Finance AI QA System (Agentic RAG)
echo ========================================================
echo.

:: Try to find conda in PATH first
where conda >nul 2>nul
if %errorlevel%==0 goto :CONDA_READY

:: Try common install locations
if exist "C:\ProgramData\anaconda3\Scripts\activate.bat" (
    call "C:\ProgramData\anaconda3\Scripts\activate.bat" "C:\ProgramData\anaconda3"
    goto :CONDA_READY
)
if exist "C:\ProgramData\miniconda3\Scripts\activate.bat" (
    call "C:\ProgramData\miniconda3\Scripts\activate.bat" "C:\ProgramData\miniconda3"
    goto :CONDA_READY
)
if exist "%USERPROFILE%\anaconda3\Scripts\activate.bat" (
    call "%USERPROFILE%\anaconda3\Scripts\activate.bat" "%USERPROFILE%\anaconda3"
    goto :CONDA_READY
)
if exist "%USERPROFILE%\miniconda3\Scripts\activate.bat" (
    call "%USERPROFILE%\miniconda3\Scripts\activate.bat" "%USERPROFILE%\miniconda3"
    goto :CONDA_READY
)

echo [ERROR] Conda not found! Please install Anaconda or Miniconda.
echo Download: https://www.anaconda.com/download
pause
exit /b

:CONDA_READY
:: Activate environment
call conda activate academic-rag 2>nul
if %errorlevel% neq 0 (
    echo [SETUP] First run - creating environment, please wait...
    call conda create -n academic-rag python=3.11 -y
    call conda activate academic-rag
    pip install -r "%~dp0requirements.txt"
    echo [OK] Setup complete!
)

echo.
echo Starting server... Browser will open at http://localhost:8501
echo Keep this window open. Close to stop.
echo.

cd /d "%~dp0"
streamlit run ui/app.py --server.port 8501

pause