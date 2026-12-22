# Pantalla de arranque con adornos según la época festiva

Notas de la 1.0.19: **Pantalla de arranque con adornos en las fechas especiales del club.**

## Cómo funciona

- El backend añade `temaArranque` a `GET /api/public/app/version`: el tema de hoy o `null`. Lo calcula a partir de los
  periodos festivos de **Todo el club** que llevan un tema (Coordinación → Festivos, o el panel web). La app no decide fechas.
- `VersionRemota.temaArranque` lo lee como `TemaArranque` (`lib/core/version/tema_arranque.dart`). Un valor desconocido, `null`
  o la clave ausente cuentan como `ninguno`: un backend antiguo o un tema nuevo no rompen nada.
- **No se guarda nada en el móvil** (ni preferencias, ni caché, ni archivos): cada arranque usa lo que responde el servidor
  en ese momento. Sin red, o si la respuesta llega cuando el splash ya se va, no se pinta nada.
- La pantalla nativa (el primer instante) no cambia. Sobre el splash animado entra una capa de adornos con un fundido de
  400 ms (`TemaArranqueCapa`, `lib/features/splash/temas/`). El splash no espera al tema: dura lo mismo que siempre.
- **El escudo no cambia de sitio ni de tamaño en ningún tema.** En Navidad, y solo en Navidad, lleva un gorro de Papá Noel
  (ver abajo). El saludo va en el hueco entre el texto de bienvenida y el indicador, sin mover nada. Si no cabe, se reduce
  la letra (nunca se corta).
- Todo está dibujado en código (`CustomPainter`), sin paquetes y sin imágenes, salvo la Senyera del 9 d'Octubre. Un solo `AnimationController` por capa, liberado
  en `dispose`; partículas con semilla fija; solo se repinta la capa (`RepaintBoundary`).
- Con «Reducir movimiento» (`MediaQuery.disableAnimationsOf`) los adornos salen **quietos**, sin controlador.

## Temas

| Valor del servidor | Tema | Saludo (es) |
|---|---|---|
| `NAVIDAD` | Navidad | ¡Feliz Navidad! |
| `ANO_NUEVO` | Año Nuevo | ¡Feliz {año}! (el año que empieza: el de hoy en enero, el siguiente en diciembre) |
| `REYES` | Día de Reyes | ¡Felices Reyes! |
| `VERANO` | Verano | ¡Feliz verano! |
| `DIA_COMUNITAT` | Día de la Comunitat Valenciana | ¡Feliz 9 d'Octubre! |
| `MOROS_CRISTIANS` | Moros i Cristians | ¡Felices Fiestas de Moros y Cristianos! |
| `CANCER_MAMA` | Día del cáncer de mama | Juntos contra el cáncer de mama |

Pascua y Hogueras se retiraron (backend: `sql/2026-12-25_festivos_quitar_pascua_hogueras.sql`). Si el servidor mandara
`PASCUA` o `HOGUERAS`, cuenta como `ninguno`, igual que cualquier valor desconocido.

## Diseño de cada tema

Los dibujos son los de `docs/temas_referencia/` (`maqueta_temas.png` es el diseño aprobado; `navidad_gorro.svg`, `reyes.svg`,
`verano.svg` y `moros_cristians.svg`, en un lienzo de 360 × 780). Los SVG **no** están en los assets: los `path` se trasladan a
`Path` de Flutter con sus mismas coordenadas (`caminoSvg`, en `lib/features/splash/temas/pintura.dart`, que solo convierte
M/L/H/V/C/S/Q/T/A/Z y sus relativas; no redibuja nada). Capturas del resultado en `docs/temas_capturas/`.

| Tema | Qué lleva | Movimiento |
|---|---|---|
| Navidad | Nieve, guirnalda arriba y el **gorro de Papá Noel** sobre el escudo | Nieve y luces; el gorro late con el escudo |
| Año Nuevo | (sin cambios) | |
| Reyes | Estrella fugaz con estela y estrellas pequeñas; abajo, **los tres Reyes en camello** con su duna | La caravana cruza despacio de izquierda a derecha (empieza ya a la vista), las patas se balancean desde la cadera, cada camello sube y baja con el paso desacompasado; la estrella respira y las estrellas titilan |
| Verano | Sol, gaviotas; abajo **playa completa**: mar con olas, barco, arena, sombrilla, toalla, castillo con bandera, cubo, pala, pelota y estrella de mar | Rayos del sol girando, olas avanzando, barco balanceándose, bandera ondeando, pelota con un botecito, gaviotas flotando |
| Moros i Cristians | Arriba, línea de **estandartes** alternando bando cristiano (blanco con cruz roja) y moro (verde con media luna dorada); a los lados del escudo, la **cruz** (izquierda) y la **media luna con estrella** (derecha), del mismo tamaño y a la misma altura; abajo, el **castillo de fiestas** con una bandera de cada bando y humo de arcabuces | Estandartes y banderas se mecen, el humo sube y se deshace; la cruz y la luna, quietas con un brillo suave |
| 9 d'Octubre | La **Senyera oficial** en un asta, arriba y centrada, y chispas de traca a los lados | La bandera ondea despacio |
| Cáncer de mama | (sin cambios) | |

- **Moros i Cristians:** en este tema **sí** hay símbolos religiosos: la cruz y la media luna son los emblemas de los dos
  bandos de la fiesta y el club los quiere. Es la única excepción a la norma de «sin símbolos religiosos» del resto de temas.
- **Gorro de Navidad:** `GorroNavidad` (`tema_navidad.dart`). Va dentro del mismo `Transform.scale` del escudo, en un `Stack`
  con `clipBehavior: Clip.none`, en coordenadas del escudo (180 × 220: en el SVG el escudo empieza en x = 90, y = 280 y el
  gorro cuelga de (90, 4), inclinado -9°). La imagen del escudo no cambia de sitio ni de tamaño y el gorro entra con el
  mismo fundido de 400 ms.
- **Senyera:** única imagen de los adornos, `assets/images/senyera.png` (900 × 597, proporción 3:2, 81 KB; declarada en
  `pubspec.yaml`). Se precarga (`precacheImage`) en cuanto llega el tema y no se pinta hasta tenerla. Ondea pintándola en
  72 tiras verticales que se solapan medio píxel (sin cortes) y que suben y bajan más cuanto más lejos del asta. El PNG sale
  de `assets/images/senyera.svg` (que no se empaqueta).

### Colocación en cualquier pantalla

`Colocacion` (`pintura.dart`) decide dónde cae cada cosa:

- **Arriba** (guirnalda, estandartes, sol, estrella, bandera): anclado al borde superior **por debajo de la barra de estado y
  el notch** (`viewPadding.top`). La bandera del 9 d'Octubre se reduce si no cabe entre el notch y el escudo.
- **Escenas de abajo** (camellos, playa, castillo): la base queda **4 px por encima de los patrocinadores**, contando
  `viewPadding.bottom` y la reducción de los patrocinadores en móviles estrechos. **Nada se pinta detrás de los
  patrocinadores** salvo la nieve y las partículas sueltas (las letras de los patrocinadores no se leerían sobre la arena).
- La escena no tapa el saludo ni el indicador: si no hay altura (320 × 568) se reduce en proporción (hasta quedar en 0,2 de
  su tamaño) y, si ni así cabe, puede quedar parcialmente detrás del indicador de carga, **nunca del saludo**.
- **Tableta:** los dibujos van centrados con un ancho máximo de 520 (escala máx. 1,44); el suelo, el mar, la arena y la duna
  (y la cuerda de estandartes) llegan a los bordes en un solo trazado, sin costuras.

### Capturas

`docs/temas_capturas/` tiene el splash completo (escudo, texto, saludo y patrocinadores) de los siete temas en 360 × 780 y de
los cinco que cambian también en 320 × 568 y 800 × 1280. Se regeneran con:

```
CAPTURAR_TEMAS=1 FLUTTER_ROOT=<ruta del SDK de Flutter> flutter test test/features/splash/capturas_temas_test.dart
```

(no forma parte de `flutter test`: sin la variable, esos tests se saltan). Cargan las imágenes de los assets con
`precacheImage` dentro de `tester.runAsync` y las fuentes Roboto del SDK; con 24 px de barra de estado.

Los saludos están en es, ca y en (`bootGreeting*` en los ARB).

## Probar un tema en el móvil sin esperar al festivo

Solo en builds **debug y profile**, sin servidor:

```
flutter run --dart-define=TEMA_ARRANQUE=NAVIDAD
```

Valores: `NAVIDAD`, `ANO_NUEVO`, `REYES`, `VERANO`, `DIA_COMUNITAT`, `MOROS_CRISTIANS`, `CANCER_MAMA`.
En **release se ignora**. Un valor que no es de la lista no hace nada. Para probar el camino completo contra un servidor de
pruebas, el backend tiene `app.tema-arranque.forzado` (`APP_TEMA_ARRANQUE_FORZADO`), que no va en producción.

## Coordinación → Festivos

El formulario lleva el desplegable «Tema de la app» (Ninguno y los siete temas; solo activo con «Todo el club», y si se pasa a
categorías concretas vuelve a Ninguno) y el interruptor «Solo tema (no quita entrenamientos ni avisa)» (solo activo con tema).
La app **siempre** envía `temaArranque` (null = Ninguno) y `soloTema`. Con «Solo tema» el resumen al guardar no habla de
entrenamientos. La lista etiqueta el tema y «Solo tema».

Un periodo «solo tema» no es un festivo: el backend no lo devuelve en el calendario y, de momento, tampoco en la lista de
`GET /api/app/periodos-festivos` (la 1.0.18 los pintaría como festivos); se gestionan desde el panel web. Si más adelante el
servidor los devuelve, la app ya los etiqueta.
