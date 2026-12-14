import 'package:app_mutxamel_cf/l10n/gen/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

/// Las traducciones del sistema (Material, Cupertino y Widgets) con los delegates de la
/// app: AppLocalizations.localizationsDelegates, el mismo que usa main.dart. Con Flutter
/// 3.50.3 esa lista es [delegate, ...GlobalMaterialLocalizations.delegates].
Widget _app(Locale locale, Widget home) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  setUpAll(() async {
    for (final idioma in ['es', 'ca', 'en']) {
      await initializeDateFormatting(idioma);
    }
  });

  const pegar = {'es': 'Pegar', 'ca': 'Enganxa', 'en': 'Paste'};
  const aceptar = {'es': 'ACEPTAR', 'ca': 'D\'ACORD', 'en': 'OK'};
  const noviembre = {'es': 'noviembre', 'ca': 'novembre', 'en': 'November'};

  for (final idioma in ['es', 'ca', 'en']) {
    group('en $idioma', () {
      testWidgets(
        'Material y Cupertino existen y "Pegar" de Cupertino es el del idioma',
        (tester) async {
          late BuildContext contexto;

          await tester.pumpWidget(
            _app(
              Locale(idioma),
              Builder(
                builder: (context) {
                  contexto = context;

                  return const SizedBox();
                },
              ),
            ),
          );

          expect(MaterialLocalizations.of(contexto), isNotNull);
          expect(CupertinoLocalizations.of(contexto), isNotNull);
          expect(
            CupertinoLocalizations.of(contexto).pasteButtonLabel,
            pegar[idioma],
          );
          expect(
            MaterialLocalizations.of(contexto).okButtonLabel,
            aceptar[idioma],
          );
          expect(AppLocalizations.of(contexto).localeName, idioma);
          expect(Directionality.of(contexto), TextDirection.ltr);
        },
      );

      testWidgets('showDatePicker se pinta sin excepciones', (tester) async {
        await tester.pumpWidget(
          _app(
            Locale(idioma),
            Builder(
              builder: (context) => TextButton(
                onPressed: () => showDatePicker(
                  context: context,
                  initialDate: DateTime(2026, 11, 14),
                  firstDate: DateTime(2026),
                  lastDate: DateTime(2027),
                ),
                child: const Text('abrir'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('abrir'));
        await tester.pumpAndSettle();

        expect(find.byType(DatePickerDialog), findsOneWidget);
        expect(
          find.textContaining(RegExp(noviembre[idioma]!, caseSensitive: false)),
          findsWidgets,
        );
        expect(tester.takeException(), isNull);
      });

      testWidgets('CupertinoDatePicker se pinta sin excepciones', (
        tester,
      ) async {
        await tester.pumpWidget(
          _app(
            Locale(idioma),
            Scaffold(
              body: SizedBox(
                height: 250,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: DateTime(2026, 11, 14),
                  onDateTimeChanged: (_) {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(CupertinoDatePicker), findsOneWidget);
        expect(
          find.textContaining(RegExp(noviembre[idioma]!, caseSensitive: false)),
          findsWidgets,
        );
        expect(tester.takeException(), isNull);
      });
    });
  }
}
