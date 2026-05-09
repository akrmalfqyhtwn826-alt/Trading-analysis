# CLAUDE.md - Project instructions for AI assistants
# Trading Analysis Android Project

## Project Overview
This is a production-ready Android application for trading analysis.

## Development Environment
- **Java**: JDK 17
- **Node.js**: v18 LTS
- **Android SDK**: API 34 (Android 14)
- **Build Tools**: 34.0.0
- **Gradle**: 8.4

## Quick Commands
```bash
./gradlew assembleDebug     # Build debug APK
./gradlew assembleRelease   # Build release APK
./gradlew build             # Build project
./gradlew clean             # Clean build artifacts
./gradlew lint              # Run lint checks
```

## Project Structure
```
/home/engine/project
├── app/                    # Main Android app module
│   ├── src/main/
│   │   ├── java/          # Kotlin source files
│   │   ├── res/           # Android resources
│   │   └── AndroidManifest.xml
│   └── build.gradle.kts
├── .devcontainer/          # Dev container configuration
│   ├── Dockerfile
│   ├── devcontainer.json
│   ├── setup-android.sh
│   └── bootstrap.sh
├── .github/workflows/      # CI/CD workflows
├── gradle/                 # Gradle wrapper
└── build.gradle.kts        # Root build file
```

## VS Code Extensions
The following extensions are recommended:
- `saoudrizwan.claude-dev` - Claude AI integration
- `vscjava.vscode-java-pack` - Java development pack
- `esbenp.prettier-vscode` - Code formatting
- `dbaeumer.vscode-eslint` - ESLint integration

## Environment Variables
```bash
ANDROID_SDK_ROOT=/opt/android-sdk
ANDROID_HOME=/opt/android-sdk
JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
```

## GitHub Codespaces
This project is optimized for GitHub Codespaces. On launch:
1. Docker container is built with all dependencies
2. Android SDK is installed automatically
3. Bootstrap script configures the environment
4. Ready to code immediately

## Build Outputs
- Debug APK: `app/build/outputs/apk/debug/app-debug.apk`
- Release APK: `app/build/outputs/apk/release/app-release.apk`