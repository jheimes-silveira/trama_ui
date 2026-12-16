import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/sidebar/tr_sidebar_controller.dart';

/// Intenção de alternar a paleta de busca (Ctrl+K).
class _TogglePaletteIntent extends Intent {
  const _TogglePaletteIntent();
}

/// Intenção de alternar o painel do assistente (Ctrl+J).
class _ToggleAssistantIntent extends Intent {
  const _ToggleAssistantIntent();
}

/// Intenção de fechar a camada mais alta do [TrSidebarController] (Escape).
class _DismissTopLayerIntent extends Intent {
  const _DismissTopLayerIntent();
}

/// Ação de Escape que fecha a camada mais alta **do controller**
/// (paleta, depois gaveta).
///
/// Quando nenhuma camada do controller está aberta, a ação fica
/// desabilitada: o [ShortcutManager] devolve `KeyEventResult.ignored` e o
/// Escape segue para os demais handlers do app, sem ser consumido.
class _DismissTopLayerAction extends Action<_DismissTopLayerIntent> {
  _DismissTopLayerAction(this.controller);

  final TrSidebarController controller;

  @override
  bool isEnabled(_DismissTopLayerIntent intent) =>
      controller.paletteOpen || controller.drawerOpen;

  @override
  Object? invoke(_DismissTopLayerIntent intent) {
    if (controller.paletteOpen) {
      controller.closePalette();
    } else if (controller.drawerOpen) {
      controller.closeDrawer();
    }
    return null;
  }
}

/// Wrapper neutro de atalhos de teclado da `TrSidebar`, para envolver a
/// raiz do app (por exemplo, via `MaterialApp.builder`).
///
/// - **Ctrl+K** alterna a paleta de busca (`controller.togglePalette()`),
///   quando [enablePaletteShortcut] é `true`;
/// - **Ctrl+J** emite a intenção [onAssistantToggle] — única via para o
///   assistente; nenhum estado do painel vive neste wrapper nem no
///   controller, quando [enableAssistantShortcut] é `true`;
/// - **Escape** fecha a camada mais alta do controller (paleta, depois
///   gaveta); se nada estiver aberto, o Escape **não** é consumido e segue
///   para os handlers do app, quando [enableEscapeToDismiss] é `true`.
///
/// O popup do perfil mantém um Escape local e mais profundo (foco dentro
/// do próprio popup), que vence este wrapper — precedência composta
/// paleta > perfil > gaveta.
///
/// Cada atalho pode ser desligado por prop (`enablePaletteShortcut`,
/// `enableAssistantShortcut`, `enableEscapeToDismiss`); com a prop
/// desligada, o atalho correspondente nem é capturado.
class TrSidebarShortcuts extends StatelessWidget {
  /// Cria um [TrSidebarShortcuts] envolvendo o [child] do app.
  const TrSidebarShortcuts({
    required this.controller,
    required this.child,
    this.onAssistantToggle,
    this.enablePaletteShortcut = true,
    this.enableAssistantShortcut = true,
    this.enableEscapeToDismiss = true,
    super.key,
  });

  /// Controller da sidebar cujas camadas (paleta/gaveta) os atalhos comandam.
  final TrSidebarController controller;

  /// Conteúdo do app (tipicamente a raiz sob `MaterialApp.builder`).
  final Widget child;

  /// Intenção única de alternar o painel do assistente (Ctrl+J).
  /// O painel em si pertence ao app; nenhum estado dele vive aqui.
  final VoidCallback? onAssistantToggle;

  /// Habilita o atalho Ctrl+K (alterna a paleta). Desligado, Ctrl+K nem é
  /// capturado.
  final bool enablePaletteShortcut;

  /// Habilita o atalho Ctrl+J (intenção do assistente). Desligado, Ctrl+J
  /// nem é capturado.
  final bool enableAssistantShortcut;

  /// Habilita o Escape para fechar a camada mais alta do controller.
  /// Desligado, o Escape nem é capturado.
  final bool enableEscapeToDismiss;

  @override
  Widget build(BuildContext context) {
    final shortcuts = <ShortcutActivator, Intent>{};
    final actions = <Type, Action<Intent>>{};

    if (enablePaletteShortcut) {
      shortcuts[const SingleActivator(LogicalKeyboardKey.keyK, control: true)] =
          const _TogglePaletteIntent();
      actions[_TogglePaletteIntent] = CallbackAction<_TogglePaletteIntent>(
        onInvoke: (_) {
          controller.togglePalette();
          return null;
        },
      );
    }

    final assistantToggle = onAssistantToggle;
    if (enableAssistantShortcut && assistantToggle != null) {
      shortcuts[const SingleActivator(LogicalKeyboardKey.keyJ, control: true)] =
          const _ToggleAssistantIntent();
      actions[_ToggleAssistantIntent] = CallbackAction<_ToggleAssistantIntent>(
        onInvoke: (_) {
          assistantToggle();
          return null;
        },
      );
    }

    if (enableEscapeToDismiss) {
      shortcuts[const SingleActivator(LogicalKeyboardKey.escape)] =
          const _DismissTopLayerIntent();
      actions[_DismissTopLayerIntent] = _DismissTopLayerAction(controller);
    }

    return Shortcuts(
      shortcuts: shortcuts,
      child: Actions(
        actions: actions,
        // Focus com autofocus garante a captura dos atalhos desde a
        // abertura do app, antes da primeira interação focar um widget.
        // Qualquer foco legítimo (campo, botão, popup) o substitui e
        // continua propagando as teclas para este wrapper.
        child: Focus(autofocus: true, child: child),
      ),
    );
  }
}
