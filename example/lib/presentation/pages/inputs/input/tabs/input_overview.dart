import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTextField` (Input).
final class InputOverview extends ComponentOverviewTab<TrTextField> {
  /// Cria uma [InputOverview].
  const InputOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _InputPlayground();

  @override
  List<DocumentationDoAndDont<TrTextField>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Use as factories de domínio para CPF, telefone, e-mail e senha',
      description:
          'TrTextField.cpf, .phone, .email, .cpfOrCnpj e .password já aplicam '
          'teclado adequado, máscaras brasileiras e desabilitam autocorreção.',
      example: DocumentationExample<TrTextField>(
        title: 'CPF com máscara automática',
        description: 'Factory dedicada para documento brasileiro.',
        componentBuilder: (_) => TrTextField.cpf(
          label: const Text('CPF do titular'),
          clearable: true,
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Combine label, description e error para guiar o preenchimento',
      description:
          'O TrLabel integrado mantém espaçamento e hierarquia consistentes '
          'entre rótulo, texto auxiliar e mensagem de validação.',
      example: DocumentationExample<TrTextField>(
        title: 'Campo com descrição auxiliar',
        description: 'Orienta o formato esperado antes do envio.',
        componentBuilder: (_) => TrTextField.email(
          label: const Text('E-mail corporativo'),
          hint: 'nome@empresa.com.br',
          description: const Text('Usado para notificações e recuperação.'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.do_,
      title: 'Use clearable em campos de edição frequente',
      description:
          'Ativar clearable: true facilita corrigir valores longos como '
          'endereços, códigos ou e-mails sem apagar caractere por caractere.',
      example: DocumentationExample<TrTextField>(
        title: 'Campo limpável',
        description: 'Exibe botão de limpar quando há conteúdo digitado.',
        componentBuilder: (_) => const TrTextField(
          label: Text('Cupom promocional'),
          initialValue: 'TRAMA2026',
          clearable: true,
        ),
      ),
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não forneça controller e initialValue simultaneamente',
      description:
          'A combinação dispara um assert em tempo de execução. Quando usar '
          'TextEditingController, defina o valor inicial no próprio controller.',
      code: '''
// Incorreto: dispara assert
TrTextField(
  controller: _controller,
  initialValue: 'Valor duplicado',
)

// Correto: inicialize o controller
final _controller = TextEditingController(text: 'Valor inicial');
TrTextField(controller: _controller)''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não substitua label por hint em formulários longos',
      description:
          'O hint desaparece assim que o usuário começa a digitar, fazendo-o '
          'perder a referência do que está sendo preenchido.',
      code: '''
// Evite usar apenas hint sem label em formulários:
const TrTextField(hint: 'Nome completo')

// Prefira sempre informar label:
const TrTextField(
  label: Text('Nome completo'),
  hint: 'Ex.: Marina Silva',
)''',
    ),
    DocumentationDoAndDont<TrTextField>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de chamar dispose em controllers externos',
      description:
          'Quando você passa controller ou focusNode externos, o ciclo de vida '
          'e o dispose são de responsabilidade do chamador.',
      code: '''
@override
void dispose() {
  _emailController.dispose();
  _emailFocusNode.dispose();
  super.dispose();
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrTextField>> get realExamples => [
    DocumentationExample<TrTextField>(
      title: 'Cadastro de Cliente — Documento CPF/CNPJ',
      description:
          'Campo com máscara dinâmica que alterna automaticamente entre CPF e '
          'CNPJ conforme o usuário digita.',
      componentBuilder: (_) => TrTextField.cpfOrCnpj(
        label: const Text('CPF ou CNPJ'),
        description: const Text('Informe apenas números para emissão fiscal.'),
        clearable: true,
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dados fiscais',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrTextField>(
      title: 'Autenticação — Senha com Visibilidade',
      description:
          'Factory TrTextField.password com alternância de exibição e feedback '
          'de validação em erro.',
      componentBuilder: (_) => TrTextField.password(
        label: const Text('Senha de acesso'),
        hint: 'Mínimo de 8 caracteres',
        error: const Text('A senha deve conter ao menos um número.'),
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Acesso à conta',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrTextField>(
      title: 'Contato — Telefone com Prefixo de Ícone',
      description:
          'Máscara de telefone brasileiro combinada com prefixBuilder herdando '
          'a cor do estilo ativo.',
      componentBuilder: (_) => TrTextField.phone(
        label: const Text('WhatsApp para contato'),
        clearable: true,
        prefixBuilder: (context, style) => Padding(
          padding: const EdgeInsets.only(left: 12, right: 6),
          child: Icon(Icons.phone_outlined, size: 16, color: style.iconColor),
        ),
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notificações de entrega',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
  ];
}

class _InputPlayground extends StatefulWidget {
  const _InputPlayground();

  @override
  State<_InputPlayground> createState() => _InputPlaygroundState();
}

class _InputPlaygroundState extends State<_InputPlayground> {
  final TextEditingController _controller = TextEditingController(
    text: 'contato@trama.dev',
  );
  bool _enabled = true;
  bool _readOnly = false;
  bool _clearable = true;
  bool _hasError = false;
  bool _obscureText = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.md,
          runSpacing: ds.spacing.sm,
          children: [
            _SwitchControl(
              label: 'Habilitado',
              value: _enabled,
              onChanged: (v) => setState(() => _enabled = v),
            ),
            _SwitchControl(
              label: 'Somente leitura',
              value: _readOnly,
              onChanged: (v) => setState(() => _readOnly = v),
            ),
            _SwitchControl(
              label: 'Limpável',
              value: _clearable,
              onChanged: (v) => setState(() => _clearable = v),
            ),
            _SwitchControl(
              label: 'Com erro',
              value: _hasError,
              onChanged: (v) => setState(() => _hasError = v),
            ),
            _SwitchControl(
              label: 'Ocultar texto',
              value: _obscureText,
              onChanged: (v) => setState(() => _obscureText = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.lg),
        TrTextField(
          controller: _controller,
          label: const Text('E-mail principal'),
          hint: 'nome@empresa.com.br',
          description: const Text('Usado para login e avisos do sistema.'),
          error: _hasError
              ? const Text('Informe um endereço de e-mail válido.')
              : null,
          enabled: _enabled,
          readOnly: _readOnly,
          clearable: _clearable,
          obscureText: _obscureText,
          showPasswordVisibilityToggle: _obscureText,
        ),
      ],
    );
  }
}

class _SwitchControl extends StatelessWidget {
  const _SwitchControl({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: ds.typography.labelMedium.copyWith(color: ds.colors.onSurface),
        ),
        SizedBox(width: ds.spacing.xs),
        TrSwitch(value: value, onChanged: onChanged),
      ],
    );
  }
}
