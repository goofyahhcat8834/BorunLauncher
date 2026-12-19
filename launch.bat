@echo off
setlocal enabledelayedexpansion

if "%~1"=="" (
    echo [ERROR] Не указан путь к java.exe
    echo Использование: launch.bat ^<java_exe^> ^<username^> ^<min_mb^> ^<max_mb^> [pause^|nopause]
    exit /b 1
)
if "%~2"=="" (
    echo [ERROR] Не указано имя пользователя
    exit /b 1
)
if "%~3"=="" (
    echo [ERROR] Не указана минимальная память
    exit /b 1
)
if "%~4"=="" (
    echo [ERROR] Не указана максимальная память
    exit /b 1
)

set "JAVA_EXE=%~1"
set "USERNAME_ARG=%~2"
set "MIN_MEM=%~3"
set "MAX_MEM=%~4"

set "DO_PAUSE=1"
if /i "%~5"=="nopause" set "DO_PAUSE=0"

if not exist "%JAVA_EXE%" (
    echo [ERROR] Java не найдена: %JAVA_EXE%
    if "%DO_PAUSE%"=="1" pause
    exit /b 1
)

set "GAME_DIR=%CD%"
set "NATIVES_DIR=%GAME_DIR%\natives"
set "ASSETS_DIR=%GAME_DIR%\assets"

set "VANILLA_JAR=%GAME_DIR%\versions\1.12.2\1.12.2.jar"

if not exist "%VANILLA_JAR%" (
    echo [ERROR] Файл не найден: %VANILLA_JAR%
    if "%DO_PAUSE%"=="1" pause
    exit /b 1
)

set "CP=%VANILLA_JAR%"
set "CP=%CP%;%GAME_DIR%\libraries\com\mojang\patchy\1.3.9\patchy-1.3.9.jar"
set "CP=%CP%;%GAME_DIR%\libraries\oshi-project\oshi-core\1.1\oshi-core-1.1.jar"
set "CP=%CP%;%GAME_DIR%\libraries\net\java\dev\jna\jna\4.4.0\jna-4.4.0.jar"
set "CP=%CP%;%GAME_DIR%\libraries\net\java\dev\jna\platform\3.4.0\platform-3.4.0.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\ibm\icu\icu4j-core-mojang\51.2\icu4j-core-mojang-51.2.jar"
set "CP=%CP%;%GAME_DIR%\libraries\net\sf\jopt-simple\jopt-simple\5.0.3\jopt-simple-5.0.3.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\paulscode\codecjorbis\20101023\codecjorbis-20101023.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\paulscode\codecwav\20101023\codecwav-20101023.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\paulscode\libraryjavasound\20101123\libraryjavasound-20101123.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\paulscode\librarylwjglopenal\20100824\librarylwjglopenal-20100824.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\paulscode\soundsystem\20120107\soundsystem-20120107.jar"
set "CP=%CP%;%GAME_DIR%\libraries\io\netty\netty-all\4.1.9.Final\netty-all-4.1.9.Final.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\google\guava\guava\21.0\guava-21.0.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\apache\commons\commons-lang3\3.5\commons-lang3-3.5.jar"
set "CP=%CP%;%GAME_DIR%\libraries\commons-io\commons-io\2.5\commons-io-2.5.jar"
set "CP=%CP%;%GAME_DIR%\libraries\commons-codec\commons-codec\1.10\commons-codec-1.10.jar"
set "CP=%CP%;%GAME_DIR%\libraries\net\java\jinput\jinput\2.0.5\jinput-2.0.5.jar"
set "CP=%CP%;%GAME_DIR%\libraries\net\java\jutils\jutils\1.0.0\jutils-1.0.0.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\google\code\gson\gson\2.8.0\gson-2.8.0.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\mojang\authlib\1.5.25\authlib-1.5.25.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\mojang\realms\1.10.22\realms-1.10.22.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\apache\commons\commons-compress\1.8.1\commons-compress-1.8.1.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\apache\httpcomponents\httpclient\4.3.3\httpclient-4.3.3.jar"
set "CP=%CP%;%GAME_DIR%\libraries\commons-logging\commons-logging\1.1.3\commons-logging-1.1.3.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\apache\httpcomponents\httpcore\4.3.2\httpcore-4.3.2.jar"
set "CP=%CP%;%GAME_DIR%\libraries\it\unimi\dsi\fastutil\7.1.0\fastutil-7.1.0.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\apache\logging\log4j\log4j-api\2.8.1\log4j-api-2.8.1.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\apache\logging\log4j\log4j-core\2.8.1\log4j-core-2.8.1.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\lwjgl\lwjgl\lwjgl\2.9.4-nightly-20150209\lwjgl-2.9.4-nightly-20150209.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\lwjgl\lwjgl\lwjgl_util\2.9.4-nightly-20150209\lwjgl_util-2.9.4-nightly-20150209.jar"
set "CP=%CP%;%GAME_DIR%\libraries\org\lwjgl\lwjgl\lwjgl-platform\2.9.4-nightly-20150209\lwjgl-platform-2.9.4-nightly-20150209.jar"
set "CP=%CP%;%GAME_DIR%\libraries\net\java\jinput\jinput-platform\2.0.5\jinput-platform-2.0.5.jar"
set "CP=%CP%;%GAME_DIR%\libraries\com\mojang\text2speech\1.10.3\text2speech-1.10.3.jar"

"%JAVA_EXE%" -Xms%MIN_MEM%M -Xmx%MAX_MEM%M -Djava.library.path="%NATIVES_DIR%" -cp "!CP!" net.minecraft.client.main.Main ^
  --username "%USERNAME_ARG%" ^
  --version 1.12.2 ^
  --gameDir "%GAME_DIR%" ^
  --assetsDir "%ASSETS_DIR%" ^
  --assetIndex 1.12 ^
  --uuid 00000000-0000-0000-0000-000000000000 ^
  --accessToken 0 ^
  --userType legacy

if "%DO_PAUSE%"=="1" pause