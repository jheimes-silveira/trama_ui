import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrLabel`.
final class LabelOverview extends ComponentOverviewTab<TrLabel> {
  /// Cria uma [LabelOverview].
  const LabelOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _LabelPlayground();

  @override
  List<DocumentationDoAndDont<TrLabel>> get usageDoAndDont => [
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.do_,
      title: 'Use TrLabelAxis.vertical para campos de entrada de texto e seletores',
      description:
          'Posicionar o rótulo acima do campo garante leitura linear e '
          'alinhamento consistente em formulários.',
      example: DocumentationExample<TrLabel>(
        title: 'Eixo vertical para campo',
        description: 'Rótulo acima, descrição abaixo do controle.',
        componentBuilder: (context) => const TrLabel(
          axis: TrLabelAxis.vertical,
          label: Text('E-mail corporativo'),
          description: Text('Usado para notificações e faturamento.'),
          child: TrTextField(hint: 'nome@empresa.com'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.do_,
      title: 'Use TrLabelAxis.horizontal para controles compactos como toggles',
      description:
          'Alinha o controle à esquerda do rótulo e da descrição, padrão '
          'usado internamente por TrCheckbox, TrRadio e TrSwitch.',
      example: DocumentationExample<TrLabel>(
        title: 'Eixo horizontal para controle',
        description: 'Controle posicionado ao lado do texto.',
        componentBuilder: (context) => TrLabel(
          axis: TrLabelAxis.horizontal,
          label: const Text('Modo de manutenção'),
          description: const Text('Pausa novos acessos temporariamente.'),
          child: TrSwitch(value: false, onChanged: (_) {}),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.do_,
      title: 'Passe error para ativar automaticamente o estado visual de erro',
      description:
          'Quando error é fornecido (e state não é disabled), TrLabel muda '
          'automaticamente para TrLabelState.error e destaca o rótulo.',
      code: '''
TrLabel(
  label: const Text('CNPJ'),
  error: const Text('Informe um CNPJ válido com 14 dígitos.'),
  child: customInputWidget,
)''',
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.dont_,
      title: 'Não duplique TrLabel ao redor de componentes que já o compõem',
      description:
          'TrTextField, TrCheckbox, TrSwitch e TrAutocomplete já aceitam '
          'label, description e error diretamente.',
      code: '''
// Evite aninhar TrLabel em torno de TrTextField com label:
TrLabel(label: Text('Nome'), child: TrTextField(label: Text('Nome')))''',
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.dont_,
      title: 'Não use TrLabel para títulos de seção sem controle de formulário',
      description:
          'TrLabel existe para associar rótulo, ajuda e erro a um controle '
          'de formulário; para cabeçalhos de página, use Text com typography.',
      code: '''
// Para títulos de seção, use Text(..., style: ds.typography.titleMedium).''',
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.dont_,
      title:
          'Não deixe de sincronizar TrLabelState.disabled com o controle filho',
      description:
          'Se o controle filho estiver desabilitado, informe '
          'state: TrLabelState.disabled para coerência visual.',
      code: '''
TrLabel(
  state: TrLabelState.disabled,
  label: const Text('Código interno'),
  child: customDisabledInput,
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrLabel>> get realExamples => [
    DocumentationExample<TrLabel>(
      title: 'Formulário Customizado — Campo com Erro de Validação',
      description:
          'Envolve um controle customizado exibindo rótulo destacado e erro.',
      componentBuilder: (context) => const TrLabel(
        axis: TrLabelAxis.vertical,
        label: Text('Chave de API'),
        description: Text('Gerada no painel de integrações.'),
        error: Text('A chave informada expirou. Gere uma nova credencial.'),
        child: TrTextField(hint: 'tr_live_...'),
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
    DocumentationExample<TrLabel>(
      title: 'Configuração de Workspace — Layout Horizontal',
      description:
          'Combina TrSwitch com rótulo e descrição explicativa ao lado.',
      componentBuilder: (context) => TrLabel(
        axis: TrLabelAxis.horizontal,
        label: const Text('Aprovação automática de pedidos'),
        description: const Text(
          'Pedidos abaixo de R\$ 500 são aprovados na hora.',
        ),
        child: TrSwitch(value: true, onChanged: (_) {}),
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
    DocumentationExample<TrLabel>(
      title: 'Campo Bloqueado — Estado Desabilitado',
      description: 'Esmaece rótulo e descrição e oculta mensagens de erro enquanto desabilitado.',
      componentBuilder: (context) => const TrLabel(
        state: TrLabelState.disabled,
        label: Text('Identificador do tenant'),
        description: Text('Definido na criação da organização.'),
        child: TrTextField(hint: 'org_92831', enabled: false),
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
  ];
}

class _LabelPlayground extends StatefulWidget {
  const _LabelPlayground();

  @override
  State<_LabelPlayground> createState() => _LabelPlaygroundState();
}

class _LabelPlaygroundState extends State<_LabelPlayground> {
  TrLabelAxis _axis = TrLabelAxis.vertical;
  TrLabelState _state = TrLabelState.normal;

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
            for (final axis in TrLabelAxis.values)
              ChoiceChip(
                label: Text('axis: ${axis.name}'),
                selected: _axis == axis,
                onSelected: (_) => setState(() => _axis = axis),
              ),
            for (final state in TrLabelState.values)
              ChoiceChip(
                label: Text('state: ${state.name}'),
                selected: _state == state,
                onSelected: (_) => setState(() => _state = state),
              ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        SizedBox(
          width: 340,
          child: TrLabel(
            axis: _axis,
            state: _state,
            label: const Text('Nome do projeto'),
            description: const Text('Visível para todos os membros do time.'),
            error: _state == TrLabelState.error
                ? const Text('Informe pelo menos 3 caracteres.')
                : null,
            child: _axis == TrLabelAxis.vertical
                ? TrTextField(
                    hint: 'Ex.: Portal Financeiro',
                    enabled: _state != TrLabelState.disabled,
                  )
                : TrCheckbox(
                    value: true,
                    enabled: _state != TrLabelState.disabled,
                    onChanged: (_) {},
                  ),
          ),
        ),
      ],
    );
  }
}
