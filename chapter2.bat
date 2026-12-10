@echo off
chcp 65001 > nul
set score=0
set correct=0
set total=3

echo === Модуль инспекции кода (Скрипты ИБ и администрирования) ===
echo.

echo Фрагмент 1 (Скрипт опроса статуса агентов на 50 ПК):
echo 10: def check_endpoints(hosts):
echo 11:     log_file = open("av_audit.log", "w")
echo 12:     for host in hosts:
echo 13:         log_file.write(f"{host}: OK\n")
echo 14:     return True
echo.
echo Какой дефект здесь скрыт?
echo 1. Магическое число
echo 2. Утечка ресурса - файл не закрыт через close или with
echo 3. Неинициализированная переменная
choice /c 123 /n
if "%errorlevel%"=="2" goto ans1_ok
echo Неверно. Правильный ответ: 2 - Утечка ресурса.
set /a score-=5
goto q2

:ans1_ok
echo Верно! Дескриптор файла не закрывается, что ведёт к утечке ресурсов.
set /a correct+=1
set /a score+=10

:q2
echo.
echo Фрагмент 2 (Проверка порога заражений в сети):
echo 20: def alert_admin(infected_count):
echo 21:     if infected_count ^> 5:
echo 22:         send_urgent_alert()
echo 23:     status = "checked"
echo 24:     return True
echo.
echo Какой дефект здесь скрыт?
echo 1. Отсутствие обработки ошибок
echo 2. Утечка ресурса
echo 3. Магическое число и мёртвое присваивание - переменная status не используется
choice /c 123 /n
if "%errorlevel%"=="3" goto ans2_ok
echo Неверно. Правильный ответ: 3 - Магическое число и мёртвое присваивание.
set /a score-=5
goto q3

:ans2_ok
echo Верно! Порог "5" не вынесен в константу, а переменная status нигде не читается.
set /a correct+=1
set /a score+=10

:q3
echo.
echo Фрагмент 3 (Запуск удалённого сканирования через API сервера управления):
echo 30: def start_full_scan(api_client, group_id):
echo 31:     response = api_client.post(f"/groups/{group_id}/scan")
echo 32:     return response.json()["task_id"]
echo.
echo Какой дефект здесь скрыт?
echo 1. Отсутствие обработки ошибок - нет проверки статуса ответа и try/except
echo 2. Неинициализированная переменная
echo 3. Мёртвое присваивание
choice /c 123 /n
if "%errorlevel%"=="1" goto ans3_ok
echo Неверно. Правильный ответ: 1 - Отсутствие обработки ошибок.
set /a score-=5
goto finish

:ans3_ok
echo Верно! При сбое сети или ошибке 500 от сервера скрипт аварийно завершится.
set /a correct+=1
set /a score+=10

:finish
echo.
if %score% lss 0 set score=0
set /a percentage=correct*100/total

echo === Итоговый отчёт ревью ===
echo Просмотрено фрагментов: %total%
echo Правильных ответов: %correct% из %total%
echo Набрано баллов: %score% из 30
echo Точность: %percentage%%%

set reviewer_level=Junior Reviewer
if %percentage% geq 50 set reviewer_level=Middle Reviewer
if %percentage% geq 80 set reviewer_level=Senior Reviewer

echo Уровень ревьюера: %reviewer_level%
echo.
pause
