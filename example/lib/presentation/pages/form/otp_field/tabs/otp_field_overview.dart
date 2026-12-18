import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrOtpField`.
final class OtpFieldOverview extends ComponentOverviewTab<TrOtpField> {
  /// Cria uma [OtpFieldOverview].
  const OtpFieldOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _OtpFieldPlayground();

  @override
  List<DocumentationDoAndDont<TrOtpField>> get usageDoAndDont => [
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.do_,
      title: 'Use onCompleted para validar automaticamente quando o último dígito é digitado',
      description:
          'Dispara uma única vez ao preencher todos os espaços, reduzindo '
          'atrito em fluxos de autenticação 2FA e verificação por SMS.',
      example: DocumentationExample<TrOtpField>(
        title: 'Código 2FA de 6 dígitos',
        description:
            'Avança foco automaticamente e suporta colar código completo.',
        componentBuilder: (context) => const TrOtpField(
          length: 6,
          label: Text('Código de verificação'),
          description: Text('Enviado por SMS para (11) 9****-4821.'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.do_,
      title: 'Ative obscureText: true para PINs transacionais sensíveis',
      description:
          'Oculta os dígitos digitados em confirmações bancárias ou '
          'autorizações em locais públicos.',
      example: DocumentationExample<TrOtpField>(
        title: 'PIN bancário de 4 dígitos',
        description: 'Mascara os caracteres enquanto preserva a navegação.',
        componentBuilder: (context) => const TrOtpField(
          length: 4,
          obscureText: true,
          initialValue: '1234',
          label: Text('PIN de segurança'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.do_,
      title: 'Desative numericOnly quando o código contiver letras',
      description:
          'Para códigos alfanuméricos de convite ou voucher, passe '
          'numericOnly: false para aceitar letras e números.',
      code: '''
TrOtpField(
  length: 6,
  numericOnly: false,
  label: const Text('Código de convite'),
)''',
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.dont_,
      title: 'Não passe length <= 0',
      description:
          'TrOtpField exige length > 0 (assert). Valores comuns são 4, 6 ou 8 '
          'dígitos.',
      code: '''
// Incorreto: dispara assert em debug
const TrOtpField(length: 0)''',
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.dont_,
      title: 'Não use TrOtpField para senhas longas ou chaves de API',
      description:
          'Acima de 8 caracteres, espaços segmentados dificultam a leitura '
          'e edição; prefira TrTextField.',
      code: '''
// Para senhas ou tokens extensos, use TrTextField(obscureText: true).''',
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.dont_,
      title: 'Não omita feedback de erro quando o código expirar ou falhar',
      description:
          'Passe uma mensagem clara em error orientando o usuário a digitar '
          'novamente ou solicitar um novo código.',
      code: '''
TrOtpField(
  error: const Text('Código inválido ou expirado. Solicite um novo envio.'),
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrOtpField>> get realExamples => [
    DocumentationExample<TrOtpField>(
      title: 'Login 2FA — Autenticador de 6 Dígitos',
      description: 'Campo padrão de 6 dígitos com rótulo e instrução do aplicativo autenticador.',
      componentBuilder: (context) => const TrOtpField(
        length: 6,
        label: Text('Autenticação em dois fatores'),
        description: Text('Digite o código de 6 dígitos do seu autenticador.'),
      ),
    ),
    DocumentationExample<TrOtpField>(
      title: 'Confirmação de Pagamento — PIN Mascarado',
      description:
          'PIN de 4 dígitos com obscureText: true para proteger a senha.',
      componentBuilder: (context) => const TrOtpField(
        length: 4,
        obscureText: true,
        label: Text('PIN do cartão'),
        description: Text('Informe sua senha numérica de 4 dígitos.'),
      ),
    ),
    DocumentationExample<TrOtpField>(
      title: 'Validação Falhou — Código Expirado',
      description: 'Destaca todas as bordas com errorBorderColor e exibe mensagem via TrLabel.',
      componentBuilder: (context) => const TrOtpField(
        length: 6,
        initialValue: '482910',
        label: Text('Código de recuperação'),
        error: Text('Código expirado. Solicite um novo envio por e-mail.'),
      ),
    ),
  ];
}

class _OtpFieldPlayground extends StatefulWidget {
  const _OtpFieldPlayground();

  @override
  State<_OtpFieldPlayground> createState() => _OtpFieldPlaygroundState();
}

class _OtpFieldPlaygroundState extends State<_OtpFieldPlayground> {
  int _length = 6;
  bool _obscureText = false;
  bool _enabled = true;
  String _current = '';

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
            ChoiceChip(
              label: const Text('4 dígitos'),
              selected: _length == 4,
              onSelected: (_) => setState(() => _length = 4),
            ),
            ChoiceChip(
              label: const Text('6 dígitos'),
              selected: _length == 6,
              onSelected: (_) => setState(() => _length = 6),
            ),
            FilterChip(
              label: const Text('obscureText'),
              selected: _obscureText,
              onSelected: (v) => setState(() => _obscureText = v),
            ),
            FilterChip(
              label: const Text('enabled'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrOtpField(
          length: _length,
          obscureText: _obscureText,
          enabled: _enabled,
          label: const Text('Código OTP'),
          onChanged: (value) => setState(() => _current = value),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Valor atual: ${_current.isEmpty ? '(vazio)' : _current}',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
