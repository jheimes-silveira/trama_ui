import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTappable].
class TappableOverviewPage extends StatefulWidget {
  /// Creates a [TappableOverviewPage].
  const TappableOverviewPage({super.key});

  @override
  State<TappableOverviewPage> createState() => _TappableOverviewPageState();
}

class _TappableOverviewPageState extends State<TappableOverviewPage> {
  int _tapCount = 0;
  int _longPressCount = 0;
  bool _enabled = true;
  bool _bounce = true;
  bool _selected = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTappable',
      description: 'Superfície interativa base que gerencia estados hovered, pressed, focused (integrado a TrFocusedOutline) e disabled com semântica de botão e ativação por toque ou teclado.',
      componentPath: 'lib/src/components/tappable/tr_tappable.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Experimente clique, long-press, navegação via Tab + Enter/Space e estado desabilitado.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Habilitado (enabled)'),
                    value: _enabled,
                    onChanged: (value) => setState(() => _enabled = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Animação tátil (bounce)'),
                    value: _bounce,
                    onChanged: (value) => setState(() => _bounce = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Selecionado (selected)'),
                    value: _selected,
                    onChanged: (value) => setState(() => _selected = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Center(
                    child: TrTappable(
                      enabled: _enabled,
                      bounce: _bounce,
                      selected: _selected,
                      onPress: () => setState(() => _tapCount++),
                      onLongPress: () => setState(() => _longPressCount++),
                      builder: (context, states, child) {
                        final isDisabled = states.contains(
                          WidgetState.disabled,
                        );
                        final isPressed = states.contains(WidgetState.pressed);
                        final isHovered = states.contains(WidgetState.hovered);

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          constraints: const BoxConstraints(
                            minWidth: 200,
                            minHeight: 48,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: ds.spacing.lg,
                            vertical: ds.spacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: isDisabled
                                ? ds.colors.surfaceContainerHighest
                                : isPressed
                                ? ds.colors.primary
                                : isHovered
                                ? ds.colors.primaryContainer
                                : ds.colors.surface,
                            borderRadius: ds.borderRadius.sm,
                            border: Border.all(
                              color: isDisabled
                                  ? ds.colors.disabled
                                  : _selected
                                  ? ds.colors.primary
                                  : ds.colors.outline,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Text(
                                isDisabled
                                    ? 'Desabilitado'
                                    : 'Acionar TrTappable',
                                style: ds.typography.labelLarge.copyWith(
                                  color: isDisabled
                                      ? ds.colors.disabled
                                      : isPressed
                                      ? ds.colors.onPrimary
                                      : ds.colors.onSurface,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Text(
                    'Acionamentos: $_tapCount  •  Long-press: $_longPressCount',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados Gerenciados',
            description: 'Resolvidos deterministicamente via WidgetState com TrFocusedOutline integrado.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'hovered',
                  description:
                      'Ativado por ponteiro com SystemMouseCursors.click.',
                ),
                StateItem(
                  name: 'pressed',
                  description: 'Ativado ao pressionar com escala opcional.',
                ),
                StateItem(
                  name: 'focused',
                  description:
                      'Exibe TrFocusedOutline em navegação por teclado.',
                ),
                StateItem(
                  name: 'disabled',
                  description:
                      'Bloqueia callbacks, foco por Tab e SemanticsAction.tap.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
