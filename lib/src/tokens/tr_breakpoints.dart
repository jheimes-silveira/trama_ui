/// Breakpoints padronizados para responsividade no Design System.
///
/// Usados para determinar layouts baseados no tamanho da tela:
/// - Mobile: < 600px (telas pequenas, celulares)
/// - Tablet: 600px - 900px (tablets portrait/landscape)
/// - Desktop: > 900px (telas maiores, desktop)
class TrBreakpoints {
  TrBreakpoints._();

  /// Breakpoint para telas mobile (celulares).
  /// Abaixo deste valor, layouts usam cards empilhados verticalmente.
  static const double mobile = 600;

  /// Breakpoint para telas tablet.
  /// Entre mobile e desktop, layouts podem usar combinações adaptativas.
  static const double tablet = 900;

  /// Breakpoint para telas desktop.
  /// Acima deste valor, layouts podem usar múltiplas colunas ou tabelas.
  static const double desktop = 1200;

  /// Breakpoint para telas desktop largas (widescreen).
  static const double wide = 1440;

  /// Verifica se a largura atual é mobile.
  static bool isMobile(double width) => width < mobile;

  /// Verifica se a largura atual é tablet.
  static bool isTablet(double width) => width >= mobile && width < tablet;

  /// Verifica se a largura atual é desktop (>= 900px).
  static bool isDesktop(double width) => width >= tablet;

  /// Verifica se a largura atual é desktop grande (>= 1200px).
  static bool isLargeDesktop(double width) => width >= desktop;

  /// Verifica se a largura atual é widescreen (>= 1440px).
  static bool isWide(double width) => width >= wide;

  /// Retorna o tipo de dispositivo baseado na largura.
  static TrDeviceType getDeviceType(double width) {
    if (width < mobile) return TrDeviceType.mobile;
    if (width < tablet) return TrDeviceType.tablet;
    return TrDeviceType.desktop;
  }
}

/// Tipos de dispositivo para contexto de layout.
enum TrDeviceType {
  /// Dispositivo móvel (celular).
  mobile,

  /// Dispositivo tablet.
  tablet,

  /// Dispositivo desktop.
  desktop,
}

/// Extensão para facilitar o uso de breakpoints em widgets.
extension TrBreakpointsExtension on double {
  /// Retorna true se a largura é mobile.
  bool get isMobileBreakpoint => this < TrBreakpoints.mobile;

  /// Retorna true se a largura é tablet.
  bool get isTabletBreakpoint =>
      this >= TrBreakpoints.mobile && this < TrBreakpoints.tablet;

  /// Retorna true se a largura é desktop.
  bool get isDesktopBreakpoint => this >= TrBreakpoints.tablet;

  /// Retorna o tipo de dispositivo para esta largura.
  TrDeviceType get deviceType => TrBreakpoints.getDeviceType(this);
}
