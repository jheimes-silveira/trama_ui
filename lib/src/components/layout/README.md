# Layout System - AdminShell

Este documento descreve a arquitetura de layout do painel administrativo Contix.

## Problema Original

O layout original usava `GlobalSidebarManager` para criar um `OverlayEntry` global no topo do app. Isso causava:
- Alertas e snackbars flutuantes (como os de `top_snackbar_flutter`) cobrindo o sidebar ou renderizando desalinhados.
- Overlays, toolbars e popups vazando ou renderizando por cima/baixo do header ou do menu lateral.
- Necessidade de cada página gerenciar insets manuais usando `DSContentSafeArea`.

---

## Nova Solução: DSAdminShell Widget-based Layout

O layout foi refatorado para uma estrutura baseada estritamente na árvore de widgets padrão, utilizando `Row` e `Column` para delimitar fisicamente os limites do viewport.

### Componentes Principais

#### 1. DSAdminShell
Widget base estrutural que delimita claramente:
- **Sidebar fixo à esquerda** (com largura definida e suporte a recolhimento/collapse).
- **Header fixo no topo** (com altura definida).
- **Área de conteúdo central** (responsável pelo ciclo de vida da tela ativa).

```dart
DSAdminShell(
  isSidebarCollapsed: _store.isSidebarCollapsed,
  onSidebarToggle: (collapsed) => _store.toggleSidebar(),
  sidebarBuilder: (context, result) => MySidebar(
    isCollapsed: result.isCollapsed,
    width: result.width,
  ),
  headerBuilder: (context) => MyHeader(),
  content: MyPageContent(),
)
```

#### 2. DSOverlayNotificationManager (Integrado)
A área central do `DSAdminShell` é automaticamente envolvida por um `DSOverlayNotificationManager`.
Este manager cria um widget `Overlay` local específico para o viewport de conteúdo. Qualquer alerta, popup ou snackbar invocado no contexto da página:
1. Ficará restrito à área central do conteúdo.
2. Ficará perfeitamente centralizado no viewport visível da página.
3. Nunca irá cobrir o sidebar ou o header.

---

## Como criar e plugar novas telas

Com a nova arquitetura, criar novas telas ficou muito simples. Você só precisa construir uma tela padrão (ex: estendendo `StatelessWidget` ou `StatefulWidget` com um `Scaffold` comum no corpo). Não há necessidade de usar `DSContentSafeArea` ou gerenciar insets manuais.

**Página de Lista:**
```dart
class MyListPage extends StatelessWidget {
  const MyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildToolbar(),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }
}
```

---

## Disparando Notificações e Alertas

Você pode disparar notificações de qualquer lugar dentro do escopo da página ativa usando a API global. Elas serão renderizadas no overlay local da área central de forma segura:

```dart
DSGlobalNotificationState.instance.showSuccess('Operação concluída com sucesso!');
DSGlobalNotificationState.instance.showError('Erro ao carregar dados.');
```

---

## Responsividade

O `DSAdminShell` se adapta automaticamente para diferentes breakpoints de tela:
- **Desktop (>900px)**: Sidebar (fixo) + Header + Conteúdo Central.
- **Mobile (<900px)**: Drawer recolhível + AppBar + Conteúdo Central.

