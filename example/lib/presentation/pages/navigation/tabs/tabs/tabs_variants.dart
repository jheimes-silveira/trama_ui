import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _panel(BuildContext context, String text) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.sm,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Text(
      text,
      style: ds.typography.bodySmall.copyWith(color: ds.colors.onSurface),
    ),
  );
}

/// Aba Variantes da documentação de `TrTabs`.
final class TabsVariants extends ComponentVariantsTab<TrTabs> {
  /// Cria uma [TabsVariants].
  const TabsVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTabs>> get variants => [
    DocumentationVariant<TrTabs>(
      name: 'Padrão (TrTabsStyle.inherit)',
      description:
          'Barra segmentada com fundo surfaceVariant e indicador animado em '
          'surface.',
      example: DocumentationExample<TrTabs>(
        title: 'Abas padrão',
        description: 'Três abas com transição suave.',
        componentBuilder: (context) => TrTabs(
          children: [
            TrTabEntry(
              label: const Text('Resumo'),
              child: _panel(context, 'Visão consolidada.'),
            ),
            TrTabEntry(
              label: const Text('Detalhes'),
              child: _panel(context, 'Campos detalhados.'),
            ),
            TrTabEntry(
              label: const Text('Logs'),
              child: _panel(context, 'Registro de atividades.'),
            ),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationVariant<TrTabs>(
      name: 'Estilo Customizado (TrTabsStyle)',
      description:
          'Sobrescreve cores do indicador, rótulo selecionado e borderRadius '
          'via TrTabsStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrTabs>(
        title: 'Indicador primário em pílula',
        description: 'Usa indicatorColor primary e borderRadius.full.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrTabs(
            style: TrTabsStyle.inherit(ds).copyWith(
              indicatorColor: ds.colors.primary,
              selectedLabelStyle: ds.typography.labelMedium.copyWith(
                color: ds.colors.onPrimary,
                fontWeight: FontWeight.w600,
              ),
              borderRadius: ds.borderRadius.full,
              indicatorBorderRadius: ds.borderRadius.full,
            ),
            children: [
              TrTabEntry(
                label: const Text('Mensal'),
                child: _panel(context, 'Plano com cobrança mensal.'),
              ),
              TrTabEntry(
                label: const Text('Anual'),
                child: _panel(context, 'Plano anual com 20% de desconto.'),
              ),
            ],
          );
        },
        contextBuilder: (_, component) => component,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Selecionada',
      description: 'Exibe fundo indicatorColor com selectedLabelStyle (onSurface, w600).',
    ),
    StateItem(
      name: 'Não selecionada',
      description: 'Fundo transparente com unselectedLabelStyle.',
    ),
    StateItem(
      name: 'Desabilitada (enabled: false)',
      description:
          'Usa disabledLabelStyle e é pulada tanto por clique quanto por '
          'teclado.',
    ),
  ];
}
