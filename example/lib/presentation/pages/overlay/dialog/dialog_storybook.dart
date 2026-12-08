import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _dialogBuildersAll = <String>['', 'horizontal', 'vertical', 'adaptive', 'raw'];

/// Contextos reais de apresentação do [TrDialog] no preview interativo.
enum DialogPresentationContext {
  confirmDelete(
    label: 'Confirmação',
    caption: 'Diálogo de confirmação destrutiva com ações horizontal/vertical.',
  ),
  formModal(
    label: 'Formulário',
    caption: 'Modal com título, corpo descritivo e ação principal.',
  ),
  infoModal(
    label: 'Informação',
    caption: 'Aviso informativo com ação única de confirmação.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Superfície do diálogo isolada sobre o canvas do tema.',
  );

  const DialogPresentationContext({required this.label, required this.caption});

  final String label;
  final String caption;
}

class _DialogQuickPreset {
  const _DialogQuickPreset({
    required this.title,
    required this.constructorName,
    required this.dialogTitle,
    required this.body,
    required this.primaryActionLabel,
    required this.showSecondary,
    required this.context,
  });

  final String title;
  final String constructorName;
  final String dialogTitle;
  final String body;
  final String primaryActionLabel;
  final bool showSecondary;
  final DialogPresentationContext context;
}

const _quickPresets = <_DialogQuickPreset>[
  _DialogQuickPreset(
    title: 'Confirmar exclusão',
    constructorName: 'horizontal',
    dialogTitle: 'Excluir item?',
    body: 'Esta ação não pode ser desfeita.',
    primaryActionLabel: 'Excluir',
    showSecondary: true,
    context: DialogPresentationContext.confirmDelete,
  ),
  _DialogQuickPreset(
    title: 'Formulário (vertical)',
    constructorName: 'vertical',
    dialogTitle: 'Novo endereço',
    body: 'Preencha os dados de entrega para continuar.',
    primaryActionLabel: 'Salvar',
    showSecondary: true,
    context: DialogPresentationContext.formModal,
  ),
  _DialogQuickPreset(
    title: 'Adaptativo',
    constructorName: 'adaptive',
    dialogTitle: 'Atualizar aplicativo',
    body: 'Uma nova versão está disponível com melhorias.',
    primaryActionLabel: 'Atualizar',
    showSecondary: true,
    context: DialogPresentationContext.formModal,
  ),
  _DialogQuickPreset(
    title: 'Aviso simples',
    constructorName: '',
    dialogTitle: 'Tudo pronto',
    body: 'Sua conta foi verificada com sucesso.',
    primaryActionLabel: 'Entendi',
    showSecondary: false,
    context: DialogPresentationContext.infoModal,
  ),
  _DialogQuickPreset(
    title: 'Conteúdo livre',
    constructorName: 'raw',
    dialogTitle: '',
    body: 'Processando envio de arquivos...',
    primaryActionLabel: '',
    showSecondary: false,
    context: DialogPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildDialogAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'dialogTitle',
      description: 'Título exibido no topo do diálogo.',
      selectedValue: 'Excluir item?',
      canBeNull: true,
      builders: _dialogBuildersAll,
    ),
    AttributeModel.string(
      name: 'body',
      description: 'Corpo textual exibido abaixo do título.',
      selectedValue: 'Esta ação não pode ser desfeita.',
      canBeNull: true,
      builders: _dialogBuildersAll,
    ),
    AttributeModel.string(
      name: 'primaryActionLabel',
      description: 'Rótulo da ação principal.',
      selectedValue: 'Excluir',
      builders: _dialogBuildersAll,
    ),
    AttributeModel(
      name: 'showSecondary',
      type: 'bool',
      description: 'Exibe uma ação secundária de cancelamento.',
      selectedValue: VariableOption(value: true),
      builders: _dialogBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrDialog].
class DialogStorybookPage extends StatefulWidget {
  /// Cria uma [DialogStorybookPage].
  const DialogStorybookPage({super.key});

  @override
  Storybook<DialogStorybookPage> createState() => _DialogStorybookPageState();
}

class _DialogStorybookPageState extends Storybook<DialogStorybookPage>
    with TrStorybookThemeMixin<DialogStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<DialogPresentationContext> _presentationContext =
      ValueNotifier<DialogPresentationContext>(
        DialogPresentationContext.confirmDelete,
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
  late final List<AttributeModel> attributes = _buildDialogAttributes();

  @override
  String get title => 'TrDialog';

  @override
  String get description =>
      'Contêiner modal com scrim, foco confinado e layouts de ações horizontal, '
      'vertical e adaptativo, além do construtor raw para conteúdo livre.';

  @override
  String get nameObjectInDisplay => 'TrDialog';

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

  void _applyQuickPreset(_DialogQuickPreset preset) {
    selectedConstructor = preset.constructorName;
    _setAttribute('dialogTitle', preset.dialogTitle);
    _setAttribute('body', preset.body);
    _setAttribute('primaryActionLabel', preset.primaryActionLabel);
    _setAttribute('showSecondary', preset.showSecondary);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica construtores, textos e ações reais de produto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildActiveDialog(TrTheme ds) {
    final rawTitle = _knob<String>('dialogTitle');
    final dialogTitle = (rawTitle != null && rawTitle.isNotEmpty)
        ? rawTitle
        : null;
    final rawBody = _knob<String>('body');
    final body = (rawBody != null && rawBody.isNotEmpty) ? rawBody : null;
    final rawPrimary = _knob<String>('primaryActionLabel');
    final primaryLabel = (rawPrimary != null && rawPrimary.isNotEmpty)
        ? rawPrimary
        : 'Confirmar';
    final showSecondary = _knob<bool>('showSecondary') ?? false;

    if (selectedConstructor == 'raw') {
      return TrDialog.raw(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const TrProgress.circular(size: 24),
            SizedBox(width: ds.spacing.md),
            Flexible(
              child: Text(body ?? 'Processando...'),
            ),
          ],
        ),
      );
    }

    final actions = <Widget>[
      if (showSecondary)
        TrButton(
          label: 'Cancelar',
          variant: TrButtonVariant.outline,
          onPressed: () {},
        ),
      TrButton(label: primaryLabel, onPressed: () {}),
    ];

    final titleWidget = dialogTitle != null ? Text(dialogTitle) : null;
    final bodyWidget = body != null ? Text(body) : null;

    return switch (selectedConstructor) {
      'horizontal' => TrDialog.horizontal(
        title: titleWidget,
        body: bodyWidget,
        actions: actions,
      ),
      'vertical' => TrDialog.vertical(
        title: titleWidget,
        body: bodyWidget,
        actions: actions,
      ),
      'adaptive' => TrDialog.adaptive(
        title: titleWidget,
        body: bodyWidget,
        actions: actions,
      ),
      _ => TrDialog(title: titleWidget, body: bodyWidget, actions: actions),
    };
  }

  Widget _buildStage(TrTheme ds, DialogPresentationContext context) {
    return StorybookSurfaceCard(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
        child: _buildActiveDialog(ds),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<DialogPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: DialogPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
