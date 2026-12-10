import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _timelineBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTimeline] no preview.
enum TimelinePresentationContext {
  documentFlow(
    label: 'Documentos',
    caption: 'Ciclo de vida de um documento fiscal.',
  ),
  orderTracking(
    label: 'Pedido',
    caption: 'Acompanhamento de um pedido do pagamento à entrega.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Eventos com destaque de cor para inspeção.',
  );

  const TimelinePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TimelineQuickPreset {
  const _TimelineQuickPreset({
    required this.title,
    required this.showDetails,
    required this.context,
  });

  final String title;
  final bool showDetails;
  final TimelinePresentationContext context;
}

const _quickPresets = <_TimelineQuickPreset>[
  _TimelineQuickPreset(
    title: 'Documento',
    showDetails: true,
    context: TimelinePresentationContext.documentFlow,
  ),
  _TimelineQuickPreset(
    title: 'Pedido',
    showDetails: true,
    context: TimelinePresentationContext.orderTracking,
  ),
  _TimelineQuickPreset(
    title: 'Sem detalhes',
    showDetails: false,
    context: TimelinePresentationContext.standalone,
  ),
];

List<AttributeModel> _buildTimelineAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showDetails',
      type: 'bool',
      description: 'Exibe as linhas de detalhe de cada evento.',
      selectedValue: VariableOption(value: true),
      builders: _timelineBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTimeline].
class TimelineStorybookPage extends StatefulWidget {
  /// Cria uma [TimelineStorybookPage].
  const TimelineStorybookPage({super.key});

  @override
  Storybook<TimelineStorybookPage> createState() =>
      _TimelineStorybookPageState();
}

class _TimelineStorybookPageState extends Storybook<TimelineStorybookPage>
    with TrStorybookThemeMixin<TimelineStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<TimelinePresentationContext> _presentationContext =
      ValueNotifier<TimelinePresentationContext>(
        TimelinePresentationContext.documentFlow,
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
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildTimelineAttributes();

  @override
  String get title => 'TrTimeline';

  @override
  String get description =>
      'Linha do tempo conectada com indicador por evento e conteúdo em card. '
      'Alterne contextos e a exibição de detalhes.';

  @override
  String get nameObjectInDisplay => 'TrTimeline';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_TimelineQuickPreset preset) {
    _setAttribute('showDetails', preset.showDetails);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica fluxos reais e a exibição de detalhes.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<TrTimelineItem> _items(
    TrTheme ds,
    TimelinePresentationContext context,
    bool showDetails,
  ) {
    List<TrTimelineItem> base;
    if (context == TimelinePresentationContext.orderTracking) {
      base = <TrTimelineItem>[
        const TrTimelineItem(
          title: 'Pedido criado',
          timestamp: '09:00',
          details: <String>[],
        ),
        const TrTimelineItem(
          title: 'Pagamento confirmado',
          timestamp: '09:30',
          details: <String>[],
        ),
        const TrTimelineItem(
          title: 'Em separação',
          timestamp: '10:00',
          details: <String>[],
        ),
        const TrTimelineItem(
          title: 'Enviado',
          timestamp: '14:00',
          details: <String>[],
        ),
      ];
    } else if (context == TimelinePresentationContext.standalone) {
      base = <TrTimelineItem>[
        TrTimelineItem(
          title: 'Sucesso',
          timestamp: '10:00',
          details: const <String>[],
          accentColor: ds.colors.success,
        ),
        TrTimelineItem(
          title: 'Atenção',
          timestamp: '10:15',
          details: const <String>[],
          accentColor: ds.colors.warning,
        ),
        TrTimelineItem(
          title: 'Erro',
          timestamp: '10:30',
          details: const <String>[],
          accentColor: ds.colors.error,
        ),
      ];
    } else {
      base = const <TrTimelineItem>[
        TrTimelineItem(
          title: 'Documento recebido',
          timestamp: '14:32',
          subtitle: 'Nota Fiscal #12345',
          details: <String>['Emitente: Empresa ABC', 'Valor: R\$ 5.230,00'],
        ),
        TrTimelineItem(
          title: 'Análise concluída',
          timestamp: '15:45',
          subtitle: 'OCR processado',
          details: <String>['Confiança: 98%'],
        ),
        TrTimelineItem(
          title: 'Aprovação pendente',
          timestamp: '17:00',
          subtitle: 'Aguardando confirmação',
          details: <String>['Revisor: Maria Santos', 'Prazo: 24h'],
        ),
      ];
    }
    if (showDetails) return base;
    return base
        .map(
          (item) => TrTimelineItem(
            title: item.title,
            timestamp: item.timestamp,
            subtitle: item.subtitle,
            details: const <String>[],
            accentColor: item.accentColor,
          ),
        )
        .toList();
  }

  Widget _buildStage(TrTheme ds, TimelinePresentationContext context) {
    final showDetails = _knob<bool>('showDetails') ?? true;
    return StorybookSurfaceCard(
      child: TrTimeline(items: _items(ds, context, showDetails)),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TimelinePresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TimelinePresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
