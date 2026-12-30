@echo off
chcp 65001 >nul
cd /d "%~dp0"
setlocal enabledelayedexpansion
title Verificador de Conexao IP - Multi-Unidades
color 0A

:menu
cls
color 0A
echo ==========================================
echo       VERIFICADOR DE CONEXAO DE REDE
echo ==========================================
echo.
echo   [1] Loja Rua da Caixa (caixa.txt)
echo   [2] Loja Matriz (matriz.txt)
echo   [3] Loja Quixeramobim (quixeramobim.txt)
echo   [4] Loja do Alto (alto.txt)
echo   [5] Loja Banabuiu (banabuiu.txt)
echo   [6] Loja Campo Novo (campo_novo.txt)
echo   [7] Loja Herval (herval.txt)
echo   --------------------------------------
echo   [8] Testar TODAS as Lojas
echo   [0] Sair
echo.
echo ==========================================
set "opcao="
set /p "opcao=Escolha uma opcao: "

if "%opcao%"=="1" (
    set "arquivo=lojas\caixa.txt"
    goto testar_unico
)
if "%opcao%"=="2" (
    set "arquivo=lojas\matriz.txt"
    goto testar_unico
)
if "%opcao%"=="3" (
    set "arquivo=lojas\quixeramobim.txt"
    goto testar_unico
)
if "%opcao%"=="4" (
    set "arquivo=lojas\alto.txt"
    goto testar_unico
)
if "%opcao%"=="5" (
    set "arquivo=lojas\banabuiu.txt"
    goto testar_unico
)
if "%opcao%"=="6" (
    set "arquivo=lojas\campo_novo.txt"
    goto testar_unico
)
if "%opcao%"=="7" (
    set "arquivo=lojas\herval.txt"
    goto testar_unico
)
if "%opcao%"=="8" goto testar_todos
if "%opcao%"=="0" exit

goto menu

:testar_unico
cls
if not exist "%arquivo%" (
    color 0C
    echo [AVISO] O arquivo "%arquivo%" nao foi encontrado!
    echo Certifique-se de que a pasta "lojas" e o arquivo existem no mesmo local do script.
    echo.
    pause
    goto menu
)
call :iniciar_relatorio
call :processar_lista "%arquivo%"
call :finalizar_relatorio
echo.
pause
goto menu

:testar_todos
cls
echo Buscando todos os arquivos .txt na pasta lojas...
echo.
set "encontrou=0"
call :iniciar_relatorio

for %%f in (lojas\*.txt) do (
    set "encontrou=1"
    call :processar_lista "%%f"
    echo.
)

if "!encontrou!"=="0" (
    color 0C
    echo [AVISO] Nenhum arquivo .txt foi encontrado dentro da pasta "lojas".
) else (
    call :finalizar_relatorio
)
echo.
pause
goto menu

:iniciar_relatorio
set "relatorio=relatorio_erros.txt"
set "teve_erro=0"
:: para resetar o arquivo de texto toda vez que rodar o programa
:: if exist "%relatorio%" del "%relatorio%"
exit /b

:finalizar_relatorio
echo.
if "!teve_erro!"=="1" (
    color 0C
    echo [ATENCAO] Foram encontradas falhas de conexao!
    echo Um relatorio foi salvo em: %relatorio%
) else (
    color 0A
    echo [SUCESSO] Todos os IPs testados estao ONLINE! Nenhum erro registrado.
)
exit /b

:processar_lista
echo ------------------------------------------
echo Lendo arquivo: %~nx1
echo ------------------------------------------
for /f "usebackq tokens=* delims=" %%i in ("%~1") do (
    set "ip=%%i"
    if not "!ip!"=="" (
        ping -n 1 -w 1000 !ip! | find "TTL=" >nul
        if !errorlevel!==0 (
            echo [OK]   !ip! - CONECTADO
        ) else (
            echo [ERRO] !ip! - DESCONECTADO
            if "!teve_erro!"=="0" (
                echo. >> "%relatorio%"
                echo ========================================== >> "%relatorio%"
                echo RELATORIO DE FALHAS - %date% as %time:~0,5% >> "%relatorio%"
                echo ========================================== >> "%relatorio%"
                echo. >> "%relatorio%"
                set "teve_erro=1"
            )
            echo [%~n1] !ip! - DESCONECTADO >> "%relatorio%"
        )
    )
)
exit /b
