import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class TopSnackbarPage extends StatefulWidget {
  const TopSnackbarPage({super.key});

  @override
  State<TopSnackbarPage> createState() => _TopSnackbarPageState();
}

class _TopSnackbarPageState extends State<TopSnackbarPage> {
  bool _showSkeleton = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTopSnackbar',
      description:
          'Snackbars no topo da tela com ícones. Use sempre TrTopSnackbar ao invés de ScaffoldMessenger.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Tipos de Snackbar',
            description: 'Success, Info, Error e Custom.',
            child: Column(
              children: [
                Row(
                  children: [
                    TrButton(
                      label: 'Success',
                      variant: TrButtonVariant.primary,
                      onPressed: () {
                        TrTopSnackbar.showSuccess(
                          context,
                          'Operação realizada com sucesso!',
                        );
                      },
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      label: 'Info',
                      variant: TrButtonVariant.secondary,
                      onPressed: () {
                        TrTopSnackbar.showInfo(
                          context,
                          'Informação importante para o usuário.',
                        );
                      },
                    ),
                    SizedBox(width: ds.spacing.md),
                    TrButton(
                      label: 'Error',
                      variant: TrButtonVariant.outline,
                      onPressed: () {
                        TrTopSnackbar.showError(
                          context,
                          'Não foi possível completar a operação.',
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Success',
            description: 'Confirmação de operações bem-sucedidas.',
            child: Column(
              children: [
                _SnackbarExample(
                  icon: TrIcons.checkCircle,
                  iconColor: ds.colors.success,
                  title: 'Cliente salvo',
                  description: 'Os dados foram salvos com sucesso.',
                  color: ds.colors.successContainer,
                  textColor: ds.colors.onSuccessContainer,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                TrButton(
                  label: 'Mostrar Success',
                  variant: TrButtonVariant.primary,
                  onPressed: () {
                    TrTopSnackbar.showSuccess(
                      context,
                      'Cliente salvo com sucesso!',
                    );
                  },
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Info',
            description: 'Informação contextual e avisos leves.',
            child: Column(
              children: [
                _SnackbarExample(
                  icon: TrIcons.info,
                  iconColor: ds.colors.primary,
                  title: 'Sincronizando',
                  description: 'Seus dados estão sendo sincronizados...',
                  color: ds.colors.primaryContainer,
                  textColor: ds.colors.onPrimaryContainer,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                TrButton(
                  label: 'Mostrar Info',
                  variant: TrButtonVariant.secondary,
                  onPressed: () {
                    TrTopSnackbar.showInfo(context, 'Sincronizando dados...');
                  },
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Error',
            description: 'Falhas e validações.',
            child: Column(
              children: [
                _SnackbarExample(
                  icon: TrIcons.error,
                  iconColor: ds.colors.error,
                  title: 'Erro ao salvar',
                  description: 'Verifique sua conexão e tente novamente.',
                  color: ds.colors.errorContainer,
                  textColor: ds.colors.onErrorContainer,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                TrButton(
                  label: 'Mostrar Error',
                  variant: TrButtonVariant.outline,
                  onPressed: () {
                    TrTopSnackbar.showError(
                      context,
                      'Não foi possível salvar. Tente novamente.',
                    );
                  },
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Custom',
            description: 'Snackbar customizado com ícone e ações.',
            child: Column(
              children: [
                TrButton(
                  label: 'Mostrar Custom',
                  variant: TrButtonVariant.text,
                  onPressed: () {
                    TrTopSnackbar.showCustom(
                      context,
                      Container(
                        padding: EdgeInsets.all(ds.spacing.md),
                        decoration: BoxDecoration(
                          color: ds.colors.warningContainer,
                          borderRadius: ds.borderRadius.md,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TrIcon(
                              TrIcons.warning,
                              color: ds.colors.onWarningContainer,
                            ),
                            SizedBox(width: ds.spacing.sm),
                            Flexible(
                              child: Text(
                                'Atenção: dados pendentes de verificação.',
                                style: ds.typography.bodyLarge.copyWith(
                                  color: ds.colors.onWarningContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Snackbar com Skeleton',
            description: 'Demonstração de snackbar durante carregamento.',
            child: Column(
              children: [
                Row(
                  children: [
                    TrButton(
                      label: _showSkeleton ? 'Loading...' : 'Loaded',
                      variant: TrButtonVariant.primary,
                      isLoading: _showSkeleton,
                      onPressed: () {
                        setState(() => _showSkeleton = !_showSkeleton);
                      },
                    ),
                    SizedBox(width: ds.spacing.md),
                    Text(
                      _showSkeleton ? 'Skeleton visível' : 'Conteúdo carregado',
                      style: ds.typography.bodyMedium.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.lg),
                TrSkeleton(
                  enabled: _showSkeleton,
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: ds.colors.surfaceContainerHighest,
                          borderRadius: ds.borderRadius.sm,
                        ),
                      ),
                      SizedBox(width: ds.spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 120,
                              height: 16,
                              color: ds.colors.surfaceContainerHighest,
                            ),
                            SizedBox(height: ds.spacing.xs),
                            Container(
                              width: 80,
                              height: 12,
                              color: ds.colors.surfaceContainerHighest,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Após Ação',
            description: 'Exemplo de uso em ação assíncrona.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'Future<void> _onSave() async {\n'
                '  try {\n'
                '    await store.save();\n'
                '    if (context.mounted) {\n'
                '      TrTopSnackbar.showSuccess(\n'
                '        context,\n'
                '        "Cliente salvo com sucesso",\n'
                '      );\n'
                '      Navigator.of(context).pop();\n'
                '    }\n'
                '  } catch (e) {\n'
                '    if (context.mounted) {\n'
                '      TrTopSnackbar.showError(\n'
                '        context,\n'
                '        "Falha ao salvar. Tente novamente.",\n'
                '      );\n'
                '    }\n'
                '  }\n'
                '}',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Boas práticas para snackbars.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRule(
                  rule: 'Use TrTopSnackbar',
                  description:
                      'Nunca use ScaffoldMessenger.showSnackBar diretamente.',
                ),
                _UsageRule(
                  rule: 'Mensagens claras',
                  description: 'Explique o que aconteceu e o que fazer.',
                ),
                _UsageRule(
                  rule: 'Uma ação por vez',
                  description: 'Não empilhe múltiplos snackbars.',
                ),
                _UsageRule(
                  rule: 'Não abuse',
                  description:
                      'Snackbar é para feedback rápido, não para erros críticos.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SnackbarExample extends StatelessWidget {
  final TrIconData icon;
  final Color iconColor;
  final String title;
  final String description;
  final Color color;
  final Color textColor;
  final TrTheme ds;

  const _SnackbarExample({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.color,
    required this.textColor,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(color: color, borderRadius: ds.borderRadius.md),
      child: Row(
        children: [
          TrIcon(icon, size: 24, color: iconColor),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ds.typography.labelLarge.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  description,
                  style: ds.typography.bodySmall.copyWith(color: textColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UsageRule extends StatelessWidget {
  final String rule;
  final String description;

  const _UsageRule({required this.rule, required this.description});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.checkCircle, size: 16, color: ds.colors.success),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: ds.typography.bodyMedium,
                children: [
                  TextSpan(
                    text: '$rule: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
