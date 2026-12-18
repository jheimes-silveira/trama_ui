import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _framedBar(BuildContext context, TrFixedBottomBar bar) {
  final ds = TrTheme.of(context);
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: bar,
  );
}

/// Aba Variantes da documentação de `TrFixedBottomBar`.
final class FixedBottomBarVariants
    extends ComponentVariantsTab<TrFixedBottomBar> {
  /// Cria uma [FixedBottomBarVariants].
  const FixedBottomBarVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrFixedBottomBar>> get variants => [
    DocumentationVariant<TrFixedBottomBar>(
      name: 'Linha (TrFixedBottomBarStyle.row)',
      description:
          'Posiciona ação negativa (flex 1), widget central opcional e ação '
          'positiva (flex 2) lado a lado.',
      example: DocumentationExample<TrFixedBottomBar>(
        title: 'Layout horizontal',
        description: 'Compacto para formulários com duas ações curtas.',
        componentBuilder: (_) => TrFixedBottomBar(
          style: TrFixedBottomBarStyle.row,
          textNegative: 'Cancelar',
          onPressedNegative: () {},
          textPositive: 'Salvar',
          onPressedPositive: () {},
        ),
        contextBuilder: _framedBar,
      ),
    ),
    DocumentationVariant<TrFixedBottomBar>(
      name: 'Coluna (TrFixedBottomBarStyle.column)',
      description:
          'Empilha verticalmente texto informativo, widget central, ação '
          'positiva e ação negativa (padrão do componente).',
      example: DocumentationExample<TrFixedBottomBar>(
        title: 'Layout vertical',
        description: 'Prioriza largura total para cada botão.',
        componentBuilder: (_) => TrFixedBottomBar(
          style: TrFixedBottomBarStyle.column,
          textNegative: 'Cancelar',
          onPressedNegative: () {},
          textPositive: 'Salvar alterações',
          onPressedPositive: () {},
        ),
        contextBuilder: _framedBar,
      ),
    ),
    DocumentationVariant<TrFixedBottomBar>(
      name: 'Com Texto Informativo',
      description:
          'Exibe uma legenda centralizada acima dos botões para contexto '
          'adicional antes da confirmação.',
      example: DocumentationExample<TrFixedBottomBar>(
        title: 'Legenda de confirmação',
        description: 'Texto auxiliar acima das ações.',
        componentBuilder: (_) => TrFixedBottomBar(
          style: TrFixedBottomBarStyle.row,
          text: 'Confirme os dados antes de continuar.',
          textNegative: 'Voltar',
          onPressedNegative: () {},
          textPositive: 'Confirmar',
          onPressedPositive: () {},
        ),
        contextBuilder: _framedBar,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Normal',
      description: 'Ambos os botões habilitados e prontos para interação.',
    ),
    StateItem(
      name: 'Loading (isLoadingPositive / isLoadingNegative)',
      description:
          'Exibe spinner no botão correspondente e bloqueia toques enquanto '
          'o carregamento estiver ativo.',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Callback null desabilita visual e funcionalmente o botão sem '
          'afetar a outra ação.',
    ),
  ];
}
