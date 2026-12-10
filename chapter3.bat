@echo off
chcp 65001 >nul
set result_ch3=Не определён
echo === Модуль 3: Сравнительный анализ мессенджеров (WSM) ===
echo.
echo Назначьте веса критериям (целые числа, сумма должна быть 100):
set /p w1="Вес критерия 1 (Безопасность): "
set /p w2="Вес критерия 2 (Удобство интерфейса): "
set /p w3="Вес критерия 3 (Стоимость владения): "

set /a total_weight=w1+w2+w3
if %total_weight% neq 100 (
    echo Ошибка: сумма весов равна %total_weight%, а должна быть 100!
    pause
    exit /b
)

echo.
echo Оцените мессенджеры по шкале от 1 до 5:
echo --- Slack ---
set /p s_1="Slack (Безопасность): "
set /p s_2="Slack (Удобство): "
set /p s_3="Slack (Стоимость): "

echo --- Mattermost ---
set /p m_1="Mattermost (Безопасность): "
set /p m_2="Mattermost (Удобство): "
set /p m_3="Mattermost (Стоимость): "

echo --- Rocket.Chat ---
set /p r_1="Rocket.Chat (Безопасность): "
set /p r_2="Rocket.Chat (Удобство): "
set /p r_3="Rocket.Chat (Стоимость): "

set /a score_s=s_1*w1+s_2*w2+s_3*w3
set /a score_m=m_1*w1+m_2*w2+m_3*w3
set /a score_r=r_1*w1+r_2*w2+r_3*w3

echo.
echo === Матрица решений ===
echo Критерий     ^| Вес ^| Slack ^| Mattermost ^| Rocket.Chat
echo -------------------------------------------------------
echo Безопасность ^| %w1%  ^| %s_1%     ^| %m_1%          ^| %r_1%
echo Удобство     ^| %w2%  ^| %s_2%     ^| %m_2%          ^| %r_2%
echo Стоимость    ^| %w3%  ^| %s_3%     ^| %m_3%          ^| %r_3%
echo -------------------------------------------------------
echo ИТОГО        ^|     ^| %score_s%   ^| %score_m%        ^| %score_r%
echo.

if %score_s% gtr %score_m% if %score_s% gtr %score_r% (
    set result_ch3=Slack
    goto show_res3
)
if %score_m% gtr %score_r% (
    set result_ch3=Mattermost
    goto show_res3
)
set result_ch3=Rocket.Chat

:show_res3
echo Победитель: %result_ch3%
pause
