#!/bin/bash

read -p "Enter the flavor name: " flavor

date=$(date +"%d-%m-%Y")

# Run flutter_launcher_icons for the specified flavor
dart run flutter_launcher_icons -f "launcher_ymls/flutter_launcher_icons-$flavor.yml"

# Optional: Path to build.gradle (uncomment if needed)
# build_gradle_file="android/app/build.gradle"

# Optional: Check if build.gradle exists and modify signing config (disabled here)
# if [ ! -f "$build_gradle_file" ]; then
#     echo "build.gradle file not found."
#     exit 1
# fi

# sed -i '' 's/signingConfig [^[:space:]]*/signingConfig signingConfigs.debug/g' "$build_gradle_file"

manifest_file="android/app/src/main/AndroidManifest.xml"

# Check if AndroidManifest.xml exists
if [ ! -f "$manifest_file" ]; then
    echo "AndroidManifest.xml file not found."
    exit 1
fi

echo "Scheme and host updated in AndroidManifest.xml."

# Run pub get before build
flutter pub get

# Build the APK (no --split-per-abi, so we use the universal APK)
flutter build apk --flavor "$flavor" --release -t "lib/$flavor.dart"

# Define APK path (universal APK, not per-ABI)
apk_file="build/app/outputs/flutter-apk/app-$flavor-release.apk"

# Check if the APK exists
if [ ! -f "$apk_file" ]; then
    echo "❌ APK not found: $apk_file"
    exit 1
fi

# Define new file name
new_apk_file_name="share/apks/$flavor-${date}.apk"

# Ensure target directory exists
mkdir -p share/apks

# Copy and rename the APK
cp "$apk_file" "$new_apk_file_name"

echo "✅ APK copied to: $new_apk_file_name"
