import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrOtpField`.
final class OtpFieldVariants extends ComponentVariantsTab<TrOtpField> {
  /// Cria uma [OtpFieldVariants].
  const OtpFieldVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrOtpField>> get variants => [
    DocumentationVariant<TrOtpField>(
      name: '6 dígitos (padrão)',
      description:
          'Formato padrão para autenticação em dois fatores (TOTP/SMS).',
      example: DocumentationExample<TrOtpField>(
        title: 'OTP de 6 dígitos',
        description: 'Apenas números com distribuição automática ao colar.',
        componentBuilder: (context) => const TrOtpField(
          length: 6,
          initialValue: '482',
          label: Text('Código 2FA'),
        ),
      ),
    ),
    DocumentationVariant<TrOtpField>(
      name: 'PIN mascarado (obscureText: true)',
      description: 'Oculta os dígitos para confirmação de senhas curtas.',
      example: DocumentationExample<TrOtpField>(
        title: 'PIN de 4 dígitos',
        description: 'Ideal para autorização de transações.',
        componentBuilder: (context) => const TrOtpField(
          length: 4,
          obscureText: true,
          initialValue: '9042',
          label: Text('PIN de segurança'),
        ),
      ),
    ),
    DocumentationVariant<TrOtpField>(
      name: 'Com erro e desabilitado',
      description: 'Exibe feedback visual de erro ou bloqueio de edição.',
      example: DocumentationExample<TrOtpField>(
        title: 'OTP com erro',
        description: 'Borda em errorBorderColor e mensagem via TrLabel.',
        componentBuilder: (context) => const TrOtpField(
          length: 6,
          initialValue: '111222',
          label: Text('Código de verificação'),
          error: Text('Código incorreto. Tente novamente.'),
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description: 'Espaços com backgroundColor e borderColor padrão.',
    ),
    StateItem(
      name: 'Focado',
      description: 'Espaço ativo destaca borda com focusedBorderColor e focusedBorderWidth.',
    ),
    StateItem(
      name: 'Erro',
      description: 'Bordas em errorBorderColor e mensagem com liveRegion.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Fundo disabledBackgroundColor e texto disabledTextStyle.',
    ),
  ];
}
