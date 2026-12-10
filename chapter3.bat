@echo off
echo === Модуль сравнительного анализа антивирусов (Метод WSM) ===
echo.
echo Назначьте веса критериям в процентах (сумма должна быть равна 100):
set /p w1="Вес критерия 1 (Централизованное управление): "
set /p w2="Вес критерия 2 (Низкая нагрузка на ПК): "
set /p w3="Вес критерия 3 (Стоимость лицензий на 50 ПК): "

set /a total_weight=w1+w2+w3
if %total_weight% neq 100 goto weight_err

echo.
echo Оцените альтернативы по шкале от 1 до 5:
echo --- Kaspersky Endpoint Security ---
set /p k_1="Kaspersky - Централизованное управление (1-5): "
set /p k_2="Kaspersky - Низкая нагрузка на ПК (1-5): "
set /p k_3="Kaspersky - Стоимость лицензий (1-5): "

echo --- ESET NOD32 ---
set /p e_1="ESET NOD32 - Централизованное управление (1-5): "
set /p e_2="ESET NOD32 - Низкая нагрузка на ПК (1-5): "
set /p e_3="ESET NOD32 - Стоимость лицензий (1-5): "

echo --- Dr.Web ---
set /p d_1="Dr.Web - Централизованное управление (1-5): "
set /p d_2="Dr.Web - Низкая нагрузка на ПК (1-5): "
set /p d_3="Dr.Web - Стоимость лицензий (1-5): "

set /a score_k=k_1*w1+k_2*w2+k_3*w3
set /a score_e=e_1*w1+e_2*w2+e_3*w3
set /a score_d=d_1*w1+d_2*w2+d_3*w3

echo.
echo === Матрица решений ===
echo Критерий                    ^| Вес ^| Kaspersky ^| ESET NOD32 ^| Dr.Web
echo ------------------------------------------------------------------
echo Централизованное управление ^| %w1%  ^| %k_1%         ^| %e_1%          ^| %d_1%
echo Низкая нагрузка на ПК       ^| %w2%  ^| %k_2%         ^| %e_2%          ^| %d_2%
echo Стоимость лицензий          ^| %w3%  ^| %k_3%         ^| %e_3%          ^| %d_3%
echo ------------------------------------------------------------------
echo ИТОГО (взвешенный балл)     ^| 100 ^| %score_k%       ^| %score_e%        ^| %score_d%
echo.

set wsm_winner=Dr.Web
if %score_k% geq %score_e% if %score_k% geq %score_d% set wsm_winner=Kaspersky Endpoint Security
if %score_e% gtr %score_k% if %score_e% geq %score_d% set wsm_winner=ESET NOD32

echo Победитель сравнительного анализа: %wsm_winner%
echo.
pause
goto :eof

:weight_err
echo.
echo Ошибка: сумма весов равна %total_weight%, а должна быть 100!
set wsm_winner=Не определён
pause
