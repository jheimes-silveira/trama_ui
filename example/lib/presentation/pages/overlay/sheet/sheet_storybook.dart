import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _sheetBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSheet] no preview interativo.
enum SheetPresentationContext {
  bottomActions(
    label: 'Ações (rodapé)',
    caption: 'Painel inferior com ações primárias de um fluxo.',
  ),
  sideFilters(
    label: 'Filtros (lateral)',
    caption: 'Painel lateral com filtros aplicáveis a uma listagem.',
  ),
  topNotification(
    label: 'Aviso (topo)',
    caption: 'Faixa superior com mensagem de sistema e ação de fechar.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Superfície do sheet isolada para inspeção do estilo.',
  );

  const SheetPresentationContext({required this.label, required this.caption});

  final String label;
  final String caption;
}

class _SheetQuickPreset {
  const _SheetQuickPreset({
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
  final SheetPresentationContext context;
}

const _quickPresets = <_SheetQuickPreset>[
  _SheetQuickPreset(
    title: 'Rodapé',
    side: TrSheetSide.bottom,
    showDragHandle: true,
    draggable: true,
    context: SheetPresentationContext.bottomActions,
  ),
  _SheetQuickPreset(
    title: 'Lateral',
    side: TrSheetSide.right,
    showDragHandle: false,
    draggable: true,
    context: SheetPresentationContext.sideFilters,
  ),
  _SheetQuickPreset(
    title: 'Topo',
    side: TrSheetSide.top,
    showDragHandle: true,
    draggable: false,
    context: SheetPresentationContext.topNotification,
  ),
  _SheetQuickPreset(
    title: 'Sem alça',
    side: TrSheetSide.bottom,
    showDragHandle: false,
    draggable: false,
    context: SheetPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSheetAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'side',
      description: 'Borda da viewport onde o sheet é ancorado.',
      selectedValue: TrSheetSide.bottom,
      values: TrSheetSide.values,
      builders: _sheetBuildersAll,
    ),
    AttributeModel(
      name: 'showDragHandle',
      type: 'bool',
      description: 'Exibe a alça centralizada de arraste.',
      selectedValue: VariableOption(value: true),
      builders: _sheetBuildersAll,
    ),
    AttributeModel(
      name: 'draggable',
      type: 'bool',
      description: 'Permite dispensar o sheet por gesto de arraste.',
      selectedValue: VariableOption(value: true),
      builders: _sheetBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSheet].
class SheetStorybookPage extends StatefulWidget {
  /// Cria uma [SheetStorybookPage].
  const SheetStorybookPage({super.key});

  @override
  Storybook<SheetStorybookPage> createState() => _SheetStorybookPageState();
}

class _SheetStorybookPageState extends Storybook<SheetStorybookPage>
    with TrStorybookThemeMixin<SheetStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SheetPresentationContext> _presentationContext =
      ValueNotifier<SheetPresentationContext>(
        SheetPresentationContext.bottomActions,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildSheetAttributes();

  @override
  String get title => 'TrSheet';

  @override
  String get description =>
      'Sheet modal ancorado em qualquer borda da viewport, com gesto de arraste, '
      'foco confinado e estilização via TrTheme.';

  @override
  String get nameObjectInDisplay => 'TrSheet';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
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

  void _applyQuickPreset(_SheetQuickPreset preset) {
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
          'Confirmar ação',
          style: ds.typography.titleMedium.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Ancorado na borda ${side.name}. Arraste para dispensar.',
          style: ds.typography.bodyMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: ds.spacing.sm,
          runSpacing: ds.spacing.xs,
          children: <Widget>[
            TrButton(
              label: 'Cancelar',
              variant: TrButtonVariant.outline,
              onPressed: () {},
            ),
            TrButton(label: 'Confirmar', onPressed: () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, SheetPresentationContext context) {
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
        child: TrSheet(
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
    return StorybookPreviewScaffold<SheetPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SheetPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
