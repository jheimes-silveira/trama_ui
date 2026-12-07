import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

void main() {
  group(
    'CT-005 — Derivação de Tr<Comp>Style.inherit(TrTheme) nas 8 categorias',
    () {
      final lightTheme = TrTheme.light().extension<TrTheme>()!;
      final darkTheme = TrTheme.dark().extension<TrTheme>()!;

      const customPrimary = Color(0xFF0EA5E9);
      const customRadius = BorderRadius.all(Radius.circular(20));
      const overrideBackground = Color(0xFF10B981);

      final customTheme = lightTheme.copyWith(
        colors: lightTheme.colors.copyWith(primary: customPrimary),
        borderRadius: lightTheme.borderRadius.copyWith(
          sm: customRadius,
          md: customRadius,
        ),
      );

      test('Foundation: TrFocusedOutlineStyle deriva de TrTheme e suporta copyWith', () {
        final lightStyle = TrFocusedOutlineStyle.inherit(lightTheme);
        final darkStyle = TrFocusedOutlineStyle.inherit(darkTheme);
        final customStyle = TrFocusedOutlineStyle.inherit(customTheme);

        expect(lightStyle.color, equals(lightTheme.colors.primary));
        expect(darkStyle.color, equals(darkTheme.colors.primary));
        expect(customStyle.color, equals(customPrimary));
        expect(customStyle.borderRadius, equals(customRadius));

        final overridden = customStyle.copyWith(color: overrideBackground);
        expect(overridden.color, equals(overrideBackground));
        expect(overridden.borderRadius, equals(customStyle.borderRadius));
      });

      test('Feedback: TrAlertStyle deriva de TrTheme e suporta copyWith', () {
        final lightStyle = TrAlertStyle.inherit(lightTheme);
        final darkStyle = TrAlertStyle.inherit(darkTheme);
        final customStyle = TrAlertStyle.inherit(customTheme);

        expect(lightStyle.backgroundColor, isNot(equals(darkStyle.backgroundColor)));
        expect(customStyle.borderRadius, equals(customRadius));

        final overridden = customStyle.copyWith(
          backgroundColor: overrideBackground,
        );
        expect(overridden.backgroundColor, equals(overrideBackground));
        expect(overridden.borderColor, equals(customStyle.borderColor));
      });

      test('Overlay: TrDialogStyle deriva de TrTheme e suporta copyWith', () {
        final lightStyle = TrDialogStyle.inherit(lightTheme);
        final darkStyle = TrDialogStyle.inherit(darkTheme);
        final customStyle = TrDialogStyle.inherit(customTheme);

        expect(lightStyle.backgroundColor, equals(lightTheme.colors.surface));
        expect(darkStyle.backgroundColor, equals(darkTheme.colors.surface));
        expect(lightStyle.backgroundColor, isNot(equals(darkStyle.backgroundColor)));

        final overridden = customStyle.copyWith(
          backgroundColor: overrideBackground,
        );
        expect(overridden.backgroundColor, equals(overrideBackground));
        expect(overridden.borderColor, equals(customStyle.borderColor));
      });

      test('Tile: TrTileStyle deriva de TrTheme e suporta copyWith', () {
        final lightStyle = TrTileStyle.inherit(lightTheme);
        final darkStyle = TrTileStyle.inherit(darkTheme);
        final customStyle = TrTileStyle.inherit(customTheme);

        expect(lightStyle.backgroundColor, equals(lightTheme.colors.surface));
        expect(darkStyle.backgroundColor, equals(darkTheme.colors.surface));
        expect(lightStyle.backgroundColor, isNot(equals(darkStyle.backgroundColor)));
        expect(customStyle.borderRadius, equals(customRadius));

        final overridden = customStyle.copyWith(
          backgroundColor: overrideBackground,
        );
        expect(overridden.backgroundColor, equals(overrideBackground));
        expect(overridden.borderRadius, equals(customStyle.borderRadius));
      });

      test('Data Presentation: TrCardStyle deriva de TrTheme e suporta copyWith', () {
        final lightStyle = TrCardStyle.inherit(lightTheme);
        final darkStyle = TrCardStyle.inherit(darkTheme);
        final customStyle = TrCardStyle.inherit(customTheme);

        expect(lightStyle.backgroundColor, equals(lightTheme.colors.surface));
        expect(darkStyle.backgroundColor, equals(darkTheme.colors.surface));
        expect(lightStyle.backgroundColor, isNot(equals(darkStyle.backgroundColor)));

        final overridden = customStyle.copyWith(
          backgroundColor: overrideBackground,
        );
        expect(overridden.backgroundColor, equals(overrideBackground));
        expect(overridden.borderRadius, equals(customStyle.borderRadius));
      });

      test('Form: TrButtonStyle e TrTextFieldStyle derivam de TrTheme', () {
        final buttonLight = TrButtonStyle.inherit(lightTheme);
        final buttonCustom = TrButtonStyle.inherit(customTheme);
        expect(buttonLight.backgroundColor, equals(lightTheme.colors.primary));
        expect(buttonCustom.backgroundColor, equals(customPrimary));
        expect(buttonCustom.borderRadius, equals(customRadius));

        final buttonOverridden = buttonCustom.copyWith(
          backgroundColor: overrideBackground,
        );
        expect(buttonOverridden.backgroundColor, equals(overrideBackground));
        expect(buttonOverridden.borderRadius, equals(buttonCustom.borderRadius));

        final fieldLight = TrTextFieldStyle.inherit(lightTheme);
        final fieldDark = TrTextFieldStyle.inherit(darkTheme);
        final fieldCustom = TrTextFieldStyle.inherit(customTheme);
        expect(fieldLight.fillColor, isNot(equals(fieldDark.fillColor)));
        expect(fieldCustom.focusedBorderColor, equals(customPrimary));
        expect(fieldCustom.borderRadius, equals(customRadius));
      });

      test('Navigation: TrTabsStyle deriva de TrTheme e suporta copyWith', () {
        final lightStyle = TrTabsStyle.inherit(lightTheme);
        final darkStyle = TrTabsStyle.inherit(darkTheme);
        final customStyle = TrTabsStyle.inherit(customTheme);

        expect(
          lightStyle.tabBarBackgroundColor,
          isNot(equals(darkStyle.tabBarBackgroundColor)),
        );
        expect(customStyle.borderRadius, equals(customRadius));

        final overridden = customStyle.copyWith(
          tabBarBackgroundColor: overrideBackground,
        );
        expect(overridden.tabBarBackgroundColor, equals(overrideBackground));
        expect(overridden.borderRadius, equals(customStyle.borderRadius));
      });
    },
  );
}
