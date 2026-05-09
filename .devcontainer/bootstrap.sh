#!/bin/bash
#
# Bootstrap script for Android development environment
# This script runs after the container is created
#

set -e

echo "========================================"
echo "  Trading Analysis - Environment Setup"
echo "========================================"

# Environment variables
export ANDROID_SDK_ROOT=/opt/android-sdk
export ANDROID_HOME=/opt/android-sdk
export PATH="$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools"

# Verify Java installation
echo "[1/5] Verifying Java installation..."
if command -v java &> /dev/null; then
    java_version=$(java -version 2>&1 | head -n 1)
    echo "  ✓ Java installed: $java_version"
else
    echo "  ✗ Java not found!"
    exit 1
fi

# Verify Node.js installation
echo "[2/5] Verifying Node.js installation..."
if command -v node &> /dev/null; then
    node_version=$(node --version)
    npm_version=$(npm --version)
    echo "  ✓ Node.js installed: $node_version (npm $npm_version)"
else
    echo "  ✗ Node.js not found!"
    exit 1
fi

# Verify Android SDK
echo "[3/5] Verifying Android SDK..."
if [ -d "$ANDROID_SDK_ROOT" ]; then
    echo "  ✓ Android SDK found at $ANDROID_SDK_ROOT"
    echo "  Installed packages:"
    ls -la $ANDROID_SDK_ROOT/platforms/ 2>/dev/null || echo "    No platforms"
    ls -la $ANDROID_SDK_ROOT/build-tools/ 2>/dev/null || echo "    No build-tools"
else
    echo "  ✗ Android SDK not found!"
    echo "  Running setup-android.sh..."
    bash .devcontainer/setup-android.sh
fi

# Make gradlew executable
echo "[4/5] Configuring Gradle wrapper..."
chmod +x ./gradlew 2>/dev/null || true

# Create local.properties for Android Studio
echo "sdk.dir=$ANDROID_SDK_ROOT" > local.properties 2>/dev/null || true

# Verify project structure
echo "[5/5] Verifying project structure..."
if [ -f "settings.gradle.kts" ] && [ -f "app/build.gradle.kts" ]; then
    echo "  ✓ Gradle project files found"
    echo "  ✓ Ready to build: ./gradlew assembleDebug"
else
    echo "  ✗ Gradle project files missing!"
fi

echo ""
echo "========================================"
echo "  ✓ Environment setup complete!"
echo "========================================"
echo ""
echo "Quick commands:"
echo "  ./gradlew assembleDebug    - Build debug APK"
echo "  ./gradlew assembleRelease  - Build release APK"
echo "  ./gradlew build            - Build project"
echo ""
echo "Useful paths:"
echo "  Android SDK: $ANDROID_SDK_ROOT"
echo "  Java:         $JAVA_HOME"
echo ""