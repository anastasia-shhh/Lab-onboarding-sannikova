@echo off
set rec_tech=Не определена
set reviewer_level=Не определён
set wsm_winner=Не определён

:menu
cls
echo ==========================================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО (Вариант 8)
echo   Тема: Выбор антивирусного решения (Офис 50 ПК)
echo ==========================================================
echo.
echo 1. Модуль выбора технологий
echo 2. Модуль инспекции кода
echo 3. Модуль сравнительного анализа
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
set /p choice="Ваш выбор (1-5): "

if "%choice%"=="1" goto run1
if "%choice%"=="2" goto run2
if "%choice%"=="3" goto run3
if "%choice%"=="4" goto run_all
if "%choice%"=="5" exit
goto menu

:run1
cls
call chapter1.bat
goto menu

:run2
cls
call chapter2.bat
goto menu

:run3
cls
call chapter3.bat
goto menu

:run_all
cls
call chapter1.bat
cls
call chapter2.bat
cls
call chapter3.bat
cls
echo ==========================================================
echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ
echo ==========================================================
echo.
echo Модуль 1 (Выбор технологии): %rec_tech%
echo Модуль 2 (Уровень ревьюера): %reviewer_level%
echo Модуль 3 (Победитель WSM):   %wsm_winner%
echo.
echo Результаты сохранены в файл report.txt
echo.

(
    echo ==========================================================
    echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ (Вариант 8)
    echo ==========================================================
    echo Предметная область: Выбор антивирусного решения для офиса (50 ПК)
    echo.
    echo 1. Рекомендация по выбору технологии: %rec_tech%
    echo 2. Уровень ревьюера: %reviewer_level%
    echo 3. Победитель сравнительного анализа (WSM): %wsm_winner%
    echo ==========================================================
) > report.txt

pause
goto menu
