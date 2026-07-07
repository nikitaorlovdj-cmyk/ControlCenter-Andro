#!/bin/sh
# Minimal gradle wrapper script
DIR=$(cd "$(dirname "$0")" && pwd)
exec java -Xmx2048m -Dorg.gradle.appname=gradlew \
  -classpath "$DIR/gradle/wrapper/gradle-wrapper.jar" \
  org.gradle.wrapper.GradleWrapperMain "$@"
