# CamFinder — proyecto Android
Versión 0.4.0 (código fuente; APK aún no compilado ni probado).

## Incluido
- Interfaz Android nativa con tema oscuro.
- Acceso al mapa oficial de videocontrol de Rosario.
- Guardado local de direcciones de cámaras propias o autorizadas.
- AutoScan limitado a la subred Wi-Fi local: comprueba puertos web/RTSP habituales y muestra dispositivos que responden. Un puerto abierto no demuestra que el dispositivo sea una cámara.
- CamPhone con conexión directa por dirección IP a un servicio de cámara compatible ya iniciado en un teléfono propio/autorizado.
- WiFi Analyzer como módulo informativo inicial.

## Límites actuales
- AutoScan no escanea Internet, no prueba contraseñas y no intenta iniciar sesión en dispositivos.
- Guardar una IP no verifica que exista una cámara ni que el enlace sea un stream reproducible.
- CamPhone todavía no implementa captura/transmisión de video ni reconexión automática.
- El reproductor RTSP/ONVIF, el mapa integrado y el análisis de canales Wi-Fi quedan para próximas etapas.
- La transmisión desde un teléfono requiere permiso de cámara y que el usuario inicie/autorice el servicio. La red compartida por sí sola no concede permiso para activar una cámara.

## Compilar
Abrir el proyecto en Android Studio con JDK 17 y Android SDK 35. El paquete incluye `gradlew`, un script que descarga Gradle 8.11.1 la primera vez. Se requiere JDK 17 y Android SDK 35.


## Obtener el APK
Este paquete incluye un flujo de GitHub Actions (`.github/workflows/android.yml`) que compila `app-debug.apk` al subir el proyecto a un repositorio GitHub y ejecutar la acción **Build CamFinder APK**. El APK queda en la sección **Actions → ejecución → Artifacts**. También se puede compilar localmente en una computadora con Android SDK 35 y Java 17 ejecutando `./gradlew assembleDebug`.
