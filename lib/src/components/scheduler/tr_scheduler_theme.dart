import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Extensão de tema do `TrScheduler` integrada à estrutura principal do tema.
///
/// Registrada automaticamente por `TrTheme.light()` / `TrTheme.dark()` na
/// lista de `extensions` do `ThemeData` — e substituível pela fábrica do tema:
///
/// ```dart
/// ThemeData(
///   // via TrTheme:
///   // theme: TrTheme.light(
///   //   schedulerTheme: TrSchedulerTheme.fromTrTheme(TrTheme.of(context))
///   //       .copyWith(style: ...),
///   // ),
/// )
/// ```
///
/// Acesse com [TrSchedulerTheme.of] (nunca retorna `null`: sem a extensão,
/// deriva um tema padrão a partir de `TrTheme.of(context)`).
@immutable
final class TrSchedulerTheme extends ThemeExtension<TrSchedulerTheme> {
  /// Cria um [TrSchedulerTheme].
  const TrSchedulerTheme({
    required this.style,
    this.hourHeight = 56.0,
    this.timeGutterWidth = 52.0,
  }) : assert(hourHeight > 0, 'hourHeight must be strictly positive'),
       assert(timeGutterWidth > 0, 'timeGutterWidth must be strictly positive');

  /// Tema padrão derivado dos tokens de [theme] (`TrTheme`).
  factory TrSchedulerTheme.fromTrTheme(TrTheme theme) {
    final style = TrSchedulerStyle.inherit(theme);
    return TrSchedulerTheme(
      style: style,
      timeGutterWidth: style.timeGutterWidth,
    );
  }

  /// Recupera o tema do scheduler de [context].
  ///
  /// Nunca retorna `null`: se a extensão não estiver registrada, deriva uma
  /// instância padrão a partir de `TrTheme.of(context)`.
  static TrSchedulerTheme of(BuildContext context) {
    final extension = Theme.of(context).extension<TrSchedulerTheme>();
    if (extension != null) return extension;
    return TrSchedulerTheme.fromTrTheme(TrTheme.of(context));
  }

  /// Estilo visual completo do scheduler.
  final TrSchedulerStyle style;

  /// Altura padrão de cada hora quando a configuração não a define.
  final double hourHeight;

  /// Largura padrão da coluna de horários.
  final double timeGutterWidth;

  @override
  TrSchedulerTheme copyWith({
    TrSchedulerStyle? style,
    double? hourHeight,
    double? timeGutterWidth,
  }) {
    return TrSchedulerTheme(
      style: style ?? this.style,
      hourHeight: hourHeight ?? this.hourHeight,
      timeGutterWidth: timeGutterWidth ?? this.timeGutterWidth,
    );
  }

  @override
  TrSchedulerTheme lerp(ThemeExtension<TrSchedulerTheme>? other, double t) {
    if (other is! TrSchedulerTheme) return this;
    return TrSchedulerTheme(
      style: TrSchedulerStyle.lerp(style, other.style, t),
      hourHeight: lerpDouble(hourHeight, other.hourHeight, t) ?? hourHeight,
      timeGutterWidth:
          lerpDouble(timeGutterWidth, other.timeGutterWidth, t) ??
          timeGutterWidth,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrSchedulerTheme &&
          other.style == style &&
          other.hourHeight == hourHeight &&
          other.timeGutterWidth == timeGutterWidth);

  @override
  int get hashCode => Object.hash(style, hourHeight, timeGutterWidth);
}
