@echo off
chcp 65001 >nul
echo ========================================
echo   INSTALADOR DE CALCULADORA FLUTTER
echo ========================================
echo.
echo Opciones:
echo.
echo [1] Generar APK Release (optimizado)
echo [2] Instalar APK en teléfono conectado
echo [3] Generar e instalar en un solo paso
echo [4] Abrir carpeta de APKs
echo [5] Salir
echo.
set /p opcion="Elige una opción (1-5): "

if "%opcion%"=="1" goto generar
if "%opcion%"=="2" goto instalar
if "%opcion%"=="3" goto generar_instalar
if "%opcion%"=="4" goto abrir_carpeta
if "%opcion%"=="5" goto fin

:generar
echo.
echo Generando APK Release...
flutter build apk --release
echo.
echo ✅ APK generado en: build\app\outputs\flutter-apk\app-release.apk
pause
goto fin

:instalar
echo.
echo Instalando en teléfono conectado...
echo (Asegúrate de tener tu teléfono conectado por USB con depuración USB activada)
adb devices
echo.
adb install -r build\app\outputs\flutter-apk\app-release.apk
echo.
pause
goto fin

:generar_instalar
echo.
echo Generando APK e instalando...
flutter build apk --release
echo.
echo Instalando en teléfono...
adb install -r build\app\outputs\flutter-apk\app-release.apk
echo.
echo ✅ Listo! Revisa tu teléfono
pause
goto fin

:abrir_carpeta
echo.
echo Abriendo carpeta de APKs...
explorer build\app\outputs\flutter-apk
goto fin

:fin
echo.
echo Hasta luego!

