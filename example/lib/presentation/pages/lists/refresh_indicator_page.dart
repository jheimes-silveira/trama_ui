import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class RefreshIndicatorPage extends StatelessWidget {
  const RefreshIndicatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrRefreshIndicator',
      description:
          'Pull-to-refresh customizado usando CustomRefreshIndicator com indicador circular.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Lista com pull-to-refresh. Arraste para baixo para atualizar.',
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.md,
              ),
              child: TrRefreshIndicator(
                onRefresh: () async {
                  await Future.delayed(const Duration(seconds: 1));
                },
                child: ListView.separated(
                  padding: EdgeInsets.all(ds.spacing.md),
                  itemCount: 10,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: ds.spacing.sm),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.all(ds.spacing.md),
                      decoration: BoxDecoration(
                        color: ds.colors.surface,
                        borderRadius: ds.borderRadius.sm,
                        border: Border.all(color: ds.colors.outlineVariant),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: ds.colors.primaryContainer,
                              borderRadius: ds.borderRadius.sm,
                            ),
                            child: Center(
                              child: TrIcon(
                                [
                                  TrIcons.user,
                                  TrIcons.receipt,
                                  TrIcons.briefcase,
                                  TrIcons.calendar,
                                  TrIcons.chartLine,
                                  TrIcons.folder,
                                  TrIcons.gear,
                                  TrIcons.star,
                                  TrIcons.heart,
                                  TrIcons.flag,
                                ][index % 10],
                                size: 20,
                                color: ds.colors.onPrimaryContainer,
                              ),
                            ),
                          ),
                          SizedBox(width: ds.spacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Item ${index + 1}',
                                  style: ds.typography.titleSmall.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Descrição do item ${index + 1}',
                                  style: ds.typography.bodySmall.copyWith(
                                    color: ds.colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TrIcon(
                            TrIcons.arrowRight,
                            size: 16,
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Em Grid',
            description: 'TrGridView com pull-to-refresh.',
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.md,
              ),
              child: TrRefreshIndicator(
                onRefresh: () async {
                  await Future.delayed(const Duration(seconds: 1));
                },
                child: TrGridView(
                  itemCount: 9,
                  crossAxisCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: ds.colors.primaryContainer,
                        borderRadius: ds.borderRadius.sm,
                      ),
                      child: Center(
                        child: TrIcon(
                          [
                            TrIcons.image,
                            TrIcons.file,
                            TrIcons.folder,
                            TrIcons.link,
                            TrIcons.bookmark,
                            TrIcons.star,
                            TrIcons.heart,
                            TrIcons.flag,
                            TrIcons.heart,
                          ][index % 9],
                          size: 24,
                          color: ds.colors.onPrimaryContainer,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Feedback',
            description:
                'Pull-to-refresh com snackbar de confirmação após atualização.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Arraste para baixo para atualizar',
                    style: ds.typography.bodyMedium,
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Ao soltar, uma snackbar de confirmação será exibida.',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrButton(
                    label: 'Testar refresh',
                    variant: TrButtonVariant.outline,
                    onPressed: () {
                      TrTopSnackbar.showSuccess(
                        context,
                        'Dados atualizados com sucesso!',
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrRefreshIndicator.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrRefreshIndicator(\n'
                '  onRefresh: () async {\n'
                '    await controller.refresh();\n'
                '    if (context.mounted) {\n'
                '      TrTopSnackbar.showSuccess(\n'
                '        context,\n'
                '        "Dados atualizados",\n'
                '      );\n'
                '    }\n'
                '  },\n'
                '  child: ListView.builder(\n'
                '    itemCount: items.length,\n'
                '    itemBuilder: (_, i) => ItemCard(items[i]),\n'
                '  ),\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
