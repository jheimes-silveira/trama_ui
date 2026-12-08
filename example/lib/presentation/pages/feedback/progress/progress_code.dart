import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrProgress].
class ProgressCodePage extends StatelessWidget {
  /// Creates a [ProgressCodePage].
  const ProgressCodePage({super.key});

  static const String _basicSnippet = '''
// Linear determinado (com clamp automático em [0.0, 1.0])
const TrProgress.linear(
  value: 0.65,
  semanticsLabel: 'Upload em andamento',
)

// Linear indeterminado (value: null)
const TrProgress.linear(
  semanticsLabel: 'Carregando registros',
)''';

  static const String _realWorldSnippet = '''
final ds = TrTheme.of(context);

TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Row(
        children: <Widget>[
          Expanded(
            child: Text(
              'Envio de comprovantes',
              style: ds.typography.titleSmall,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text('72%', style: ds.typography.labelMedium),
        ],
      ),
      SizedBox(height: ds.spacing.sm),
      const TrProgress.linear(
        value: 0.72,
        semanticsLabel: 'Envio de comprovantes em 72%',
      ),
    ],
  ),
)''';

  static const String _advancedSnippet = '''
final ds = TrTheme.of(context);

TrProgress.circular(
  value: 0.85,
  size: 40,
  strokeWidth: 4,
  semanticsLabel: 'Conclusão do onboarding em 85%',
  style: TrProgressStyle.inherit(ds).copyWith(
    fillColor: ds.colors.success,
    trackColor: ds.colors.surfaceContainerHigh,
    indeterminateDuration: const Duration(milliseconds: 1100),
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProgress — Código',
      description:
          'Exemplos copiáveis e referência completa das APIs de TrProgress e TrProgressStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Use value entre 0.0 e 1.0 para progresso determinado ou omita para indeterminado.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Uso em Situação Real',
            description:
                'Composição de card de upload com rótulo, percentual e TrProgress.linear.',
            child: _CopyableSnippet(code: _realWorldSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Uso Avançado e Estilo Customizado',
            description:
                'Variante circular com tamanho, traço, acessibilidade e tokens sobrescritos via copyWith.',
            child: _CopyableSnippet(code: _advancedSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrProgress',
            description: 'Contrato público do widget TrProgress.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'value',
                  type: 'double?',
                  defaultValue: 'null',
                  description:
                      'Fração em [0.0, 1.0] (com clamp seguro); null ativa modo indeterminado.',
                ),
                ParamRow(
                  param: 'variant',
                  type: 'TrProgressVariant',
                  defaultValue: 'TrProgressVariant.linear',
                  description:
                      'Formato de renderização: linear ou circular (fixado nos construtores nomeados).',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrProgressStyle?',
                  defaultValue: 'TrProgressStyle.inherit(theme)',
                  description:
                      'Sobrescrita opcional de cores, altura, bordas e duração da animação.',
                ),
                ParamRow(
                  param: 'size',
                  type: 'double?',
                  defaultValue: 'style.circularSize',
                  description:
                      'Diâmetro em pixels lógicos na variante circular (deve ser > 0).',
                ),
                ParamRow(
                  param: 'strokeWidth',
                  type: 'double?',
                  defaultValue: 'style.strokeWidth',
                  description:
                      'Espessura do arco em pixels lógicos na variante circular (deve ser > 0).',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  defaultValue: 'null',
                  description:
                      'Descrição acessível anunciada por leitores de tela junto ao percentual.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Propriedades de TrProgressStyle',
            description:
                'Tokens visuais e de animação herdados de TrTheme ou sobrescritos via copyWith.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'trackColor',
                  type: 'Color',
                  defaultValue: 'theme.colors.surfaceContainerHighest',
                  description: 'Cor da trilha de fundo atrás do preenchimento.',
                ),
                ParamRow(
                  param: 'fillColor',
                  type: 'Color',
                  defaultValue: 'theme.colors.primary',
                  description: 'Cor de preenchimento do indicador em primeiro plano.',
                ),
                ParamRow(
                  param: 'borderRadius',
                  type: 'BorderRadiusGeometry',
                  defaultValue: 'theme.borderRadius.full',
                  description:
                      'Raio dos cantos aplicado à trilha linear e à barra de preenchimento.',
                ),
                ParamRow(
                  param: 'height',
                  type: 'double',
                  defaultValue: '8.0',
                  description: 'Altura da barra de progresso linear em pixels lógicos.',
                ),
                ParamRow(
                  param: 'circularSize',
                  type: 'double',
                  defaultValue: '24.0',
                  description: 'Diâmetro padrão do indicador circular.',
                ),
                ParamRow(
                  param: 'strokeWidth',
                  type: 'double',
                  defaultValue: '3.0',
                  description: 'Espessura padrão do traço no indicador circular.',
                ),
                ParamRow(
                  param: 'indeterminateDuration',
                  type: 'Duration',
                  defaultValue: '1400ms',
                  description:
                      'Duração de um ciclo completo da animação indeterminada.',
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
