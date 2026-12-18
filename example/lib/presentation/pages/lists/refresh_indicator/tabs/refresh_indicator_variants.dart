import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _variantScrollList(BuildContext context, String label) {
  final ds = TrTheme.of(context);
  return ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: EdgeInsets.all(ds.spacing.sm),
    children: [
      TrCard(
        padding: EdgeInsets.all(ds.spacing.sm),
        child: Text(
          label,
          style: ds.typography.bodyMedium.copyWith(color: ds.colors.onSurface),
        ),
      ),
    ],
  );
}

/// Aba Variantes da documentação de `TrRefreshIndicator`.
final class RefreshIndicatorVariants
    extends ComponentVariantsTab<TrRefreshIndicator> {
  /// Cria uma [RefreshIndicatorVariants].
  const RefreshIndicatorVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrRefreshIndicator>> get variants => [
    DocumentationVariant<TrRefreshIndicator>(
      name: 'Borda superior (onEdge — padrão)',
      description:
          'Ativa o gesto apenas quando a lista já está no topo (scroll offset '
          '0), evitando disparos acidentais durante a rolagem.',
      example: DocumentationExample<TrRefreshIndicator>(
        title: 'RefreshIndicatorTriggerMode.onEdge',
        description:
            'Configuração padrão com displacement: 40 e edgeOffset: 0.',
        componentBuilder: (context) => TrRefreshIndicator(
          triggerMode: RefreshIndicatorTriggerMode.onEdge,
          onRefresh: () async =>
              Future<void>.delayed(const Duration(milliseconds: 500)),
          child: _variantScrollList(context, 'Puxe no topo para atualizar'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(height: 120, child: component),
      ),
    ),
    DocumentationVariant<TrRefreshIndicator>(
      name: 'Qualquer posição (anywhere)',
      description:
          'Permite iniciar o gesto de atualização mesmo quando o usuário não '
          'partiu do topo absoluto da lista.',
      example: DocumentationExample<TrRefreshIndicator>(
        title: 'RefreshIndicatorTriggerMode.anywhere',
        description:
            'Útil em feeds curtos ou listas com atualização frequente.',
        componentBuilder: (context) => TrRefreshIndicator(
          triggerMode: RefreshIndicatorTriggerMode.anywhere,
          onRefresh: () async =>
              Future<void>.delayed(const Duration(milliseconds: 500)),
          child: _variantScrollList(
            context,
            'Puxe de qualquer posição para atualizar',
          ),
        ),
        contextBuilder: (context, component) =>
            SizedBox(height: 120, child: component),
      ),
    ),
    DocumentationVariant<TrRefreshIndicator>(
      name: 'Com deslocamento customizado (displacement e edgeOffset)',
      description:
          'Controla o ponto de partida e a distância percorrida pelo spinner '
          'para respeitar headers sobrepostos.',
      example: DocumentationExample<TrRefreshIndicator>(
        title: 'edgeOffset: 16, displacement: 28',
        description: 'Indicador posicionado abaixo de cabeçalhos fixos.',
        componentBuilder: (context) => TrRefreshIndicator(
          edgeOffset: 16,
          displacement: 28,
          onRefresh: () async =>
              Future<void>.delayed(const Duration(milliseconds: 500)),
          child: _variantScrollList(
            context,
            'Indicador com deslocamento superior ajustado',
          ),
        ),
        contextBuilder: (context, component) =>
            SizedBox(height: 120, child: component),
      ),
    ),
  ];
}
