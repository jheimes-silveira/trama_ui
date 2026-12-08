import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrCard].
class CardCodePage extends StatelessWidget {
  /// Creates a [CardCodePage].
  const CardCodePage({super.key});

  static const String _basicSnippet = '''
TrCard(
  title: const Text('Resumo da Conta'),
  subtitle: const Text('Atualizado há 5 minutos'),
  child: const Text('Saldo disponível: R\$ 1.420,00'),
)''';

  static const String _interactiveMediaSnippet = '''
TrCard(
  image: Image.network(
    'https://exemplo.com/capa.jpg',
    height: 140,
    fit: BoxFit.cover,
  ),
  title: const Text('Workshop de Flutter'),
  subtitle: const Text('Quinta-feira, 19h • Online'),
  onTap: () => openWorkshopDetails(),
  semanticsLabel: 'Abrir detalhes do Workshop de Flutter',
  child: const Text('Clique para reservar sua vaga.'),
)''';

  static const String _rawAndStyleSnippet = '''
final ds = TrTheme.of(context);

TrCard.raw(
  elevation: 0,
  padding: EdgeInsets.all(ds.spacing.sm),
  style: TrCardStyle.inherit(ds).copyWith(
    backgroundColor: ds.colors.surfaceVariant,
    borderColor: ds.colors.primary,
    borderWidth: 1.5,
    borderRadius: ds.borderRadius.lg,
  ),
  child: const Text('Conteúdo livre com estilo customizado'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCard — Código',
      description: 'Exemplos copiáveis e referência completa da API de TrCard e TrCardStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Card estruturado com título, subtítulo e conteúdo principal.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Card Interativo com Mídia',
            description:
                'Combine image, onTap e semanticsLabel para cartões clicáveis com capa.',
            child: _CopyableSnippet(code: _interactiveMediaSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'TrCard.raw e Estilo Customizado',
            description:
                'Use TrCard.raw para layout livre e sobrescreva tokens via TrCardStyle.inherit(ds).copyWith(...).',
            child: _CopyableSnippet(code: _rawAndStyleSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrCard',
            description: 'Contrato público de TrCard e TrCard.raw.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget?',
                  description:
                      'Título principal opcional no topo do corpo (apenas no construtor padrão).',
                ),
                ParamRow(
                  param: 'subtitle',
                  type: 'Widget?',
                  description:
                      'Texto complementar opcional abaixo de title (apenas no construtor padrão).',
                ),
                ParamRow(
                  param: 'image',
                  type: 'Widget?',
                  description:
                      'Mídia de cabeçalho full-bleed acima do conteúdo com padding (apenas no construtor padrão).',
                ),
                ParamRow(
                  param: 'child',
                  type: 'Widget?',
                  description:
                      'Conteúdo principal do corpo (obrigatório em TrCard.raw).',
                ),
                ParamRow(
                  param: 'onTap',
                  type: 'VoidCallback?',
                  description:
                      'Torna o card inteiro interativo por ponteiro e teclado via TrTappable.',
                ),
                ParamRow(
                  param: 'padding',
                  type: 'EdgeInsetsGeometry?',
                  defaultValue: 'style.padding',
                  description:
                      'Sobrescreve o preenchimento interno ao redor de cabeçalho e corpo.',
                ),
                ParamRow(
                  param: 'elevation',
                  type: 'double?',
                  defaultValue: 'null',
                  description:
                      'Sobrescrita opcional de elevação; passar 0 suprime as sombras.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrCardStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description:
                      'Configuração completa de cores, bordas, sombras, tipografia e espaçamentos.',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  description:
                      'Rótulo acessível opcional aplicado ao TrTappable ou Semantics(container: true).',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Propriedades de TrCardStyle',
            description:
                'Tokens customizáveis via TrCardStyle.inherit(theme).copyWith(...).',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'backgroundColor',
                  type: 'Color',
                  defaultValue: 'colors.surface',
                  description: 'Cor de fundo da superfície do card.',
                ),
                ParamRow(
                  param: 'borderColor',
                  type: 'Color',
                  defaultValue: 'colors.outlineVariant',
                  description: 'Cor do traço da borda ao redor do card.',
                ),
                ParamRow(
                  param: 'borderWidth',
                  type: 'double',
                  defaultValue: '1.0',
                  description: 'Espessura da borda em pixels lógicos (>= 0).',
                ),
                ParamRow(
                  param: 'borderRadius',
                  type: 'BorderRadiusGeometry',
                  defaultValue: 'borderRadius.md',
                  description: 'Raio externo do contêiner e limite de recorte do ClipRRect.',
                ),
                ParamRow(
                  param: 'padding',
                  type: 'EdgeInsetsGeometry',
                  defaultValue: 'EdgeInsets.all(spacing.md)',
                  description: 'Preenchimento interno padrão do corpo do card.',
                ),
                ParamRow(
                  param: 'shadows',
                  type: 'List<BoxShadow>',
                  defaultValue: '[shadows.sm]',
                  description: 'Sombras de elevação aplicadas quando elevation != 0.',
                ),
                ParamRow(
                  param: 'titleTextStyle',
                  type: 'TextStyle',
                  defaultValue: 'typography.titleMedium',
                  description: 'Estilo de texto herdado por TrCard.title.',
                ),
                ParamRow(
                  param: 'subtitleTextStyle',
                  type: 'TextStyle',
                  defaultValue: 'typography.bodyMedium',
                  description: 'Estilo de texto herdado por TrCard.subtitle.',
                ),
                ParamRow(
                  param: 'titleSpacing',
                  type: 'double',
                  defaultValue: 'spacing.xxs (4.0)',
                  description: 'Espaço vertical entre title e subtitle.',
                ),
                ParamRow(
                  param: 'contentSpacing',
                  type: 'double',
                  defaultValue: 'spacing.sm (12.0)',
                  description: 'Espaço vertical entre o cabeçalho e child.',
                ),
                ParamRow(
                  param: 'tappableStyle',
                  type: 'TrTappableStyle',
                  defaultValue: 'TrTappableStyle.inherit',
                  description: 'Estados de overlay e foco quando onTap é fornecido.',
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
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              TrIconButton(
                icon: TrIcons.copy,
                tooltip: 'Copiar snippet',
                size: 18,
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Código copiado para a área de transferência.'),
                    ),
                  );
                },
              ),
            ],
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
