import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTile`.
final class TileVariants extends ComponentVariantsTab<TrTile> {
  /// Cria uma [TileVariants].
  const TileVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTile>> get variants => [
    DocumentationVariant<TrTile>(
      name: 'Interativo Completo',
      description:
          'Combina prefix, title, subtitle, details e suffix com callback '
          'onPress.',
      example: DocumentationExample<TrTile>(
        title: 'Linha de navegação completa',
        description: 'Todos os slots preenchidos.',
        componentBuilder: (context) => TrTile(
          prefix: const TrIcon(TrIcons.user),
          title: const Text('Dados da conta'),
          subtitle: const Text('Nome, e-mail e foto de perfil'),
          details: const Text('Atualizado'),
          suffix: const TrIcon(TrIcons.chevronRight),
          onPress: () {},
        ),
      ),
    ),
    DocumentationVariant<TrTile>(
      name: 'Selecionado (selected: true)',
      description:
          'Aplica selectedColor, selectedForegroundColor e selectedBorderColor '
          'para destacar a opção ativa.',
      example: DocumentationExample<TrTile>(
        title: 'Opção ativa',
        description: 'Destaque visual e semântico de seleção.',
        componentBuilder: (context) => TrTile(
          prefix: const TrIcon(TrIcons.checkCircle),
          title: const Text('Ambiente de Produção'),
          subtitle: const Text('us-east-1 • 99.98% uptime'),
          selected: true,
          onPress: () {},
        ),
      ),
    ),
    DocumentationVariant<TrTile>(
      name: 'Somente Leitura (sem onPress)',
      description:
          'Renderiza sem TrTappable quando nenhum callback de interação é '
          'informado.',
      example: DocumentationExample<TrTile>(
        title: 'Metadado estático',
        description: 'Sem hover nem foco de teclado.',
        componentBuilder: (context) => const TrTile(
          prefix: TrIcon(TrIcons.info),
          title: Text('ID da organização'),
          details: Text('org_9f82a1'),
        ),
      ),
    ),
    DocumentationVariant<TrTile>(
      name: 'Desabilitado (enabled: false)',
      description: 'Bloqueia interação e aplica cores de estado desabilitado.',
      example: DocumentationExample<TrTile>(
        title: 'Ação bloqueada',
        description: 'Indica recurso indisponível no plano atual.',
        componentBuilder: (context) => TrTile(
          prefix: const TrIcon(TrIcons.visibility),
          title: const Text('SSO corporativo (SAML)'),
          subtitle: const Text('Disponível no plano Enterprise'),
          enabled: false,
          suffix: const TrIcon(TrIcons.chevronRight),
          onPress: () {},
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description:
          'Fundo em backgroundColor (surface) e borda em borderColor quando '
          'isolado.',
    ),
    StateItem(
      name: 'Hover / Pressionado',
      description:
          'Em tiles interativos, alterna para hoverColor e pressedColor via '
          'TrTappable.',
    ),
    StateItem(
      name: 'Selecionado',
      description: 'Aplica selectedColor, selectedForegroundColor e selectedBorderColor.',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Ignora cliques e teclado, usando disabledColor e '
          'disabledForegroundColor.',
    ),
  ];
}
