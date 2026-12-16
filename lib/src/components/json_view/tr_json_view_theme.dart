import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/json_view/tr_json_view_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Extensão de tema do `TrJsonView` integrada à estrutura principal.
///
/// Registrada automaticamente por `TrTheme.light()` / `TrTheme.dark()` e
/// substituível via `TrTheme.light(jsonViewTheme: ...)`:
///
/// ```dart
/// theme: TrTheme.light(
///   jsonViewTheme: TrJsonViewTheme.fromTrTheme(TrTheme.of(context)),
/// ),
/// ```
///
/// Acesse com [TrJsonViewTheme.of] (nunca retorna `null`).
@immutable
final class TrJsonViewTheme extends ThemeExtension<TrJsonViewTheme> {
  const TrJsonViewTheme({required this.style});

  /// Deriva um tema a partir dos tokens de [theme] (`TrTheme`).
  factory TrJsonViewTheme.fromTrTheme(TrTheme theme) {
    return TrJsonViewTheme(style: TrJsonViewStyle.inherit(theme));
  }

  /// Tema claro derivado de [TrTheme]'s tokens claros.
  factory TrJsonViewTheme.light() =>
      TrJsonViewTheme.fromTrTheme(TrTheme.light().extension<TrTheme>()!);

  /// Tema escuro derivado de [TrTheme]'s tokens escuros.
  factory TrJsonViewTheme.dark() =>
      TrJsonViewTheme.fromTrTheme(TrTheme.dark().extension<TrTheme>()!);

  /// Recupera o tema do [context]; deriva do `TrTheme` se não registrado.
  static TrJsonViewTheme of(BuildContext context) {
    final extension = Theme.of(context).extension<TrJsonViewTheme>();
    if (extension != null) return extension;
    return TrJsonViewTheme.fromTrTheme(TrTheme.of(context));
  }

  /// Estilo visual completo do editor.
  final TrJsonViewStyle style;

  /// Atalho para o estilo monospace base.
  TextStyle get monoStyle => style.monoStyle;

  @override
  TrJsonViewTheme copyWith({TrJsonViewStyle? style}) {
    return TrJsonViewTheme(style: style ?? this.style);
  }

  @override
  TrJsonViewTheme lerp(ThemeExtension<TrJsonViewTheme>? other, double t) {
    if (other is! TrJsonViewTheme) return this;
    return TrJsonViewTheme(style: TrJsonViewStyle.lerp(style, other.style, t));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrJsonViewTheme && other.style == style);

  @override
  int get hashCode => style.hashCode;
}
