@echo off
chcp 65001 >nul
set correct=0
set score=0
set total=3
set result_ch2=Junior Reviewer

echo === Модуль 2: Инспекция кода (Мессенджер) ===
echo.
echo Фрагмент 1 (отправка сообщения через Slack API):
echo 10: def send_alert(msg):
echo 11:     token = "xoxb-12345-secret"
echo 12:     return post_message(token, msg)
echo 13:     log("Сообщение отправлено")
echo.
echo Какой дефект здесь скрыт?
echo 1. Недостижимый код после return
echo 2. Неинициализированная переменная
echo 3. Утечка ресурса
choice /c 123 /n
set ans=%errorlevel%
if %ans%==1 (
    echo Верно! Строка 13 никогда не выполнится. (+10 очков)
    set /a correct+=1
    set /a score+=10
) else (
    echo Неверно. Правильный ответ: 1 (-5 очков)
    set /a score-=5
)

echo.
echo Фрагмент 2 (ограничение длины сообщения в Mattermost):
echo 20: def check_message(text):
echo 21:     if len(text) ^> 4000:
echo 22:         return False
echo 23:     return True
echo.
echo Какой дефект здесь скрыт?
echo 1. Утечка ресурса
echo 2. Магическое число (4000)
echo 3. Мёртвое присваивание
choice /c 123 /n
set ans=%errorlevel%
if %ans%==2 (
    echo Верно! Число 4000 лучше вынести в константу. (+10 очков)
    set /a correct+=1
    set /a score+=10
) else (
    echo Неверно. Правильный ответ: 2 (-5 очков)
    set /a score-=5
)

echo.
echo Фрагмент 3 (подключение к серверу Rocket.Chat):
echo 30: def connect_chat(url):
echo 31:     conn = rocket.connect(url)
echo 32:     status = "ok"
echo 33:     return conn
echo.
echo Какой дефект здесь скрыт?
echo 1. Магическое число
echo 2. Неинициализированная переменная
echo 3. Отсутствие обработки ошибок
choice /c 123 /n
set ans=%errorlevel%
if %ans%==3 (
    echo Верно! Нет try/except при сбое подключения. (+10 очков)
    set /a correct+=1
    set /a score+=10
) else (
    echo Неверно. Правильный ответ: 3 (-5 очков)
    set /a score-=5
)

echo.
echo === Итоговый отчёт по ревью ===
echo Просмотрено фрагментов: %total%
echo Правильных ответов: %correct% из %total%
echo Набрано очков: %score%
set /a percentage=correct*100/total
echo Точность: %percentage%%%

if %percentage% geq 80 (
    set result_ch2=Senior Reviewer
) else if %percentage% geq 50 (
    set result_ch2=Middle Reviewer
) else (
    set result_ch2=Junior Reviewer
)
echo Уровень ревьюера: %result_ch2%
pause
