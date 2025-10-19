# 📱 Guía de Instalación del APK en tu Teléfono

## 📦 APKs Generados

Se han generado dos versiones del APK:

| Archivo | Tamaño | Propósito |
|---------|--------|-----------|
| **app-debug.apk** | ~177 MB | Para desarrollo y pruebas (incluye herramientas de debug) |
| **app-release.apk** | ~41 MB | ⭐ **RECOMENDADO** - Optimizado, más ligero y rápido |

## 📍 Ubicación de los APKs

```
📂 C:\Users\SergioOlivo\Documents\Flutter_Proyects\calculadora\build\app\outputs\flutter-apk\
   ├── app-debug.apk      (177 MB)
   └── app-release.apk    (41 MB) ⭐ RECOMENDADO
```

## 🚀 Método 1: Instalación via USB (Recomendado)

### Paso 1: Preparar tu teléfono Android

1. Ve a **Ajustes** > **Acerca del teléfono**
2. Toca **Número de compilación** 7 veces (se activarán las opciones de desarrollador)
3. Regresa a **Ajustes** > **Sistema** > **Opciones de desarrollador**
4. Activa **Depuración USB**

### Paso 2: Conectar e instalar

**Opción A - Instalación directa con Flutter:**
```bash
# Conecta tu teléfono por USB
# Ejecuta este comando:
flutter install
```

**Opción B - Instalación manual con ADB:**
```bash
# Verifica que tu teléfono está conectado
adb devices

# Instala el APK de release (recomendado)
adb install build\app\outputs\flutter-apk\app-release.apk

# O instala el APK de debug
adb install build\app\outputs\flutter-apk\app-debug.apk
```

## 📧 Método 2: Instalación vía transferencia de archivo

### Paso 1: Transferir el APK

**Opción A - Por cable USB:**
1. Conecta tu teléfono al PC con el cable USB
2. Copia el archivo `app-release.apk` a la carpeta **Descargas** de tu teléfono

**Opción B - Por correo/nube:**
1. Envía el archivo `app-release.apk` por correo a ti mismo
2. O súbelo a Google Drive/Dropbox y descárgalo desde tu teléfono

### Paso 2: Instalar en el teléfono

1. En tu teléfono, abre la aplicación **Archivos** o **Administrador de archivos**
2. Ve a la carpeta **Descargas**
3. Toca el archivo `app-release.apk`
4. Si es la primera vez, te pedirá permiso para instalar apps de fuentes desconocidas:
   - Ve a **Ajustes** > **Seguridad** > **Fuentes desconocidas** (o **Instalar apps desconocidas**)
   - Habilita la opción para tu explorador de archivos
5. Vuelve atrás y toca nuevamente el APK
6. Toca **Instalar**
7. Espera a que termine la instalación
8. Toca **Abrir** para probar tu calculadora

## 🔧 Método 3: Instalación Inalámbrica (ADB Wireless)

### Si tu teléfono y PC están en la misma red WiFi:

```bash
# En tu teléfono, ve a Opciones de desarrollador > Depuración inalámbrica
# Anota la IP y puerto (ejemplo: 192.168.1.100:5555)

# En tu PC:
adb connect 192.168.1.100:5555
adb install build\app\outputs\flutter-apk\app-release.apk
```

## 🎯 Método 4: Generar e instalar directamente

Si tienes el teléfono conectado por USB:

```bash
# Genera e instala en un solo comando
flutter build apk --release && flutter install
```

## 📱 Compartir el APK con Otros

Si quieres compartir tu calculadora con amigos:

1. Sube el archivo `app-release.apk` a:
   - Google Drive
   - Dropbox
   - WeTransfer
   - Telegram (enviar como archivo)
   - WhatsApp (enviar como documento)

2. Comparte el enlace de descarga

3. Ellos deben seguir los pasos de **Método 2** para instalar

## ⚠️ Notas Importantes

- **Usa app-release.apk**: Es 4 veces más pequeño y más rápido
- **Seguridad**: Android te avisará que es una app de "fuente desconocida", esto es normal para APKs no descargados desde Google Play
- **Permisos**: La calculadora no requiere ningún permiso especial
- **Desinstalación**: Si quieres actualizar la app, primero desinstala la versión anterior

## 🐛 Solución de Problemas

### "No se puede instalar la aplicación"
- Asegúrate de haber habilitado **Instalar apps desconocidas**
- Verifica que el archivo APK se descargó completamente

### "La aplicación no es compatible con tu dispositivo"
- Necesitas Android 5.0 (Lollipop) o superior
- Verifica que tu arquitectura sea compatible (ARM o x64)

### "Error al analizar el paquete"
- El archivo APK está corrupto, vuelve a generarlo:
  ```bash
  flutter clean
  flutter build apk --release
  ```

## 🏗️ Generar APK Split (Más pequeño)

Si quieres generar APKs aún más pequeños por arquitectura:

```bash
# Genera 3 APKs separados (uno por arquitectura)
flutter build apk --release --split-per-abi

# Esto genera:
# - app-armeabi-v7a-release.apk (~15 MB) - Para teléfonos antiguos
# - app-arm64-v8a-release.apk (~15 MB) - Para teléfonos modernos (la mayoría)
# - app-x86_64-release.apk (~15 MB) - Para emuladores/tablets x86
```

Instala solo el que corresponda a tu teléfono (la mayoría usa arm64-v8a).

## ✅ Verificación

Una vez instalado, deberías ver:
- 📱 Icono de "Calculadora" en tu lista de apps
- 🎨 Interfaz con fondo negro y botones verdes
- ⚡ Funciona sin necesidad de internet

¡Disfruta tu calculadora! 🎉

