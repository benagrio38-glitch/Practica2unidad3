# Tanda Doloreña

Práctica 2 de la unidad 3: ejercicio guiado de TDD de reglas de negocio, con Flutter.

- Alumno: Oscar Manuel Ayala Ortiz
- N.C. 1225100784, grupo GTID244
- Materia: Desarrollo de Aplicaciones Móviles
- Docente: Anastacio Rodríguez García

## Qué es

Simula una tanda de 4 vecinos: todos aportan, se cierra la ronda, se le entrega el turno a quien le toca y así hasta que todos reciben.

## Cómo se hizo

El código y las pruebas siguen las rondas del manual. La lógica está separada de las pantallas, por eso se prueba sin teléfono.

## Rondas

| Ronda | Tema del manual |
|---|---|
| 1 | Registrar una aportación válida |
| 2 | Rechazar una aportación repetida |
| 3 | Rechazar aportaciones de quien no es participante |
| 4 | Detectar cuándo todos ya aportaron |
| 5 | Cerrar la ronda y entregar el turno |
| 6 | No cerrar la ronda si faltan aportaciones |
| 7 | Detectar cuándo la tanda ha terminado |
| 8 | Refactor: nombrar las condiciones como reglas de negocio |

## Cambios y decisiones

- Agregué `tandaYaTermino`: la pantalla del manual tronaba con un `RangeError` al terminar la última ronda.
- La pantalla muestra cuánto aporta cada vecino.

## Rojo y verde

El código ya estaba terminado, así que el rojo se provocó cambiando temporalmente una línea, que se indica en cada ronda. Después se regresó la línea original y se volvió a correr el archivo.

### servicio_tanda_test.dart

**Cambio para provocar el fallo** en `servicio_tanda.dart`: se quitó `tanda.aportacionesRondaActual.clear();`

**ROJO** – La prueba falla

![Rojo](evidencia/tdd/r1_rojo.png)

**VERDE** – Se revierte el cambio y las pruebas pasan

![Verde](evidencia/tdd/r1_verde.png)

## Carpetas

```
lib/logica/resultado_aportacion.dart
lib/logica/resultado_cierre.dart
lib/logica/servicio_tanda.dart
lib/main.dart
lib/modelos/cierre_ronda.dart
lib/modelos/participante.dart
lib/modelos/tanda.dart
lib/presentation/tanda_screen.dart
test/servicio_tanda_test.dart
tool/capturas_test.dart
```

## Cómo correrlo

```
flutter pub get
flutter test
flutter run
```

## Pruebas

`flutter analyze` no marca problemas y `flutter test` pasa las {tot} pruebas:

![flutter test](evidencia/flutter_test.png)

## Capturas

Se generaron con `flutter test tool/capturas_test.dart --update-goldens`, que dibuja las pantallas reales de la app con datos de prueba; no son de un teléfono.

| Inicio de la ronda | Dos vecinos aportaron | Turno entregado |
|---|---|---|
| ![Inicio de la ronda](evidencia/01_inicio.png) | ![Dos vecinos aportaron](evidencia/02_dos_aportaciones.png) | ![Turno entregado](evidencia/03_turno_entregado.png) |
