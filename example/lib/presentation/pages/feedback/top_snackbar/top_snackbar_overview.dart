// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

enum _PlaygroundKind { success, info, error, custom }

/// Overview and interactive playground for [TrTopSnackbar].
class TopSnackbarOverviewPage extends StatefulWidget {
  /// Creates a [TopSnackbarOverviewPage].
  const TopSnackbarOverviewPage({super.key});

  @override
  State<TopSnackbarOverviewPage> createState() =>
      _TopSnackbarOverviewPageState();
}

class _TopSnackbarOverviewPageState extends State<TopSnackbarOverviewPage> {
  _PlaygroundKind _kind = _PlaygroundKind.success;
  SnackBarPosition _position = SnackBarPosition.top;
  DismissType _dismissType = DismissType.onTap;
  int _durationMs = 3000;
  String _lastEvent = 'Nenhum disparo ainda';

  String get _defaultMessage => switch (_kind) {
    _PlaygroundKind.success => 'Pedido #4821 confirmado e enviado ao cliente.',
    _PlaygroundKind.info => 'Sincronização em segundo plano concluída.',
    _PlaygroundKind.error =>
      'Não foi possível salvar as alterações. Tente novamente.',
    _PlaygroundKind.custom => 'Atenção: 2 faturas vencem nas próximas 24h.',
  };

  void _triggerSnackbar(BuildContext context) {
    final ds = TrTheme.of(context);
    final duration = Duration(milliseconds: _durationMs);

    void onTap() {
      if (!mounted) return;
      setState(() => _lastEvent = 'Snackbar tocado pelo usuário');
    }

    void onDismissed() {
      if (!mounted) return;
      setState(() => _lastEvent = 'Snackbar dispensado');
    }

    setState(() => _lastEvent = 'Disparado (${_kind.name}, ${_durationMs}ms)');

    switch (_kind) {
      case _PlaygroundKind.success:
        TrTopSnackbar.showSuccess(
          context,
          _defaultMessage,
          displayDuration: duration,
          dismissType: _dismissType,
          snackBarPosition: _position,
          onTap: onTap,
          onDismissed: onDismissed,
        );
      case _PlaygroundKind.info:
        TrTopSnackbar.showInfo(
          context,
          _defaultMessage,
          displayDuration: duration,
          dismissType: _dismissType,
          snackBarPosition: _position,
          onTap: onTap,
          onDismissed: onDismissed,
        );
      case _PlaygroundKind.error:
        TrTopSnackbar.showError(
          context,
          _defaultMessage,
          displayDuration: duration,
          dismissType: _dismissType,
          snackBarPosition: _position,
          onTap: onTap,
          onDismissed: onDismissed,
        );
      case _PlaygroundKind.custom:
        TrTopSnackbar.showCustom(
          context,
          Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.warningContainer,
                borderRadius: ds.borderRadius.md,
                border: Border.all(
                  color: ds.colors.warning.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: <Widget>[
                  TrIcon(
                    TrIcons.warning,
                    color: ds.colors.onWarningContainer,
                    size: 22,
                  ),
                  SizedBox(width: ds.spacing.sm),
                  Expanded(
                    child: Text(
                      _defaultMessage,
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
          displayDuration: duration,
          dismissType: _dismissType,
          snackBarPosition: _position,
          onTap: onTap,
          onDismissed: onDismissed,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTopSnackbar',
      description:
          'Notificação transitória exibida via Overlay no topo (ou base) da tela para confirmar ações, informar estados ou alertar falhas sem bloquear o fluxo. '
          'Herda automaticamente cores semânticas, tipografia (TrTheme.typography.bodyLarge), raios (TrTheme.borderRadius.md) e espaçamentos (TrTheme.spacing.md) do TrTheme ativo (claro e escuro). '
          'Nota: TrTopSnackbar está marcado como @Deprecated — para novos fluxos, prefira TrToast / showTrToast.',
      componentPath: 'lib/src/components/top_snackbar/tr_top_snackbar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Configure tipo semântico, posição, gesto de dispensa e duração, e dispare o TrTopSnackbar real no Overlay.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Tipo semântico',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: _PlaygroundKind.values.map((kind) {
                      final isSelected = _kind == kind;
                      final label = switch (kind) {
                        _PlaygroundKind.success => 'Success',
                        _PlaygroundKind.info => 'Info',
                        _PlaygroundKind.error => 'Error',
                        _PlaygroundKind.custom => 'Custom',
                      };
                      return TrButton(
                        label: label,
                        variant: isSelected
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _kind = kind),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _position == SnackBarPosition.top
                            ? 'Posição: Topo'
                            : 'Posição: Base',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() {
                            _position = _position == SnackBarPosition.top
                                ? SnackBarPosition.bottom
                                : SnackBarPosition.top;
                          });
                        },
                      ),
                      TrButton(
                        label: switch (_dismissType) {
                          DismissType.onTap => 'Dispensa: Toque',
                          DismissType.onSwipe => 'Dispensa: Arrastar',
                          DismissType.none => 'Dispensa: Automática',
                        },
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() {
                            _dismissType = switch (_dismissType) {
                              DismissType.onTap => DismissType.onSwipe,
                              DismissType.onSwipe => DismissType.none,
                              DismissType.none => DismissType.onTap,
                            };
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: <Widget>[
                      Text(
                        'Duração: ${(_durationMs / 1000).toStringAsFixed(1)}s',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          min: 1500,
                          max: 6000,
                          divisions: 9,
                          value: _durationMs.toDouble(),
                          onChanged: (value) =>
                              setState(() => _durationMs = value.round()),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Row(
                    children: <Widget>[
                      TrButton(
                        label: 'Disparar TrTopSnackbar',
                        onPressed: () => _triggerSnackbar(context),
                      ),
                      SizedBox(width: ds.spacing.md),
                      Expanded(
                        child: Text(
                          _lastEvent,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para escolher o feedback certo e evitar ruído na interface.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para confirmações rápidas de ações assíncronas',
                  description:
                      'Ideal após salvar formulários, copiar links ou sincronizar dados, onde o usuário pode continuar navegando sem precisar confirmar um modal.',
                  example: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Cliente salvo — retorno imediato após salvar.',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                      ),
                      SizedBox(width: ds.spacing.sm),
                      TrButton(
                        label: 'Testar',
                        onPressed: () => TrTopSnackbar.showSuccess(
                          context,
                          'Cliente salvo com sucesso!',
                        ),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Escreva mensagens curtas e acionáveis (até 3 linhas)',
                  description:
                      'Os métodos showSuccess, showInfo e showError limitam o texto a maxLines: 3. Diga claramente o que aconteceu e, em caso de erro, o próximo passo.',
                  example: _InlineSnackbarPreview(
                    background: ds.colors.error,
                    foreground: ds.colors.onError,
                    icon: TrIcons.error,
                    message:
                        'Falha ao enviar fatura. Verifique sua conexão e tente novamente.',
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira TrToast em novas implementações',
                  description:
                      'TrTopSnackbar está deprecado. Mantenha-o apenas em telas legadas e adote TrToast / showTrToast para novos fluxos.',
                  code:
                      '// Recomendado para novas telas:\n'
                      'showTrToast(context, message: "Alterações salvas!");',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para erros críticos que exigem decisão',
                  description:
                      'Como o snackbar desaparece automaticamente após alguns segundos, informações que exigem confirmação ou ação obrigatória devem usar TrDialog ou TrAlert inline.',
                  code:
                      '// Evite para confirmação destrutiva:\n'
                      'TrTopSnackbar.showError(context, "Sua conta será excluída.");',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use ScaffoldMessenger.showSnackBar diretamente',
                  description:
                      'Misturar snackbars nativos na base com TrTopSnackbar no topo quebra a consistência visual e pode colidir com TrFixedBottomBar ou FABs.',
                  code:
                      '// Evite:\n'
                      'ScaffoldMessenger.of(context).showSnackBar(\n'
                      '  const SnackBar(content: Text("Salvo")),\n'
                      ');',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dispare múltiplos snackbars em sequência rápida',
                  description:
                      'Empilhar vários overlays simultâneos polui o topo da tela e sobrepõe mensagens importantes. Agrupe o resultado de operações em lote em uma única notificação.',
                  code:
                      '// Evite dentro de loops:\n'
                      'for (final item in items) {\n'
                      '  TrTopSnackbar.showSuccess(context, "\${item.name} salvo");\n'
                      '}',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários autênticos de produto demonstrando o disparo de TrTopSnackbar em fluxos do dia a dia.',
            child: Column(
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          TrIcon(
                            TrIcons.checkCircle,
                            color: ds.colors.primary,
                            size: 20,
                          ),
                          SizedBox(width: ds.spacing.sm),
                          Expanded(
                            child: Text(
                              'Formulário de Perfil — Salvar alterações',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ds.typography.titleSmall.copyWith(
                                color: ds.colors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Confirmação imediata após persistir dados cadastrais sem interromper a edição.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      Wrap(
                        spacing: ds.spacing.sm,
                        runSpacing: ds.spacing.sm,
                        children: <Widget>[
                          TrButton(
                            label: 'Salvar perfil',
                                onPressed: () => TrTopSnackbar.showSuccess(
                              context,
                              'Dados do perfil atualizados com sucesso.',
                            ),
                          ),
                          TrButton(
                            label: 'Simular erro de rede',
                                variant: TrButtonVariant.outline,
                            onPressed: () => TrTopSnackbar.showError(
                              context,
                              'Sem conexão com o servidor. Tente novamente em instantes.',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          TrIcon(
                            TrIcons.info,
                            color: ds.colors.secondary,
                            size: 20,
                          ),
                          SizedBox(width: ds.spacing.sm),
                          Expanded(
                            child: Text(
                              'Central de Relatórios — Exportação em andamento',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ds.typography.titleSmall.copyWith(
                                color: ds.colors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Feedback informativo quando uma exportação é enfileirada em segundo plano.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrButton(
                        label: 'Exportar CSV',
                        variant: TrButtonVariant.secondary,
                        onPressed: () => TrTopSnackbar.showInfo(
                          context,
                          'Relatório financeiro em processamento. Avisaremos quando estiver pronto.',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          TrIcon(
                            TrIcons.warning,
                            color: ds.colors.warning,
                            size: 20,
                          ),
                          SizedBox(width: ds.spacing.sm),
                          Expanded(
                            child: Text(
                              'Painel Financeiro — Alerta customizado de vencimento',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ds.typography.titleSmall.copyWith(
                                color: ds.colors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Uso de showCustom quando o layout precisa de cor de alerta (warningContainer) e destaque visual próprio.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      TrButton(
                        label: 'Exibir alerta de vencimento',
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
                                        '3 boletos vencem hoje. Revise em Contas a Pagar.',
                                        style: ds.typography.bodyMedium
                                            .copyWith(
                                              color:
                                                  ds.colors.onWarningContainer,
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineSnackbarPreview extends StatelessWidget {
  const _InlineSnackbarPreview({
    required this.background,
    required this.foreground,
    required this.icon,
    required this.message,
  });

  final Color background;
  final Color foreground;
  final TrIconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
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
              style: ds.typography.bodyMedium.copyWith(
                color: foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
