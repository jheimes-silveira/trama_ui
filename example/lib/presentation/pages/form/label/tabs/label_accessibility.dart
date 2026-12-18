import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrLabel`.
final class LabelAccessibility extends ComponentAccessibilityTab<TrLabel> {
  /// Cria uma [LabelAccessibility].
  const LabelAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '3.3.1',
      title: 'Identificação de Erros',
      description:
          'Envolve o widget error em Semantics(liveRegion: true), garantindo '
          'que leitores de tela anunciem falhas de validação imediatamente.',
    ),
    DocumentationWcagRule(
      criterion: '3.3.2',
      title: 'Rótulos ou Instruções',
      description:
          'Estrutura rótulo principal e descrição auxiliar de forma '
          'consistente junto ao controle de formulário.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Usa tokens semânticos de TrTheme (onSurface, onSurfaceVariant e '
          'error) com contraste adequado em temas claro e escuro.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrLabel>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.do_,
      title: 'Escreva mensagens de error acionáveis e específicas',
      description:
          'Como error é anunciado via liveRegion, textos claros como "Informe '
          'um e-mail válido" ajudam o usuário a corrigir o campo rapidamente.',
      example: DocumentationExample<TrLabel>(
        title: 'Erro claro com liveRegion',
        description: 'Anunciado automaticamente ao aparecer.',
        componentBuilder: (context) => const TrLabel(
          label: Text('E-mail'),
          error: Text('Informe um endereço de e-mail válido.'),
          child: TrTextField(hint: 'nome@empresa.com'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 300, child: component),
      ),
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.do_,
      title: 'Use description para formatos esperados antes do erro ocorrer',
      description:
          'Instruções prévias reduzem erros de preenchimento em campos de '
          'senha, CPF ou datas.',
      code: '''
TrLabel(
  label: const Text('Senha'),
  description: const Text('Mínimo de 8 caracteres com letras e números.'),
  child: passwordField,
)''',
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.dont_,
      title: 'Não sinalize erro apenas com state: TrLabelState.error sem texto',
      description:
          'Mudar apenas a cor do rótulo sem passar error falha no critério '
          'de uso de cor e não informa o motivo do erro.',
      code: '''
// Evite estado de erro sem mensagem textual:
TrLabel(state: TrLabelState.error, label: Text('CPF'), child: field)''',
    ),
    DocumentationDoAndDont<TrLabel>(
      type: DoAndDontType.dont_,
      title: 'Não reduza o contraste de descriptionTextStyle abaixo de 4.5:1',
      description:
          'Textos auxiliares muito claros dificultam a leitura para pessoas '
          'com baixa visão.',
      code: '''
// Preserve onSurfaceVariant do TrLabelStyle.inherit(theme).''',
    ),
  ];
}
