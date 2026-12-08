// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code snippets and API reference for [TrTopSnackbar].
class TopSnackbarCodePage extends StatelessWidget {
  /// Creates a [TopSnackbarCodePage].
  const TopSnackbarCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTopSnackbar — Código',
      description:
          'Exemplos copiáveis de uso básico, integração em fluxos assíncronos, layout customizado com showCustom e referência completa de parâmetros.',
      componentPath: 'lib/src/components/top_snackbar/tr_top_snackbar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Disparo direto dos três métodos semânticos prontos (success, info e error).',
            child: _CodeSnippetCard(
              code: '''// Sucesso (3000ms padrão)
TrTopSnackbar.showSuccess(
  context,
  'Cliente salvo com sucesso!',
);

// Informação (3000ms padrão)
TrTopSnackbar.showInfo(
  context,
  'Sincronização em andamento...',
);

// Erro (3500ms padrão)
TrTopSnackbar.showError(
  context,
  'Não foi possível salvar. Tente novamente.',
);''',
            ),
          ),
          ComponentSection(
            title: 'Uso em Situação Real (Ação Assíncrona)',
            description:
                'Verifique context.mounted antes de disparar o snackbar após chamadas assíncronas.',
            child: _CodeSnippetCard(
              code: '''Future<void> _onSaveProfile() async {
  try {
    await profileRepository.save();
    if (!mounted) return;
    TrTopSnackbar.showSuccess(
      context,
      'Perfil atualizado com sucesso.',
      dismissType: DismissType.onSwipe,
    );
    Navigator.of(context).pop();
  } catch (_) {
    if (!mounted) return;
    TrTopSnackbar.showError(
      context,
      'Falha ao salvar perfil. Verifique sua conexão.',
      displayDuration: const Duration(milliseconds: 4500),
    );
  }
}''',
            ),
          ),
          ComponentSection(
            title: 'Uso Avançado (showCustom + Callbacks)',
            description:
                'Renderize qualquer widget no rootOverlay com controle de posição, padding, persistência e callbacks.',
            child: _CodeSnippetCard(
              code: '''final ds = TrTheme.of(context);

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
        children: [
          TrIcon(TrIcons.warning, color: ds.colors.onWarningContainer),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text(
              'Atenção: 3 faturas vencem hoje.',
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
  snackBarPosition: SnackBarPosition.top,
  dismissType: DismissType.onTap,
  onTap: () => debugPrint('Snackbar tocado'),
  onDismissed: () => debugPrint('Snackbar dispensado'),
);''',
            ),
          ),
          ComponentSection(
            title: 'Parâmetros de TrTopSnackbar',
            description:
                'Parâmetros aceitos por showSuccess, showInfo, showError e showCustom.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const ParamRow(
                    param: 'context',
                    type: 'BuildContext',
                    description:
                        'Contexto usado para resolver TrTheme e o Overlay ativo.',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'message / child',
                    type: 'String / Widget',
                    description:
                        'Texto exibido (até 3 linhas) nos métodos semânticos ou Widget livre em showCustom.',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'displayDuration',
                    type: 'Duration',
                    defaultValue: '3000ms (3500ms em showError)',
                    description:
                        'Tempo que o snackbar permanece visível antes de desaparecer automaticamente.',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'dismissType',
                    type: 'DismissType',
                    defaultValue: 'DismissType.onTap',
                    description:
                        'Gesto que dispensa o snackbar antecipadamente (onTap, onSwipe ou none).',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'snackBarPosition',
                    type: 'SnackBarPosition',
                    defaultValue: 'SnackBarPosition.top',
                    description:
                        'Posição na viewport: topo (top) ou base (bottom).',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'padding',
                    type: 'EdgeInsets?',
                    defaultValue: 'EdgeInsets.all(ds.spacing.md)',
                    description:
                        'Margem externa ao redor do snackbar no Overlay.',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'persistent',
                    type: 'bool',
                    defaultValue: 'false',
                    description:
                        'Quando true, mantém o snackbar fixo até ser dispensado manualmente ou pelo controller.',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'onTap',
                    type: 'VoidCallback?',
                    defaultValue: 'null',
                    description:
                        'Callback acionado quando o usuário toca no snackbar.',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'onDismissed',
                    type: 'VoidCallback?',
                    defaultValue: 'null',
                    description:
                        'Callback acionado após a animação de saída concluir.',
                  ),
                  SizedBox(height: ds.spacing.xs),
                  const ParamRow(
                    param: 'onAnimationControllerInit',
                    type: 'ControllerCallback?',
                    defaultValue: 'null',
                    description:
                        'Disponível apenas em showCustom para controlar a animação programaticamente.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeSnippetCard extends StatelessWidget {
  const _CodeSnippetCard({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              TrIconButton(
                icon: TrIcons.copy,
                tooltip: 'Copiar código',
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Código copiado para a área de transferência'),
                    ),
                  );
                },
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(ds.spacing.md),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.sm,
            ),
            child: SelectableText(
              code,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
