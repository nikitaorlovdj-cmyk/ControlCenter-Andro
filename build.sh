#!/bin/bash
# Сборка APK из командной строки
set -e

echo "🚀 Сборка Control Center APK..."
cd "$(dirname "$0")"

if [ ! -f "gradlew" ]; then
    cat > gradlew << 'EOF'
#!/bin/sh
exec gradle "$@"
EOF
    chmod +x gradlew
fi

if command -v gradle &> /dev/null; then
    gradle assembleDebug
else
    echo "❌ gradle не найден. Установите: brew install gradle (macOS) или apt install gradle (Linux)"
    echo "Или откройте проект в Android Studio и нажмите Run."
    exit 1
fi

APK="app/build/outputs/apk/debug/app-debug.apk"
if [ -f "$APK" ]; then
    echo "✅ APK собран: $APK"
    ls -lh "$APK"
else
    echo "❌ APK не найден"
    exit 1
fi
