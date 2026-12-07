import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrScaffold] and [TrFixedBottomBar].
class ScaffoldOverviewPage extends StatefulWidget {
  /// Creates a [ScaffoldOverviewPage].
  const ScaffoldOverviewPage({super.key});

  @override
  State<ScaffoldOverviewPage> createState() => _ScaffoldOverviewPageState();
}

class _ScaffoldOverviewPageState extends State<ScaffoldOverviewPage> {
  final TrScrollController _scrollController = TrScrollController();
  bool _showSidebar = true;
  bool _showHeaderFooter = true;
  bool _isLoadingPositive = false;
  TrFixedBottomBarStyle _barStyle = TrFixedBottomBarStyle.row;
  int _positiveCount = 0;
  int _negativeCount = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrScaffold',
      description:
          'Estrutura base de página com slots header/content/sidebar/footer, AppBars sincronizados via TrScrollController e TrFixedBottomBar integrada.',
      componentPath: 'lib/src/components/scaffold/tr_scaffold.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne sidebar, slots header/footer, orientação da barra fixa e estado de loading bloqueante.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir Sidebar'),
                    value: _showSidebar,
                    onChanged: (value) => setState(() => _showSidebar = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir Header e Footer'),
                    value: _showHeaderFooter,
                    onChanged: (value) =>
                        setState(() => _showHeaderFooter = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('isLoadingPositive (bloqueia cliques)'),
                    value: _isLoadingPositive,
                    onChanged: (value) =>
                        setState(() => _isLoadingPositive = value),
                  ),
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _barStyle == TrFixedBottomBarStyle.row
                            ? 'BottomBar: Row'
                            : 'BottomBar: Column',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() {
                            _barStyle = _barStyle == TrFixedBottomBarStyle.row
                                ? TrFixedBottomBarStyle.column
                                : TrFixedBottomBarStyle.row;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Container(
                    height: 360,
                    decoration: BoxDecoration(
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outline),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: TrScaffold(
                      controller: _scrollController,
                      header: _showHeaderFooter
                          ? Container(
                              padding: EdgeInsets.all(ds.spacing.sm),
                              color: ds.colors.surface,
                              child: Text(
                                'Header do Scaffold',
                                style: ds.typography.titleSmall,
                              ),
                            )
                          : null,
                      sidebar: _showSidebar
                          ? SizedBox(
                              width: 112,
                              child: Padding(
                                padding: EdgeInsets.all(ds.spacing.sm),
                                child: Text(
                                  'Sidebar',
                                  style: ds.typography.labelMedium,
                                ),
                              ),
                            )
                          : null,
                      footer: _showHeaderFooter
                          ? Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: ds.spacing.sm,
                                vertical: ds.spacing.xs,
                              ),
                              color: ds.colors.surfaceVariant,
                              child: Text(
                                'Footer estrutural',
                                style: ds.typography.bodySmall,
                              ),
                            )
                          : null,
                      body: ListView(
                        padding: EdgeInsets.all(ds.spacing.md),
                        children: <Widget>[
                          Text(
                            'Conteúdo principal',
                            style: ds.typography.titleMedium,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            'Cliques positivos: $_positiveCount  •  Negativos: $_negativeCount',
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      fixedBottomBar: TrFixedBottomBar(
                        style: _barStyle,
                        textPositive: 'Salvar',
                        onPressedPositive: () =>
                            setState(() => _positiveCount++),
                        isLoadingPositive: _isLoadingPositive,
                        textNegative: 'Cancelar',
                        onPressedNegative: () =>
                            setState(() => _negativeCount++),
                      ),
                    ),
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
