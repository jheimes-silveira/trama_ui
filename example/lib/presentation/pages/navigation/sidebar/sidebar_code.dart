import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrSidebar].
class SidebarCodePage extends StatelessWidget {
  /// Creates a [SidebarCodePage].
  const SidebarCodePage({super.key});

  static const String _basicSnippet = '''
// id: é OBRIGATÓRIO em grupos, itens e utilitários.
TrSidebar(
  controller: sidebarController,
  header: const Text('Trama UI'),
  currentDestinationId: currentDestinationId,
  onDestinationSelected: (id) => setState(() => currentDestinationId = id),
  groups: const [
    TrSidebarGroup(
      id: 'main',
      label: 'Navegação',
      children: [
        TrSidebarItem(id: 'home', label: 'Início', icon: TrIcons.home),
        TrSidebarItem(
          id: 'metrics',
          label: 'Métricas',
          icon: TrIcons.chartBar,
          badgeText: '12', // só aparece expandido
        ),
      ],
    ),
  ],
)''';

  static const String _groupModeSnippet = '''
TrSidebar(
  groups: [
    // expandable (padrão): o cabeçalho recolhe/mostra os filhos.
    const TrSidebarGroup(
      id: 'conteudos',
      label: 'Conteúdos',
      children: [
        TrSidebarItem(id: 'docs', label: 'Documentos', icon: TrIcons.fileText),
      ],
    ),
    // navigable: o cabeçalho navega; filhos sempre visíveis, sem caret.
    TrSidebarGroup(
      id: 'painel',
      label: 'Painel',
      mode: TrSidebarGroupMode.navigable,
      destinationId: 'painel-home', // obrigatório neste modo
      children: const [
        TrSidebarItem(id: 'painel-home', label: 'Início', icon: TrIcons.home),
      ],
    ),
  ],
  onDestinationSelected: (id) => setState(() => currentDestinationId = id),
)''';

  static const String _searchShortcutsSnippet = '''
// Na raiz do app (ex.: MaterialApp.builder), uma vez só:
MaterialApp.router(
  builder: (context, child) => TrSidebarShortcuts(
    controller: sidebarController,
    onAssistantToggle: () => setState(() => assistantIsOpen = !assistantIsOpen),
    child: child ?? const SizedBox.shrink(),
  ),
)

// Ctrl+K alterna a paleta · Ctrl+J emite a intenção do assistente
// Escape fecha a camada mais alta: paleta → perfil → gaveta.
// Sem camada aberta, o Escape NÃO é consumido pelo wrapper.

// Na sidebar, o gatilho de busca (campo expandido / lupa recolhido):
TrSidebar(
  controller: sidebarController,
  searchEnabled: true, // false suprime o gatilho e fecha a paleta
  groups: groups,
)''';

  static const String _footerSnippet = '''
TrSidebar(
  controller: sidebarController,
  groups: groups,
  // Assistente: intenção do app — o painel NÃO vive na sidebar.
  assistantIsOpen: assistantIsOpen,
  onAssistantToggle: () =>
      setState(() => assistantIsOpen = !assistantIsOpen),
  // Utilitários: estado ativo confirmado pelo app.
  utilities: [
    TrSidebarUtility(
      id: 'focus',
      icon: TrIcons.schedule,
      label: 'Pausar foco',
      activeLabel: 'Pausa ativa', // exibido quando active
      active: focusActive,
    ),
  ],
  onUtilityPressed: (id) {
    if (id == 'focus') setState(() => focusActive = !focusActive);
  },
  // Perfil + popup configurável (null usaria a lista padrão).
  profile: const TrSidebarUserProfile(
    name: 'Ana Costa',
    subtitle: 'admin@trama.dev',
    badgeText: 'Admin',
  ),
  profileMenuItems: const [
    TrSidebarProfileMenuItem(id: 'perfil', label: 'Perfil', icon: TrIcons.user),
    TrSidebarProfileMenuItem(id: 'darkTheme', label: 'Tema escuro', icon: TrIcons.moon),
    TrSidebarProfileMenuItem(id: 'signOut', label: 'Sair', icon: TrIcons.signOut),
  ],
  onProfileItemPressed: (id) => handleProfileItem(id),
)''';

  static const String _mobileSnippet = '''
// Apresentação autônoma (sem shell apresentando navegação):
TrSidebar(
  controller: sidebarController,
  groups: groups,
  primaryDestinationIds: const ['home', 'metrics', 'billing'],
  mobileBreakpoint: 600, // padrão; salto binário, sem faixa tablet
  mobilePresentationEnabled: true, // padrão
)

// Com TrAdminShell (que já apresenta Drawer próprio no mobile):
// mobilePresentationEnabled: false é OBRIGATÓRIO — sem ele, a
// apresentação mobile duplicaria (duas gavetas/barras).
TrAdminShell(
  sidebarBuilder: (context, result) => TrSidebar(
    mobilePresentationEnabled: false,
    groups: groups,
  ),
  headerBuilder: (_) => MyHeader(),
  content: MyPage(),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSidebar — Código',
      description:
          'Exemplos copiáveis com a API final — id: obrigatório, modo '
          'duplo de grupo, busca com atalhos, rodapé declarativo e '
          'apresentação mobile — e referência completa de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico (com id: obrigatório)',
            description:
                'Grupos e itens nascem com id: estável. currentDestinationId '
                'é o destino confirmado pelo app e prevalece sobre '
                'item.selected.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Grupo expansível vs. navegável',
            description:
                'mode: TrSidebarGroupMode.expandable (padrão) recolhe via '
                'controller; navigable exige destinationId e emite '
                'onDestinationSelected pelo cabeçalho.',
            child: _CopyableSnippet(code: _groupModeSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Busca, paleta e TrSidebarShortcuts',
            description:
                'O gatilho de busca abre a paleta via portal. Ctrl+K, '
                'Ctrl+J (assistente) e Escape só existem com '
                'TrSidebarShortcuts envolvendo a raiz — cada atalho pode '
                'ser desligado por prop.',
            child: _CopyableSnippet(code: _searchShortcutsSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Rodapé declarativo: utilitários, assistente e perfil',
            description:
                'Nada disso tem estado próprio na sidebar: o app confirma '
                'active/assistantIsOpen e recebe as intenções por '
                'onUtilityPressed, onAssistantToggle e '
                'onProfileItemPressed.',
            child: _CopyableSnippet(code: _footerSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Mobile autônomo e coexistência com TrAdminShell',
            description:
                'primaryDestinationIds monta a barra inferior; abaixo de '
                'mobileBreakpoint a sidebar apresenta barra, gaveta e '
                'gesto de borda sozinha. Com TrAdminShell, desligue a '
                'apresentação mobile — obrigatório.',
            child: _CopyableSnippet(code: _mobileSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrSidebar',
            description: 'Contrato público de TrSidebar (API final).',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'groups',
                  type: 'List<TrSidebarGroup>',
                  isRequired: true,
                  description:
                      'Grupos de navegação com id: obrigatório em cada '
                      'grupo e item.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrSidebarController?',
                  description:
                      'Estado expandido/grupos/paleta/gaveta; interno se '
                      'omitido.',
                ),
                ParamRow(
                  param: 'currentDestinationId',
                  type: 'String?',
                  description:
                      'Destino confirmado pelo app; prevalece sobre '
                      'item.selected.',
                ),
                ParamRow(
                  param: 'onDestinationSelected',
                  type: 'ValueChanged<String>?',
                  description:
                      'Intenção de seleção (grupo navigable, item ou '
                      'paleta).',
                ),
                ParamRow(
                  param: 'searchEnabled',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Exibe o gatilho de busca e permite a paleta; false '
                      'suprime ambos.',
                ),
                ParamRow(
                  param: 'assistantIsOpen',
                  type: 'bool',
                  defaultValue: 'false',
                  description:
                      'Painel do assistente aberto, confirmado pelo app.',
                ),
                ParamRow(
                  param: 'onAssistantToggle',
                  type: 'VoidCallback?',
                  description:
                      'Intenção ao tocar em Assistente (ou Ctrl+J); sem '
                      'ele, o botão não aparece.',
                ),
                ParamRow(
                  param: 'utilities',
                  type: 'List<TrSidebarUtility>',
                  defaultValue: '[]',
                  description: 'Utilitários do rodapé desktop / topo mobile.',
                ),
                ParamRow(
                  param: 'onUtilityPressed',
                  type: 'ValueChanged<String>?',
                  description: 'Recebe o id do utilitário acionado.',
                ),
                ParamRow(
                  param: 'profile',
                  type: 'TrSidebarUserProfile?',
                  description: 'Linha da conta no rodapé (desktop/gaveta).',
                ),
                ParamRow(
                  param: 'profileMenuItems',
                  type: 'List<TrSidebarProfileMenuItem>?',
                  description:
                      'Popup configurável; null com perfil usa a lista '
                      'padrão perfil/darkTheme/preferences/signOut.',
                ),
                ParamRow(
                  param: 'onProfileItemPressed',
                  type: 'ValueChanged<String>?',
                  description: 'Recebe o id do item do popup acionado.',
                ),
                ParamRow(
                  param: 'primaryDestinationIds',
                  type: 'List<String>',
                  defaultValue: '[]',
                  description:
                      'Destinos da barra inferior mobile, na ordem '
                      'declarada; ids inexistentes são ignorados.',
                ),
                ParamRow(
                  param: 'mobileBreakpoint',
                  type: 'double',
                  defaultValue: '600',
                  description:
                      'Abaixo desta largura, apresentação mobile (salto '
                      'binário).',
                ),
                ParamRow(
                  param: 'mobilePresentationEnabled',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'false com TrAdminShell (obrigatório): nenhuma '
                      'camada mobile é apresentada.',
                ),
                ParamRow(
                  param: 'header / footer / style / onExpandedChanged',
                  type: 'diversos',
                  description:
                      'Slots opcionais, estilo (TrSidebarStyle.inherit) e '
                      'aviso de expansão/recolhimento.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Modelos declarativos',
            description:
                'Construtores de TrSidebarGroup, TrSidebarItem e rodapé.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'TrSidebarGroup(id:, label:, children:)',
                  type: 'obrigatórios',
                  description:
                      'mode (expandable/navigable), destinationId (modo '
                      'navigable) e initiallyExpanded completam o contrato.',
                ),
                ParamRow(
                  param: 'TrSidebarItem(id:, label:)',
                  type: 'obrigatórios',
                  description:
                      'icon, selected, onPress, badgeText (só expandido), '
                      'semanticsLabel e description.',
                ),
                ParamRow(
                  param: 'TrSidebarUtility(id:, icon:, label:)',
                  type: 'obrigatórios',
                  description:
                      'activeLabel (rótulo quando ativo), active, '
                      'visibleWhenCollapsed e onPressed.',
                ),
                ParamRow(
                  param: 'TrSidebarUserProfile(name:)',
                  type: 'obrigatório',
                  description:
                      'subtitle, initials/avatar (override), badgeText.',
                ),
                ParamRow(
                  param: 'TrSidebarProfileMenuItem(id:, label:)',
                  type: 'obrigatórios',
                  description:
                      'icon opcional; a seleção sai por '
                      'onProfileItemPressed.',
                ),
                ParamRow(
                  param: 'TrSidebarShortcuts(controller:, child:)',
                  type: 'wrapper de raiz',
                  description:
                      'Ctrl+K paleta, Ctrl+J assistente e Escape por '
                      'camada; flags enable* desligam cada atalho.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}
