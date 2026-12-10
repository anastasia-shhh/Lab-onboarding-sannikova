@echo off
set score_kes=0
set score_eset=0
set score_drweb=0

echo === Модуль выбора антивирусного решения (Офис 50 ПК) ===
echo.

echo Вопрос 1: Какой уровень централизованного управления требуется?
echo 1. Максимально глубокий (единая консоль, контроль устройств, веб-контроль, патч-менеджмент)
echo 2. Базовый (удаленная установка, запуск проверок, обновление баз)
echo 3. Минимальный, важна автономность и работа на устаревшем железе
choice /c 123 /n
if "%errorlevel%"=="3" set /a score_drweb+=15
if "%errorlevel%"=="2" set /a score_eset+=15
if "%errorlevel%"=="1" set /a score_kes+=20
echo.

echo Вопрос 2: Какая аппаратная конфигурация у большинства рабочих станций?
echo 1. Слабые или старые ПК (критично минимальное потребление ОЗУ и ЦП)
echo 2. Средние офисные ПК (стандартная нагрузка)
echo 3. Современные производительные рабочие станции
choice /c 123 /n
if "%errorlevel%"=="3" set /a score_kes+=10
if "%errorlevel%"=="2" set /a score_drweb+=10
if "%errorlevel%"=="1" set /a score_eset+=20
echo.

echo Вопрос 3: Насколько строги требования к импортозамещению и сертификации ФСТЭК/ФСБ?
echo 1. Обязательны (госсектор или работа с персданными по 152-ФЗ)
echo 2. Желательны, но не критичны
echo 3. Не требуются
choice /c 123 /n
if "%errorlevel%"=="3" set /a score_eset+=15
if "%errorlevel%"=="2" set /a score_kes+=5
if "%errorlevel%"=="2" set /a score_drweb+=5
if "%errorlevel%"=="1" set /a score_kes+=15
if "%errorlevel%"=="1" set /a score_drweb+=15
echo.

echo Вопрос 4: Какой бюджет и модель лицензирования предпочтительны?
echo 1. Гибкая подписка с акцентом на простоту продления и экономию
echo 2. Стандартный корпоративный бюджет с техподдержкой 24/7
echo 3. Готовность инвестировать в максимальную комплексную защиту
choice /c 123 /n
if "%errorlevel%"=="3" set /a score_kes+=15
if "%errorlevel%"=="2" set /a score_drweb+=15
if "%errorlevel%"=="1" set /a score_eset+=15
echo.

echo --- Итоговые баллы ---
echo Kaspersky Endpoint Security: %score_kes%
echo ESET NOD32: %score_eset%
echo Dr.Web: %score_drweb%
echo.

set rec_tech=Dr.Web
if %score_kes% geq %score_eset% if %score_kes% geq %score_drweb% set rec_tech=Kaspersky Endpoint Security
if %score_eset% gtr %score_kes% if %score_eset% geq %score_drweb% set rec_tech=ESET NOD32

echo Рекомендация для офиса на 50 ПК: %rec_tech%
echo.
pause
