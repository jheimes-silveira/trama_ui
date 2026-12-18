import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/form/autocomplete/autocomplete_page.dart';
import 'package:trama_ui_example/presentation/pages/form/button/button_page.dart';
import 'package:trama_ui_example/presentation/pages/form/checkbox/checkbox_page.dart';
import 'package:trama_ui_example/presentation/pages/form/date_field/date_field_page.dart';
import 'package:trama_ui_example/presentation/pages/form/label/label_page.dart';
import 'package:trama_ui_example/presentation/pages/form/multi_select/multi_select_page.dart';
import 'package:trama_ui_example/presentation/pages/form/otp_field/otp_field_page.dart';
import 'package:trama_ui_example/presentation/pages/form/picker/picker_page.dart';
import 'package:trama_ui_example/presentation/pages/form/radio/radio_page.dart';
import 'package:trama_ui_example/presentation/pages/form/select_group/select_group_page.dart';
import 'package:trama_ui_example/presentation/pages/form/select/select_page.dart';
import 'package:trama_ui_example/presentation/pages/form/slider/slider_page.dart';
import 'package:trama_ui_example/presentation/pages/form/switch/switch_page.dart';
import 'package:trama_ui_example/presentation/pages/form/text_field/text_field_page.dart';
import 'package:trama_ui_example/presentation/pages/form/text_form_field/text_form_field_page.dart';
import 'package:trama_ui_example/presentation/pages/form/time_field/time_field_page.dart';
import 'package:trama_ui_example/presentation/pages/form/time_picker/time_picker_page.dart';
import 'package:trama_ui_example/presentation/pages/inputs/chosen/chosen_page.dart';
import 'package:trama_ui_example/presentation/pages/inputs/input/input_page.dart';
import 'package:trama_ui_example/presentation/pages/inputs/search_field/search_field_page.dart';
import 'package:trama_ui_example/presentation/pages/inputs/selection_group/selection_group_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

/// Estado de construção das páginas documentais da Onda 4 (form/inputs).
typedef _Wave4Page = ({
  String name,
  Widget Function(String? initialTabId) build,
});

const List<String> _expectedTabIds = <String>[
  'overview',
  'variants',
  'code',
  'accessibility',
  'storybook',
];

List<_Wave4Page> _buildWave4Pages() {
  return <_Wave4Page>[
    // form (17)
    (
      name: 'AutocompletePage',
      build: (id) => AutocompletePage(initialTabId: id),
    ),
    (name: 'ButtonPage', build: (id) => ButtonPage(initialTabId: id)),
    (name: 'CheckboxPage', build: (id) => CheckboxPage(initialTabId: id)),
    (name: 'DateFieldPage', build: (id) => DateFieldPage(initialTabId: id)),
    (name: 'LabelPage', build: (id) => LabelPage(initialTabId: id)),
    (name: 'MultiSelectPage', build: (id) => MultiSelectPage(initialTabId: id)),
    (name: 'OtpFieldPage', build: (id) => OtpFieldPage(initialTabId: id)),
    (name: 'PickerPage', build: (id) => PickerPage(initialTabId: id)),
    (name: 'RadioPage', build: (id) => RadioPage(initialTabId: id)),
    (name: 'SelectGroupPage', build: (id) => SelectGroupPage(initialTabId: id)),
    (name: 'SelectPage', build: (id) => SelectPage(initialTabId: id)),
    (name: 'SliderPage', build: (id) => SliderPage(initialTabId: id)),
    (name: 'SwitchPage', build: (id) => SwitchPage(initialTabId: id)),
    (name: 'TextFieldPage', build: (id) => TextFieldPage(initialTabId: id)),
    (
      name: 'TextFormFieldPage',
      build: (id) => TextFormFieldPage(initialTabId: id),
    ),
    (name: 'TimeFieldPage', build: (id) => TimeFieldPage(initialTabId: id)),
    (name: 'TimePickerPage', build: (id) => TimePickerPage(initialTabId: id)),
    // inputs (4)
    (name: 'ChosenPage', build: (id) => ChosenPage(initialTabId: id)),
    (name: 'InputPage', build: (id) => InputPage(initialTabId: id)),
    (name: 'SearchFieldPage', build: (id) => SearchFieldPage(initialTabId: id)),
    (
      name: 'SelectionGroupPage',
      build: (id) => SelectionGroupPage(initialTabId: id),
    ),
  ];
}

Widget _wrap(Widget page) {
  return MaterialApp(
    theme: TrStorybookThemeConfig.applyTo(TrTheme.light()),
    darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
    home: page,
  );
}

/// Avança frames até a UI parar de agendar novos frames ou até um teto seguro.
///
/// Evita travar em animações contínuas (ex.: indicadores de progresso) que
/// fariam `pumpAndSettle` estourar o timeout.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 24; i++) {
    await tester.pump(const Duration(milliseconds: 40));
    if (!tester.binding.hasScheduledFrame) {
      return;
    }
  }
}

void main() {
  group(
    'T4-CT-001 — Onda 4 renderiza as 5 abas padrão sem overflow em 1280x800',
    () {
      testWidgets('wave4_form_inputs_render_5_tabs_no_overflow_desktop', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pages = _buildWave4Pages();
        expect(pages, hasLength(21));

        for (final page in pages) {
          for (final tabId in _expectedTabIds) {
            await tester.pumpWidget(_wrap(page.build(tabId)));
            await _settle(tester);

            expect(
              tester.takeException(),
              isNull,
              reason: '${page.name} lançou exceção ao montar a aba "$tabId"',
            );

            expect(
              find.byType(ComponentDocTabsScaffold),
              findsOneWidget,
              reason:
                  '${page.name} deve ter exatamente 1 '
                  'ComponentDocTabsScaffold na aba "$tabId"',
            );

            final scaffold = tester.widget<ComponentDocTabsScaffold>(
              find.byType(ComponentDocTabsScaffold),
            );
            expect(
              scaffold.tabs.map((tab) => tab.id).toList(),
              equals(_expectedTabIds),
              reason: 'IDs das abas de ${page.name} divergem do padrão',
            );
          }
        }
      });
    },
  );

  group('T4-CT-002 — Ausência de overflow em viewport compacto (360x640)', () {
    testWidgets('wave4_compact_viewport_no_overflow', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final pages = _buildWave4Pages();
      final failures = <String>[];

      for (final page in pages) {
        for (final tabId in _expectedTabIds) {
          await tester.pumpWidget(_wrap(page.build(tabId)));
          await _settle(tester);

          final exception = tester.takeException();
          if (exception != null) {
            failures.add('${page.name} [$tabId] -> $exception');
          }
        }
      }

      expect(
        failures,
        isEmpty,
        reason:
            'Páginas com exceção/overflow em 360x640:\n'
            '${failures.join('\n')}',
      );
    });
  });
}
