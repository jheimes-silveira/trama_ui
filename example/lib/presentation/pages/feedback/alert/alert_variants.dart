import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrAlert].
class AlertVariantsPage extends StatelessWidget {
  /// Creates an [AlertVariantsPage].
  const AlertVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAlert — Variantes',
      description:
          'Todas as variantes semânticas, composições de conteúdo e customizações '
          'de estilo via TrAlertStyle mapeadas para TrTheme em claro e escuro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Variantes Semânticas',
            description:
                'Cada variante define fundo, borda, ícone padrão e contraste específicos.',
            child: TrCard(
              child: Column(
                children: <Widget>[
                  const TrAlert(
                    variant: TrAlertVariant.default_,
                    title: Text('Default'),
                    subtitle: Text(
                      'Mensagem informativa neutra sobre surface com borda outline.',
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  const TrAlert.destructive(
                    title: Text('Destructive'),
                    subtitle: Text(
                      'Indica erro crítico ou bloqueio usando errorContainer e error.',
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  const TrAlert.warning(
                    title: Text('Warning'),
                    subtitle: Text(
                      'Indica alerta preventivo usando warningContainer e warning.',
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  const TrAlert.success(
                    title: Text('Success'),
                    subtitle: Text(
                      'Confirma conclusão bem-sucedida via successContainer e success.',
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Composição de Conteúdo',
            description:
                'O alerta suporta apenas título, subtítulo complementar e ícone customizado.',
            child: TrCard(
              child: Column(
                children: <Widget>[
                  const TrAlert(
                    title: Text('Apenas título — mensagem curta e direta'),
                  ),
                  SizedBox(height: ds.spacing.md),
                  const TrAlert.warning(
                    icon: TrIcon(TrIcons.notifications),
                    title: Text('Ícone customizado'),
                    subtitle: Text(
                      'O slot icon herda automaticamente iconColor e iconSize via IconTheme.',
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Customização com TrAlertStyle',
            description:
                'Use TrAlertStyle.inherit(theme, variant: ...).copyWith(...) para '
                'ajustar densidade, borda e arredondamento mantendo o contraste do tema.',
            child: TrCard(
              child: Column(
                children: <Widget>[
                  TrAlert.success(
                    title: const Text('Compacto sem borda'),
                    subtitle: const Text(
                      'Ideal para espaços internos de cards ou listas densas.',
                    ),
                    style: TrAlertStyle.inherit(
                      ds,
                      variant: TrAlertVariant.success,
                    ).copyWith(
                      borderWidth: 0,
                      padding: EdgeInsets.symmetric(
                        horizontal: ds.spacing.sm,
                        vertical: ds.spacing.xs,
                      ),
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrAlert.destructive(
                    title: const Text('Borda reforçada e raio amplo'),
                    subtitle: const Text(
                      'Destaca erros críticos em cabeçalhos de formulário.',
                    ),
                    style: TrAlertStyle.inherit(
                      ds,
                      variant: TrAlertVariant.destructive,
                    ).copyWith(
                      borderWidth: 2.0,
                      borderRadius: ds.borderRadius.lg,
                      iconSize: 24.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Valores do enum TrAlertVariant e construtores correspondentes.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'default_ · TrAlert(...)',
                  description:
                      'Fundo surface, borda outline, ícone primary (TrIcons.info) e texto onSurface.',
                ),
                VariantItem(
                  name: 'destructive · TrAlert.destructive(...)',
                  description:
                      'Fundo errorContainer, borda error, ícone TrIcons.error e texto onErrorContainer.',
                ),
                VariantItem(
                  name: 'warning · TrAlert.warning(...)',
                  description:
                      'Fundo warningContainer, borda warning, ícone TrIcons.warning e texto onWarningContainer.',
                ),
                VariantItem(
                  name: 'success · TrAlert.success(...)',
                  description:
                      'Fundo successContainer, borda success, ícone TrIcons.checkCircle e texto onSuccessContainer.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
