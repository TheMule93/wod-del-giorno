#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
TOOLS="$PWD/../tools"
export JAVA_HOME="$TOOLS/jdk17"
export PATH="$JAVA_HOME/bin:$PATH"
BT="$TOOLS/android/build-tools/34.0.0"
AJAR="$TOOLS/android/platforms/android-34/android.jar"
OUT="$PWD/build"
rm -rf "$OUT"; mkdir -p "$OUT/classes" "$OUT/dex"
"$BT/aapt2" compile --dir res -o "$OUT/res.zip"
"$BT/aapt2" link -o "$OUT/app-unsigned.apk" -I "$AJAR" --manifest AndroidManifest.xml -A assets "$OUT/res.zip"
javac -source 8 -target 8 -cp "$AJAR" -d "$OUT/classes" src/it/mulo/woddelgiorno/MainActivity.java
"$BT/d8" --lib "$AJAR" --output "$OUT/dex" "$OUT/classes/it/mulo/woddelgiorno/"*.class
cd "$OUT/dex" && zip -q ../app-unsigned.apk classes.dex && cd "$OLDPWD"
"$BT/zipalign" -f 4 "$OUT/app-unsigned.apk" "$OUT/app-aligned.apk"
if [ ! -f "$OUT/debug.keystore" ]; then
  keytool -genkeypair -keystore "$OUT/debug.keystore" -storepass android -keypass android \
    -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=Android Debug,O=Android,C=IT" >/dev/null 2>&1
fi
"$BT/apksigner" sign --ks "$OUT/debug.keystore" --ks-pass pass:android --key-pass pass:android \
  --out "$OUT/wod-del-giorno.apk" "$OUT/app-aligned.apk"
"$BT/apksigner" verify --verbose "$OUT/wod-del-giorno.apk"
"$BT/aapt" dump badging "$OUT/wod-del-giorno.apk" | head -5
ls -lh "$OUT/wod-del-giorno.apk"
