import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

/// Chip de seleção de contexto/preset usado dentro do preview do Storybook.
///
/// Deriva cor, raio e tipografia do [TrTheme] ativo para funcionar tanto no
/// tema claro quanto no escuro, sem depender do painel lateral do Storybook.
class StorybookOptionChip extends StatelessWidget {
  /// Cria um [StorybookOptionChip].
  const StorybookOptionChip({
    super.key,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  /// Rótulo curto exibido no chip.
  final String label;

  /// Callback disparado ao tocar no chip.
  final VoidCallback onTap;

  /// Se o chip representa o valor atualmente ativo.
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs + 2,
        ),
        decoration: BoxDecoration(
          color: selected ? ds.colors.primaryContainer : ds.colors.surface,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(
            color: selected ? ds.colors.primary : ds.colors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: selected
                ? ds.colors.onPrimaryContainer
                : ds.colors.onSurfaceVariant,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// Chip de cenário pronto renderizado no painel lateral do Storybook.
///
/// Lê [StorybookThemeScope] para manter a mesma aparência dos controles nativos
/// do painel, independentemente do tema do preview.
class StorybookPresetChip extends StatelessWidget {
  /// Cria um [StorybookPresetChip].
  const StorybookPresetChip({
    super.key,
    required this.label,
    required this.onTap,
  });

  /// Rótulo curto do cenário.
  final String label;

  /// Callback disparado ao aplicar o cenário.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = StorybookThemeScope.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: theme.chipUnselectedBackgroundColor,
          borderRadius: theme.chipBorderRadius,
          border: Border.all(
            color: theme.chipBorderColor,
            width: theme.chipBorderWidth,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: theme.chipUnselectedTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// Definição de um cenário pronto exibido em [StorybookQuickPresets].
class StorybookQuickPreset {
  /// Cria um [StorybookQuickPreset].
  const StorybookQuickPreset({required this.label, required this.onTap});

  /// Rótulo curto exibido no chip.
  final String label;

  /// Callback que aplica a combinação de atributos e contexto.
  final VoidCallback onTap;
}

/// Bloco "Cenários prontos" usado em `extraAttributesConfigCustom`.
class StorybookQuickPresets extends StatelessWidget {
  /// Cria um [StorybookQuickPresets].
  const StorybookQuickPresets({
    super.key,
    required this.description,
    required this.presets,
  });

  /// Texto explicativo exibido abaixo do título.
  final String description;

  /// Lista de cenários prontos aplicáveis em um toque.
  final List<StorybookQuickPreset> presets;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Cenários prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          description,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: <Widget>[
            for (final preset in presets)
              StorybookPresetChip(label: preset.label, onTap: preset.onTap),
          ],
        ),
      ],
    );
  }
}

/// Cartão de superfície neutra usado para apresentar o componente no preview.
class StorybookSurfaceCard extends StatelessWidget {
  /// Cria um [StorybookSurfaceCard].
  const StorybookSurfaceCard({super.key, required this.child});

  /// Conteúdo exibido dentro da superfície.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: child,
    );
  }
}

/// Seletor de contextos de apresentação renderizado no topo do preview.
class StorybookContextSelector<T> extends StatelessWidget {
  /// Cria um [StorybookContextSelector].
  const StorybookContextSelector({
    super.key,
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
  });

  /// Valores disponíveis (normalmente `T.values`).
  final List<T> values;

  /// Valor atualmente ativo.
  final T selected;

  /// Extrai o rótulo curto de um valor.
  final String Function(T value) labelOf;

  /// Callback disparado quando um contexto é escolhido.
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final value in values)
          StorybookOptionChip(
            label: labelOf(value),
            selected: selected == value,
            onTap: () => onSelected(value),
          ),
      ],
    );
  }
}

/// Delegate do `MaterialLocalizations` do `material_ui` para o preview.
///
/// O `storybook_ds` envolve o preview em um `MaterialApp` do SDK, cujos
/// delegates fornecem apenas o `MaterialLocalizations` do SDK. Os widgets
/// do `material_ui` (ex.: `TextField` dentro de `TrTextField`) exigem o tipo
/// do próprio `material_ui`, por isso o preview injeta este delegate.
class _PreviewMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _PreviewMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      DefaultMaterialLocalizations.load(locale);

  @override
  bool shouldReload(covariant _PreviewMaterialLocalizationsDelegate old) =>
      false;
}

/// Cara de superfície neutra do preview do Storybook com delegates próprios.
///
/// Envolve [child] em um [Localizations] que expõe o
/// `MaterialLocalizations` do `material_ui` (ver
/// [_PreviewMaterialLocalizationsDelegate]).
class StorybookPreviewLocalizations extends StatelessWidget {
  /// Cria um [StorybookPreviewLocalizations].
  const StorybookPreviewLocalizations({super.key, required this.child});

  /// Conteúdo do preview.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Localizations(
      locale: Localizations.localeOf(context),
      delegates: const <LocalizationsDelegate<dynamic>>[
        _PreviewMaterialLocalizationsDelegate(),
        DefaultWidgetsLocalizations.delegate,
      ],
      child: child,
    );
  }
}

/// Andaime padrão do preview do Storybook.
///
/// Aplica o tema do preview, um [Scaffold] com `backgroundColor` do
/// [TrTheme], o seletor de contextos, a legenda e o estágio construído por
/// [builder]. O conteúdo é centralizado, rolável e limitado por [maxWidth]
/// para nunca estourar layout em viewports estreitos.
class StorybookPreviewScaffold<T> extends StatelessWidget {
  /// Cria um [StorybookPreviewScaffold].
  const StorybookPreviewScaffold({
    super.key,
    required this.previewTheme,
    required this.presentationContext,
    required this.contexts,
    required this.labelOf,
    required this.captionOf,
    required this.builder,
    this.maxWidth = 440,
  });

  /// Tema efetivo aplicado ao preview.
  final ThemeData previewTheme;

  /// Contexto ativo observado pelo preview.
  final ValueNotifier<T> presentationContext;

  /// Contextos disponíveis para o seletor.
  final List<T> contexts;

  /// Extrai o rótulo curto de um contexto.
  final String Function(T context) labelOf;

  /// Extrai a legenda explicativa de um contexto.
  final String Function(T context) captionOf;

  /// Constrói o estágio do componente para o contexto ativo.
  final Widget Function(BuildContext context, T value) builder;

  /// Largura máxima do conteúdo centralizado.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return StorybookPreviewLocalizations(
      child: Theme(
        data: previewTheme,
        child: Builder(
          builder: (previewContext) {
            final ds = TrTheme.of(previewContext);

            return Scaffold(
              backgroundColor: ds.colors.background,
              body: ValueListenableBuilder<T>(
                valueListenable: presentationContext,
                builder: (context, scenario, _) {
                  return Center(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(ds.spacing.md),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxWidth),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            StorybookContextSelector<T>(
                              values: contexts,
                              selected: scenario,
                              labelOf: labelOf,
                              onSelected: (value) =>
                                  presentationContext.value = value,
                            ),
                            SizedBox(height: ds.spacing.sm),
                            builder(context, scenario),
                            SizedBox(height: ds.spacing.xs),
                            Text(
                              captionOf(scenario),
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Botão gatilho padrão usado para acionar overlays no preview.
class StorybookTrigger extends StatelessWidget {
  /// Cria um [StorybookTrigger].
  const StorybookTrigger({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  /// Rótulo exibido no botão.
  final String label;

  /// Callback disparado ao tocar.
  final VoidCallback onPressed;

  /// Ícone opcional exibido à esquerda do rótulo.
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return TrButton(label: label, prefix: icon, onPressed: onPressed);
  }
}
