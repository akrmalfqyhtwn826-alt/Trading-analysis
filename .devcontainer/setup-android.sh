# Avoid interactive prompts during installation
export DEBIAN_FRONTEND=noninteractive
export ACCEPT_EULA=Y

# Install required packages
echo "=== Installing system dependencies ==="
apt-get update && apt-get install -y \
    wget \
    unzip \
    uuid \
    openjdk-17-jdk \
    curl \
    git \
    && apt-get clean

echo "=== Installing Node.js LTS ==="
# Install Node.js 18.x LTS
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt-get install -y nodejs
node --version
npm --version

echo "=== Setting up Android SDK ==="
export ANDROID_SDK_ROOT=/opt/android-sdk
export ANDROID_HOME=/opt/android-sdk

# Create Android SDK directory
mkdir -p $ANDROID_SDK_ROOT

# Download command-line tools
echo "=== Downloading Android command-line tools ==="
cd /tmp
if [ ! -f "commandlinetools-linux.zip" ]; then
    wget -q "https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip" -O commandlinetools-linux.zip
fi

# Extract command-line tools
mkdir -p $ANDROID_SDK_ROOT/cmdline-tools
cd $ANDROID_SDK_ROOT/cmdline-tools
unzip -q /tmp/commandlinetools-linux.zip
mv cmdline-tools latest

# Create licenses directory
mkdir -p $ANDROID_SDK_ROOT/licenses

# Accept licenses
echo "24333f8a63b6825ea9c5514f83c2829b004d1fee" > $ANDROID_SDK_ROOT/licenses/android-sdk-license
echo "84831b9409646a918e30573bab4c9c91346d8abd" >> $ANDROID_SDK_ROOT/licenses/android-sdk-license
echo "d975f751698a77b662f1254ddbeed3901e976f5a" >> $ANDROID_SDK_ROOT/licenses/android-sdk-license

echo "=== Installing Android SDK components ==="
export PATH="$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools"

# Install required SDK components
yes | sdkmanager --licenses || true
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0" "cmdline-tools;latest"

echo "=== Verifying Android SDK installation ==="
ls -la $ANDROID_SDK_ROOT
$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager --list_installed

echo "=== Setup complete ==="
echo "ANDROID_SDK_ROOT=$ANDROID_SDK_ROOT"
echo "ANDROID_HOME=$ANDROID_HOME"