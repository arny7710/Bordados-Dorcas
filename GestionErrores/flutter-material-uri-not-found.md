---
error-id: flutter-material-uri-not-found
status: resuelto
fecha-inicio: 2026-04-21
fecha-resolucion: 2026-04-21
plataforma: ambas
---

# URI de Flutter no resuelta para `package:flutter/material.dart`

## Descripción
Al abrir el proyecto, el analizador muestra:

```
Target of URI doesn't exist: 'package:flutter/material.dart'.
Try creating the file referenced by the URI, or try using a URI for a file that does exist.darturi_does_not_exist
```

La importación existe en los archivos Dart del proyecto, pero el SDK o la configuración de paquetes no estaban resueltos en ese momento.

## Contexto
- **Versión Flutter**: 3.29.3
- **Librería involucrada**: SDK de Flutter
- **Versión librería**: Dart 3.7.2
- **Sistema operativo dev**: Windows
- **Reproductor**: N/A, error del analizador/IDE

---

## Causas Posibles

1. **Dependencias de Flutter no generadas o desactualizadas** — Si `flutter pub get` no se ha ejecutado, falta `.dart_tool/package_config.json` o quedó obsoleto, el analizador no puede resolver `package:flutter/material.dart`. — Indicio: el proyecto sí declara `flutter: sdk: flutter` en `pubspec.yaml` y el comando `flutter pub get` resolvió correctamente los paquetes.
2. **Workspace abierto antes de completar la resolución de paquetes** — VS Code puede arrancar con caché parcial y mostrar el URI como inexistente hasta que el proyecto termina de indexarse. — Indicio: el error aparece en el editor, no en compilación, y desaparece después de regenerar paquetes.
3. **Caché del analizador o extensión Dart/Flutter desincronizada** — El SDK está instalado, pero el servidor de análisis conserva una sesión vieja y sigue marcando el import como no resuelto. — Indicio: `flutter --version` funciona y `get_errors` no reporta errores tras regenerar paquetes.

---

## Plan de Soluciones

| # | Solución | Causa que Ataca | Estado |
|---|----------|-----------------|--------|
| Sol-1 | Ejecutar `flutter pub get` en la raíz del proyecto | Causa 1 | ✅ Exitosa |
| Sol-2 | Recargar VS Code o reiniciar el servidor de análisis de Dart | Causa 3 | ⏳ Pendiente |
| Sol-3 | Verificar que VS Code apunte al SDK correcto con `flutter doctor -v` | Causa 2 y 3 | ⏳ Pendiente |

---

## Intentos

### Sol-1 — Regenerar paquetes con Flutter — Estado: ✅ EXITOSA

**Cambios aplicados:**
- Se ejecutó `flutter pub get` en `d:\UDC 2026-1\arnol\bordados_dorcas_flutter`.
- Se regeneró la configuración de paquetes del proyecto.

**Instrucciones para el usuario:**
- Si el mensaje reaparece en VS Code, recarga la ventana o reinicia el análisis de Dart.

**Resultado:**
- `flutter pub get` completó la resolución de dependencias correctamente.
- `get_errors` sobre `lib/screens/form_screen.dart` devolvió `No errors found`.

---

## Resolución Final

**Solución exitosa**: Sol-1  
**Causa raíz confirmada**: La configuración de paquetes de Flutter no estaba resuelta en el workspace, por lo que el analizador no podía ubicar el SDK `flutter` aunque el import fuera correcto.  
**Cambios definitivos**: Regeneración de paquetes con `flutter pub get`.