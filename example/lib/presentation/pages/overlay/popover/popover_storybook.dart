import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _popoverBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrPopover] no preview interativo.
enum PopoverPresentationContext {
  userMenu(
    label: 'Menu de usuário',
    caption: 'Resumo do perfil ancorado ao avatar no cabeçalho.',
  ),
  notifications(
    label: 'Notificações',
    caption: 'Painel de novidades ancorado ao sino de notificações.',
  ),
  filters(
    label: 'Filtros',
    caption: 'Popover de filtros rápidos acima de uma listagem.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do gatilho sobre uma superfície neutra.',
  );

  const PopoverPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _PopoverQuickPreset {
  const _PopoverQuickPreset({
    required this.title,
    required this.contentTitle,
    required this.contentBody,
    required this.showAction,
    required this.context,
  });

  final String title;
  final String contentTitle;
  final String contentBody;
  final bool showAction;
  final PopoverPresentationContext context;
}

const _quickPresets = <_PopoverQuickPreset>[
  _PopoverQuickPreset(
    title: 'Perfil',
    contentTitle: 'Ana Souza',
    contentBody: 'ana.souza@empresa.com',
    showAction: true,
    context: PopoverPresentationContext.userMenu,
  ),
  _PopoverQuickPreset(
    title: 'Notificações',
    contentTitle: '3 novas notificações',
    contentBody: 'Pedidos atualizados e mensagens não lidas.',
    showAction: true,
    context: PopoverPresentationContext.notifications,
  ),
  _PopoverQuickPreset(
    title: 'Filtros',
    contentTitle: 'Filtrar resultados',
    contentBody: 'Aplique filtros de status e período.',
    showAction: true,
    context: PopoverPresentationContext.filters,
  ),
  _PopoverQuickPreset(
    title: 'Somente texto',
    contentTitle: 'Sobre o recurso',
    contentBody: 'Popover informativo sem ação de rodapé.',
    showAction: false,
    context: PopoverPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildPopoverAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'contentTitle',
      description: 'Título exibido no topo da superfície do popover.',
      selectedValue: 'Ana Souza',
      builders: _popoverBuildersAll,
    ),
    AttributeModel.string(
      name: 'contentBody',
      description: 'Texto de apoio exibido abaixo do título.',
      selectedValue: 'ana.souza@empresa.com',
      builders: _popoverBuildersAll,
    ),
    AttributeModel(
      name: 'showAction',
      type: 'bool',
      description: 'Exibe um botão de ação no rodapé do popover.',
      selectedValue: VariableOption(value: true),
      builders: _popoverBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrPopover].
class PopoverStorybookPage extends StatefulWidget {
  /// Cria uma [PopoverStorybookPage].
  const PopoverStorybookPage({super.key});

  @override
  Storybook<PopoverStorybookPage> createState() => _PopoverStorybookPageState();
}

class _PopoverStorybookPageState extends Storybook<PopoverStorybookPage>
    with TrStorybookThemeMixin<PopoverStorybookPage> {
  ThemeData? _previewTheme;

  final TrPopoverController _controller = TrPopoverController(
    initialShowing: true,
  );

  final ValueNotifier<PopoverPresentationContext> _presentationContext =
      ValueNotifier<PopoverPresentationContext>(
        PopoverPresentationContext.userMenu,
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
  late final List<AttributeModel> attributes = _buildPopoverAttributes();

  @override
  String get title => 'TrPopover';

  @override
  String get description =>
      'Superfície ancorada via TrPortal com posicionamento flip/shift, '
      'fechamento por toque externo e tecla Escape.';

  @override
  String get nameObjectInDisplay => 'TrPopover';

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

  void _applyQuickPreset(_PopoverQuickPreset preset) {
    _setAttribute('contentTitle', preset.contentTitle);
    _setAttribute('contentBody', preset.contentBody);
    _setAttribute('showAction', preset.showAction);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica conteúdos reais de popover de produto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  String _triggerLabel(PopoverPresentationContext context) {
    return switch (context) {
      PopoverPresentationContext.userMenu => 'Perfil',
      PopoverPresentationContext.notifications => 'Notificações',
      PopoverPresentationContext.filters => 'Filtros',
      PopoverPresentationContext.standalone => 'Abrir popover',
    };
  }

  Widget _buildStage(TrTheme ds, PopoverPresentationContext context) {
    final rawTitle = _knob<String>('contentTitle');
    final title = (rawTitle != null && rawTitle.isNotEmpty) ? rawTitle : '—';
    final rawBody = _knob<String>('contentBody');
    final body = (rawBody != null && rawBody.isNotEmpty) ? rawBody : '';
    final showAction = _knob<bool>('showAction') ?? false;

    return StorybookSurfaceCard(
      child: Center(
        child: TrPopover(
          controller: _controller,
          semanticsLabel: 'Popover de $title',
          popoverBuilder: (context, controller) {
            return SizedBox(
              width: 240,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (body.isNotEmpty) ...<Widget>[
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      body,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (showAction) ...<Widget>[
                    SizedBox(height: ds.spacing.sm),
                    TrButton(
                      label: 'Ação',
                      variant: TrButtonVariant.outline,
                      onPressed: controller.hide,
                    ),
                  ],
                ],
              ),
            );
          },
          builder: (targetContext, controller, _) => TrButton(
            label: _triggerLabel(context),
            onPressed: controller.toggle,
          ),
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<PopoverPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: PopoverPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
