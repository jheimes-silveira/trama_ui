import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _toastBuildersAll = <String>['', 'success', 'warning', 'destructive'];

/// Contextos reais de apresentação do [TrToast] no preview interativo.
enum ToastPresentationContext {
  successSave(
    label: 'Sucesso ao salvar',
    caption: 'Confirmação de que as alterações foram salvas com sucesso.',
  ),
  warningExpiry(
    label: 'Aviso de vencimento',
    caption: 'Alerta de plano próximo do vencimento com ação de renovação.',
  ),
  errorPayment(
    label: 'Erro de pagamento',
    caption: 'Falha crítica de pagamento com botão de fechar.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Notificação isolada sobre o canvas do tema.',
  );

  const ToastPresentationContext({required this.label, required this.caption});

  final String label;
  final String caption;
}

class _ToastQuickPreset {
  const _ToastQuickPreset({
    required this.title,
    required this.constructorName,
    required this.toastTitle,
    required this.description,
    required this.showCloseButton,
    required this.showSuffix,
    required this.context,
  });

  final String title;
  final String constructorName;
  final String toastTitle;
  final String? description;
  final bool showCloseButton;
  final bool showSuffix;
  final ToastPresentationContext context;
}

const _quickPresets = <_ToastQuickPreset>[
  _ToastQuickPreset(
    title: 'Salvo',
    constructorName: 'success',
    toastTitle: 'Alterações salvas',
    description: 'Suas preferências foram atualizadas.',
    showCloseButton: false,
    showSuffix: false,
    context: ToastPresentationContext.successSave,
  ),
  _ToastQuickPreset(
    title: 'Vencimento',
    constructorName: 'warning',
    toastTitle: 'Plano expira em 3 dias',
    description: 'Renove para manter o acesso aos recursos.',
    showCloseButton: true,
    showSuffix: true,
    context: ToastPresentationContext.warningExpiry,
  ),
  _ToastQuickPreset(
    title: 'Pagamento',
    constructorName: 'destructive',
    toastTitle: 'Falha no pagamento',
    description: 'Atualize os dados do cartão e tente novamente.',
    showCloseButton: true,
    showSuffix: true,
    context: ToastPresentationContext.errorPayment,
  ),
  _ToastQuickPreset(
    title: 'Informação',
    constructorName: '',
    toastTitle: 'Nova versão disponível',
    description: null,
    showCloseButton: false,
    showSuffix: false,
    context: ToastPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildToastAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'title',
      description: 'Título principal do toast.',
      selectedValue: 'Alterações salvas',
      builders: _toastBuildersAll,
    ),
    AttributeModel.string(
      name: 'description',
      description: 'Texto de apoio (vazio/nulo = sem descrição).',
      selectedValue: 'Suas preferências foram atualizadas.',
      canBeNull: true,
      builders: _toastBuildersAll,
    ),
    AttributeModel(
      name: 'showCloseButton',
      type: 'bool',
      description: 'Exibe o botão acessível de fechar.',
      selectedValue: VariableOption(value: false),
      builders: _toastBuildersAll,
    ),
    AttributeModel(
      name: 'showSuffix',
      type: 'bool',
      description: 'Exibe uma ação final (botão) antes do fechar.',
      selectedValue: VariableOption(value: false),
      builders: _toastBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrToast].
class ToastStorybookPage extends StatefulWidget {
  /// Cria uma [ToastStorybookPage].
  const ToastStorybookPage({super.key});

  @override
  Storybook<ToastStorybookPage> createState() => _ToastStorybookPageState();
}

class _ToastStorybookPageState extends Storybook<ToastStorybookPage>
    with TrStorybookThemeMixin<ToastStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<ToastPresentationContext> _presentationContext =
      ValueNotifier<ToastPresentationContext>(
        ToastPresentationContext.successSave,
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
  late final List<AttributeModel> attributes = _buildToastAttributes();

  @override
  String get title => 'TrToast';

  @override
  String get description =>
      'Notificação estilizada com TrTheme e anunciada a tecnologias assistivas '
      'via Semantics(liveRegion: true), com quatro variantes semânticas.';

  @override
  String get nameObjectInDisplay => 'TrToast';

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

  void _applyQuickPreset(_ToastQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('title', preset.toastTitle);
    _setAttribute('description', preset.description);
    _setAttribute('showCloseButton', preset.showCloseButton);
    _setAttribute('showSuffix', preset.showSuffix);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica variantes semânticas e ações reais de notificação.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildActiveToast() {
    final rawTitle = _knob<String>('title');
    final title = (rawTitle != null && rawTitle.isNotEmpty) ? rawTitle : '—';
    final rawDescription = _knob<String>('description');
    final description = (rawDescription != null && rawDescription.isNotEmpty)
        ? rawDescription
        : null;
    final showCloseButton = _knob<bool>('showCloseButton') ?? false;
    final showSuffix = _knob<bool>('showSuffix') ?? false;

    final titleWidget = Text(title);
    final descriptionWidget = description != null ? Text(description) : null;
    final suffix = showSuffix
        ? TrButton(
            label: 'Ação',
            variant: TrButtonVariant.ghost,
            onPressed: () {},
          )
        : null;

    return switch (selectedConstructor) {
      'success' => TrToast.success(
        title: titleWidget,
        description: descriptionWidget,
        suffix: suffix,
        showCloseButton: showCloseButton,
        onDismiss: showCloseButton ? () {} : null,
      ),
      'warning' => TrToast.warning(
        title: titleWidget,
        description: descriptionWidget,
        suffix: suffix,
        showCloseButton: showCloseButton,
        onDismiss: showCloseButton ? () {} : null,
      ),
      'destructive' => TrToast.destructive(
        title: titleWidget,
        description: descriptionWidget,
        suffix: suffix,
        showCloseButton: showCloseButton,
        onDismiss: showCloseButton ? () {} : null,
      ),
      _ => TrToast(
        title: titleWidget,
        description: descriptionWidget,
        suffix: suffix,
        showCloseButton: showCloseButton,
        onDismiss: showCloseButton ? () {} : null,
      ),
    };
  }

  Widget _buildStage(TrTheme ds, ToastPresentationContext context) {
    return StorybookSurfaceCard(
      child: Center(child: _buildActiveToast()),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<ToastPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: ToastPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
