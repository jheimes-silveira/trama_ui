import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrProgress].
class ProgressOverviewPage extends StatefulWidget {
  /// Creates a [ProgressOverviewPage].
  const ProgressOverviewPage({super.key});

  @override
  State<ProgressOverviewPage> createState() => _ProgressOverviewPageState();
}

enum _PlaygroundTone { primary, success, warning, error }

class _ProgressOverviewPageState extends State<ProgressOverviewPage> {
  double _value = 0.64;
  bool _indeterminate = false;
  TrProgressVariant _variant = TrProgressVariant.linear;
  _PlaygroundTone _tone = _PlaygroundTone.primary;

  Color _resolveFillColor(TrTheme ds) {
    return switch (_tone) {
      _PlaygroundTone.primary => ds.colors.primary,
      _PlaygroundTone.success => ds.colors.success,
      _PlaygroundTone.warning => ds.colors.warning,
      _PlaygroundTone.error => ds.colors.error,
    };
  }

  String _toneLabel(_PlaygroundTone tone) {
    return switch (tone) {
      _PlaygroundTone.primary => 'Primária',
      _PlaygroundTone.success => 'Sucesso',
      _PlaygroundTone.warning => 'Aviso',
      _PlaygroundTone.error => 'Erro',
    };
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final customStyle = TrProgressStyle.inherit(ds).copyWith(
      fillColor: _resolveFillColor(ds),
    );

    return DocumentationPage(
      title: 'TrProgress',
      description:
          'Indicador de progresso linear ou circular para comunicar andamento '
          'mensurável (determinado, com clamp determinístico em [0.0, 1.0]) ou '
          'processamento contínuo (indeterminado). Herda automaticamente trilha, '
          'preenchimento e bordas do TrTheme nos modos claro e escuro.',
      componentPath: 'lib/src/components/progress/tr_progress.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre forma linear/circular, modo determinado/indeterminado, '
                'cor semântica e percentual de progresso.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _variant == TrProgressVariant.linear
                            ? 'Forma: Linear'
                            : 'Forma: Circular',
                        onPressed: () {
                          setState(() {
                            _variant = _variant == TrProgressVariant.linear
                                ? TrProgressVariant.circular
                                : TrProgressVariant.linear;
                          });
                        },
                      ),
                      TrButton(
                        label: _indeterminate
                            ? 'Modo: Indeterminado'
                            : 'Modo: Determinado',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _indeterminate = !_indeterminate);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Wrap(
                    spacing: ds.spacing.xs,
                    runSpacing: ds.spacing.xs,
                    children: _PlaygroundTone.values.map((tone) {
                      final isSelected = _tone == tone;
                      return TrButton(
                        label: _toneLabel(tone),
                        variant: isSelected
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _tone = tone),
                      );
                    }).toList(),
                  ),
                  if (!_indeterminate) ...<Widget>[
                    SizedBox(height: ds.spacing.md),
                    Row(
                      children: <Widget>[
                        Text(
                          'Valor: ${(_value * 100).round()}%',
                          style: ds.typography.labelMedium.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                        Expanded(
                          child: Slider(
                            value: _value,
                            onChanged: (next) => setState(() => _value = next),
                          ),
                        ),
                      ],
                    ),
                  ],
                  SizedBox(height: ds.spacing.md),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.lg),
                    decoration: BoxDecoration(
                      color: ds.colors.surface,
                      borderRadius: ds.borderRadius.md,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: Center(
                      child: _variant == TrProgressVariant.linear
                          ? TrProgress(
                              value: _indeterminate ? null : _value,
                              style: customStyle,
                              semanticsLabel: 'Progresso da tarefa',
                            )
                          : TrProgress.circular(
                              value: _indeterminate ? null : _value,
                              size: 40,
                              strokeWidth: 4,
                              style: customStyle,
                              semanticsLabel: 'Progresso circular da tarefa',
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para escolher entre progresso determinado, '
                'indeterminado, linear e circular.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use modo determinado sempre que o total for conhecido',
                  description:
                      'Uploads, downloads, etapas de onboarding e cotas de uso '
                      'reduzem a ansiedade do usuário quando exibem percentual real.',
                  example: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Enviando contrato_social.pdf',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurface,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: ds.spacing.sm),
                          Text(
                            '68%',
                            style: ds.typography.labelSmall.copyWith(
                              color: ds.colors.primary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ds.spacing.xs),
                      const TrProgress.linear(
                        value: 0.68,
                        semanticsLabel: 'Upload do contrato em 68%',
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira circular compacto em cabeçalhos e botões',
                  description:
                      'Quando o espaço horizontal é limitado ou a ação é pontual, '
                      'TrProgress.circular comunica atividade sem quebrar o layout.',
                  example: Row(
                    children: <Widget>[
                      const TrProgress.circular(
                        size: 20,
                        strokeWidth: 2.5,
                        semanticsLabel: 'Sincronizando dados',
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Expanded(
                        child: Text(
                          'Sincronizando lançamentos bancários...',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use cores semânticas para comunicar limites e metas',
                  description:
                      'Personalize fillColor via TrProgressStyle.inherit(ds).copyWith(...) '
                      'para destacar sucesso ou proximidade de limite de cota.',
                  example: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Armazenamento utilizado',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurface,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '92%',
                            style: ds.typography.labelSmall.copyWith(
                              color: ds.colors.warning,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ds.spacing.xs),
                      TrProgress.linear(
                        value: 0.92,
                        style: TrProgressStyle.inherit(ds).copyWith(
                          fillColor: ds.colors.warning,
                        ),
                        semanticsLabel: 'Armazenamento em 92%',
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use progresso indeterminado para carregamento de página inteira',
                  description:
                      'Para listas, cards e páginas inteiras carregando pela primeira vez, '
                      'prefira TrSkeleton para preservar a percepção de estrutura.',
                  code: '''
// Evite usar apenas TrProgress.circular() no centro de uma tela inteira
// quando o layout final já é conhecido. Prefira TrSkeleton.
const TrSkeleton(height: 72)''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não empilhe múltiplos indicadores indeterminados na mesma tela',
                  description:
                      'Várias barras ou spinners girando simultaneamente criam ruído '
                      'visual e consomem ciclos de animação desnecessários.',
                  example: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const TrProgress.circular(size: 18, strokeWidth: 2),
                      SizedBox(width: ds.spacing.sm),
                      const TrProgress.circular(size: 18, strokeWidth: 2),
                      SizedBox(width: ds.spacing.sm),
                      const TrProgress.circular(size: 18, strokeWidth: 2),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não omita contexto textual ou semanticsLabel',
                  description:
                      'Uma barra isolada sem título ou rótulo semântico não informa '
                      'ao usuário o que está carregando nem o que acontece ao concluir.',
                  code: '''
// Evite:
const TrProgress(value: 0.4)

// Prefira:
const TrProgress(
  value: 0.4,
  semanticsLabel: 'Importando 40% dos contatos',
)''',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Composições autênticas de produto combinando TrProgress com '
                'cards, métricas, uploads e estados de sincronização.',
            child: Column(
              children: <Widget>[
                _RealUploadCard(ds: ds),
                SizedBox(height: ds.spacing.md),
                _RealStorageQuotaCard(ds: ds),
                SizedBox(height: ds.spacing.md),
                _RealOnboardingGoalCard(ds: ds),
                SizedBox(height: ds.spacing.md),
                _RealBackgroundSyncCard(ds: ds),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RealUploadCard extends StatelessWidget {
  const _RealUploadCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              TrIcon(TrIcons.upload, size: 18, color: ds.colors.primary),
              SizedBox(width: ds.spacing.xs),
              Expanded(
                child: Text(
                  'Envio de comprovantes fiscais',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '72%',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            'lote_notas_outubro.zip • 14,4 MB de 20 MB',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: ds.spacing.sm),
          const TrProgress.linear(
            value: 0.72,
            semanticsLabel: 'Envio de comprovantes fiscais em 72%',
          ),
        ],
      ),
    );
  }
}

class _RealStorageQuotaCard extends StatelessWidget {
  const _RealStorageQuotaCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Cota de armazenamento do workspace',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: ds.spacing.sm),
              Text(
                '88 GB / 100 GB',
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.warning,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.sm),
          TrProgress.linear(
            value: 0.88,
            style: TrProgressStyle.inherit(ds).copyWith(
              fillColor: ds.colors.warning,
              height: 10,
            ),
            semanticsLabel: 'Cota de armazenamento em 88%',
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            'Você atingiu 88% do limite mensal. Considere arquivar anexos antigos.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _RealOnboardingGoalCard extends StatelessWidget {
  const _RealOnboardingGoalCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Row(
        children: <Widget>[
          TrProgress.circular(
            value: 0.75,
            size: 44,
            strokeWidth: 4.5,
            style: TrProgressStyle.inherit(ds).copyWith(
              fillColor: ds.colors.success,
            ),
            semanticsLabel: 'Configuração da conta em 75%',
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Configuração inicial da conta (3 de 4)',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: ds.spacing.xxs),
                Text(
                  'Falta apenas ativar a autenticação em dois fatores para concluir.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RealBackgroundSyncCard extends StatelessWidget {
  const _RealBackgroundSyncCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const TrProgress.circular(
                size: 18,
                strokeWidth: 2.5,
                semanticsLabel: 'Sincronização em andamento',
              ),
              SizedBox(width: ds.spacing.sm),
              Expanded(
                child: Text(
                  'Reconciliando pedidos com o ERP...',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.sm),
          const TrProgress.linear(
            semanticsLabel: 'Reconciliação de pedidos em andamento',
          ),
        ],
      ),
    );
  }
}
