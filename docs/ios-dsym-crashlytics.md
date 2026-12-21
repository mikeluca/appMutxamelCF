# dSYM de iOS y Firebase Crashlytics

## Qué son y por qué se piden
Un dSYM es el fichero de símbolos que genera Xcode con cada compilación. Crashlytics lo necesita para convertir las direcciones de memoria de un fallo **nativo de iOS** (Runner, `App.framework`, `Flutter.framework`, plugins) en nombres de función y líneas. Los errores de **Dart** se leen sin dSYM.

Cada binario tiene un UUID y Crashlytics pide el dSYM de cada uno (por eso aparecen varios «obligatorios» por versión).

## Subida automática
La fase de compilación **Crashlytics dSYM** (última del target Runner, `ios/Runner.xcodeproj/project.pbxproj`) actúa solo en **Release**:

1. Busca el script de Crashlytics (`run`, y junto a él `upload-symbols`) en `${PODS_ROOT}`, en `SourcePackages/checkouts` de la compilación, en cualquier sitio de `SourcePackages` y en la carpeta `build` de la app.
2. Sube **toda** la carpeta `${DWARF_DSYM_FOLDER_PATH}` con `upload-symbols -gsp Runner/GoogleService-Info.plist -p ios`.
3. Si no encuentra el script, o la subida falla, escribe una línea que empieza por `warning:` en el log pero **no** rompe el archivado.

En el log de `flutter build ipa` busca:
- `Crashlytics dSYM: usando …/Crashlytics/run`: se ha encontrado el script y se ha intentado subir.
- `warning: no se ha encontrado el script de Crashlytics…` o `warning: la subida de dSYM…`: no se ha subido; usa el script manual.

## Subida manual: `tool/subir_dsym.sh`
En el Mac, justo después de `flutter build ipa`, desde la raíz del repo:

```sh
tool/subir_dsym.sh
```

Busca `upload-symbols`, imprime los UUID de todos los dSYM (`dwarfdump --uuid`) para compararlos con los que pide Firebase, y sube `build/ios/archive/Runner.xcarchive/dSYMs` y, si existe, el `Flutter.framework.dSYM` de la versión de Flutter instalada.

## Importante
**No hagas `flutter clean`** (ni borres `build/`) hasta haber comprobado en Firebase → Crashlytics → dSYM que la versión aparece como «Subido»: el archivo con los dSYM originales está en `build/ios/archive`.

## Por qué es un `warning:` y no un `error:`
Desde Xcode 14, si una fase de script escribe una línea que empieza por `error:`, la compilación **falla** («Command PhaseScriptExecution emitted errors but did not return a nonzero exit code»), aunque el script termine con `exit 0`. Como la subida de dSYM no debe impedir generar el IPA (sin red, o sin encontrar el script), la fase usa `warning:`: se ve en el log y no rompe nada.

## Cómo comprobar que se ha subido
En la salida normal de `flutter build ipa` los avisos de Xcode pueden no aparecer. Para ver `Crashlytics dSYM: usando …` (o un `warning:`) hay que mirar el log completo: `flutter build ipa -v`, o Xcode → Report navigator. Lo más simple es ejecutar siempre `tool/subir_dsym.sh` después de `flutter build ipa`.
