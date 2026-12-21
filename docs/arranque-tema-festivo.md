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
- **El escudo no se toca.** Los adornos van debajo de todo y alrededor; el saludo va en el hueco entre el texto de
  bienvenida y el indicador, sin mover nada. Si no cabe, se reduce la letra (nunca se corta).
- Todo está dibujado en código (`CustomPainter`), sin imágenes ni paquetes. Un solo `AnimationController` por capa, liberado
  en `dispose`; partículas con semilla fija; solo se repinta la capa (`RepaintBoundary`).
- Con «Reducir movimiento» (`MediaQuery.disableAnimationsOf`) los adornos salen **quietos**, sin controlador.

## Temas

| Valor del servidor | Tema | Saludo (es) |
|---|---|---|
| `NAVIDAD` | Navidad | ¡Feliz Navidad! |
| `ANO_NUEVO` | Año Nuevo | ¡Feliz {año}! (el año que empieza: el de hoy en enero, el siguiente en diciembre) |
| `REYES` | Día de Reyes | ¡Felices Reyes! |
| `PASCUA` | Pascua | ¡Feliz Pascua! |
| `HOGUERAS` | Hogueras | ¡Felices Hogueras! |
| `VERANO` | Verano | ¡Feliz verano! |
| `DIA_COMUNITAT` | Día de la Comunitat Valenciana | ¡Feliz 9 d'Octubre! |
| `MOROS_CRISTIANS` | Moros i Cristians | ¡Felices Fiestas de Moros y Cristianos! |
| `CANCER_MAMA` | Día del cáncer de mama | Juntos contra el cáncer de mama |

Los saludos están en es, ca y en (`bootGreeting*` en los ARB).

## Probar un tema en el móvil sin esperar al festivo

Solo en builds **debug y profile**, sin servidor:

```
flutter run --dart-define=TEMA_ARRANQUE=NAVIDAD
```

Valores: `NAVIDAD`, `ANO_NUEVO`, `REYES`, `PASCUA`, `HOGUERAS`, `VERANO`, `DIA_COMUNITAT`, `MOROS_CRISTIANS`, `CANCER_MAMA`.
En **release se ignora**. Un valor que no es de la lista no hace nada. Para probar el camino completo contra un servidor de
pruebas, el backend tiene `app.tema-arranque.forzado` (`APP_TEMA_ARRANQUE_FORZADO`), que no va en producción.

## Coordinación → Festivos

El formulario lleva el desplegable «Tema de la app» (Ninguno y los nueve temas; solo activo con «Todo el club», y si se pasa a
categorías concretas vuelve a Ninguno) y el interruptor «Solo tema (no quita entrenamientos ni avisa)» (solo activo con tema).
La app **siempre** envía `temaArranque` (null = Ninguno) y `soloTema`. Con «Solo tema» el resumen al guardar no habla de
entrenamientos. La lista etiqueta el tema y «Solo tema».

Un periodo «solo tema» no es un festivo: el backend no lo devuelve en el calendario y, de momento, tampoco en la lista de
`GET /api/app/periodos-festivos` (la 1.0.18 los pintaría como festivos); se gestionan desde el panel web. Si más adelante el
servidor los devuelve, la app ya los etiqueta.
