#!/usr/bin/env bash
# Build manual do APK Eternal Legends (sem Gradle).
# Uso: ./build.sh
# Requer: JDK 17 e Android SDK (cmdline tools + platform 34 + build-tools 34).
# Configure ANDROID_HOME (ou ANDROID_SDK_ROOT) e JAVA_HOME antes, ou ajuste
# os caminhos abaixo. O APK assinado (debug) sai em build/Eternal-Legends-2.apk.
set -euo pipefail

cd "$(dirname "$0")"

JAVA_HOME="${JAVA_HOME:-/home/hatch/android/jdk17}"
ANDROID_HOME="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-/home/hatch/android/sdk}}"
BT="$ANDROID_HOME/build-tools/34.0.0"
export PATH="$JAVA_HOME/bin:$PATH"

mkdir -p build/compiled build/gen build/obj build/dex

# 1) Keystore debug (gera só se não existir).
if [ ! -f build/debug.keystore ]; then
  "$JAVA_HOME/bin/keytool" -genkeypair -keystore build/debug.keystore \
    -storepass android -alias androiddebugkey -keypass android \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=Android Debug,O=Android,C=US"
fi

# 2) Compila os recursos.
"$BT/aapt2" compile --dir app/src/main/res -o build/compiled.zip

# 3) Linka (manifesto + recursos + android.jar) e gera o R.java.
"$BT/aapt2" link -o build/app-unaligned.apk \
  --manifest app/src/main/AndroidManifest.xml \
  -I "$ANDROID_HOME/platforms/android-34/android.jar" \
  --java build/gen build/compiled.zip

# 4) Compila o Java.
"$JAVA_HOME/bin/javac" -cp "$ANDROID_HOME/platforms/android-34/android.jar" \
  -d build/obj \
  build/gen/com/astelee/eternallegends/R.java \
  app/src/main/java/com/astelee/eternallegends/MainActivity.java

# 5) Dex.
"$BT/d8" --lib "$ANDROID_HOME/platforms/android-34/android.jar" \
  --output build/dex build/obj/com/astelee/eternallegends/*.class

# 6) Adiciona o dex ao APK.
python3 -c "
import zipfile
z = zipfile.ZipFile('build/app-unaligned.apk', 'a')
z.write('build/dex/classes.dex', 'classes.dex')
z.close()
"

# 7) Alinha e assina.
"$BT/zipalign" -f 4 build/app-unaligned.apk build/app-aligned.apk
"$BT/apksigner" sign --ks build/debug.keystore --ks-pass pass:android \
  --key-pass pass:android --out build/Eternal-Legends-2.apk build/app-aligned.apk

# 8) Verifica.
"$BT/apksigner" verify build/Eternal-Legends-2.apk
"$BT/aapt2" dump badging build/Eternal-Legends-2.apk | head -4
cp build/Eternal-Legends-2.apk ./Eternal-Legends-2.apk
echo "APK pronto: $(pwd)/Eternal-Legends-2.apk"
