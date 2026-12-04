# trama_ui

**trama_ui** é uma biblioteca de Design System para Flutter. O nome **Trama** sugere o entrelaçamento de **tokens**, **temas** e **componentes** que se encaixam de forma coesa e previsível para construir interfaces consistentes.

---

## Padrões e Convenções

### 1. Classes (`Tr`)
Todas as classes públicas do Design System utilizam o prefixo curto **`Tr`** — curto de digitar, fácil de ler e com baixo risco de conflito com classes padrão do Flutter:
- Componentes: `TrButton`, `TrCard`, `TrTextField`, `TrAppBar`, `TrScaffold`, `TrDataTable`, `TrTimeline`, etc.
- Tokens e Temas: `TrColors`, `TrSpacing`, `TrBorderRadius`, `TrTypography`, `TrShadows`, `TrBreakpoints`, `TrTheme`, `TrProvider`.
- Iconografia: `TrIcon`, `TrIcons`, `TrIconButton`, `TrIconData`.

### 2. Tokens (`TrTokens` e `ThemeExtension`)
Os tokens podem ser acessados de duas formas complementares e previsíveis:
- **Acesso estático (`TrTokens`)**: ideal para constantes e estilos diretos:
  - Cores: `TrTokens.colorPrimary`, `TrTokens.colorSurface`, `TrTokens.colorError`, ...
  - Espaçamentos: `TrTokens.spaceXxs`, `TrTokens.spaceSm`, `TrTokens.spaceMd`, `TrTokens.spaceLg`, ...
  - Raios de borda: `TrTokens.radiusXs`, `TrTokens.radiusSm`, `TrTokens.radiusMd`, `TrTokens.radiusFull`, ...
  - Tipografia: `TrTokens.textDisplayLarge`, `TrTokens.textTitleMedium`, `TrTokens.textBodyMedium`, ...
  - Sombras e Breakpoints: `TrTokens.shadowSm`, `TrTokens.breakpointMobile`, ...
- **Acesso dinâmico sensível ao tema (`TrTheme.of(context)`)**: via `ThemeExtension`, adaptando-se automaticamente ao tema claro (`TrTheme.light()`) ou escuro (`TrTheme.dark()`).

### 3. Arquivos e Estrutura de Pastas
Os arquivos seguem `snake_case` com prefixo **`tr_`** nos componentes e organização em **pastas semânticas** para tokens, temas e iconografia:

```text
lib/
├── trama_ui.dart                  # Entrypoint público da biblioteca
└── src/
    ├── tokens/                    # Tokens de design (ThemeExtensions + TrTokens)
    │   ├── tokens.dart
    │   ├── tr_tokens.dart
    │   ├── tr_colors.dart
    │   ├── tr_spacing.dart
    │   ├── tr_border_radius.dart
    │   ├── tr_typography.dart
    │   ├── tr_shadows.dart
    │   └── tr_breakpoints.dart
    ├── theme/                     # Configuração de temas e provider
    │   ├── theme.dart
    │   ├── tr_theme.dart
    │   └── tr_provider.dart
    ├── iconography/               # Sistema de ícones
    │   ├── iconography.dart
    │   ├── tr_icon.dart
    │   ├── tr_icons.dart
    │   ├── tr_icon_button.dart
    │   └── tr_icon_data.dart
    └── components/                # Componentes de UI (tr_*.dart)
        ├── components.dart
        ├── tr_button.dart
        ├── tr_card.dart
        └── ...
```

---

## Como Usar

### 1. Configurar o Tema no `MaterialApp`

```dart
import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App com Trama UI',
      theme: TrTheme.light(),
      darkTheme: TrTheme.dark(),
      home: const HomePage(),
    );
  }
}
```

### 2. Consumir Tokens e Componentes

```dart
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(TrTokens.spaceMd),
        child: TrCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Bem-vindo ao trama_ui', style: theme.typography.titleLarge),
              const SizedBox(height: TrTokens.spaceSm),
              TrButton(
                label: 'Começar',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## Desenvolvimento e Verificação

```bash
flutter pub get
dart analyze lib test
flutter test
```
