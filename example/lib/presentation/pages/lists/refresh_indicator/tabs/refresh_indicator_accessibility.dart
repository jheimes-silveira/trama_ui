import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrRefreshIndicator`.
final class RefreshIndicatorAccessibility
    extends ComponentAccessibilityTab<TrRefreshIndicator> {
  /// Cria uma [RefreshIndicatorAccessibility].
  const RefreshIndicatorAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.11',
      title: 'Contraste Não Textual',
      description:
          'Estiliza o indicador com ds.colors.primary sobre ds.colors.surface '
          'e strokeWidth: 2, mantendo contraste claro em tema claro e escuro.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.3',
      title: 'Mensagens de Status',
      description:
          'Delega ao RefreshIndicator nativo do Flutter, que expõe rótulos '
          'semânticos padrão durante o estado de carregamento.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrRefreshIndicator>>
  get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.do_,
      title: 'Ofereça também um botão de atualizar em desktop/web ou teclado',
      description:
          'O gesto de arrastar para baixo depende de toque ou trackpad. '
          'Disponibilizar uma ação explícita na barra garante acesso via '
          'teclado e leitores de tela.',
      code: '''
// Complemente o pull-to-refresh com um botão acessível na toolbar:
IconButton(
  tooltip: 'Atualizar lista',
  onPressed: controller.refresh,
  icon: const TrIcon(TrIcons.refresh),
)''',
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.do_,
      title: 'Use AlwaysScrollableScrollPhysics para evitar gestos bloqueados',
      description:
          'Evita que usuários em telas com poucos itens tentem atualizar '
          'sem receber resposta visual.',
      example: DocumentationExample<TrRefreshIndicator>(
        title: 'Lista acessível com atualização garantida',
        description: 'Sempre responde ao gesto de puxar.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrRefreshIndicator(
            onRefresh: () async =>
                Future<void>.delayed(const Duration(milliseconds: 400)),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(ds.spacing.sm),
              children: [
                TrCard(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  child: Text(
                    'Nenhum novo alerta no momento',
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        contextBuilder: (context, component) =>
            SizedBox(height: 110, child: component),
      ),
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.dont_,
      title:
          'Não dependa exclusivamente do gesto para atualizar dados críticos',
      description:
          'Usuários com limitações motoras ou navegação por teclado podem '
          'não conseguir executar o gesto de pull-to-refresh.',
      code: '''
// Sempre combine com atualização automática ou botão explícito.''',
    ),
    DocumentationDoAndDont<TrRefreshIndicator>(
      type: DoAndDontType.dont_,
      title: 'Não oculte o indicador atrás de AppBars sem ajustar edgeOffset',
      description:
          'Se o spinner ficar coberto, o usuário perde o feedback visual '
          'de que a atualização está em andamento.',
      code: '''
// Ajuste edgeOffset para a altura do cabeçalho flutuante:
TrRefreshIndicator(edgeOffset: 56, onRefresh: reload, child: list)''',
    ),
  ];
}
