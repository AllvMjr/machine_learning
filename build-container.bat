REM ============================================================================
REM Script para construir e executar container ML GPU no Windows
REM ============================================================================

REM ===== build-container.bat =====
@echo off
echo Construindo container ML GPU...
echo.

REM Verificar se Docker está rodando
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo ERRO: Docker não está rodando. Inicie o Docker Desktop primeiro.
    pause
    exit /b 1
)

REM Verificar se NVIDIA Container Toolkit está instalado
docker run --rm --gpus all nvidia/cuda:12.8.0-base-ubuntu22.04 nvidia-smi >nul 2>&1
if %errorlevel% neq 0 (
    echo AVISO: NVIDIA Container Toolkit pode não estar instalado ou configurado.
    echo Certifique-se de ter instalado o NVIDIA Container Toolkit para Windows.
    echo.
)

echo Construindo imagem ml-gpu-container-claude...
docker build -t ml-gpu-container-claude .

if %errorlevel% eq 0 (
    echo.
    echo ✅ Container construído com sucesso!
    echo.
    echo Para executar o container, use o script run-container.bat
) else (
    echo.
    echo ❌ Erro na construção do container.
)

pause
