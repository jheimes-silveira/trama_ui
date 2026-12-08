// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTopSnackbar].
class TopSnackbarVariantsPage extends StatelessWidget {
  /// Creates a [TopSnackbarVariantsPage].
  const TopSnackbarVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTopSnackbar — Variantes',
      description:
          'Todos os métodos estáticos semânticos (showSuccess, showInfo, showError), o modo livre (showCustom) e as opções de posicionamento e dispensa.',
      componentPath: 'lib/src/components/top_snackbar/tr_top_snackbar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Variantes Semânticas',
            description:
                'Cada método aplica automaticamente cor de fundo, cor de texto, ícone e duração padrão do TrTheme.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _VariantPreviewRow(
                    label: 'showSuccess',
                    tokens: 'primary / onPrimary • 3000ms',
                    background: ds.colors.primary,
                    foreground: ds.colors.onPrimary,
                    icon: TrIcons.checkCircle,
                    message: 'Cliente salvo com sucesso!',
                    onTest: () => TrTopSnackbar.showSuccess(
                      context,
                      'Cliente salvo com sucesso!',
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  _VariantPreviewRow(
                    label: 'showInfo',
                    tokens: 'secondaryContainer / onSecondaryContainer • 3000ms',
                    background: ds.colors.secondaryContainer,
                    foreground: ds.colors.onSecondaryContainer,
                    icon: TrIcons.info,
                    message: 'Sincronizando dados em segundo plano...',
                    onTest: () => TrTopSnackbar.showInfo(
                      context,
                      'Sincronizando dados em segundo plano...',
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  _VariantPreviewRow(
                    label: 'showError',
                    tokens: 'error / onError • 3500ms',
                    background: ds.colors.error,
                    foreground: ds.colors.onError,
                    icon: TrIcons.error,
                    message: 'Não foi possível salvar. Verifique sua conexão.',
                    onTest: () => TrTopSnackbar.showError(
                      context,
                      'Não foi possível salvar. Verifique sua conexão.',
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Custom (showCustom)',
            description:
                'Aceita qualquer Widget customizado renderizado no rootOverlay, ideal para alertas de atenção (warningContainer) ou layouts próprios.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.warningContainer,
                      borderRadius: ds.borderRadius.md,
                    ),
                    child: Row(
                      children: <Widget>[
                        TrIcon(
                          TrIcons.warning,
                          color: ds.colors.onWarningContainer,
                        ),
                        SizedBox(width: ds.spacing.sm),
                        Expanded(
                          child: Text(
                            'Atenção: dados pendentes de verificação.',
                            style: ds.typography.bodyMedium.copyWith(
                              color: ds.colors.onWarningContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrButton(
                    label: 'Testar showCustom',
                    variant: TrButtonVariant.outline,
                    onPressed: () {
                      TrTopSnackbar.showCustom(
                        context,
                        Material(
                          color: Colors.transparent,
                          child: Container(
                            padding: EdgeInsets.all(ds.spacing.md),
                            decoration: BoxDecoration(
                              color: ds.colors.warningContainer,
                              borderRadius: ds.borderRadius.md,
                            ),
                            child: Row(
                              children: <Widget>[
                                TrIcon(
                                  TrIcons.warning,
                                  color: ds.colors.onWarningContainer,
                                ),
                                SizedBox(width: ds.spacing.sm),
                                Expanded(
                                  child: Text(
                                    'Atenção: dados pendentes de verificação.',
                                    style: ds.typography.bodyMedium.copyWith(
                                      color: ds.colors.onWarningContainer,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Posição e Dispensa',
            description:
                'Controle onde o snackbar aparece (SnackBarPosition) e como o usuário pode fechá-lo (DismissType).',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.sm,
                runSpacing: ds.spacing.sm,
                children: <Widget>[
                  TrButton(
                    label: 'Topo + Toque (padrão)',
                    onPressed: () => TrTopSnackbar.showInfo(
                      context,
                      'Toque para dispensar (topo).',
                      snackBarPosition: SnackBarPosition.top,
                      dismissType: DismissType.onTap,
                    ),
                  ),
                  TrButton(
                    label: 'Topo + Arrastar',
                    variant: TrButtonVariant.secondary,
                    onPressed: () => TrTopSnackbar.showSuccess(
                      context,
                      'Arraste para dispensar.',
                      snackBarPosition: SnackBarPosition.top,
                      dismissType: DismissType.onSwipe,
                    ),
                  ),
                  TrButton(
                    label: 'Base (bottom)',
                    variant: TrButtonVariant.outline,
                    onPressed: () => TrTopSnackbar.showInfo(
                      context,
                      'Exibido na base da tela.',
                      snackBarPosition: SnackBarPosition.bottom,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description:
                'Resumo dos métodos estáticos e enums reexportados por TrTopSnackbar.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'showSuccess',
                  description: 'Confirmações positivas (3000ms, primary).',
                ),
                VariantItem(
                  name: 'showInfo',
                  description:
                      'Avisos neutros e progresso (3000ms, secondaryContainer).',
                ),
                VariantItem(
                  name: 'showError',
                  description: 'Falhas e validações (3500ms, error).',
                ),
                VariantItem(
                  name: 'showCustom',
                  description: 'Widget livre no rootOverlay com controller.',
                ),
                VariantItem(
                  name: 'SnackBarPosition',
                  description: 'top (padrão) ou bottom.',
                ),
                VariantItem(
                  name: 'DismissType',
                  description: 'onTap (padrão), onSwipe ou none.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VariantPreviewRow extends StatelessWidget {
  const _VariantPreviewRow({
    required this.label,
    required this.tokens,
    required this.background,
    required this.foreground,
    required this.icon,
    required this.message,
    required this.onTest,
  });

  final String label;
  final String tokens;
  final Color background;
  final Color foreground;
  final TrIconData icon;
  final String message;
  final VoidCallback onTest;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                '$label ($tokens)',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
            SizedBox(width: ds.spacing.sm),
            TrButton(
              label: 'Testar',
              variant: TrButtonVariant.text,
              onPressed: onTest,
            ),
          ],
        ),
        SizedBox(height: ds.spacing.xs),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: background,
            borderRadius: ds.borderRadius.md,
          ),
          child: Row(
            children: <Widget>[
              TrIcon(icon, color: foreground, size: 22),
              SizedBox(width: ds.spacing.sm),
              Expanded(
                child: Text(
                  message,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: ds.typography.bodyLarge.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
