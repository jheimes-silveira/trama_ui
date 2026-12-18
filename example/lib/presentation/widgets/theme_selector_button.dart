import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../theme/catalog_theme_preset.dart';

/// Botão compacto com popover ancorado para seleção do arquétipo de tema do
/// catálogo de documentação do Trama UI.
class ThemeSelectorButton extends StatelessWidget {
  /// Cria um [ThemeSelectorButton].
  const ThemeSelectorButton({
    required this.selectedTheme,
    required this.onThemeSelected,
    this.compact = false,
    super.key,
  });

  /// Identificador do preset de tema atualmente ativo.
  final CatalogThemeId selectedTheme;

  /// Callback disparado quando o usuário seleciona um preset no popover.
  final ValueChanged<CatalogThemeId> onThemeSelected;

  /// Quando `true`, oculta o rótulo textual do tema ativo no botão trigger
  /// para economizar espaço horizontal em viewports compactos.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final activePreset = catalogThemePresetById(selectedTheme);
    final triggerLabel = 'Tema atual: ${activePreset.name}. Selecionar tema';

    return TrPopover(
      dismissOnEscape: true,
      dismissOnTapOutside: true,
      targetAnchor: AlignmentDirectional.bottomEnd,
      followerAnchor: AlignmentDirectional.topEnd,
      semanticsLabel: 'Selecionar tema do catálogo',
      style: TrPopoverStyle.inherit(ds).copyWith(
        minWidth: 272,
        maxWidth: 304,
        padding: EdgeInsets.all(ds.spacing.xs),
      ),
      popoverBuilder: (overlayContext, controller) {
        return _ThemeSelectorPopoverContent(
          selectedTheme: selectedTheme,
          onSelect: (id) {
            onThemeSelected(id);
            controller.hide();
          },
        );
      },
      builder: (context, controller, _) {
        return Tooltip(
          message: triggerLabel,
          excludeFromSemantics: true,
          child: TrTappable(
            onPress: controller.toggle,
            semanticsButton: true,
            semanticsLabel: triggerLabel,
            borderRadius: ds.borderRadius.sm,
            child: ExcludeSemantics(
              child: Container(
                height: compact ? 44 : 40,
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? ds.spacing.sm : ds.spacing.sm,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.surfaceVariant.withValues(alpha: 0.45),
                  borderRadius: ds.borderRadius.sm,
                  border: Border.all(
                    color: ds.colors.outlineVariant,
                    width: ds.borderWidth,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TrIcon(
                      TrIcons.palette,
                      size: 16,
                      color: ds.colors.onSurfaceVariant,
                    ),
                    SizedBox(width: ds.spacing.xs),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: activePreset.previewColors.first,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ds.colors.outline.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                    ),
                    if (!compact) ...[
                      SizedBox(width: ds.spacing.xs),
                      Text(
                        activePreset.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: ds.spacing.xxs),
                      TrIcon(
                        TrIcons.chevronDown,
                        size: 16,
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ThemeSelectorPopoverContent extends StatelessWidget {
  const _ThemeSelectorPopoverContent({
    required this.selectedTheme,
    required this.onSelect,
  });

  final CatalogThemeId selectedTheme;
  final ValueChanged<CatalogThemeId> onSelect;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            ds.spacing.xs,
            ds.spacing.xxs,
            ds.spacing.xs,
            ds.spacing.xs,
          ),
          child: Text(
            'Tema do catálogo',
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        for (final preset in catalogThemePresets)
          _ThemeOptionTile(
            preset: preset,
            isSelected: preset.id == selectedTheme,
            onTap: () => onSelect(preset.id),
          ),
      ],
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  const _ThemeOptionTile({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  final CatalogThemePreset preset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrTappable(
      key: ValueKey<String>('theme_option_${preset.id.name}'),
      selected: isSelected,
      semanticsButton: true,
      borderRadius: ds.borderRadius.sm,
      onPress: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.xs,
          vertical: ds.spacing.xs,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? ds.colors.primaryContainer.withValues(alpha: 0.55)
              : Colors.transparent,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(
            color: isSelected
                ? ds.colors.primary.withValues(alpha: 0.45)
                : Colors.transparent,
            width: ds.borderWidth,
          ),
        ),
        child: Row(
          children: [
            ExcludeSemantics(child: _ThemePreviewSwatch(preset: preset)),
            SizedBox(width: ds.spacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    preset.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ds.typography.labelLarge.copyWith(
                      color: isSelected
                          ? ds.colors.onPrimaryContainer
                          : ds.colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xxs),
                  Text(
                    preset.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected) ...[
              SizedBox(width: ds.spacing.xs),
              ExcludeSemantics(
                child: TrIcon(
                  TrIcons.check,
                  size: 16,
                  color: ds.colors.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ThemePreviewSwatch extends StatelessWidget {
  const _ThemePreviewSwatch({required this.preset});

  final CatalogThemePreset preset;

  @override
  Widget build(BuildContext context) {
    final primary = preset.previewColors[0];
    final secondary = preset.previewColors[1];
    final surface = preset.previewColors[2];
    final borderColor = preset.previewBorderWidth > 1.0
        ? secondary
        : primary.withValues(alpha: 0.35);

    return Container(
      width: 40,
      height: 28,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: preset.previewBorderRadius,
        border: Border.all(
          color: borderColor,
          width: preset.previewBorderWidth,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: primary,
              borderRadius: preset.previewBorderRadius,
            ),
          ),
          const SizedBox(width: 4),
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: secondary,
              borderRadius: preset.previewBorderRadius,
            ),
          ),
        ],
      ),
    );
  }
}
