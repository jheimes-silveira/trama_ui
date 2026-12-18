import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrEmptyState`.
final class EmptyStateAccessibility
    extends ComponentAccessibilityTab<TrEmptyState> {
  /// Cria uma [EmptyStateAccessibility].
  const EmptyStateAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Usa colors.onSurface no título e colors.onSurfaceVariant na '
          'descrição, garantindo leitura confortável nos temas claro e escuro.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.4',
      title: 'Redimensionamento de Texto',
      description:
          'Os textos de título e descrição usam tokens de tipografia do '
          'TrTheme sem altura fixa, respeitando a escala de fonte do sistema.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrEmptyState>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.do_,
      title:
          'Escreva título e descrição autossuficientes para leitores de tela',
      description:
          'Como o ícone é decorativo, o texto deve comunicar integralmente '
          'por que a área está vazia.',
      example: DocumentationExample<TrEmptyState>(
        title: 'Texto autossuficiente',
        description: 'Leitor de tela anuncia claramente a causa e a ação.',
        componentBuilder: (_) => const TrEmptyState(
          icon: TrIcons.search,
          iconSize: 48,
          title: 'Nenhum cliente encontrado',
          description: 'Nenhum cadastro corresponde ao termo informado. Limpe a busca para ver todos.',
        ),
      ),
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.do_,
      title: 'Garanta rolagem quando o estado vazio estiver em telas baixas',
      description:
          'Com fontes ampliadas pelo usuário (textScaleFactor > 1.3), envolva '
          'em SingleChildScrollView se o contêiner tiver altura restrita.',
      code: '''
SingleChildScrollView(
  child: TrEmptyState(
    icon: TrIcons.inbox,
    iconSize: 56,
    title: 'Caixa vazia',
    description: 'Nenhuma mensagem recebida até o momento.',
  ),
)''',
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.dont_,
      title: 'Não dependa apenas do ícone para transmitir o significado',
      description:
          'Usuários cegos ou com baixa visão dependem do title e da '
          'description; nunca passe strings vazias.',
      code: '''
// Evite description vazia:
const TrEmptyState(
  icon: TrIcons.search,
  title: 'Sem dados',
  description: '',
)''',
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.dont_,
      title: 'Não use jargões técnicos ou códigos internos na descrição',
      description:
          'Linguagem simples melhora a acessibilidade cognitiva e reduz '
          'frustração ao encontrar uma tela vazia.',
      code: '''
// Evite: "Payload retornou array [] para query_id=42"
// Prefira: "Nenhum lançamento encontrado para este mês."''',
    ),
  ];
}
