import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrCheckbox`.
final class CheckboxAccessibility
    extends ComponentAccessibilityTab<TrCheckbox> {
  /// Cria uma [CheckboxAccessibility].
  const CheckboxAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Alternável via Espaço ou Enter através do TrTappable com suporte a '
          'FocusNode e autofocus.',
    ),
    DocumentationWcagRule(
      criterion: '2.3.3',
      title: 'Animação de Interações',
      description:
          'Respeita MediaQuery.maybeDisableAnimationsOf(context), zerando a '
          'duração da transição quando redução de movimento está ativa.',
    ),
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe Semantics(checked: value, enabled: ..., label: semanticsLabel) '
          'para anúncio preciso em leitores de tela.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrCheckbox>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando usar o checkbox sem label visível',
      description:
          'Em colunas de seleção de tabelas, o checkbox costuma ficar isolado; '
          'semanticsLabel identifica qual linha está sendo selecionada.',
      example: DocumentationExample<TrCheckbox>(
        title: 'Checkbox isolado com semanticsLabel',
        description: 'Identifica o item alvo para leitores de tela.',
        componentBuilder: (context) => TrCheckbox(
          value: true,
          semanticsLabel: 'Selecionar fatura #4821',
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.do_,
      title: 'Use o parâmetro label em vez de colocar Text fora do TrCheckbox',
      description:
          'Passar label para o TrCheckbox amplia a área clicável para todo o '
          'texto e vincula semântica de rótulo e erro automaticamente.',
      code: '''
TrCheckbox(
  value: _checked,
  label: const Text('Manter sessão conectada'),
  onChanged: (v) => setState(() => _checked = v),
)''',
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.dont_,
      title: 'Não deixe o checkbox sem label e sem semanticsLabel',
      description:
          'Sem ambos, leitores de tela anunciam apenas o estado marcado ou '
          'desmarcado sem explicar o que está sendo controlado.',
      code: '''
// Evite omitir label e semanticsLabel ao mesmo tempo:
TrCheckbox(value: true, onChanged: _onChanged)''',
    ),
    DocumentationDoAndDont<TrCheckbox>(
      type: DoAndDontType.dont_,
      title: 'Não remova o contraste da borda em estado de erro',
      description:
          'A borda de erro combinada com a mensagem textual em error garante '
          'percepção acessível mesmo para usuários com daltonismo.',
      code: '''
// Combine errorBorderColor com mensagem textual em error.''',
    ),
  ];
}
