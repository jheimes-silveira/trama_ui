import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrTopSnackbar` (equivalente `TrToast`).
final class TopSnackbarAccessibility
    extends ComponentAccessibilityTab<TrToast> {
  /// Cria uma [TopSnackbarAccessibility].
  const TopSnackbarAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.3',
      title: 'Mensagens de Status',
      description:
          'Ao migrar para TrToast, a notificação é anunciada automaticamente '
          'por leitores de tela via Semantics(liveRegion: true).',
    ),
    DocumentationWcagRule(
      criterion: '2.2.1',
      title: 'Tempo Ajustável',
      description:
          'Permite configurar displayDuration ou habilitar botão de fechar '
          'para que usuários leiam mensagens mais longas sem pressa.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrToast>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Use TrToast com semanticsLabel para anúncios claros',
      description:
          'Garante que tecnologias assistivas anunciem a severidade e a '
          'mensagem completa.',
      example: DocumentationExample<TrToast>(
        title: 'Toast com rótulo semântico',
        description: 'Anúncio acessível via liveRegion.',
        componentBuilder: (_) => const TrToast.success(
          title: Text('Backup concluído'),
          semanticsLabel: 'Sucesso: backup concluído.',
        ),
      ),
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Ofereça tempo suficiente de leitura (mínimo 3 segundos)',
      description:
          'Mensagens de erro ou com descrição adicional devem permanecer '
          'visíveis por 3.5 a 5 segundos ou ter botão de fechar.',
      code: '''
const TrToast.destructive(
  title: Text('Falha ao salvar'),
  description: Text('Verifique sua conexão.'),
  showCloseButton: true,
)''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não use displayDuration muito curto (< 2 segundos)',
      description:
          'Notificações que somem rápido demais impedem a leitura por '
          'usuários com baixa visão ou leitura mais lenta.',
      code: '''
// Evite: displayDuration: Duration(milliseconds: 800)''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não coloque ações críticas exclusivamente dentro de um toast temporário',
      description:
          'Se o usuário perder a janela de tempo, a ação fica inacessível.',
      code: '''
// Evite exigir confirmação crítica em notificação que expira sozinha.''',
    ),
  ];
}
