#!/usr/bin/env bash
# Sube a Firebase Crashlytics los dSYM del ultimo `flutter build ipa` (Runner, App.framework, plugins y Flutter.framework).
# Uso, desde la raiz del repo y justo despues de `flutter build ipa`:  tool/subir_dsym.sh
set -euo pipefail

if [ "$(uname -s)" != "Darwin" ]; then
  echo "Este script solo funciona en macOS (necesita dwarfdump y los dSYM de Xcode)."
  exit 1
fi

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
cd "$RAIZ"

GSP="ios/Runner/GoogleService-Info.plist"
DSYMS="build/ios/archive/Runner.xcarchive/dSYMs"

[ -f "$GSP" ] || { echo "No existe $GSP."; exit 1; }
[ -d "$DSYMS" ] || { echo "No existe $DSYMS: ejecuta antes 'flutter build ipa'."; exit 1; }

# --- upload-symbols de Crashlytics (el mismo que usa la fase de Xcode) ---
SUBIR=""

for candidato in \
  "$HOME"/Library/Developer/Xcode/DerivedData/Runner-*/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/upload-symbols \
  "$RAIZ"/build/ios/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/upload-symbols; do
  if [ -x "$candidato" ]; then SUBIR="$candidato"; break; fi
done

if [ -z "$SUBIR" ]; then
  SUBIR="$(find "$RAIZ/build" "$RAIZ/ios" -maxdepth 8 -path '*firebase-ios-sdk/Crashlytics/upload-symbols' -type f 2>/dev/null | head -n 1 || true)"
fi

if [ -z "$SUBIR" ] || [ ! -x "$SUBIR" ]; then
  echo "No se ha encontrado upload-symbols de Crashlytics."
  echo "Abre ios/Runner.xcworkspace (o Runner.xcodeproj) en Xcode para que resuelva los paquetes (File > Packages > Resolve Package Versions)"
  echo "o descarga firebase-ios-sdk y usa Crashlytics/upload-symbols; vuelve a ejecutar este script despues."
  exit 1
fi

echo "Usando $SUBIR"

# --- dSYM de Flutter.framework (el del motor instalado), si existe ---
FLUTTER_DSYM=""
FLUTTER_BIN="$(command -v flutter || true)"

if [ -n "$FLUTTER_BIN" ]; then
  RAIZ_FLUTTER="$(cd "$(dirname "$FLUTTER_BIN")/.." && pwd)"

  for candidato in \
    "$RAIZ_FLUTTER"/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/dSYMs/Flutter.framework.dSYM \
    "$RAIZ_FLUTTER"/bin/cache/artifacts/engine/ios-release/Flutter.framework.dSYM \
    "$RAIZ_FLUTTER"/bin/cache/artifacts/engine/ios/Flutter.framework.dSYM; do
    if [ -d "$candidato" ]; then FLUTTER_DSYM="$candidato"; break; fi
  done
fi

if [ -z "$FLUTTER_DSYM" ]; then
  echo "Aviso: no se ha encontrado Flutter.framework.dSYM de la version de Flutter instalada; se sube solo lo del archivo."
fi

# --- UUID de todos los dSYM, para compararlos con los que pide Firebase ---
echo
echo "UUID de los dSYM:"

while IFS= read -r dsym; do
  dwarfdump --uuid "$dsym" || echo "  (no se ha podido leer $dsym)"
done < <({ find "$DSYMS" -maxdepth 1 -name '*.dSYM'; [ -n "$FLUTTER_DSYM" ] && echo "$FLUTTER_DSYM"; } || true)

echo
echo "Subiendo $DSYMS ..."
"$SUBIR" -gsp "$GSP" -p ios "$DSYMS"

if [ -n "$FLUTTER_DSYM" ]; then
  echo "Subiendo $FLUTTER_DSYM ..."
  "$SUBIR" -gsp "$GSP" -p ios "$FLUTTER_DSYM"
fi

echo
echo "Hecho. Comprueba en Firebase > Crashlytics > dSYM que la version aparece como \"Subido\"."
