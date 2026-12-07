# trama_ui

**Design System completo para Flutter** — tokens unificados, temas claro/escuro via `ThemeExtension` e mais de 50 componentes acessíveis prontos para mobile, web e desktop.

[![pub package](https://img.shields.io/pub/v/trama_ui.svg)](https://pub.dev/packages/trama_ui)
[![Demo ao Vivo](https://img.shields.io/badge/Demo%20ao%20Vivo-Testar%20agora-6366F1?style=flat&logo=flutter&logoColor=white)](https://trama-ui-demo.web.app)
[![CI](https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml/badge.svg)](https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

> 🚀 **Explore todos os componentes no navegador:** acesse a **[Demo Interativa do trama_ui](https://trama-ui-demo.web.app)** para testar variantes, estados, acessibilidade e alternância entre tema claro e escuro em tempo real.

---

## Por que usar o trama_ui?

- **Tokens duplos sem fricção (`TrTokens` + `TrTheme`):** use constantes estáticas (`TrTokens.spaceMd`, `TrTokens.radiusMd`) ou valores reativos ao tema via `ThemeExtension` (`TrTheme.of(context)`), com fallback seguro que nunca retorna `null`.
- **Customização previsível por herança:** `TrTheme.light()` e `TrTheme.dark()` configuram o app inteiro em 2 linhas, e cada componente expõe seu próprio `Tr<Componente>Style.inherit(theme)` para sobrescritas cirúrgicas.
- **Pronto para apps brasileiros e globais:** `TrTextField` já traz factories com máscaras de domínio (`.cpf()`, `.phone()`, `.cpfOrCnpj()`, `.email()`, `.password()`), e `TrLocalizations` oferece `pt_BR` (padrão) e `en` sem geradores externos.
- **Acessibilidade e teclado de primeira classe:** foco confinado em modais (`FocusScope` + `Escape`), navegação por setas em abas (`TrTabs`), anúncios em `Semantics(liveRegion: true)` em alertas/toasts e suíte automatizada de contraste WCAG AA.
- **Catálogo completo com prefixo único `Tr`:** mais de 50 componentes cobrindo desde fundação (`TrTappable`, `TrPortal`) e formulários até overlays, calendários com `TrLocalDate`/`TrDateRange`, toasts empilháveis estilo Sonner e tabelas de dados (`TrDataTable`).

---

## Instalação

Pela linha de comando:

```bash
flutter pub add trama_ui
```

Ou adicione manualmente ao seu `pubspec.yaml`:

```yaml
dependencies:
  trama_ui: ^0.1.0
```

> Requer Dart SDK `^3.11.4` e Flutter.

---

## Como usar (Quick Start)

### 1. Configure o tema e a localização no `MaterialApp`

```dart
import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App com Trama UI',
      theme: TrTheme.light(),
      darkTheme: TrTheme.dark(),
      supportedLocales: TrLocalizations.supportedLocales,
      localizationsDelegates: const [
        TrLocalizations.delegate,
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      home: const HomePage(),
    );
  }
}
```

### 2. Monte sua tela com tokens e componentes

```dart
import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);

    return TrScaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(TrTokens.spaceMd),
            child: TrCard(
              title: Text('Cadastro rápido', style: theme.typography.titleLarge),
              subtitle: const Text('Componentes tematizados com validação e feedback.'),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TrTextField.cpf(
                    label: const Text('CPF'),
                    clearable: true,
                  ),
                  const SizedBox(height: TrTokens.spaceMd),
                  TrButton(
                    label: 'Salvar',
                    variant: TrButtonVariant.primary,
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: const Text('Salvo com sucesso'),
                        description: const Text('Os dados foram atualizados.'),
                        variant: TrToastVariant.success,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

### Aplicativo de Exemplo (`example/`)

O repositório inclui um catálogo visual completo na pasta [`example/`](https://github.com/jheimes-silveira/trama_ui/tree/main/example) com exemplos interativos, variações, código e alternância de tema claro/escuro:

```bash
cd example
flutter pub get
flutter run
```

---

## Principais Componentes e API

Todas as classes públicas seguem o prefixo **`Tr`** e são exportadas a partir de `package:trama_ui/trama_ui.dart`.

### API Principal

| Classe / Função | Papel | Principais parâmetros / recursos |
| :--- | :--- | :--- |
| **`TrTheme`** | `ThemeExtension` central do Design System | `TrTheme.light()`, `TrTheme.dark()`, `TrTheme.of(context)` (`colors`, `typography`, `spacing`, `borderRadius`, `shadows`) |
| **`TrTokens`** | Tokens estáticos de design | `colorPrimary`, `spaceXxs`..`spaceXxxxl`, `radiusXs`..`radiusFull`, tipografia, sombras e breakpoints |
| **`TrLocalizations`** | Localização nativa (`pt_BR` e `en`) | `TrLocalizations.delegate`, `supportedLocales`, `TrLocalizations.of(context)` |
| **`TrButton`** | Botão canônico e modo ícone (`TrButton.icon`) | `label`, `child`, `variant` (`primary`, `secondary`, `destructive`, `outline`, `ghost`, `text`), `prefix`, `suffix`, `isLoading`, `enabled`, `style` |
| **`TrTextField`** | Campo de texto + factories brasileiras | `label`, `description`, `error`, `hint`, `clearable`, `showPasswordVisibilityToggle`; factories `.cpf()`, `.phone()`, `.email()`, `.cpfOrCnpj()`, `.password()` |
| **`TrSelect<T>`** | Dropdown com busca (`.search`) e seções | `options` (`TrSelectOption`), `sections` (`TrSelectSection`), `controller`, `searchable`, `clearable`, `placeholder` |
| **`TrCard`** | Superfície estruturada ou livre (`TrCard.raw`) | `title`, `subtitle`, `image`, `child`, `onTap`, `padding`, `elevation`, `style` |
| **`TrScaffold`** | Layout estrutural de página | `body`/`child`, `header`, `sidebar`, `footer`, `appBars` (`TrAppBar`), `fixedBottomBar`, `bottomNavigationBar`, `drawer` |
| **`TrSidebar`** | Barra lateral com grupos recolhíveis | `groups` (`TrSidebarGroup` / `TrSidebarItem`), `controller`, `header`, `footer`, `onExpandedChanged` |
| **`TrDialog` / `showTrDialog`** | Modal acessível com scrim e `Escape` | `title`, `body`, `actions`, `direction`, `barrierDismissible`, `constraints`, `style` |
| **`TrToast` / `showTrToast`** | Notificações empilháveis estilo Sonner | `title`, `description`, `variant` (`default_`, `success`, `warning`, `destructive`), `duration`, `suffix`, `showCloseButton` |
| **`TrAlert`** | Banner contextual com `liveRegion` | `title`, `subtitle`, `icon`, `variant`; construtores `.success()`, `.warning()`, `.destructive()` |
| **`TrTabs`** | Abas com navegação por teclado | `children` (`TrTabEntry`), `controller` (`TrTabsController`), `initialIndex`, `onChange` |
| **`TrCalendar`** | Calendário (único, múltiplo ou intervalo) | `controller`, `initialMonth` (`TrLocalDate`), `start`, `end`, `initialView` (`days`, `months`, `years`), `onDayPressed` |
| **`TrDataTable<T>`** | Tabela de dados com ordenação e ações | `columns` (`TrDataTableColumn`), `TrDataTableActionColumn`, seleção e `cellBuilder` customizado |

### Mapa Completo de Categorias

| Categoria | Componentes |
| :--- | :--- |
| **Fundação** | `TrCollapsible`, `TrFocusedOutline`, `TrPortal`, `TrTappable` |
| **Layout** | `TrScaffold`, `TrFixedBottomBar`, `TrDivider`, `TrResizable`, `TrAdminShell`, `TrLayoutGrid`, `TrGridView`, `TrPagedGridView`, `TrContentSafeArea` |
| **Feedback** | `TrAlert`, `TrProgress`, `TrToast`, `TrToaster`, `TrTopSnackbar`, `TrSkeleton`, `TrEmptyState`, `TrRefreshIndicator` |
| **Overlays** | `TrDialog`, `TrSheet`, `TrPersistentSheet`, `TrPopover`, `TrPopoverMenu`, `TrContextMenu`, `TrTooltip` |
| **Tiles** | `TrTile`, `TrTileGroup`, `TrSelectMenuTile`, `TrSelectTileGroup` |
| **Dados** | `TrAccordion`, `TrAvatar`, `TrBadge`, `TrCalendar`, `TrLineCalendar`, `TrCard`, `TrItem`, `TrItemGroup`, `TrDataTable`, `TrKpiCard`, `TrTimeline`, `TrAuditTimeline`, `TrCarouselSlider`, `TrPdfViewer`, `TrDocumentViewer`, `TrHtmlText` |
| **Formulários** | `TrButton`, `TrTextField`, `TrTextFormField`, `TrSearchField`, `TrAutocomplete`, `TrCheckbox`, `TrSwitch`, `TrRadio`, `TrSelect`, `TrMultiSelect`, `TrSelectGroup`, `TrSlider`, `TrDateField`, `TrTimeField`, `TrTimePicker`, `TrPicker`, `TrOtpField`, `TrLabel`, `TrFilePicker` |
| **Navegação** | `TrSidebar`, `TrBottomNavigationBar`, `TrBreadcrumb`, `TrHeader`, `TrAppBar`, `TrPagination`, `TrTabs`, `TrStepIndicator`, `TrMonthNavigation` |
| **Iconografia** | `TrIcon`, `TrIcons`, `TrIconButton`, `TrIconData` |

---

## Contribuindo

Contribuições são bem-vindas! Leia o [guia de contribuição](https://github.com/jheimes-silveira/trama_ui/blob/main/CONTRIBUTING.md) e o [Código de Conduta](https://github.com/jheimes-silveira/trama_ui/blob/main/CODE_OF_CONDUCT.md) antes de abrir uma issue ou pull request.

## Licença

Distribuído sob a licença **MIT** — veja [LICENSE](https://github.com/jheimes-silveira/trama_ui/blob/main/LICENSE) para mais detalhes.
