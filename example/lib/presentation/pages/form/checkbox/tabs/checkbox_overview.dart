import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrCheckbox`.
final class CheckboxOverview extends ComponentOverviewTab<TrCheckbox> {
  /// Cria uma [CheckboxOverview].
  const CheckboxOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _CheckboxPlayground();

  @override
  List<DocumentationDoAndDont<TrCheckbox>> get usageDoAndDont => [
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.do_,
      title: 'Use rótulos afirmativos e diretos',
      description:
          'Redija o texto de forma positiva ("Receber alertas por e-mail") '
          'para evitar dupla negação ao desmarcar.',
      example: DocumentationExample<TrCheckbox>(
        title: 'Rótulo afirmativo',
        description: 'Fácil de interpretar nos estados marcado e desmarcado.',
        componentBuilder: (context) => TrCheckbox(
          value: true,
          label: const Text('Receber alertas de segurança por e-mail'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.do_,
      title: 'Use description para esclarecer impactos da escolha',
      description:
          'Quando a opção envolve termos legais ou privacidade, adicione '
          'contexto objetivo abaixo do rótulo.',
      example: DocumentationExample<TrCheckbox>(
        title: 'Checkbox com descrição',
        description: 'Explica o efeito prático da marcação.',
        componentBuilder: (context) => TrCheckbox(
          value: false,
          label: const Text('Compartilhar métricas anônimas'),
          description: const Text(
            'Ajuda a melhorar a estabilidade sem coletar dados pessoais.',
          ),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.do_,
      title: 'Use TrCheckboxFormField dentro de Form com validação',
      description:
          'Para aceite obrigatório de termos, TrCheckboxFormField integra '
          'validator, onSaved e autovalidateMode nativamente.',
      code: '''
TrCheckboxFormField(
  label: const Text('Li e aceito os Termos de Uso'),
  validator: (value) => value == true ? null : 'Aceite os termos para continuar.',
)''',
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.dont_,
      title: 'Não use TrCheckbox para escolhas mutuamente exclusivas',
      description:
          'Quando o usuário só pode escolher uma opção dentre várias, use '
          'TrRadio ou TrSelect.',
      code: '''
// Para escolha única (ex.: plano Mensal vs Anual), prefira TrRadio.''',
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.dont_,
      title: 'Não use para ações de ativação imediata sem botão de salvar',
      description:
          'Para alternâncias que aplicam efeito instantâneo (como modo escuro '
          'ou notificações push), prefira TrSwitch.',
      code: '''
// Para efeito instantâneo em configurações, prefira TrSwitch.''',
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.dont_,
      title: 'Não escreva frases negativas no rótulo',
      description:
          'Rótulos como "Não enviar faturas" geram confusão quando a caixa '
          'fica desmarcada.',
      code: '''
// Evite dupla negação:
TrCheckbox(value: false, label: const Text('Não enviar faturas'), onChanged: _onChanged)''',
    ),
  ];

  @override
  List<DocumentationExample<TrCheckbox>> get realExamples => [
    DocumentationExample<TrCheckbox>(
      title: 'Cadastro — Aceite de Termos de Uso',
      description:
          'Checkbox obrigatório com mensagem de erro quando não marcado.',
      componentBuilder: (context) => TrCheckbox(
        value: false,
        label: const Text('Li e concordo com os Termos de Uso'),
        error: const Text('É necessário aceitar os termos para criar a conta.'),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrCheckbox>(
      title: 'Preferências — Notificações de Faturamento',
      description:
          'Opção marcada com descrição explicando a frequência dos envios.',
      componentBuilder: (context) => TrCheckbox(
        value: true,
        label: const Text('Enviar resumo mensal de faturas'),
        description: const Text(
          'Enviado no primeiro dia útil de cada mês para o financeiro.',
        ),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrCheckbox>(
      title: 'Permissões — Política Corporativa Bloqueada',
      description: 'Estado marcado e desabilitado indicando regra imposta pela organização.',
      componentBuilder: (context) => const TrCheckbox(
        value: true,
        enabled: false,
        label: Text('Autenticação em dois fatores (obrigatória)'),
        description: Text('Definida pelo administrador do workspace.'),
      ),
    ),
  ];
}

class _CheckboxPlayground extends StatefulWidget {
  const _CheckboxPlayground();

  @override
  State<_CheckboxPlayground> createState() => _CheckboxPlaygroundState();
}

class _CheckboxPlaygroundState extends State<_CheckboxPlayground> {
  bool _value = true;
  bool _enabled = true;
  bool _showError = false;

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
            FilterChip(
              label: const Text('enabled'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
            FilterChip(
              label: const Text('error'),
              selected: _showError,
              onSelected: (v) => setState(() => _showError = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrCheckbox(
          value: _value,
          enabled: _enabled,
          label: const Text('Receber atualizações do produto'),
          description: const Text('Novidades e notas de versão mensais.'),
          error: _showError
              ? const Text('Selecione esta opção para prosseguir.')
              : null,
          onChanged: (next) => setState(() => _value = next),
        ),
      ],
    );
  }
}
