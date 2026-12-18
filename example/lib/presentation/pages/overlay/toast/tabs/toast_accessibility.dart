import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrToast`.
final class ToastAccessibility extends ComponentAccessibilityTab<TrToast> {
  /// Cria uma [ToastAccessibility].
  const ToastAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.3',
      title: 'Mensagens de Status',
      description:
          'TrToast envolve o conteúdo em Semantics(container: true, '
          'liveRegion: true), anunciando atualizações automaticamente para '
          'leitores de tela sem roubar o foco.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.1',
      title: 'Uso de Cor',
      description:
          'Cada variante semântica combina cor com ícone distinto (info, '
          'checkCircle, warning, error), não dependendo apenas da cor.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrToast>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Habilite showCloseButton em toasts de erro ou com ações',
      description:
          'Garante que o usuário possa dispensar a notificação manualmente '
          'quando precisar de mais tempo para leitura.',
      code: '''
TrToast.destructive(
  title: const Text('Falha ao salvar'),
  showCloseButton: true,
  onDismiss: handle.dismiss,
)''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.do_,
      title: 'Mantenha o texto curto e direto para anúncio claro em liveRegion',
      description:
          'Frases objetivas evitam anúncios longos que interrompem a navegação '
          'por leitor de tela.',
      code: '''
const TrToast.success(title: Text('Documento salvo'))''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não dispare vários toasts em sequência rápida',
      description:
          'Múltiplas liveRegions simultâneas geram ruído excessivo em leitores '
          'de tela.',
      code: '''
// Agrupe feedback de operações em lote em um único TrToast.''',
    ),
    DocumentationDoAndDont<TrToast>(
      type: DoAndDontType.dont_,
      title: 'Não remova o contraste de texto ao customizar TrToastStyle',
      description:
          'Preserve contraste mínimo de 4.5:1 entre texto e backgroundColor.',
      code: '''
// Use TrToastStyle.inherit(theme, variant: variant) como base.''',
    ),
  ];
}
