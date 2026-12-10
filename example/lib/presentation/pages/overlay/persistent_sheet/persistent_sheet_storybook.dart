import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _persistentSheetBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrPersistentSheet] no preview.
enum PersistentSheetPresentationContext {
  cartSummary(
    label: 'Resumo (rodapé)',
    caption: 'Painel inferior persistente com o resumo do carrinho.',
  ),
  inspector(
    label: 'Inspetor (lateral)',
    caption: 'Painel lateral não modal com detalhes do item selecionado.',
  ),
  notification(
    label: 'Aviso (topo)',
    caption: 'Faixa superior persistente com mensagem de sistema.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Superfície da folha isolada para inspeção do estilo.',
  );

  const PersistentSheetPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _PersistentSheetQuickPreset {
  const _PersistentSheetQuickPreset({
    required this.title,
    required this.side,
    required this.showDragHandle,
    required this.draggable,
    required this.context,
  });

  final String title;
  final TrSheetSide side;
  final bool showDragHandle;
  final bool draggable;
  final PersistentSheetPresentationContext context;
}

const _quickPresets = <_PersistentSheetQuickPreset>[
  _PersistentSheetQuickPreset(
    title: 'Rodapé',
    side: TrSheetSide.bottom,
    showDragHandle: true,
    draggable: true,
    context: PersistentSheetPresentationContext.cartSummary,
  ),
  _PersistentSheetQuickPreset(
    title: 'Lateral',
    side: TrSheetSide.right,
    showDragHandle: false,
    draggable: true,
    context: PersistentSheetPresentationContext.inspector,
  ),
  _PersistentSheetQuickPreset(
    title: 'Topo',
    side: TrSheetSide.top,
    showDragHandle: true,
    draggable: false,
    context: PersistentSheetPresentationContext.notification,
  ),
  _PersistentSheetQuickPreset(
    title: 'Sem alça',
    side: TrSheetSide.bottom,
    showDragHandle: false,
    draggable: false,
    context: PersistentSheetPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildPersistentSheetAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'side',
      description: 'Borda onde a folha persistente é ancorada.',
      selectedValue: TrSheetSide.bottom,
      values: TrSheetSide.values,
      builders: _persistentSheetBuildersAll,
    ),
    AttributeModel(
      name: 'showDragHandle',
      type: 'bool',
      description: 'Exibe a alça centralizada de arraste.',
      selectedValue: VariableOption(value: true),
      builders: _persistentSheetBuildersAll,
    ),
    AttributeModel(
      name: 'draggable',
      type: 'bool',
      description: 'Permite dispensar a folha por gesto de arraste.',
      selectedValue: VariableOption(value: true),
      builders: _persistentSheetBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrPersistentSheet].
class PersistentSheetStorybookPage extends StatefulWidget {
  /// Cria uma [PersistentSheetStorybookPage].
  const PersistentSheetStorybookPage({super.key});

  @override
  Storybook<PersistentSheetStorybookPage> createState() =>
      _PersistentSheetStorybookPageState();
}

class _PersistentSheetStorybookPageState
    extends Storybook<PersistentSheetStorybookPage>
    with TrStorybookThemeMixin<PersistentSheetStorybookPage> {
  ThemeData? _previewTheme;

  final TrPersistentSheetController _controller = TrPersistentSheetController(
    initialOpen: true,
  );

  final ValueNotifier<PersistentSheetPresentationContext> _presentationContext =
      ValueNotifier<PersistentSheetPresentationContext>(
        PersistentSheetPresentationContext.cartSummary,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes =
      _buildPersistentSheetAttributes();

  @override
  String get title => 'TrPersistentSheet';

  @override
  String get description =>
      'Folha não modal integrada ao Scaffold/Overlay que permite interação '
      'simultânea com o conteúdo subjacente, com fechamento idempotente.';

  @override
  String get nameObjectInDisplay => 'TrPersistentSheet';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_PersistentSheetQuickPreset preset) {
    _setAttribute('side', preset.side);
    _setAttribute('showDragHandle', preset.showDragHandle);
    _setAttribute('draggable', preset.draggable);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica bordas de ancoragem, alça e gesto de arraste.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildContent(TrTheme ds, TrSheetSide side) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          'Resumo do carrinho',
          style: ds.typography.titleMedium.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Painel não modal ancorado na borda ${side.name}.',
          style: ds.typography.bodyMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                '3 itens • R\$ 189,00',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
            TrButton(label: 'Finalizar', onPressed: () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, PersistentSheetPresentationContext context) {
    final side = _knob<TrSheetSide>('side') ?? TrSheetSide.bottom;
    final showDragHandle = _knob<bool>('showDragHandle') ?? true;
    final draggable = _knob<bool>('draggable') ?? true;

    return SizedBox(
      height: 320,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.md,
          border: Border.all(color: ds.colors.outlineVariant),
        ),
        child: TrPersistentSheet(
          controller: _controller,
          side: side,
          showDragHandle: showDragHandle,
          draggable: draggable,
          constraints: const BoxConstraints(maxWidth: 320),
          child: _buildContent(ds, side),
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<PersistentSheetPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: PersistentSheetPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
