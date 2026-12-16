<p align="center">
  <img src="doc/img/trama_ui_banner.svg" alt="trama_ui — Design System completo para Flutter com tokens unificados, temas claro/escuro e mais de 50 componentes acessíveis" width="100%" />
</p>

# trama_ui

**Design System completo para Flutter** — tokens unificados, suporte nativo a múltiplos temas claro/escuro via `ThemeExtension` e mais de 50 componentes acessíveis prontos para mobile, web e desktop.

<p align="center">
  <a href="https://pub.dev/packages/trama_ui"><img src="https://img.shields.io/pub/v/trama_ui.svg" alt="pub package" /></a>
  <a href="https://trama-ui-demo.web.app"><img src="https://img.shields.io/badge/Demo%20ao%20Vivo-Testar%20agora-6366F1?style=flat&logo=flutter&logoColor=white" alt="Demo ao Vivo" /></a>
  <a href="https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml"><img src="https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml/badge.svg" alt="CI" /></a>
  <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT" /></a>
</p>

> 🚀 **Explore todos os componentes no navegador:** acesse a **[Demo Interativa do trama_ui](https://trama-ui-demo.web.app)** para testar variantes, estados, acessibilidade e alternar ao vivo entre **4 temas completos (claro e escuro)** direto no AppBar.

---

## Por que usar o trama_ui?

- **Tokens duplos sem fricção (`TrTokens` + `TrTheme`):** use constantes estáticas (`TrTokens.spaceMd`, `TrTokens.radiusMd`) ou valores reativos ao tema via `ThemeExtension` (`TrTheme.of(context)`), com fallback seguro que nunca retorna `null`.
- **Múltiplos temas sem complicação (white-label, presets e claro/escuro):** crie quantos temas quiser com `TrTheme.light(...)` e `TrTheme.dark(...)` redefinindo **cores, tipografia (`fontFamily` + escala), densidade (`spacing`), geometria (`borderRadius`), elevação (`shadows`) e espessura de bordas (`borderWidth`)**. Alterne o tema em tempo real no `MaterialApp` com transição suave nativa (`TrTheme.lerp`) e transforme todos os componentes ativos sem tocar nas telas — ou faça ajustes pontuais com `Tr<Componente>Style.inherit(theme)`.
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
  trama_ui: ^0.3.0
```

> Requer Dart SDK `^3.13.0` e Flutter `>=3.47.0`. Suporta Android, iOS, macOS, **Web**, Windows e Linux.

### Novidades da 0.3.0

- **`TrSidebar` completo (Desktop/Web e Mobile):** navegação multinível (`subGroups`) com painel secundário recolhível ou sublista interna (`TrSidebarSubMenuMode`), busca com paleta (`Ctrl+K`), ação principal genérica (`TrSidebarAction`), internacionalização (`TrSidebarLabels`), menu de perfil flutuante (`TrPortal`) e modo mobile autônomo com barra flutuante em pílula, FAB separado e gaveta com drill-down em subníveis.
- **Novos componentes:** `TrJsonView` (visualizador interativo de JSON) e `TrScheduler` (agenda/calendário).

### Notas de migração para a 0.2.0

- **Imports Material/Cupertino modulares:** a partir do Flutter 3.47, `Material` e `Cupertino` foram extraídos do SDK. Substitua `package:flutter/material.dart` por `package:material_ui/material_ui.dart` e `package:flutter/cupertino.dart` por `package:cupertino_ui/cupertino_ui.dart` (já são dependências diretas do pacote).
- **`TrFilePicker` sem arrastar e soltar:** o suporte a drag-and-drop foi removido por incompatibilidade das versões atuais de `syncfusion_flutter_pdfviewer`/`file_picker` com `super_drag_and_drop`/`desktop_drop`. A seleção por clique/toque permanece inalterada.
- **`TrHtmlText` com renderer interno:** a dependência `flutter_html` foi removida (incompatível com `html 0.15.7+`). O componente agora usa um renderer interno sobre `package:html` para um subconjunto (parágrafos, ênfase, listas, títulos, citações, blocos de código, links estilizados e imagens); as APIs auxiliares (`trHtmlDecodeEntities`, `trHtmlLooksLikeHtml` etc.) foram mantidas.
- **`TrSideMenu`:** a renderização dos itens passou a ser interna (o widget `SideMenu` do `easy_sidemenu` ainda depende do `Material` do SDK); os tipos públicos (`SideMenuController`, `SideMenuItem`) foram mantidos.

---

## Como usar (Quick Start)

### 1. Configure o tema e a localização no `MaterialApp`

```dart
import 'package:material_ui/material_ui.dart';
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
import 'package:material_ui/material_ui.dart';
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

---

## Múltiplos temas com troca instantânea

Lidar com **múltiplos temas** — seja para apps **white-label**, múltiplas marcas, perfis visuais selecionáveis pelo usuário ou modos claro/escuro — é simples no `trama_ui` porque todo componente público ativo herda seus estilos diretamente de `TrTheme.of(context)`.

Basta definir seus temas com `TrTheme.light(...)` e `TrTheme.dark(...)` e alterná-los no `MaterialApp`. Toda a interface — cores, cantos, espaçamentos, tipografia, sombras e bordas — se atualiza automaticamente com **transição animada nativa** (`TrTheme.lerp`), sem condicionais espalhadas pelas telas nem duplicação de widgets.

<p align="center">
  <img src="doc/img/linkedin_trama_ui_temas.gif" alt="Demonstração do trama_ui alternando ao vivo entre múltiplos temas (Trama Padrão, Corporativo, Orgânico e Editorial) nos modos claro e escuro" width="100%" />
</p>
<p align="center">
  <em>Alternância ao vivo entre múltiplos temas completos (Trama Padrão, Corporativo, Orgânico e Editorial) nos modos claro e escuro — sem alterar uma linha das telas.</em>
</p>

### Defina e alterne entre temas com facilidade

Você pode criar um tema com identidade totalmente própria — de um visual corporativo compacto a um estilo orgânico arredondado ou editorial de alto contraste — passando apenas os tokens desejados:

```dart
final brandTheme = TrTheme.light(
  colors: TrColors.light().copyWith(
    primary: const Color(0xFFB91C1C),
    secondary: const Color(0xFF111111),
    surface: const Color(0xFFFFFFFF),
  ),
  borderRadius: const TrBorderRadius(
    zero: BorderRadius.zero,
    xs: BorderRadius.zero,
    sm: BorderRadius.zero,
    md: BorderRadius.zero,
    lg: BorderRadius.zero,
    xl: BorderRadius.zero,
    full: BorderRadius.zero,
  ),
  spacing: TrSpacing.regular().copyWith(md: 18, lg: 26),
  shadows: const TrShadows(
    none: BoxShadow(color: Colors.transparent),
    sm: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(2, 2)),
    md: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(4, 4)),
    lg: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(6, 6)),
  ),
  borderWidth: 2.0,
  fontFamily: 'Space Grotesk',
);
```

Para suportar vários temas simultaneamente em tempo de execução, basta mapear os presets e injetar o tema selecionado no `MaterialApp`:

```dart
final themes = <String, ({ThemeData light, ThemeData dark})>{
  'padrao': (light: TrTheme.light(), dark: TrTheme.dark()),
  'marca': (light: brandTheme, dark: brandDarkTheme),
};

// Troque apenas a chave ativa (via ValueNotifier, Provider, Riverpod, Bloc, etc.)
final active = themes[selectedThemeKey]!;

MaterialApp(
  theme: active.light,
  darkTheme: active.dark,
  themeMode: currentThemeMode,
  home: const HomePage(),
);
```

| Dimensão do tema | O que transforma nos componentes |
| :--- | :--- |
| **`colors`** | Paleta semântica completa (`primary`, `secondary`, `surface`, `outline`, `error`, `success`, `warning` e pares `on*`) |
| **`borderRadius`** | Curvatura de botões, cards, inputs, badges, alertas, diálogos, sheets, menus e tabelas (de cantos retos `0px` a pílulas suaves) |
| **`spacing`** | Densidade e respiro interno/externo dos componentes (de dashboards compactos a layouts arejados) |
| **`typography` + `fontFamily`** | Escala tipográfica, pesos e família de fonte propagados para todo o `ThemeData` e widgets `Tr*` |
| **`shadows`** | Elevação de cards, popovers, modais e menus (suave, difusa, dura ou plana) |
| **`borderWidth`** | Espessura global de bordas (`0.0` sem hairline até contornos marcantes como `2.0`) herdada automaticamente pelos `Tr*Style.inherit(theme)` |
| **`schedulerTheme`** | Tema dedicado do `TrScheduler` (`TrSchedulerTheme`/`TrSchedulerStyle`): fundos da grade, cores de hoje/agora, blocos de evento e alturas — registrado automaticamente e substituível por tema |
| **`jsonViewTheme`** | Tema dedicado do `TrJsonView` (`TrJsonViewTheme`/`TrJsonViewStyle`): fundos, cores de sintaxe, erros/busca e métricas do editor — registrado automaticamente e substituível por tema |

### Aplicativo de Exemplo (`example/`)

O repositório inclui um catálogo visual completo na pasta [`example/`](https://github.com/jheimes-silveira/trama_ui/tree/master/example) com exemplos interativos, variações, código, alternância claro/escuro e um **seletor multi-temas no AppBar** com 4 arquétipos contrastantes (*Trama Padrão*, *Corporativo*, *Orgânico* e *Editorial* — 8 combinações validadas em WCAG 2.1 AA):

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
| **`TrTheme`** | `ThemeExtension` central do Design System | `TrTheme.light(...)`, `TrTheme.dark(...)`, `TrTheme.of(context)` (`colors`, `typography`, `spacing`, `borderRadius`, `shadows`, `borderWidth`, `fontFamily`, `schedulerTheme`, `jsonViewTheme`, `extensions`) |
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
| **`TrScheduler`** | Calendário avançado com eventos (Dia/Semana/Mês/Agenda) | `controller` (`TrSchedulerController`), `eventsController` (`TrSchedulerEventsController`), `viewConfiguration` (`TrSchedulerDay/MultiDay/Month/ScheduleViewConfiguration`), `style`/`theme`, `onEventTapped`, `onSlotTapped`, arrastar/redimensionar |
| **`TrJsonView`** | Editor JSON (árvore + texto) com erros precisos | `json` ou `controller` (`TrJsonViewController`: `format`/`minify`/`sortKeys`, modos `TrJsonViewMode.tree/text`, busca, undo/redo, edições por `TrJsonPath`), `onChanged` (só válido), `onTextChanged`, `onErrorsChanged` (`TrJsonDiagnostic`), `readOnly`, `labels`, `theme`/`style` |
| **`TrDataTable<T>`** | Tabela de dados com ordenação e ações | `columns` (`TrDataTableColumn`), `TrDataTableActionColumn`, seleção e `cellBuilder` customizado |

### Mapa Completo de Categorias

| Categoria | Componentes |
| :--- | :--- |
| **Fundação** | `TrCollapsible`, `TrFocusedOutline`, `TrPortal`, `TrTappable` |
| **Layout** | `TrScaffold`, `TrFixedBottomBar`, `TrDivider`, `TrResizable`, `TrAdminShell`, `TrLayoutGrid`, `TrGridView`, `TrPagedGridView`, `TrContentSafeArea` |
| **Feedback** | `TrAlert`, `TrProgress`, `TrToast`, `TrToaster`, `TrTopSnackbar`, `TrSkeleton`, `TrEmptyState`, `TrRefreshIndicator` |
| **Overlays** | `TrDialog`, `TrSheet`, `TrPersistentSheet`, `TrPopover`, `TrPopoverMenu`, `TrContextMenu`, `TrTooltip` |
| **Tiles** | `TrTile`, `TrTileGroup`, `TrSelectMenuTile`, `TrSelectTileGroup` |
| **Dados** | `TrAccordion`, `TrAvatar`, `TrBadge`, `TrCalendar`, `TrLineCalendar`, `TrScheduler`, `TrJsonView`, `TrCard`, `TrItem`, `TrItemGroup`, `TrDataTable`, `TrKpiCard`, `TrTimeline`, `TrAuditTimeline`, `TrCarouselSlider`, `TrPdfViewer`, `TrDocumentViewer`, `TrHtmlText` |
| **Formulários** | `TrButton`, `TrTextField`, `TrTextFormField`, `TrSearchField`, `TrAutocomplete`, `TrCheckbox`, `TrSwitch`, `TrRadio`, `TrSelect`, `TrMultiSelect`, `TrSelectGroup`, `TrSlider`, `TrDateField`, `TrTimeField`, `TrTimePicker`, `TrPicker`, `TrOtpField`, `TrLabel`, `TrFilePicker` |
| **Navegação** | `TrSidebar`, `TrBottomNavigationBar`, `TrBreadcrumb`, `TrHeader`, `TrAppBar`, `TrPagination`, `TrTabs`, `TrStepIndicator`, `TrMonthNavigation` |
| **Iconografia** | `TrIcon`, `TrIcons`, `TrIconButton`, `TrIconData` |

---

## TrScheduler — calendário avançado com eventos

O **`TrScheduler`** é o calendário completo do `trama_ui` para telas que precisam de **eventos com horário** (agendas de clínicas, reservas, grades de aula, rituais de time): quatro visualizações — **Dia**, **Semana (multi-dia)**, **Mês** e **Agenda (schedule)** — com eventos **arrastáveis** (pressão longa) e **redimensionáveis** pelas bordas, faixa de **dia inteiro**, linha do horário atual ("agora"), destaque do dia atual e overlay "+N mais" na vista mensal. Toda a aparência deriva dos tokens do `TrTheme` (claro/escuro e temas customizados) por meio do tema dedicado `TrSchedulerTheme`/`TrSchedulerStyle`, sem dependências externas de calendário.

> Para apenas **selecionar datas** (dia/mês/intervalo, sem horários), continue usando o `TrCalendar` — mais leve e direto. Use o `TrScheduler` quando a hora de início/fim do compromisso importa.

### Modelo de uso (dois controllers + configurações de vista)

```dart
import 'package:trama_ui/trama_ui.dart';

// 1) Eventos (fonte de dados). Horários em UTC — use DateTime.utc(...).
final eventsController = TrSchedulerEventsController(
  initialEvents: [
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 15, 9),
      end: DateTime.utc(2026, 6, 15, 10),
      title: 'Consulta — Maria Silva',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 18),
      end: DateTime.utc(2026, 6, 19),
      title: 'Inventário',
      isAllDay: true, // faixa de dia inteiro no topo da grade
    ),
  ],
);

// 2) Navegação/visualização/seleção.
final controller = TrSchedulerController(
  viewConfiguration: const TrSchedulerMultiDayViewConfiguration(), // Semana
  initialDate: DateTime.utc(2026, 6, 15),
);

// 3) Widget (precisa de altura limitada: Expanded ou SizedBox).
SizedBox(
  height: 520,
  child: TrScheduler(
    controller: controller,
    eventsController: eventsController,
    onEventTapped: controller.selectEvent,
    onSlotTapped: (dateTime) {
      // Toque em horário vazio: abra o formulário de novo evento.
    },
    onEventRescheduled: (event) {
      // Arrastar concluiu: persista event.start/event.end.
    },
  ),
)
```

- **Trocar a vista** mantendo a data âncora: `controller.viewConfiguration = const TrSchedulerMonthViewConfiguration();` (alternativas: `TrSchedulerDayViewConfiguration`, `TrSchedulerMultiDayViewConfiguration(numberOfDays: 7)`, `TrSchedulerScheduleViewConfiguration`). **Navegar**: `jumpToNextPage()`, `jumpToPreviousPage()`, `jumpToDate(date)` ou `animateToDate(date)`/`animateToEvent(event)`.
- **Eventos ricos**: estenda `TrSchedulerEvent` com seus campos (ex.: paciente, sala) e sobrescreva `copyWithData` para que arrastar/redimensionar preserve os dados; use `TrSchedulerEventInteraction.readOnly()` para travar um evento e `color` para cor própria por bloco.
- **Bloco personalizado**: `eventBuilder: (context, event, isSelected) => ...` (grade horária e agenda; a vista mensal usa mini-blocos padrão). Lembre de envolver seu bloco em `Semantics(button: true, label: ...)` para manter a acessibilidade.
- **Somente leitura**: `allowReorder: false` no widget desabilita arrastar/redimensionar de uma vez.

### Tema do scheduler na estrutura principal

`TrTheme.light()`/`dark()` já registra um `TrSchedulerTheme` padrão (derivado dos seus tokens) nas `extensions` do `ThemeData`, então o calendário acompanha claro/escuro e white-label automaticamente. Para personalizar por tema:

```dart
MaterialApp(
  theme: TrTheme.light(
    schedulerTheme: TrSchedulerTheme.fromTrTheme(TrTheme.of(context)).copyWith(
      hourHeight: 64,
      style: TrSchedulerStyle.inherit(TrTheme.of(context)).copyWith(
        eventBorderRadius: BorderRadius.circular(12),
        todayIndicatorColor: Colors.deepPurple,
      ),
    ),
  ),
)
```

Ou pontualmente, sem tocar no tema global: `TrScheduler(..., style: TrSchedulerStyle.inherit(theme).copyWith(headerHeight: 44))`.

### Documentação interativa

No app de exemplo (`example/`), abra **Scheduler** na categoria *Apresentação de Dados*: **Visão Geral** (playground com troca de vista + exemplos reais de clínica/projeto/escola), **Variantes**, **Código** (snippets copiáveis), **Acessibilidade** (WCAG 2.1 AA) e **Storybook** (cenários prontos em claro/escuro).

---

## TrJsonView — editor JSON (árvore + texto)

O **`TrJsonView`** é o editor JSON do `trama_ui` para telas de **configuração/backoffice** e **inspeção de payloads**: vista em **árvore** (expandir/recolher, edição inline, adicionar/duplicar/remover nós, badges de tipo) e vista de **texto** (números de linha, marcas de erro na calha), com **busca** nas duas vistas (`Ctrl/⌘+F`, `F3`/`Shift+F3`, `Esc`), desfazer/refazer e diagnósticos precisos de delimitadores (não fechado, inesperado, mismatched — todos de uma vez, com linha/coluna) vindos de um parser próprio. Toda a aparência deriva dos tokens do `TrTheme` via `TrJsonViewTheme`/`TrJsonViewStyle`, sem dependências externas.

> Para apenas **exibir** JSON estático sem interação, um viewer leve basta. Use o `TrJsonView` (ou `readOnly: true` nele) quando busca, árvore e validade ajudam o usuário.

### Modelo de uso (widget mínimo e controller)

```dart
import 'package:trama_ui/trama_ui.dart';

// Mínimo — altura limitada obrigatória (Expanded ou SizedBox).
SizedBox(
  height: 520,
  child: TrJsonView(
    json: '{"tema": "escuro", "limite": 250}',
    onChanged: (value) => salvar(value), // só documento válido, decodificado
    onTextChanged: (text) => rascunho = text,
    onErrorsChanged: (errors) => temErros = errors.isNotEmpty,
  ),
)

// Com controller — toolbar externa (salvar só quando válido).
final controller = TrJsonViewController(text: '{"b":1,"a":2}');
controller.format();    // ou minify() / sortKeys()
controller.goToDiagnostic(0);
Expanded(child: TrJsonView(controller: controller))
```

- **Modos**: `TrJsonViewMode.tree` (padrão) e `TrJsonViewMode.text`, trocáveis pelo controller (`setMode`/`toggleMode`). `readOnly: true` trava edição mantendo busca/navegação.
- **Edições programáticas**: `updateValue(TrJsonPath.parse(r'$.tema'), 'claro')`, `renameKey`, `addChild`, `removeAt`, `duplicate`, `moveUp`/`moveDown` e `changeType` operam por caminho tipado.
- **Texto inválido nunca lança**: erros vão para `onErrorsChanged` (`List<TrJsonDiagnostic>` com `message`/`line`/`column`/`offset`/`kind`) e a árvore mostra a última versão válida em somente leitura, com banner.

### Tema do editor na estrutura principal

`TrTheme.light()`/`dark()` registra um `TrJsonViewTheme` padrão nas `extensions`. Para personalizar:

```dart
MaterialApp(
  theme: TrTheme.light(
    jsonViewTheme: TrJsonViewTheme.fromTrTheme(TrTheme.of(context)).copyWith(
      style: TrJsonViewStyle.inherit(TrTheme.of(context)).copyWith(
        fontSize: 14,
        rowHeight: 36,
        radius: BorderRadius.circular(16),
      ),
    ),
  ),
)
```

Ou pontualmente: `TrJsonView(..., style: TrJsonViewStyle.inherit(theme).copyWith(rowHeight: 28))`. Os textos da UI são substituíveis por `labels: const TrJsonViewLabels.ptBR().copyWith(...)` (padrão pt-BR; há `TrJsonViewLabels.english()`).

### Documentação interativa

No app de exemplo (`example/`), abra **JsonView** na categoria *Apresentação de Dados*: **Visão Geral** (playground com toolbar externa salvar-só-quando-válido + exemplos reais de backoffice/payload/settings), **Variantes**, **Código** (snippets copiáveis), **Acessibilidade** (WCAG 2.1 AA) e **Storybook** (cenários prontos em claro/escuro).

---

## Contribuindo

Contribuições são bem-vindas! Leia o [guia de contribuição](https://github.com/jheimes-silveira/trama_ui/blob/master/CONTRIBUTING.md) e o [Código de Conduta](https://github.com/jheimes-silveira/trama_ui/blob/master/CODE_OF_CONDUCT.md) antes de abrir uma issue ou pull request.

## Licença

Distribuído sob a licença **MIT** — veja [LICENSE](https://github.com/jheimes-silveira/trama_ui/blob/master/LICENSE) para mais detalhes.
