REM ============================================================================
REM Script para Limpar container ML GPU no Windows
REM ============================================================================

REM ===== clean-containers.bat =====
@echo off
echo Limpando containers e imagens...
echo.

echo Removendo containers parados...
docker container prune -f

echo Removendo container ml-gpu-container-claude se existir...
docker rm -f ml-gpu-container-claude 2>nul
docker rm -f ml-gpu-jupyter-claude 2>nul

echo Removendo imagem ml-gpu-container-claude se existir...
docker rmi ml-gpu-container-claude 2>nul

echo.
echo ✅ Limpeza concluída!

pause