# Лабораторная работа №2

**Выполнил:** Ковтун Максим Иванович  
**Группа:** 2535п1ин2  
**Преподаватель:** Киселева Вероника Алексеевна  
**Вариант:** 3 (Выбор мессенджера для корпоративной связи: Slack, Mattermost, Rocket.Chat)  
**Ссылка на репозиторий:** https://github.com/maxim6752/lab2-kovtun

---

## 1. Листинги модулей с комментариями и скриншоты работы

### Модуль 1: Выбор технологий (`chapter1.bat`)
Модуль задаёт пользователю 3 вопроса о требованиях к безопасности, бюджете и видеозвонках. С помощью команды `choice` считывается выбор пользователя (`%errorlevel%`), командой `set /a` начисляются баллы кандидатам (`score_slack`, `score_mattermost`, `score_rocket`), а через `if` и `goto` выводится итоговая рекомендация.

```bat
@echo off
chcp 65001 >nul
:: Инициализация счётчиков баллов для трёх кандидатов
set score_slack=0
set score_mattermost=0
set score_rocket=0
set result_ch1=Не определён

echo === Модуль 1: Выбор корпоративного мессенджера ===
echo.
echo Вопрос 1: Насколько критична безопасность и хранение данных на своём сервере?
echo 1. Очень критично, нужен свой сервер (Self-hosted)
echo 2. Средне, подойдёт облако с шифрованием
echo 3. Нужен открытый исходный код и гибкая настройка прав
:: Ожидание нажатия клавиш 1, 2 или 3 без вывода подсказки
choice /c 123 /n
set ans=%errorlevel%
if %ans%==1 set /a score_mattermost+=15
if %ans%==2 set /a score_slack+=15
if %ans%==3 set /a score_rocket+=15

echo.
echo Вопрос 2: Какой бюджет у команды из 20 человек?
echo 1. Готовы платить за удобство и готовые интеграции
echo 2. Бюджет ограничен, нужен бесплатный вариант
choice /c 12 /n
set ans=%errorlevel%
if %ans%==1 set /a score_slack+=10
if %ans%==2 (
    set /a score_mattermost+=10
    set /a score_rocket+=10
)

echo.
echo Вопрос 3: Нужны ли встроенные видеозвонки и омниканальность?
echo 1. Да, всё в одном месте
echo 2. Нет, главное — стабильные чаты и интеграция с Git
choice /c 12 /n
set ans=%errorlevel%
if %ans%==1 set /a score_rocket+=10
if %ans%==2 set /a score_mattermost+=10

echo.
:: Сравнение набранных баллов и переход к выводу победителя
if %score_slack% gtr %score_mattermost% if %score_slack% gtr %score_rocket% (
    set result_ch1=Slack
    goto show_res1
)
if %score_mattermost% gtr %score_rocket% (
    set result_ch1=Mattermost
    goto show_res1
)
set result_ch1=Rocket.Chat

:show_res1
echo Рекомендация по выбору мессенджера: %result_ch1%
pause
