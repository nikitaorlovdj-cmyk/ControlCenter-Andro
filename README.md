# Control Center — iOS 26 Liquid Glass для Android

Полнофункциональное Android-приложение в стиле iOS 26 Liquid Glass с реальным управлением системой.

## ✨ Возможности

### Реальное управление Android
- 🔆 **Яркость экрана** — через `Settings.System`
- 🔊 **Громкость мультимедиа** — через `AudioManager`
- 🔦 **Фонарик** — через `CameraManager.setTorchMode()`
- 📶 **Wi-Fi / Bluetooth / Авиарежим** — системные переключатели
- 🌙 **Do Not Disturb** — через `NotificationManager`
- 🔄 **Блокировка ориентации**
- 🎬 **Запись экрана** — через `MediaProjection`

### Дополнительно
- 📷 **QR-сканер** — ML Kit + CameraX
- 🧮 **Калькулятор** — полностью рабочий
- 🎵 **Управление медиа** — MediaSession (Spotify, YouTube и др.)
- 🪟 **Плавающая кнопка-оверлей** — поверх всех приложений
- 🎛️ **Плитка в шторке Android** — `TileService`

## 🎨 Дизайн iOS 26 Liquid Glass
- Тонкие двойные грани стекла
- Глубокие тени и glow
- Анимированные переходы
- Кастомные вертикальные ползунки
- Glassmorphism на каждой карточке

## 🚀 Как собрать

### Требования
- **Android Studio Hedgehog (2023.1.1)** или новее
- **JDK 17**
- **Android SDK 34**
- **minSdk 33** (Android 13+), **targetSdk 34** (Android 14)

### Шаги
1. Откройте папку `ControlCenter` в Android Studio
2. Подождите синхронизации Gradle (загрузит зависимости)
3. Подключите Android-устройство (USB Debugging включён)
4. Нажмите **Run** (▶)

### Сборка APK из командной строки
```bash
cd ControlCenter
./gradlew assembleDebug
# APK будет в app/build/outputs/apk/debug/app-debug.apk
```

## 🔐 Разрешения

Приложение запросит:
- **SYSTEM_ALERT_WINDOW** — для плавающей кнопки
- **CAMERA** — для QR-сканера и фонарика
- **BLUETOOTH_CONNECT** — для Bluetooth
- **ACCESS_NOTIFICATION_POLICY** — для DND
- **POST_NOTIFICATIONS** — для уведомления сервиса

## 📂 Структура проекта

```
ControlCenter/
├── app/
│   ├── build.gradle.kts          # Зависимости
│   └── src/main/
│       ├── AndroidManifest.xml   # Разрешения + сервисы
│       ├── java/com/arena/controlcenter/
│       │   ├── ControlCenterApp.kt   # Application + канал уведомлений
│       │   ├── MainActivity.kt       # Хост Compose
│       │   ├── system/SystemController.kt  # Управление Android API
│       │   ├── ui/
│       │   │   ├── ControlCenterScreen.kt  # Главный экран
│       │   │   ├── MusicPlayerCard.kt
│       │   │   ├── LiquidGlass.kt    # Glass-обёртки
│       │   │   └── theme/Theme.kt
│       │   ├── overlay/OverlayService.kt  # Плавающая кнопка
│       │   ├── service/ControlTileService.kt  # Плитка в шторке
│       │   ├── media/MediaController.kt
│       │   ├── qr/QrScannerDialog.kt
│       │   ├── calculator/CalculatorDialog.kt
│       │   └── screen/ScreenRecorder.kt
│       └── res/                # Ресурсы (тема, иконки, строки)
├── build.gradle.kts
├── settings.gradle.kts
└── gradle/wrapper/             # Gradle Wrapper
```

## 🎯 Использование

1. **Запустите приложение** — откроется Control Center
2. **Включите плавающую кнопку** внизу экрана — будет поверх всех приложений
3. **Добавьте плитку** в системную шторку: свайп вниз → "+" → "Control Center"
4. **Управляйте медиа** — откройте Spotify/YouTube, вернитесь в CC, увидите текущий трек
5. **Запись экрана** — нажмите "Запись", дайте разрешение, запись начнётся

## 🔧 Расширение

### Добавить новый тоггл
1. Добавьте состояние в `ControlCenterScreen.kt`
2. Создайте метод в `SystemController`
3. Добавьте кнопку в `tools grid`

### Изменить дизайн
Все цвета в `ui/theme/Theme.kt`. Glass-обёртки в `ui/LiquidGlass.kt`.

## ⚠️ Ограничения Android

- **Wi-Fi** на Android 10+ нельзя включать программно (откроется панель)
- **Авиарежим** на Android 10+ откроет панель
- **DND** требует ручного разрешения в настройках
- **Точка доступа** через системное меню

## 📝 Лицензия

MIT — используйте как угодно.
