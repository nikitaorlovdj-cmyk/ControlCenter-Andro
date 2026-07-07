# 📱 Control Center — iOS 26 Liquid Glass для Android

## 📊 Структура проекта (30 файлов)

### 🔧 Конфигурация Gradle (5 файлов)
- `build.gradle.kts` — корневой
- `settings.gradle.kts` — настройки
- `gradle.properties` — JVM args
- `gradle/wrapper/gradle-wrapper.properties` — Gradle 8.5
- `app/build.gradle.kts` — модуль приложения
- `app/proguard-rules.pro` — ProGuard

### 📋 Манифест и ресурсы (8 файлов)
- `AndroidManifest.xml` — разрешения, сервисы
- `res/values/strings.xml` — все строки на русском
- `res/values/colors.xml` — Liquid Glass цвета
- `res/values/themes.xml` — тема приложения
- `res/drawable/ic_launcher_*` — иконка
- `res/mipmap-anydpi-v26/ic_launcher*.xml` — adaptive icon
- `res/xml/file_paths.xml` — пути для записей

### 💻 Kotlin-код (17 файлов)

#### Application + Activity
- `ControlCenterApp.kt` — Application + Notification Channel
- `MainActivity.kt` — точка входа Compose

#### 🎨 UI (4 файла)
- `ui/theme/Theme.kt` — Material 3 + Liquid Glass цвета
- `ui/LiquidGlass.kt` — компоненты Liquid Glass
- `ui/ControlCenterScreen.kt` — главный экран (569 строк)
- `ui/MusicPlayerCard.kt` — карточка медиа

#### ⚙️ Система (1 файл)
- `system/SystemController.kt` — управление Android API
  - Яркость, громкость, фонарик, Wi-Fi, Bluetooth, DND, авиа, ориентация

#### 🪟 Сервисы (2 файла)
- `overlay/OverlayService.kt` — плавающая кнопка-оверлей
- `service/ControlTileService.kt` — плитка в шторке Android

#### 🔧 Дополнительно (3 файла)
- `media/MediaController.kt` — управление Spotify/YouTube через MediaSession
- `qr/QrScannerDialog.kt` — QR-сканер (ML Kit + CameraX)
- `calculator/CalculatorDialog.kt` — калькулятор
- `screen/ScreenRecorder.kt` — запись экрана (MediaProjection)

## 🚀 Как запустить

1. **Откройте в Android Studio**:
   - File → Open → выберите папку `ControlCenter`
   - Дождитесь синхронизации Gradle (1-3 минуты)
   - Подключите Android-устройство (API 33+)
   - Нажмите ▶ Run

2. **Или через gradle CLI** (если установлен):
   ```bash
   cd ControlCenter
   ./build.sh
   # APK: app/build/outputs/apk/debug/app-debug.apk
   ```

3. **Установите на устройство**:
   ```bash
   adb install app/build/outputs/apk/debug/app-debug.apk
   ```

## ✨ Что умеет

| Функция | Реализация |
|---|---|
| 🔆 Яркость | Settings.System |
| 🔊 Громкость | AudioManager |
| 🔦 Фонарик | CameraManager.setTorchMode |
| 📶 Wi-Fi | WifiManager + Settings.Panel |
| 📡 Bluetooth | BluetoothAdapter |
| ✈️ Авиа | Settings.Global |
| 🌙 DND | NotificationManager |
| 🔄 Ориентация | Settings.System |
| 📷 QR-сканер | ML Kit + CameraX |
| 🎬 Запись экрана | MediaProjection |
| 🎵 Управление медиа | MediaSession |
| 🪟 Плавающая кнопка | SYSTEM_ALERT_WINDOW |
| 🎛️ Плитка в шторке | TileService |

## 🎨 Дизайн iOS 26

- Liquid Glass с двойной гранью
- Glassmorphism на каждой карточке
- Вертикальные ползунки (как в iOS 26)
- Анимированные переходы
- Цветные glow на активных кнопках
