import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrOtpField`.
final class OtpFieldAccessibility
    extends ComponentAccessibilityTab<TrOtpField> {
  /// Cria uma [OtpFieldAccessibility].
  const OtpFieldAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Gerencia foco automático entre espaços ao digitar, retrocede com '
          'Backspace e permite navegação lateral com setas do teclado.',
    ),
    DocumentationWcagRule(
      criterion: '2.5.8',
      title: 'Tamanho do Alvo',
      description:
          'Dimensões padrão de 44x48px por espaço garantem área de toque '
          'confortável em dispositivos móveis.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erros',
      description:
          'Integra TrLabel com liveRegion para anunciar erros de código '
          'inválido ou expirado imediatamente.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrOtpField>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.do_,
      title: 'Informe semanticsLabel e description indicando a quantidade de dígitos',
      description:
          'Ajuda usuários de leitor de tela a saber quantos caracteres são '
          'esperados e de onde vem o código.',
      example: DocumentationExample<TrOtpField>(
        title: 'OTP com descrição clara',
        description: 'Especifica canal de envio e tamanho do código.',
        componentBuilder: (context) => const TrOtpField(
          length: 6,
          label: Text('Código de verificação'),
          description: Text('Digite os 6 dígitos enviados por e-mail.'),
          semanticsLabel: 'Código de verificação de 6 dígitos',
        ),
      ),
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.do_,
      title: 'Permita colar o código completo em vez de bloquear a área de transferência',
      description:
          'TrOtpField já distribui automaticamente códigos colados, o que é '
          'essencial para acessibilidade cognitiva e gerenciadores de senha.',
      code: '''
// TrOtpField sanitiza e distribui automaticamente códigos colados.''',
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.dont_,
      title: 'Não reduza boxWidth ou boxHeight abaixo de 40px em mobile',
      description:
          'Espaços muito estreitos dificultam o toque preciso para corrigir '
          'um dígito específico.',
      code: '''
// Evite dimensões minúsculas em TrOtpFieldStyle:
TrOtpFieldStyle.inherit(ds).copyWith(boxWidth: 24, boxHeight: 28)''',
    ),
    DocumentationDoAndDont<TrOtpField>(
      type: DoAndDontType.dont_,
      title: 'Não use obscureText em códigos temporários que o usuário precisa conferir',
      description:
          'Ocultar códigos SMS/TOTP aumenta erros de digitação; reserve '
          'obscureText para PINs fixos sensíveis.',
      code: '''
// Para SMS/TOTP, mantenha obscureText: false (padrão).''',
    ),
  ];
}
