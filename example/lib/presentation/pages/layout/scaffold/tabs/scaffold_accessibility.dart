import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrScaffold`.
final class ScaffoldAccessibility
    extends ComponentAccessibilityTab<TrScaffold> {
  /// Cria uma [ScaffoldAccessibility].
  const ScaffoldAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Organiza a página em regiões previsíveis (sidebar, header, conteúdo '
          'principal e footer), preservando ordem lógica de leitura.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste Mínimo',
      description:
          'Deriva backgroundColor (colors.background), sidebarBackgroundColor '
          '(colors.surface) e sidebarBorderColor (colors.outlineVariant) do TrTheme.',
    ),
    DocumentationWcagRule(
      criterion: '2.4.1',
      title: 'Ignorar Blocos',
      description:
          'Integra-se ao Scaffold do Flutter para suportar regiões semânticas '
          'de AppBar, Drawer e BottomNavigationBar.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrScaffold>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.do_,
      title: 'Marque o título principal no header com Semantics(header: true)',
      description:
          'Permite que usuários de leitor de tela saltem diretamente para o '
          'cabeçalho da página ao navegar por landmarks.',
      code: '''
TrScaffold(
  header: Semantics(
    header: true,
    child: const Text('Configurações da Conta'),
  ),
  child: const SettingsBody(),
)''',
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.do_,
      title: 'Mantenha contraste nítido entre sidebar e conteúdo principal',
      description:
          'Os tokens padrão (surface vs background + outlineVariant) ajudam '
          'usuários com baixa visão a distinguir navegação de conteúdo.',
      example: DocumentationExample<TrScaffold>(
        title: 'Separação visual padrão',
        description: 'Sidebar com superfície e borda do tema.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            sidebar: SizedBox(
              width: 84,
              child: Center(
                child: Text(
                  'Nav',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            ),
            child: Center(
              child: Text(
                'Conteúdo',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Container(
            height: 110,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.dont_,
      title: 'Não desabilite resizeToAvoidBottomInset em telas com formulários',
      description:
          'Impedir o redimensionamento quando o teclado virtual abre pode '
          'ocultar campos focados e botões de envio.',
      code: '''
// Evite em telas com campos de entrada:
TrScaffold(
  resizeToAvoidBottomInset: false,
  child: const SignupForm(),
)''',
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.dont_,
      title: 'Não use sidebar fixa muito larga em viewports estreitos',
      description:
          'Em telas móveis, substitua sidebar persistente por drawer para '
          'preservar área legível e evitar cortes com fonte ampliada.',
      code: '''
// Em mobile, prefira drawer em vez de sidebar fixa:
TrScaffold(
  drawer: isCompact ? const AppDrawer() : null,
  sidebar: isCompact ? null : const AppSidebar(),
  child: const MainContent(),
)''',
    ),
  ];
}
