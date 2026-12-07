import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/accordion/tr_accordion_controller.dart';
import 'package:trama_ui/src/components/accordion/tr_accordion_style.dart';
import 'package:trama_ui/src/components/collapsible/collapsible.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Uma única seção expansível dentro de um [TrAccordion].
class TrAccordionItem extends StatelessWidget {
  /// Cria um [TrAccordionItem].
  const TrAccordionItem({
    required this.title,
    required this.child,
    this.icon,
    this.enabled = true,
    this.initiallyExpanded = false,
    this.semanticsLabel,
    super.key,
  });

  /// Widget de cabeçalho exibido no acionador clicável do acordeão.
  final Widget title;

  /// Conteúdo revelado quando este item é expandido.
  final Widget child;

  /// Ícone indicador personalizado opcional que substitui o chevron padrão.
  final Widget? icon;

  /// Se este item pode ser alternado por interação do usuário.
  final bool enabled;

  /// Flag de expansão inicial usada quando [TrAccordion] cria um controlador
  /// interno.
  final bool initiallyExpanded;

  /// Rótulo semântico explícito opcional para o acionador do cabeçalho.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) => child;
}

/// Seções expansíveis empilhadas verticalmente que compõem [TrCollapsible],
/// [TrTappable] e [TrDivider].
class TrAccordion extends StatefulWidget {
  /// Cria um [TrAccordion].
  const TrAccordion({
    required this.children,
    this.controller,
    this.style,
    this.onExpandedChanged,
    this.semanticsLabel,
    super.key,
  });

  /// Lista ordenada de itens do acordeão.
  final List<TrAccordionItem> children;

  /// Controlador externo opcional que gerencia índices expandidos e restrições
  /// de `min`/`max`.
  final TrAccordionController? controller;

  /// Sobrescrita opcional de estilo visual e de animação.
  final TrAccordionStyle? style;

  /// Chamado sempre que o conjunto de índices de itens expandidos muda.
  final ValueChanged<Set<int>>? onExpandedChanged;

  /// Rótulo acessível opcional que descreve o grupo do acordeão.
  final String? semanticsLabel;

  @override
  State<TrAccordion> createState() => _TrAccordionState();
}

class _TrAccordionState extends State<TrAccordion> {
  TrAccordionController? _internalController;

  TrAccordionController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = _createInternalController();
    }
    _effectiveController.addListener(_handleControllerChanged);
  }

  @override
  void didUpdateWidget(covariant TrAccordion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_handleControllerChanged);

      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController ??= _createInternalController();
      }

      _effectiveController.addListener(_handleControllerChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    super.dispose();
  }

  TrAccordionController _createInternalController() {
    final initial = <int>{
      for (var i = 0; i < widget.children.length; i++)
        if (widget.children[i].initiallyExpanded) i,
    };
    return TrAccordionController(initialExpanded: initial);
  }

  void _handleControllerChanged() {
    if (mounted) {
      setState(() {});
      widget.onExpandedChanged?.call(_effectiveController.expandedIndices);
    }
  }

  void _handleToggle(int index) {
    _effectiveController.toggle(index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final l10n = TrLocalizations.of(context);
    final effectiveStyle = widget.style ?? TrAccordionStyle.inherit(theme);
    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (var i = 0; i < widget.children.length; i++) ...<Widget>[
          _buildItem(
            context: context,
            index: i,
            item: widget.children[i],
            style: effectiveStyle,
            l10n: l10n,
            disableAnimations: disableAnimations,
          ),
          if (effectiveStyle.showDividers && i < widget.children.length - 1)
            TrDivider(style: effectiveStyle.dividerStyle),
        ],
      ],
    );

    if (widget.semanticsLabel != null) {
      return Semantics(
        container: true,
        label: widget.semanticsLabel,
        child: content,
      );
    }

    return content;
  }

  Widget _buildItem({
    required BuildContext context,
    required int index,
    required TrAccordionItem item,
    required TrAccordionStyle style,
    required TrLocalizations l10n,
    required bool disableAnimations,
  }) {
    final isExpanded = _effectiveController.isExpanded(index);
    final titleTextStyle = !item.enabled
        ? style.disabledTitleTextStyle
        : (isExpanded ? style.expandedTitleTextStyle : style.titleTextStyle);
    final iconColor = item.enabled ? style.iconColor : style.disabledIconColor;
    final stateHint = isExpanded ? l10n.collapseLabel : l10n.expandLabel;

    final indicator = AnimatedRotation(
      turns: isExpanded ? 0.5 : 0.0,
      duration: disableAnimations
          ? Duration.zero
          : style.collapsibleStyle.duration,
      curve: style.collapsibleStyle.curve,
      child:
          item.icon ??
          TrIcon(
            TrIcons.chevronDown,
            size: style.iconSize,
            color: iconColor,
          ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Semantics(
          expanded: isExpanded,
          hint: item.enabled ? stateHint : null,
          child: TrTappable(
            enabled: item.enabled,
            selected: isExpanded,
            semanticsLabel: item.semanticsLabel,
            style: style.tappableStyle,
            borderRadius: style.borderRadius,
            onPress: item.enabled ? () => _handleToggle(index) : null,
            child: Padding(
              padding: style.titlePadding,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: DefaultTextStyle.merge(
                      style: titleTextStyle,
                      child: item.title,
                    ),
                  ),
                  SizedBox(width: style.titleSpacing),
                  ExcludeSemantics(child: indicator),
                ],
              ),
            ),
          ),
        ),
        TrCollapsible(
          value: isExpanded ? 1.0 : 0.0,
          style: style.collapsibleStyle,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: style.contentPadding,
              child: DefaultTextStyle.merge(
                style: style.contentTextStyle,
                child: item.child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
