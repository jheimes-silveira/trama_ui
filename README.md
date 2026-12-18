<p align="center">
  <img src="doc/img/trama_ui_banner.svg" alt="trama_ui — Complete Flutter Design System with unified tokens, light/dark themes and 50+ accessible components" width="100%" />
</p>

# trama_ui

**Language:** **English** | [Português (pt-BR)](https://github.com/jheimes-silveira/trama_ui/blob/master/README_pt_BR.md)

Hi! 👋 Welcome to **`trama_ui`**, a **complete Flutter Design System** designed to help you build consistent, accessible and beautiful interfaces on **mobile, web and desktop** — without reinventing basic components in every project.

<p align="center">
  <a href="https://pub.dev/packages/trama_ui"><img src="https://img.shields.io/pub/v/trama_ui.svg" alt="pub package" /></a>
  <a href="https://trama-ui-demo.web.app"><img src="https://img.shields.io/badge/Live%20Demo-Try%20now-6366F1?style=flat&logo=flutter&logoColor=white" alt="Live Demo" /></a>
  <a href="https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml"><img src="https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml/badge.svg" alt="CI" /></a>
  <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT" /></a>
</p>

> 🚀 **Want to see everything working before installing?** Open the **[trama_ui Interactive Demo](https://trama-ui-demo.web.app)** in your browser to test variants, copy code, check accessibility and switch live between **4 complete themes (light and dark)**.

---

## Why use `trama_ui`?

- **Gentle learning curve:** all public classes follow the **`Tr`** prefix and are exported from a single import (`package:trama_ui/trama_ui.dart`).
- **Static tokens and reactive theme:** use `TrTokens` for constant values or `TrTheme.of(context)` for values that react to the active theme (with a safe fallback that never returns `null`).
- **Multiple themes without the headache:** native light/dark support and **white-label** apps with animated transitions (`TrTheme.lerp`), without spreading conditionals across screens.
- **Ready for Brazilian and global apps:** built-in masks in `TrTextField` (`.cpf()`, `.phone()`, `.cpfOrCnpj()`, `.email()`, `.password()`) and native localization (`pt_BR` and `en`) via `TrLocalizations`.
- **First-class accessibility:** managed focus in modals (`Escape`), keyboard navigation in tabs, announcements via `Semantics(liveRegion: true)` and contrast validated against WCAG 2.1 AA.

---

## Getting Started

Add the package to your Flutter project:

```bash
flutter pub add trama_ui
```

Configure `TrTheme` in your `MaterialApp`:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

MaterialApp(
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
```

> Requires **Dart SDK `^3.13.0`** and **Flutter `>=3.47.0`**.

📖 **Go deeper:**
- [Complete Getting Started Guide](doc/guias/primeiros-passos.md) — installation, localization and your first screen step by step (in Portuguese).
- [What's New in 0.3.0 and Migration Notes](doc/guias/migracao.md) — what changed and how to update older projects (in Portuguese).

---

## Themes and Customization

In `trama_ui`, a **theme** does more than change the app's primary color: it centrally controls **colors, typography, spacing, border radius, shadows and border width**.

**What does this mean in practice?**  
Imagine you build an app for multiple clients (**white-label**) or want to offer light/dark mode and visual profiles (such as a compact corporate look or a rounded organic look). With `TrTheme`, you switch the theme in a single place in `MaterialApp` and **every screen updates automatically with a smooth animation** — without touching the widgets.

<p align="center">
  <img src="doc/img/guia_temas_anatomia.jpg" alt="Anatomy of a trama_ui theme showing Colors, Typography, Spacing, Borders, Shadows and Light/Dark Mode" width="100%" />
</p>

<p align="center">
  <img src="doc/img/linkedin_trama_ui_temas.gif" alt="trama_ui demo switching live between multiple themes in light and dark mode" width="100%" />
</p>
<p align="center">
  <em>Live switching between 4 theme archetypes (Trama Default, Corporate, Organic and Editorial) in light and dark modes.</em>
</p>

👉 **Choose your next step about themes:**
- 🎨 **[How to use themes](doc/guias/temas-como-usar.md)** — understand `TrTokens` vs `TrTheme.of(context)`, light/dark mode and point adjustments (in Portuguese).
- 🛠️ **[How to implement custom themes](doc/guias/temas-como-implementar.md)** — create your own brand, configure multiple themes in real time and customize sub-themes (in Portuguese).

---

## Featured Advanced Components

Beyond everyday components, `trama_ui` ships complete building blocks for rich product scenarios:

- **`TrScheduler`:** event calendar with times (Day, Week, Month and Agenda views), drag and resize appointments, no external dependencies.
- **`TrJsonView`:** interactive JSON editor and viewer with tree + text modes, search (`Ctrl+F`), undo/redo and precise syntax diagnostics.
- **`TrSidebar`:** multi-level sidebar for Desktop/Web (with `Ctrl+K` search) and standalone mobile navigation with a floating bar and drawer.

📖 **[Read the Advanced Components Guide](doc/guias/componentes-avancados.md)** (in Portuguese)

---

## trama_ui Components

Every component below has an interactive demo in the **[Live Demo](https://trama-ui-demo.web.app)**. Use the **Variants**, **Code** and **Accessibility** links to jump directly to the desired tab of each component.

| Component | What it does | Variants | Code | Accessibility |
| :--- | :--- | :---: | :---: | :---: |
| **Foundation** | | | | |
| `TrCollapsible` | Expands and collapses content with smooth animation. | [Variants](https://trama-ui-demo.web.app/#/components/foundation/collapsible?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/foundation/collapsible?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/foundation/collapsible?tab=accessibility) |
| `TrFocusedOutline` | Displays an accessible focus ring for keyboard navigation. | [Variants](https://trama-ui-demo.web.app/#/components/foundation/focused-outline?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/foundation/focused-outline?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/foundation/focused-outline?tab=accessibility) |
| `TrPortal` | Renders floating elements anchored to a target on screen. | [Variants](https://trama-ui-demo.web.app/#/components/foundation/portal?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/foundation/portal?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/foundation/portal?tab=accessibility) |
| `TrTappable` | Interactive base with touch, hover and focus states. | [Variants](https://trama-ui-demo.web.app/#/components/foundation/tappable?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/foundation/tappable?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/foundation/tappable?tab=accessibility) |
| **Layout and Containers** | | | | |
| `TrScaffold` | Main page structure with header, sidebar, body and footer. | [Variants](https://trama-ui-demo.web.app/#/components/layout/scaffold?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/layout/scaffold?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/layout/scaffold?tab=accessibility) |
| `TrDivider` | Horizontal or vertical divider line to separate sections. | [Variants](https://trama-ui-demo.web.app/#/components/layout/divider?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/layout/divider?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/layout/divider?tab=accessibility) |
| `TrResizable` | User-resizable panels with a draggable divider. | [Variants](https://trama-ui-demo.web.app/#/components/layout/resizable?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/layout/resizable?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/layout/resizable?tab=accessibility) |
| `TrCard` | Structured surface to group information and actions. | [Variants](https://trama-ui-demo.web.app/#/components/containers/card?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/containers/card?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/containers/card?tab=accessibility) |
| `TrLayoutGrid` | Responsive CSS Grid-style layout for complex screens. | [Variants](https://trama-ui-demo.web.app/#/components/containers/layout-grid?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/containers/layout-grid?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/containers/layout-grid?tab=accessibility) |
| `TrGridView` | Item grid with consistent spacing based on tokens. | [Variants](https://trama-ui-demo.web.app/#/components/containers/grid-view?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/containers/grid-view?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/containers/grid-view?tab=accessibility) |
| `TrFixedBottomBar` | Fixed bottom bar for persistent primary actions. | [Variants](https://trama-ui-demo.web.app/#/barra-inferior-fixa?tab=variants) | [Code](https://trama-ui-demo.web.app/#/barra-inferior-fixa?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/barra-inferior-fixa?tab=accessibility) |
| **Forms and Inputs** | | | | |
| `TrButton` | Primary button with visual variants, icons and loading state. | [Variants](https://trama-ui-demo.web.app/#/components/form/button?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/button?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/button?tab=accessibility) |
| `TrTextField` | Text field with validation and Brazilian masks (CPF, phone, password). | [Variants](https://trama-ui-demo.web.app/#/components/form/text-field?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/text-field?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/text-field?tab=accessibility) |
| `TrTextFormField` | Text field integrated with Flutter's `Form` and native validation. | [Variants](https://trama-ui-demo.web.app/#/components/form/text-form-field?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/text-form-field?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/text-form-field?tab=accessibility) |
| `TrInput` | Lean text input for custom compositions. | [Variants](https://trama-ui-demo.web.app/#/input?tab=variants) | [Code](https://trama-ui-demo.web.app/#/input?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/input?tab=accessibility) |
| `TrSearchField` | Search field with magnifier icon and clear button. | [Variants](https://trama-ui-demo.web.app/#/campo-busca?tab=variants) | [Code](https://trama-ui-demo.web.app/#/campo-busca?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/campo-busca?tab=accessibility) |
| `TrAutocomplete` | Text field with suggestions filtered as you type. | [Variants](https://trama-ui-demo.web.app/#/components/form/autocomplete?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/autocomplete?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/autocomplete?tab=accessibility) |
| `TrCheckbox` | Checkbox for multiple choices or confirmations. | [Variants](https://trama-ui-demo.web.app/#/components/form/checkbox?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/checkbox?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/checkbox?tab=accessibility) |
| `TrSwitch` | On/off switch for instant preferences. | [Variants](https://trama-ui-demo.web.app/#/components/form/switch?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/switch?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/switch?tab=accessibility) |
| `TrRadio` | Single-choice option button among mutually exclusive choices. | [Variants](https://trama-ui-demo.web.app/#/components/form/radio?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/radio?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/radio?tab=accessibility) |
| `TrSelect` | Dropdown with search and sections support. | [Variants](https://trama-ui-demo.web.app/#/components/form/select?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/select?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/select?tab=accessibility) |
| `TrMultiSelect` | Dropdown selector that allows choosing multiple items. | [Variants](https://trama-ui-demo.web.app/#/components/form/multi-select?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/multi-select?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/multi-select?tab=accessibility) |
| `TrSelectGroup` | Group of selectable options with label and validation. | [Variants](https://trama-ui-demo.web.app/#/components/form/select-group?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/select-group?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/select-group?tab=accessibility) |
| `TrSelectionGroup` | Visual selection group for filters and quick choices. | [Variants](https://trama-ui-demo.web.app/#/grupo-selecao?tab=variants) | [Code](https://trama-ui-demo.web.app/#/grupo-selecao?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/grupo-selecao?tab=accessibility) |
| `TrChosen` | Compact selector highlighting the chosen item. | [Variants](https://trama-ui-demo.web.app/#/selecao-escolhida?tab=variants) | [Code](https://trama-ui-demo.web.app/#/selecao-escolhida?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/selecao-escolhida?tab=accessibility) |
| `TrSlider` | Slider control to choose numeric values or ranges. | [Variants](https://trama-ui-demo.web.app/#/components/form/slider?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/slider?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/slider?tab=accessibility) |
| `TrDateField` | Date input field with integrated calendar. | [Variants](https://trama-ui-demo.web.app/#/components/form/date-field?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/date-field?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/date-field?tab=accessibility) |
| `TrTimeField` | Time input field with formatting and validation. | [Variants](https://trama-ui-demo.web.app/#/components/form/time-field?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/time-field?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/time-field?tab=accessibility) |
| `TrTimePicker` | Visual wheel time picker for hours and minutes. | [Variants](https://trama-ui-demo.web.app/#/components/form/time-picker?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/time-picker?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/time-picker?tab=accessibility) |
| `TrPicker` | Generic wheel selector for lists of values. | [Variants](https://trama-ui-demo.web.app/#/components/form/picker?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/picker?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/picker?tab=accessibility) |
| `TrOtpField` | Segmented field for verification codes (OTP/PIN). | [Variants](https://trama-ui-demo.web.app/#/components/form/otp-field?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/otp-field?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/otp-field?tab=accessibility) |
| `TrLabel` | Accessible label with description and error message support. | [Variants](https://trama-ui-demo.web.app/#/components/form/label?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/form/label?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/form/label?tab=accessibility) |
| **Feedback** | | | | |
| `TrAlert` | Contextual banner for warning, success, error or information. | [Variants](https://trama-ui-demo.web.app/#/components/feedback/alert?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/feedback/alert?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/feedback/alert?tab=accessibility) |
| `TrProgress` | Linear and circular progress bar or indicator. | [Variants](https://trama-ui-demo.web.app/#/components/feedback/progress?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/feedback/progress?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/feedback/progress?tab=accessibility) |
| `TrTopSnackbar` | Quick notification displayed at the top of the screen. | [Variants](https://trama-ui-demo.web.app/#/notificacao-superior?tab=variants) | [Code](https://trama-ui-demo.web.app/#/notificacao-superior?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/notificacao-superior?tab=accessibility) |
| `TrSkeleton` | Animated placeholder (shimmer) while data loads. | [Variants](https://trama-ui-demo.web.app/#/esqueleto?tab=variants) | [Code](https://trama-ui-demo.web.app/#/esqueleto?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/esqueleto?tab=accessibility) |
| `TrEmptyState` | Friendly empty state with illustration, message and action. | [Variants](https://trama-ui-demo.web.app/#/estado-vazio?tab=variants) | [Code](https://trama-ui-demo.web.app/#/estado-vazio?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/estado-vazio?tab=accessibility) |
| `TrRefreshIndicator` | Stylized pull-to-refresh indicator for lists. | [Variants](https://trama-ui-demo.web.app/#/atualizacao-indicador?tab=variants) | [Code](https://trama-ui-demo.web.app/#/atualizacao-indicador?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/atualizacao-indicador?tab=accessibility) |
| **Overlays** | | | | |
| `TrDialog` | Accessible modal with trapped focus and `Escape` to close. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/dialog?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/dialog?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/dialog?tab=accessibility) |
| `TrSheet` | Sliding panel (bottom or side) over the content. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/sheet?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/sheet?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/sheet?tab=accessibility) |
| `TrPersistentSheet` | Persistent sliding panel that coexists with the background screen. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/persistent-sheet?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/persistent-sheet?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/persistent-sheet?tab=accessibility) |
| `TrToast` | Stackable Sonner-style notifications with semantic variants. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/toast?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/toast?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/toast?tab=accessibility) |
| `TrPopover` | Anchored floating bubble to display contextual content. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/popover?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/popover?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/popover?tab=accessibility) |
| `TrPopoverMenu` | Dropdown menu of actions opened from a button or trigger. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/popover-menu?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/popover-menu?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/popover-menu?tab=accessibility) |
| `TrContextMenu` | Context menu triggered by right-click or long press. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/context-menu?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/context-menu?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/context-menu?tab=accessibility) |
| `TrTooltip` | Brief floating hint shown on hover or focus. | [Variants](https://trama-ui-demo.web.app/#/components/overlay/tooltip?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/overlay/tooltip?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/overlay/tooltip?tab=accessibility) |
| **Tiles** | | | | |
| `TrTile` | Interactive row with icon, title, subtitle and trailing action. | [Variants](https://trama-ui-demo.web.app/#/components/tile/tile?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/tile/tile?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/tile/tile?tab=accessibility) |
| `TrTileGroup` | Groups multiple `TrTile` items with dividers and unified borders. | [Variants](https://trama-ui-demo.web.app/#/components/tile/tile-group?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/tile/tile-group?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/tile/tile-group?tab=accessibility) |
| `TrSelectTileGroup` | Group of selectable tiles (single or multiple choice). | [Variants](https://trama-ui-demo.web.app/#/components/tile/select-tile-group?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/tile/select-tile-group?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/tile/select-tile-group?tab=accessibility) |
| `TrSelectMenuTile` | Tile that opens a popover menu for value selection. | [Variants](https://trama-ui-demo.web.app/#/components/tile/select-menu-tile?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/tile/select-menu-tile?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/tile/select-menu-tile?tab=accessibility) |
| **Data Presentation and Lists** | | | | |
| `TrAccordion` | Expandable sections for FAQs and grouped content. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/accordion?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/accordion?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/accordion?tab=accessibility) |
| `TrAvatar` | Visual user representation with image or initials. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/avatar?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/avatar?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/avatar?tab=accessibility) |
| `TrBadge` | Compact label for status, counters and categories. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/badge?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/badge?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/badge?tab=accessibility) |
| `TrCalendar` | Calendar for selecting a single date, multiple dates or a range. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/calendar?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/calendar?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/calendar?tab=accessibility) |
| `TrLineCalendar` | Compact horizontal calendar for quick day navigation. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/line-calendar?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/line-calendar?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/line-calendar?tab=accessibility) |
| `TrScheduler` | Complete schedule with timed events (Day, Week, Month, Agenda). | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/scheduler?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/scheduler?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/scheduler?tab=accessibility) |
| `TrJsonView` | JSON editor and viewer in tree and text modes with diagnostics. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/json-view?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/json-view?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/json-view?tab=accessibility) |
| `TrItem` | Versatile list element for menus and simple listings. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/item?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/item?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/item?tab=accessibility) |
| `TrItemGroup` | Structured grouper of `TrItem` items with header and dividers. | [Variants](https://trama-ui-demo.web.app/#/components/data-presentation/item-group?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/data-presentation/item-group?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/data-presentation/item-group?tab=accessibility) |
| `TrCarouselSlider` | Sliding carousel for banners, cards and galleries. | [Variants](https://trama-ui-demo.web.app/#/carrossel?tab=variants) | [Code](https://trama-ui-demo.web.app/#/carrossel?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/carrossel?tab=accessibility) |
| `TrCategoryChip` | Interactive chip to filter or highlight categories. | [Variants](https://trama-ui-demo.web.app/#/chip-categoria?tab=variants) | [Code](https://trama-ui-demo.web.app/#/chip-categoria?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/chip-categoria?tab=accessibility) |
| `TrListHorizontal` | Horizontally scrollable list ready for showcases and carousels. | [Variants](https://trama-ui-demo.web.app/#/lista-horizontal?tab=variants) | [Code](https://trama-ui-demo.web.app/#/lista-horizontal?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/lista-horizontal?tab=accessibility) |
| **Navigation** | | | | |
| `TrSidebar` | Multi-level sidebar with search (`Ctrl+K`) and mobile mode. | [Variants](https://trama-ui-demo.web.app/#/components/navigation/sidebar?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/navigation/sidebar?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/navigation/sidebar?tab=accessibility) |
| `TrAppBar` | Top application bar with title, back button and actions. | [Variants](https://trama-ui-demo.web.app/#/barra-app?tab=variants) | [Code](https://trama-ui-demo.web.app/#/barra-app?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/barra-app?tab=accessibility) |
| `TrHeader` | Page or section header with aligned actions. | [Variants](https://trama-ui-demo.web.app/#/components/navigation/header?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/navigation/header?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/navigation/header?tab=accessibility) |
| `TrBottomNavigationBar` | Bottom navigation bar for quickly switching destinations. | [Variants](https://trama-ui-demo.web.app/#/components/navigation/bottom-navigation-bar?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/navigation/bottom-navigation-bar?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/navigation/bottom-navigation-bar?tab=accessibility) |
| `TrBreadcrumb` | Hierarchical navigation trail showing the current path. | [Variants](https://trama-ui-demo.web.app/#/components/navigation/breadcrumb?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/navigation/breadcrumb?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/navigation/breadcrumb?tab=accessibility) |
| `TrTabs` | Tabs with animated indicator and keyboard navigation. | [Variants](https://trama-ui-demo.web.app/#/components/navigation/tabs?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/navigation/tabs?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/navigation/tabs?tab=accessibility) |
| `TrPagination` | Pagination controls for long lists and tables. | [Variants](https://trama-ui-demo.web.app/#/components/navigation/pagination?tab=variants) | [Code](https://trama-ui-demo.web.app/#/components/navigation/pagination?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/components/navigation/pagination?tab=accessibility) |
| `TrStepIndicator` | Visual step indicator for guided flows and forms. | [Variants](https://trama-ui-demo.web.app/#/indicador-passos?tab=variants) | [Code](https://trama-ui-demo.web.app/#/indicador-passos?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/indicador-passos?tab=accessibility) |
| **Iconography** | | | | |
| `TrIcons` | Unified catalog of icons available in the Design System. | [Variants](https://trama-ui-demo.web.app/#/catalogo-icones?tab=variants) | [Code](https://trama-ui-demo.web.app/#/catalogo-icones?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/catalogo-icones?tab=accessibility) |
| `TrIconButton` | Compact icon button with an accessible touch area. | [Variants](https://trama-ui-demo.web.app/#/botao-icone?tab=variants) | [Code](https://trama-ui-demo.web.app/#/botao-icone?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/botao-icone?tab=accessibility) |
| **Specialized** | | | | |
| `TrDataTable` | Data table with sorting, selection and actions column. | [Variants](https://trama-ui-demo.web.app/#/especializados/data-table?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/data-table?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/data-table?tab=accessibility) |
| `TrTable` | Lightweight responsive display table (cards or scroll mode), without sorting/selection/pagination. | [Variants](https://trama-ui-demo.web.app/#/especializados/tr-table?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/tr-table?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/tr-table?tab=accessibility) |
| `TrTimeline` | Chronological timeline for events and history. | [Variants](https://trama-ui-demo.web.app/#/especializados/timeline?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/timeline?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/timeline?tab=accessibility) |
| `TrPdfViewer` | Integrated PDF document viewer. | [Variants](https://trama-ui-demo.web.app/#/especializados/pdf-viewer?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/pdf-viewer?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/pdf-viewer?tab=accessibility) |
| `TrDocumentViewer` | Generic viewer for attachments and documents. | [Variants](https://trama-ui-demo.web.app/#/especializados/document-viewer?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/document-viewer?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/document-viewer?tab=accessibility) |
| `TrSideMenu` | Classic side menu with selection controller. | [Variants](https://trama-ui-demo.web.app/#/especializados/side-menu?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/side-menu?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/side-menu?tab=accessibility) |
| `TrHtmlText` | Internal safe and styled HTML content renderer. | [Variants](https://trama-ui-demo.web.app/#/especializados/html-text?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/html-text?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/html-text?tab=accessibility) |
| `TrPagedGridView` | Paged grid with incremental item loading. | [Variants](https://trama-ui-demo.web.app/#/especializados/paged-grid-view?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/paged-grid-view?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/paged-grid-view?tab=accessibility) |
| `TrEnterpriseStatus` | Corporate and operational status indicator. | [Variants](https://trama-ui-demo.web.app/#/especializados/enterprise-status?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/enterprise-status?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/enterprise-status?tab=accessibility) |
| `TrFadingNetworkProductImage` | Product image with smooth fade loading and caching. | [Variants](https://trama-ui-demo.web.app/#/especializados/fading-network-product-image?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/fading-network-product-image?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/fading-network-product-image?tab=accessibility) |
| `TrProductDescriptionWebview` | Displays rich product descriptions in an integrated WebView. | [Variants](https://trama-ui-demo.web.app/#/especializados/product-description-webview?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/product-description-webview?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/product-description-webview?tab=accessibility) |
| `TrProductImageEmpty` | Default placeholder for products without a registered image. | [Variants](https://trama-ui-demo.web.app/#/especializados/product-image-empty?tab=variants) | [Code](https://trama-ui-demo.web.app/#/especializados/product-image-empty?tab=code) | [Accessibility](https://trama-ui-demo.web.app/#/especializados/product-image-empty?tab=accessibility) |

---

## Example Application (`example/`)

Want to run the full catalog locally? The [`example/`](https://github.com/jheimes-silveira/trama_ui/tree/master/example) project is exactly the same app published at the [Live Demo](https://trama-ui-demo.web.app):

```bash
cd example
flutter pub get
flutter run
```

---

## AI Agent Skill (`trama-ui-screen-standards`)

Building with AI agents (Antigravity, Cursor, Claude Code, Codex, and others)? This repository provides the official **[`trama-ui-screen-standards`](https://github.com/jheimes-silveira/trama_ui/tree/master/.agents/skills/trama-ui-screen-standards)** skill ready to use.

**What it does:** guides the agent to create, review and refactor Flutter screens using only the official `trama_ui` components and dynamic tokens (`TrTheme.of(context)`) — ensuring visual consistency, button hierarchy, light/dark/white-label theme support and responsiveness without hardcoding.

**Use it in your multiplatform projects:** you can download the [`trama-ui-screen-standards`](https://github.com/jheimes-silveira/trama_ui/tree/master/.agents/skills/trama-ui-screen-standards) folder (`SKILL.md` and `references/`) and copy it into your Flutter project's skills directory (for example, `.agents/skills/trama-ui-screen-standards/`) to standardize AI-generated interfaces on **mobile, web and desktop**.

---

## Contributing

Contributions are very welcome! Before opening an issue or pull request, take a look at our [contributing guide](https://github.com/jheimes-silveira/trama_ui/blob/master/CONTRIBUTING.md) and [Code of Conduct](https://github.com/jheimes-silveira/trama_ui/blob/master/CODE_OF_CONDUCT.md).

## License

Distributed under the **MIT** license — see [LICENSE](https://github.com/jheimes-silveira/trama_ui/blob/master/LICENSE) for more details.
