import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrButton`.
final class ButtonOverview extends ComponentOverviewTab<TrButton> {
  /// Cria uma [ButtonOverview].
  const ButtonOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _ButtonPlayground();

  @override
  List<DocumentationDoAndDont<TrButton>> get usageDoAndDont => [
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.do_,
      title: 'Use no máximo um botão primary por bloco ou tela',
      description:
          'Reservar TrButtonVariant.primary para a ação principal cria '
          'hierarquia clara e reduz ambiguidade na decisão do usuário.',
      example: DocumentationExample<TrButton>(
        title: 'Ação primária destacada',
        description: 'CTA principal de envio de formulário.',
        componentBuilder: (context) => TrButton(
          label: 'Salvar alterações',
          variant: TrButtonVariant.primary,
          onPressed: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.do_,
      title: 'Ative isLoading durante requisições assíncronas',
      description:
          'Exibe o indicador circular TrProgress e bloqueia cliques '
          'duplicados automaticamente enquanto a operação está em andamento.',
      example: DocumentationExample<TrButton>(
        title: 'Botão em carregamento',
        description: 'Bloqueia onPressed automaticamente durante o envio.',
        componentBuilder: (context) =>
            TrButton(label: 'Processando', isLoading: true, onPressed: () {}),
      ),
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.do_,
      title: 'Use TrButtonVariant.destructive apenas para ações irreversíveis',
      description:
          'Exclusão de conta, cancelamento definitivo ou remoção permanente '
          'devem usar a variante destrutiva combinada com confirmação.',
      example: DocumentationExample<TrButton>(
        title: 'Ação destrutiva clara',
        description: 'Sinaliza risco com tokens semânticos de erro.',
        componentBuilder: (context) => TrButton(
          label: 'Excluir projeto',
          variant: TrButtonVariant.destructive,
          prefix: const Icon(Icons.delete_outline),
          onPressed: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.dont_,
      title: 'Não omita label e child simultaneamente',
      description:
          'O construtor padrão exige ao menos label ou child (assert). '
          'Para botões somente com ícone, use TrButton.icon.',
      code: '''
// Incorreto: dispara assert em debug
TrButton(onPressed: () {})''',
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.dont_,
      title: 'Não use rótulos genéricos como "OK" ou "Clique aqui"',
      description:
          'Prefira verbos claros que descrevam o resultado da ação, como '
          '"Publicar artigo" ou "Exportar CSV".',
      code: '''
// Evite rótulos vagos:
TrButton(label: 'OK', onPressed: _submit)''',
    ),
    DocumentationDoAndDont<TrButton>(
      type: DoAndDontType.dont_,
      title: 'Não empilhe vários botões primary lado a lado',
      description:
          'Combine um primary com secondary, outline ou ghost para manter '
          'foco visual na ação recomendada.',
      code: '''
// Evite competir ênfase entre ações:
Row(
  children: [
    TrButton(label: 'Cancelar', variant: TrButtonVariant.primary, onPressed: _cancel),
    TrButton(label: 'Confirmar', variant: TrButtonVariant.primary, onPressed: _save),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrButton>> get realExamples => [
    DocumentationExample<TrButton>(
      title: 'Rodapé de Formulário — Salvar Alterações',
      description: 'Ação primária acompanhada por ação secundária outline no mesmo bloco.',
      componentBuilder: (context) => TrButton(
        label: 'Salvar alterações',
        variant: TrButtonVariant.primary,
        prefix: const Icon(Icons.check),
        onPressed: () {},
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Wrap(
          spacing: ds.spacing.sm,
          runSpacing: ds.spacing.sm,
          children: [
            TrButton(
              label: 'Cancelar',
              variant: TrButtonVariant.outline,
              onPressed: () {},
            ),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrButton>(
      title: 'Barra de Ferramentas — Ação Compacta com Ícone',
      description:
          'Uso de TrButton.icon para ações frequentes em cabeçalhos de tabela.',
      componentBuilder: (context) => TrButton.icon(
        semanticsLabel: 'Atualizar listagem',
        variant: TrButtonVariant.outline,
        onPressed: () {},
        child: const Icon(Icons.refresh),
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            component,
            SizedBox(width: ds.spacing.xs),
            TrButton(
              label: 'Exportar CSV',
              variant: TrButtonVariant.secondary,
              prefix: const Icon(Icons.download),
              onPressed: () {},
            ),
          ],
        );
      },
    ),
    DocumentationExample<TrButton>(
      title: 'Confirmação Crítica — Remover Registro',
      description:
          'Variante destructive destacada em diálogo de exclusão permanente.',
      componentBuilder: (context) => TrButton(
        label: 'Excluir definitivamente',
        variant: TrButtonVariant.destructive,
        prefix: const Icon(Icons.delete_outline),
        onPressed: () {},
      ),
    ),
  ];
}

class _ButtonPlayground extends StatefulWidget {
  const _ButtonPlayground();

  @override
  State<_ButtonPlayground> createState() => _ButtonPlaygroundState();
}

class _ButtonPlaygroundState extends State<_ButtonPlayground> {
  TrButtonVariant _variant = TrButtonVariant.primary;
  bool _isLoading = false;
  bool _enabled = true;
  bool _withIcon = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            for (final variant in TrButtonVariant.values)
              ChoiceChip(
                label: Text(variant.name),
                selected: _variant == variant,
                onSelected: (_) => setState(() => _variant = variant),
              ),
          ],
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            FilterChip(
              label: const Text('isLoading'),
              selected: _isLoading,
              onSelected: (v) => setState(() => _isLoading = v),
            ),
            FilterChip(
              label: const Text('enabled'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
            FilterChip(
              label: const Text('prefix icon'),
              selected: _withIcon,
              onSelected: (v) => setState(() => _withIcon = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrButton(
          label: 'Confirmar pedido',
          variant: _variant,
          isLoading: _isLoading,
          enabled: _enabled,
          prefix: _withIcon ? const Icon(Icons.check) : null,
          onPressed: () {},
        ),
      ],
    );
  }
}
