import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrRadio`.
final class RadioAccessibility
    extends ComponentAccessibilityTab<TrRadio<String>> {
  /// Cria uma [RadioAccessibility].
  const RadioAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Expõe Semantics com selected, inMutuallyExclusiveGroup: true, '
          'enabled e semanticsLabel para leitores de tela.',
    ),
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Utiliza TrTappable com suporte completo a foco por teclado e '
          'ativação via Espaço/Enter.',
    ),
    DocumentationWcagRule(
      criterion: '2.3.3',
      title: 'Animação de Interações',
      description:
          'Respeita MediaQuery.maybeDisableAnimationsOf(context) zerando a '
          'duração da transição quando animações reduzidas estão ativas.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrRadio<String>>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.do_,
      title: 'Forneça semanticsLabel quando usar TrRadio sem label visível',
      description:
          'Em tabelas ou cards clicáveis onde o rótulo está fora do widget, '
          'semanticsLabel garante leitura clara pelo leitor de tela.',
      code: '''
TrRadio<String>(
  value: 'plan_pro',
  groupValue: _selectedPlan,
  semanticsLabel: 'Selecionar Plano Pro',
  onChanged: (v) => setState(() => _selectedPlan = v),
)''',
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.do_,
      title:
          'Associe label diretamente ao TrRadio para ampliar a área clicável',
      description:
          'Com TrLabel composto, clicar no texto também seleciona a opção.',
      example: DocumentationExample<TrRadio<String>>(
        title: 'Rótulo clicável integrado',
        description: 'Área de toque abrange o círculo e o texto.',
        componentBuilder: (context) => TrRadio<String>(
          value: 'monthly',
          groupValue: 'monthly',
          label: const Text('Faturamento mensal'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.dont_,
      title: 'Não omita feedback de erro acessível quando a escolha for obrigatória',
      description:
          'Use o parâmetro error para comunicar visual e semanticamente a '
          'pendência de seleção.',
      code: '''
// Prefira passar error: Text('Selecione uma opção') ao TrRadio.''',
    ),
    DocumentationDoAndDont<TrRadio<String>>(
      type: DoAndDontType.dont_,
      title: 'Não reduza dotSize ou contraste do ponto selecionado',
      description:
          'Usuários com baixa visão dependem de contraste claro entre '
          'dotColor e backgroundColor.',
      code: '''
// Mantenha contraste >= 3:1 entre dotColor e backgroundColor.''',
    ),
  ];
}
