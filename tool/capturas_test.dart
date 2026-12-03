// Genera las capturas del README con las fuentes reales.
//   flutter test tool/capturas_test.dart --update-goldens
// Las imágenes quedan en evidencia/.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tanda_dolorena/presentation/tanda_screen.dart';

Future<void> _cargarFuentes() async {
  final dir = '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
  ByteData leer(String f) => ByteData.view(File(f).readAsBytesSync().buffer);
  final roboto = FontLoader('Roboto');
  for (final f in ['regular', 'medium', 'bold', 'light']) {
    roboto.addFont(Future.value(leer('$dir/roboto-$f.ttf')));
  }
  await roboto.load();
  await (FontLoader('MaterialIcons')
        ..addFont(Future.value(leer('$dir/materialicons-regular.otf'))))
      .load();
  // Emojis de Windows
  await (FontLoader('Emoji')..addFont(Future.value(leer('C:/Windows/Fonts/seguiemj.ttf')))).load();
}

Widget _app(Widget pantalla, Color color) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: color, fontFamily: 'Roboto', fontFamilyFallback: const ['Emoji']),
      home: pantalla,
    );

Future<void> _abrir(WidgetTester t, Widget pantalla, Color color) async {
  t.view.physicalSize = const Size(824, 1830);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  await t.pumpWidget(_app(pantalla, color));
  await _esperar(t);
}

Future<void> _esperar(WidgetTester t) async {
  for (var i = 0; i < 5; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
    await t.pump(const Duration(milliseconds: 300));
  }
}

Future<void> _foto(String nombre) =>
    expectLater(find.byType(MaterialApp), matchesGoldenFile('../evidencia/$nombre.png'));

void main() {
  setUpAll(_cargarFuentes);

  testWidgets('tanda', (t) async {
    await _abrir(t, const TandaScreen(), Colors.indigo);
    await _foto('01_inicio');
    for (var i = 0; i < 4; i++) {
      await t.tap(find.text('Aportar').first);
      await _esperar(t);
      if (i == 1) await _foto('02_dos_aportaciones');
    }
    await t.tap(find.textContaining('Cerrar').last);
    await _esperar(t);
    await _foto('03_turno_entregado');
  });
}
