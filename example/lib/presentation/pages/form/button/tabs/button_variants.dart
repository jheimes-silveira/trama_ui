import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrButton`.
final class ButtonVariants extends ComponentVariantsTab<TrButton> {
  /// Cria uma [ButtonVariants].
  const ButtonVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrButton>> get variants => [
    DocumentationVariant<TrButton>(
      name: 'Primary (TrButtonVariant.primary)',
      description:
          'Alta ênfase visual para a ação principal da tela ou formulário.',
      example: DocumentationExample<TrButton>(
        title: 'Botão Primary',
        description: 'Preenchido com colors.primary e texto onPrimary.',
        componentBuilder: (context) => TrButton(
          label: 'Salvar alterações',
          variant: TrButtonVariant.primary,
          onPressed: () {},
        ),
      ),
    ),
    DocumentationVariant<TrButton>(
      name: 'Secondary (TrButtonVariant.secondary)',
      description: 'Ênfase média para ações complementares que acompanham o CTA principal.',
      example: DocumentationExample<TrButton>(
        title: 'Botão Secondary',
        description: 'Preenchido com secondaryContainer.',
        componentBuilder: (context) => TrButton(
          label: 'Exportar relatório',
          variant: TrButtonVariant.secondary,
          onPressed: () {},
        ),
      ),
    ),
    DocumentationVariant<TrButton>(
      name: 'Destructive (TrButtonVariant.destructive)',
      description: 'Ações críticas ou irreversíveis como exclusão e revogação.',
      example: DocumentationExample<TrButton>(
        title: 'Botão Destructive',
        description: 'Utiliza tokens semânticos de erro.',
        componentBuilder: (context) => TrButton(
          label: 'Excluir conta',
          variant: TrButtonVariant.destructive,
          onPressed: () {},
        ),
      ),
    ),
    DocumentationVariant<TrButton>(
      name: 'Outline (TrButtonVariant.outline)',
      description: 'Fundo transparente com borda visível para ações secundárias ou cancelar.',
      example: DocumentationExample<TrButton>(
        title: 'Botão Outline',
        description: 'Borda sutil herdada do tema.',
        componentBuilder: (context) => TrButton(
          label: 'Cancelar',
          variant: TrButtonVariant.outline,
          onPressed: () {},
        ),
      ),
    ),
    DocumentationVariant<TrButton>(
      name: 'Ghost e Text (TrButtonVariant.ghost / text)',
      description:
          'Baixa ênfase visual para ações auxiliares em barras e cartões.',
      example: DocumentationExample<TrButton>(
        title: 'Botão Ghost',
        description: 'Superfície discreta apenas em hover/pressionado.',
        componentBuilder: (context) => TrButton(
          label: 'Ver detalhes',
          variant: TrButtonVariant.ghost,
          onPressed: () {},
        ),
      ),
    ),
    DocumentationVariant<TrButton>(
      name: 'Somente Ícone (TrButton.icon)',
      description:
          'Construtor compacto com dimensões quadradas mínimas para toolbars.',
      example: DocumentationExample<TrButton>(
        title: 'TrButton.icon',
        description:
            'Botão compacto com semanticsLabel obrigatório na prática.',
        componentBuilder: (context) => TrButton.icon(
          semanticsLabel: 'Configurações',
          variant: TrButtonVariant.outline,
          onPressed: () {},
          child: const Icon(Icons.settings),
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description:
          'Usa backgroundColor, foregroundColor e borderColor da variante.',
    ),
    StateItem(
      name: 'Hover / Pressionado',
      description: 'Aplica hoverBackgroundColor e pressedBackgroundColor via TrTappable.',
    ),
    StateItem(
      name: 'Carregando (isLoading)',
      description: 'Substitui o conteúdo por TrProgress.circular e bloqueia onPressed/onLongPress.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Aplica disabledBackgroundColor, disabledForegroundColor e remove interatividade.',
    ),
  ];
}
