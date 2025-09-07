REM ============================================================================
REM Script para construir e executar container ML GPU no Windows
REM ============================================================================

REM ===== run-container.bat =====
@echo off
echo Executando container ML GPU...
echo.

REM Obter o diretório atual
set CURRENT_DIR=%cd%

REM Executar container com suporte GPU
docker run -it --rm ^
    --name ml-gpu-container-claude ^
    --gpus all ^
    -v "%CURRENT_DIR%:/workspace" ^
    -v "%CURRENT_DIR%/data:/data" ^
    -v "%CURRENT_DIR%/models:/models" ^
    -v "%CURRENT_DIR%/notebooks:/notebooks" ^
    -p 8888:8888 ^
    -p 6006:6006 ^
    -p 8501:8501 ^
    -p 7860:7860 ^
    ml-gpu-container-claude
pause