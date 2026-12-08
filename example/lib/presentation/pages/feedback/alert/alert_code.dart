import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrAlert] and [TrAlertStyle].
class AlertCodePage extends StatelessWidget {
  /// Creates an [AlertCodePage].
  const AlertCodePage({super.key});

  static const String _basicSnippet = '''
const TrAlert(
  title: Text('Nova versão disponível'),
  subtitle: Text('Os tokens do catálogo foram atualizados.'),
)''';

  static const String _realWorldSnippet = '''
const TrAlert.destructive(
  title: Text('Pagamento não autorizado'),
  subtitle: Text('Verifique os dados do cartão ou selecione Pix.'),
)

const TrAlert.warning(
  title: Text('Certificado próximo do vencimento'),
  subtitle: Text('Renove o arquivo .pfx em até 5 dias úteis.'),
)

const TrAlert.success(
  title: Text('Pedido aprovado'),
  subtitle: Text('Nota fiscal emitida e enviada por e-mail.'),
)''';

  static const String _advancedSnippet = '''
final theme = TrTheme.of(context);

TrAlert.warning(
  icon: const TrIcon(TrIcons.notifications),
  title: const Text('Sessão prestes a expirar'),
  subtitle: const Text('Salve suas alterações nos próximos 5 minutos.'),
  semanticsLabel: 'Aviso: sua sessão expira em 5 minutos.',
  style: TrAlertStyle.inherit(
    theme,
    variant: TrAlertVariant.warning,
  ).copyWith(
    borderWidth: 2.0,
    borderRadius: theme.borderRadius.lg,
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAlert — Código',
      description:
          'Exemplos copiáveis de uso básico, cenários reais e customização '
          'avançada, além da referência completa de TrAlert e TrAlertStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Alerta informativo padrão com título e subtítulo opcional.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Construtores Nomeados em Situações Reais',
            description:
                'Atalhos semânticos para erro (destructive), aviso (warning) e confirmação (success).',
            child: _CopyableSnippet(code: _realWorldSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Uso Avançado, Estilo e Acessibilidade',
            description:
                'Ícone customizado, rótulo explícito em liveRegion e override seguro via TrAlertStyle.inherit.',
            child: _CopyableSnippet(code: _advancedSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrAlert',
            description: 'Contrato público do widget TrAlert.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Widget de título principal do alerta.',
                ),
                ParamRow(
                  param: 'subtitle',
                  type: 'Widget?',
                  description:
                      'Widget opcional de descrição complementar abaixo de title.',
                ),
                ParamRow(
                  param: 'icon',
                  type: 'Widget?',
                  defaultValue: 'TrIcon semântico',
                  description:
                      'Sobrescrita opcional do ícone inicial. Herda iconColor e iconSize.',
                ),
                ParamRow(
                  param: 'variant',
                  type: 'TrAlertVariant',
                  defaultValue: 'TrAlertVariant.default_',
                  description:
                      'Variante semântica (default_, destructive, warning, success).',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrAlertStyle?',
                  defaultValue: 'TrAlertStyle.inherit',
                  description:
                      'Sobrescrita completa de cores, borda, tipografia e espaçamentos.',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  description:
                      'Rótulo explícito opcional para anúncio em Semantics(liveRegion: true).',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Propriedades de TrAlertStyle',
            description:
                'Tokens customizáveis via TrAlertStyle.inherit(theme, variant: ...).copyWith(...).',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'backgroundColor',
                  type: 'Color',
                  defaultValue: 'surface / *Container',
                  description: 'Cor de preenchimento do contêiner do alerta.',
                ),
                ParamRow(
                  param: 'borderColor',
                  type: 'Color',
                  defaultValue: 'outline / semântica',
                  description: 'Cor do traço da borda externa.',
                ),
                ParamRow(
                  param: 'borderWidth',
                  type: 'double',
                  defaultValue: '1.0',
                  description:
                      'Espessura da borda em pixels lógicos (0 remove a borda).',
                ),
                ParamRow(
                  param: 'borderRadius',
                  type: 'BorderRadiusGeometry',
                  defaultValue: 'theme.borderRadius.md',
                  description: 'Raio de borda externo do contêiner.',
                ),
                ParamRow(
                  param: 'padding',
                  type: 'EdgeInsetsGeometry',
                  defaultValue: 'EdgeInsets.all(spacing.md)',
                  description: 'Preenchimento interno ao redor do ícone e textos.',
                ),
                ParamRow(
                  param: 'iconColor',
                  type: 'Color',
                  defaultValue: 'primary / on*Container',
                  description: 'Cor aplicada ao ícone inicial via IconTheme.',
                ),
                ParamRow(
                  param: 'iconSize',
                  type: 'double',
                  defaultValue: '20.0',
                  description: 'Tamanho aplicado ao ícone inicial.',
                ),
                ParamRow(
                  param: 'spacing',
                  type: 'double',
                  defaultValue: 'theme.spacing.sm',
                  description:
                      'Espaçamento horizontal entre o ícone e a coluna de texto.',
                ),
                ParamRow(
                  param: 'titleSpacing',
                  type: 'double',
                  defaultValue: 'theme.spacing.xxs',
                  description: 'Espaçamento vertical entre title e subtitle.',
                ),
                ParamRow(
                  param: 'titleTextStyle',
                  type: 'TextStyle',
                  defaultValue: 'typography.titleSmall',
                  description: 'Estilo de texto aplicado ao widget title.',
                ),
                ParamRow(
                  param: 'subtitleTextStyle',
                  type: 'TextStyle',
                  defaultValue: 'typography.bodyMedium',
                  description: 'Estilo de texto aplicado ao widget subtitle.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(
              fontFamily: 'monospace',
              color: ds.colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
