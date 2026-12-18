<p align="center">
  <img src="doc/img/trama_ui_banner.svg" alt="trama_ui — Design System completo para Flutter com tokens unificados, temas claro/escuro e mais de 50 componentes acessíveis" width="100%" />
</p>

# trama_ui

**Idioma:** [English](https://github.com/jheimes-silveira/trama_ui/blob/master/README.md) | **Português (pt-BR)**

Olá! 👋 Bem-vindo ao **`trama_ui`**, um **Design System completo para Flutter** pensado para ajudar você a construir interfaces consistentes, acessíveis e bonitas em **mobile, web e desktop** — sem precisar reinventar componentes básicos a cada projeto.

<p align="center">
  <a href="https://pub.dev/packages/trama_ui"><img src="https://img.shields.io/pub/v/trama_ui.svg" alt="pub package" /></a>
  <a href="https://trama-ui-demo.web.app"><img src="https://img.shields.io/badge/Demo%20ao%20Vivo-Testar%20agora-6366F1?style=flat&logo=flutter&logoColor=white" alt="Demo ao Vivo" /></a>
  <a href="https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml"><img src="https://github.com/jheimes-silveira/trama_ui/actions/workflows/ci.yml/badge.svg" alt="CI" /></a>
  <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT" /></a>
</p>

> 🚀 **Quer ver tudo funcionando antes de instalar?** Acesse a **[Demo Interativa do trama_ui](https://trama-ui-demo.web.app)** no navegador para testar variantes, copiar código, conferir acessibilidade e alternar ao vivo entre **4 temas completos (claro e escuro)**.

---

## Por que usar o `trama_ui`?

- **Curva de aprendizado suave:** todas as classes públicas seguem o prefixo **`Tr`** e são exportadas em um único import (`package:trama_ui/trama_ui.dart`).
- **Tokens estáticos e tema reativo:** use `TrTokens` para valores constantes ou `TrTheme.of(context)` para valores que reagem ao tema ativo (com fallback seguro que nunca retorna `null`).
- **Múltiplos temas sem dor de cabeça:** suporte nativo a claro/escuro e apps **white-label** com transição animada (`TrTheme.lerp`), sem espalhar condicionais pelas telas.
- **Pronto para apps brasileiros e globais:** máscaras prontas em `TrTextField` (`.cpf()`, `.phone()`, `.cpfOrCnpj()`, `.email()`, `.password()`) e localização nativa (`pt_BR` e `en`) via `TrLocalizations`.
- **Acessibilidade de primeira classe:** foco gerenciado em modais (`Escape`), navegação por teclado em abas, anúncios em `Semantics(liveRegion: true)` e contraste validado em WCAG 2.1 AA.

---

## Primeiros Passos

Adicione o pacote ao seu projeto Flutter:

```bash
flutter pub add trama_ui
```

Configure o `TrTheme` no seu `MaterialApp`:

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

> Requer **Dart SDK `^3.13.0`** e **Flutter `>=3.47.0`**.

📖 **Aprofunde-se:**
- [Guia completo de Primeiros Passos](doc/guias/primeiros-passos.md) — instalação, localização e sua primeira tela passo a passo.
- [Novidades da 0.3.0 e Notas de Migração](doc/guias/migracao.md) — o que mudou e como atualizar projetos antigos.

---

## Temas e Personalização

No `trama_ui`, um **tema** não muda apenas a cor principal do app: ele controla de forma centralizada **cores, tipografia, espaçamentos, cantos arredondados, sombras e espessura de bordas**.

**Na prática, como isso ajuda você?**  
Imagine que você desenvolve um app para múltiplos clientes (**white-label**) ou quer oferecer modo claro/escuro e perfis visuais (como um visual corporativo compacto ou um visual orgânico arredondado). Com o `TrTheme`, você troca o tema em um único lugar no `MaterialApp` e **todas as telas se atualizam automaticamente com animação suave** — sem mexer nos widgets.

<p align="center">
  <img src="doc/img/guia_temas_anatomia.jpg" alt="Anatomia de um tema no Trama UI mostrando Cores, Tipografia, Espaçamento, Bordas, Sombras e Modo Claro/Escuro" width="100%" />
</p>

<p align="center">
  <img src="doc/img/linkedin_trama_ui_temas.gif" alt="Demonstração do trama_ui alternando ao vivo entre múltiplos temas nos modos claro e escuro" width="100%" />
</p>
<p align="center">
  <em>Alternância ao vivo entre 4 arquétipos de tema (Trama Padrão, Corporativo, Orgânico e Editorial) nos modos claro e escuro.</em>
</p>

👉 **Escolha seu próximo passo sobre temas:**
- 🎨 **[Como usar temas](doc/guias/temas-como-usar.md)** — entenda `TrTokens` vs `TrTheme.of(context)`, modo claro/escuro e ajustes pontuais.
- 🛠️ **[Como implementar temas customizados](doc/guias/temas-como-implementar.md)** — crie sua própria marca, configure múltiplos temas em tempo real e personalize sub-temas.

---

## Componentes Avançados em Destaque

Além dos componentes do dia a dia, o `trama_ui` traz blocos completos para cenários ricos de produto:

- **`TrScheduler`:** calendário de eventos com horários (vistas Dia, Semana, Mês e Agenda), arrastar e redimensionar compromissos, sem dependências externas.
- **`TrJsonView`:** editor e visualizador interativo de JSON com modo árvore + texto, busca (`Ctrl+F`), undo/redo e diagnósticos de sintaxe precisos.
- **`TrSidebar`:** barra lateral multinível para Desktop/Web (com busca `Ctrl+K`) e navegação mobile autônoma com barra flutuante e gaveta.

📖 **[Ver guia prático dos Componentes Avançados](doc/guias/componentes-avancados.md)**

---

## Componentes Trama_ui

Todos os componentes abaixo possuem demonstração interativa na **[Demo ao Vivo](https://trama-ui-demo.web.app)**. Use os links de **Variantes**, **Código** e **Acessibilidade** para abrir diretamente a aba desejada de cada componente.

| Componente | O que faz | Variantes | Código | Acessibilidade |
| :--- | :--- | :---: | :---: | :---: |
| **Fundação** | | | | |
| `TrCollapsible` | Expande e recolhe conteúdos com animação suave. | [Variantes](https://trama-ui-demo.web.app/#/components/foundation/collapsible?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/foundation/collapsible?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/foundation/collapsible?tab=accessibility) |
| `TrFocusedOutline` | Exibe anel de foco acessível para navegação por teclado. | [Variantes](https://trama-ui-demo.web.app/#/components/foundation/focused-outline?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/foundation/focused-outline?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/foundation/focused-outline?tab=accessibility) |
| `TrPortal` | Renderiza elementos flutuantes ancorados a um alvo na tela. | [Variantes](https://trama-ui-demo.web.app/#/components/foundation/portal?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/foundation/portal?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/foundation/portal?tab=accessibility) |
| `TrTappable` | Base interativa com estados de toque, hover e foco. | [Variantes](https://trama-ui-demo.web.app/#/components/foundation/tappable?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/foundation/tappable?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/foundation/tappable?tab=accessibility) |
| **Layout e Containers** | | | | |
| `TrScaffold` | Estrutura principal de página com cabeçalho, sidebar, corpo e rodapé. | [Variantes](https://trama-ui-demo.web.app/#/components/layout/scaffold?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/layout/scaffold?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/layout/scaffold?tab=accessibility) |
| `TrDivider` | Linha divisória horizontal ou vertical para separar seções. | [Variantes](https://trama-ui-demo.web.app/#/components/layout/divider?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/layout/divider?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/layout/divider?tab=accessibility) |
| `TrResizable` | Painéis redimensionáveis pelo usuário com divisória arrastável. | [Variantes](https://trama-ui-demo.web.app/#/components/layout/resizable?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/layout/resizable?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/layout/resizable?tab=accessibility) |
| `TrCard` | Superfície estruturada para agrupar informações e ações. | [Variantes](https://trama-ui-demo.web.app/#/components/containers/card?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/containers/card?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/containers/card?tab=accessibility) |
| `TrLayoutGrid` | Grade responsiva estilo CSS Grid para layouts complexos. | [Variantes](https://trama-ui-demo.web.app/#/components/containers/layout-grid?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/containers/layout-grid?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/containers/layout-grid?tab=accessibility) |
| `TrGridView` | Grade de itens com espaçamento consistente pelos tokens. | [Variantes](https://trama-ui-demo.web.app/#/components/containers/grid-view?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/containers/grid-view?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/containers/grid-view?tab=accessibility) |
| `TrFixedBottomBar` | Barra inferior fixa para ações principais persistentes. | [Variantes](https://trama-ui-demo.web.app/#/barra-inferior-fixa?tab=variants) | [Código](https://trama-ui-demo.web.app/#/barra-inferior-fixa?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/barra-inferior-fixa?tab=accessibility) |
| **Formulários e Entradas** | | | | |
| `TrButton` | Botão principal com variantes visuais, ícones e estado de carregamento. | [Variantes](https://trama-ui-demo.web.app/#/components/form/button?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/button?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/button?tab=accessibility) |
| `TrTextField` | Campo de texto com validação e factories brasileiras (CPF, telefone, senha). | [Variantes](https://trama-ui-demo.web.app/#/components/form/text-field?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/text-field?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/text-field?tab=accessibility) |
| `TrTextFormField` | Campo de texto integrado ao `Form` do Flutter com validação nativa. | [Variantes](https://trama-ui-demo.web.app/#/components/form/text-form-field?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/text-form-field?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/text-form-field?tab=accessibility) |
| `TrInput` | Entrada de texto enxuta para composições customizadas. | [Variantes](https://trama-ui-demo.web.app/#/input?tab=variants) | [Código](https://trama-ui-demo.web.app/#/input?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/input?tab=accessibility) |
| `TrSearchField` | Campo de busca com ícone de lupa e botão de limpar. | [Variantes](https://trama-ui-demo.web.app/#/campo-busca?tab=variants) | [Código](https://trama-ui-demo.web.app/#/campo-busca?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/campo-busca?tab=accessibility) |
| `TrAutocomplete` | Campo de texto com sugestões filtradas conforme a digitação. | [Variantes](https://trama-ui-demo.web.app/#/components/form/autocomplete?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/autocomplete?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/autocomplete?tab=accessibility) |
| `TrCheckbox` | Caixa de seleção para múltiplas escolhas ou confirmações. | [Variantes](https://trama-ui-demo.web.app/#/components/form/checkbox?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/checkbox?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/checkbox?tab=accessibility) |
| `TrSwitch` | Interruptor liga/desliga para preferências instantâneas. | [Variantes](https://trama-ui-demo.web.app/#/components/form/switch?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/switch?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/switch?tab=accessibility) |
| `TrRadio` | Botão de opção única entre escolhas mutuamente exclusivas. | [Variantes](https://trama-ui-demo.web.app/#/components/form/radio?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/radio?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/radio?tab=accessibility) |
| `TrSelect` | Lista suspensa (dropdown) com suporte a busca e seções. | [Variantes](https://trama-ui-demo.web.app/#/components/form/select?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/select?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/select?tab=accessibility) |
| `TrMultiSelect` | Seletor suspenso que permite escolher múltiplos itens. | [Variantes](https://trama-ui-demo.web.app/#/components/form/multi-select?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/multi-select?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/multi-select?tab=accessibility) |
| `TrSelectGroup` | Grupo de opções selecionáveis com rótulo e validação. | [Variantes](https://trama-ui-demo.web.app/#/components/form/select-group?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/select-group?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/select-group?tab=accessibility) |
| `TrSelectionGroup` | Grupo visual de seleção para filtros e escolhas rápidas. | [Variantes](https://trama-ui-demo.web.app/#/grupo-selecao?tab=variants) | [Código](https://trama-ui-demo.web.app/#/grupo-selecao?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/grupo-selecao?tab=accessibility) |
| `TrChosen` | Seletor compacto destacando o item escolhido. | [Variantes](https://trama-ui-demo.web.app/#/selecao-escolhida?tab=variants) | [Código](https://trama-ui-demo.web.app/#/selecao-escolhida?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/selecao-escolhida?tab=accessibility) |
| `TrSlider` | Controle deslizante para escolher valores ou intervalos numéricos. | [Variantes](https://trama-ui-demo.web.app/#/components/form/slider?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/slider?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/slider?tab=accessibility) |
| `TrDateField` | Campo de entrada de data com calendário integrado. | [Variantes](https://trama-ui-demo.web.app/#/components/form/date-field?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/date-field?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/date-field?tab=accessibility) |
| `TrTimeField` | Campo de entrada de horário com formatação e validação. | [Variantes](https://trama-ui-demo.web.app/#/components/form/time-field?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/time-field?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/time-field?tab=accessibility) |
| `TrTimePicker` | Seletor visual de horas e minutos em roda. | [Variantes](https://trama-ui-demo.web.app/#/components/form/time-picker?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/time-picker?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/time-picker?tab=accessibility) |
| `TrPicker` | Seletor genérico em roda para listas de valores. | [Variantes](https://trama-ui-demo.web.app/#/components/form/picker?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/picker?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/picker?tab=accessibility) |
| `TrOtpField` | Campo segmentado para códigos de verificação (OTP/PIN). | [Variantes](https://trama-ui-demo.web.app/#/components/form/otp-field?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/otp-field?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/otp-field?tab=accessibility) |
| `TrLabel` | Rótulo acessível com suporte a descrição e mensagem de erro. | [Variantes](https://trama-ui-demo.web.app/#/components/form/label?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/form/label?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/form/label?tab=accessibility) |
| **Feedback** | | | | |
| `TrAlert` | Banner contextual de aviso, sucesso, erro ou informação. | [Variantes](https://trama-ui-demo.web.app/#/components/feedback/alert?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/feedback/alert?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/feedback/alert?tab=accessibility) |
| `TrProgress` | Barra ou indicador de progresso linear e circular. | [Variantes](https://trama-ui-demo.web.app/#/components/feedback/progress?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/feedback/progress?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/feedback/progress?tab=accessibility) |
| `TrTopSnackbar` | Notificação rápida exibida no topo da tela. | [Variantes](https://trama-ui-demo.web.app/#/notificacao-superior?tab=variants) | [Código](https://trama-ui-demo.web.app/#/notificacao-superior?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/notificacao-superior?tab=accessibility) |
| `TrSkeleton` | Placeholder animado (shimmer) enquanto dados carregam. | [Variantes](https://trama-ui-demo.web.app/#/esqueleto?tab=variants) | [Código](https://trama-ui-demo.web.app/#/esqueleto?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/esqueleto?tab=accessibility) |
| `TrEmptyState` | Estado vazio amigável com ilustração, mensagem e ação. | [Variantes](https://trama-ui-demo.web.app/#/estado-vazio?tab=variants) | [Código](https://trama-ui-demo.web.app/#/estado-vazio?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/estado-vazio?tab=accessibility) |
| `TrRefreshIndicator` | Indicador pull-to-refresh estilizado para listas. | [Variantes](https://trama-ui-demo.web.app/#/atualizacao-indicador?tab=variants) | [Código](https://trama-ui-demo.web.app/#/atualizacao-indicador?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/atualizacao-indicador?tab=accessibility) |
| **Overlays** | | | | |
| `TrDialog` | Modal acessível com foco confinado e fechamento por `Escape`. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/dialog?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/dialog?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/dialog?tab=accessibility) |
| `TrSheet` | Painel deslizante (bottom ou lateral) sobre o conteúdo. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/sheet?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/sheet?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/sheet?tab=accessibility) |
| `TrPersistentSheet` | Painel deslizante persistente que convive com a tela de fundo. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/persistent-sheet?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/persistent-sheet?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/persistent-sheet?tab=accessibility) |
| `TrToast` | Notificações empilháveis estilo Sonner com variantes semânticas. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/toast?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/toast?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/toast?tab=accessibility) |
| `TrPopover` | Balão flutuante ancorado para exibir conteúdo contextual. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/popover?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/popover?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/popover?tab=accessibility) |
| `TrPopoverMenu` | Menu suspenso de ações aberto a partir de um botão ou gatilho. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/popover-menu?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/popover-menu?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/popover-menu?tab=accessibility) |
| `TrContextMenu` | Menu de contexto acionado por clique direito ou toque longo. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/context-menu?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/context-menu?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/context-menu?tab=accessibility) |
| `TrTooltip` | Dica flutuante breve exibida ao passar o mouse ou focar. | [Variantes](https://trama-ui-demo.web.app/#/components/overlay/tooltip?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/overlay/tooltip?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/overlay/tooltip?tab=accessibility) |
| **Tiles** | | | | |
| `TrTile` | Linha interativa com ícone, título, subtítulo e ação lateral. | [Variantes](https://trama-ui-demo.web.app/#/components/tile/tile?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/tile/tile?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/tile/tile?tab=accessibility) |
| `TrTileGroup` | Agrupa múltiplos `TrTile` com divisórias e bordas unificadas. | [Variantes](https://trama-ui-demo.web.app/#/components/tile/tile-group?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/tile/tile-group?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/tile/tile-group?tab=accessibility) |
| `TrSelectTileGroup` | Grupo de tiles selecionáveis (única ou múltipla escolha). | [Variantes](https://trama-ui-demo.web.app/#/components/tile/select-tile-group?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/tile/select-tile-group?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/tile/select-tile-group?tab=accessibility) |
| `TrSelectMenuTile` | Tile que abre um menu popover para seleção de valor. | [Variantes](https://trama-ui-demo.web.app/#/components/tile/select-menu-tile?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/tile/select-menu-tile?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/tile/select-menu-tile?tab=accessibility) |
| **Apresentação de Dados e Listas** | | | | |
| `TrAccordion` | Seções expansíveis para FAQs e conteúdos agrupados. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/accordion?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/accordion?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/accordion?tab=accessibility) |
| `TrAvatar` | Representação visual de usuário com imagem ou iniciais. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/avatar?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/avatar?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/avatar?tab=accessibility) |
| `TrBadge` | Etiqueta compacta para status, contadores e categorias. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/badge?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/badge?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/badge?tab=accessibility) |
| `TrCalendar` | Calendário para seleção de data única, múltipla ou intervalo. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/calendar?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/calendar?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/calendar?tab=accessibility) |
| `TrLineCalendar` | Calendário horizontal compacto para navegação rápida por dia. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/line-calendar?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/line-calendar?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/line-calendar?tab=accessibility) |
| `TrScheduler` | Agenda completa com eventos por horário (Dia, Semana, Mês, Agenda). | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/scheduler?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/scheduler?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/scheduler?tab=accessibility) |
| `TrJsonView` | Editor e visualizador JSON em árvore e texto com diagnósticos. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/json-view?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/json-view?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/json-view?tab=accessibility) |
| `TrItem` | Elemento de lista versátil para menus e listagens simples. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/item?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/item?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/item?tab=accessibility) |
| `TrItemGroup` | Agrupador estruturado de `TrItem` com cabeçalho e divisórias. | [Variantes](https://trama-ui-demo.web.app/#/components/data-presentation/item-group?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/data-presentation/item-group?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/data-presentation/item-group?tab=accessibility) |
| `TrCarouselSlider` | Carrossel deslizante para banners, cards e galerias. | [Variantes](https://trama-ui-demo.web.app/#/carrossel?tab=variants) | [Código](https://trama-ui-demo.web.app/#/carrossel?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/carrossel?tab=accessibility) |
| `TrCategoryChip` | Chip interativo para filtrar ou destacar categorias. | [Variantes](https://trama-ui-demo.web.app/#/chip-categoria?tab=variants) | [Código](https://trama-ui-demo.web.app/#/chip-categoria?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/chip-categoria?tab=accessibility) |
| `TrListHorizontal` | Lista com rolagem horizontal pronta para vitrines e carrosséis. | [Variantes](https://trama-ui-demo.web.app/#/lista-horizontal?tab=variants) | [Código](https://trama-ui-demo.web.app/#/lista-horizontal?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/lista-horizontal?tab=accessibility) |
| **Navegação** | | | | |
| `TrSidebar` | Barra lateral multinível com busca (`Ctrl+K`) e modo mobile. | [Variantes](https://trama-ui-demo.web.app/#/components/navigation/sidebar?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/navigation/sidebar?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/navigation/sidebar?tab=accessibility) |
| `TrAppBar` | Barra superior de aplicativo com título, voltar e ações. | [Variantes](https://trama-ui-demo.web.app/#/barra-app?tab=variants) | [Código](https://trama-ui-demo.web.app/#/barra-app?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/barra-app?tab=accessibility) |
| `TrHeader` | Cabeçalho de página ou seção com ações alinhadas. | [Variantes](https://trama-ui-demo.web.app/#/components/navigation/header?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/navigation/header?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/navigation/header?tab=accessibility) |
| `TrBottomNavigationBar` | Barra de navegação inferior para troca rápida de destinos. | [Variantes](https://trama-ui-demo.web.app/#/components/navigation/bottom-navigation-bar?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/navigation/bottom-navigation-bar?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/navigation/bottom-navigation-bar?tab=accessibility) |
| `TrBreadcrumb` | Trilha de navegação hierárquica mostrando o caminho atual. | [Variantes](https://trama-ui-demo.web.app/#/components/navigation/breadcrumb?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/navigation/breadcrumb?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/navigation/breadcrumb?tab=accessibility) |
| `TrTabs` | Abas com indicador animado e navegação por teclado. | [Variantes](https://trama-ui-demo.web.app/#/components/navigation/tabs?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/navigation/tabs?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/navigation/tabs?tab=accessibility) |
| `TrPagination` | Controles de paginação para listas e tabelas extensas. | [Variantes](https://trama-ui-demo.web.app/#/components/navigation/pagination?tab=variants) | [Código](https://trama-ui-demo.web.app/#/components/navigation/pagination?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/components/navigation/pagination?tab=accessibility) |
| `TrStepIndicator` | Indicador visual de etapas para fluxos e formulários guiados. | [Variantes](https://trama-ui-demo.web.app/#/indicador-passos?tab=variants) | [Código](https://trama-ui-demo.web.app/#/indicador-passos?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/indicador-passos?tab=accessibility) |
| **Iconografia** | | | | |
| `TrIcons` | Catálogo unificado de ícones disponíveis no Design System. | [Variantes](https://trama-ui-demo.web.app/#/catalogo-icones?tab=variants) | [Código](https://trama-ui-demo.web.app/#/catalogo-icones?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/catalogo-icones?tab=accessibility) |
| `TrIconButton` | Botão compacto de ícone com área de toque acessível. | [Variantes](https://trama-ui-demo.web.app/#/botao-icone?tab=variants) | [Código](https://trama-ui-demo.web.app/#/botao-icone?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/botao-icone?tab=accessibility) |
| **Especializados** | | | | |
| `TrDataTable` | Tabela de dados com ordenação, seleção e coluna de ações. | [Variantes](https://trama-ui-demo.web.app/#/especializados/data-table?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/data-table?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/data-table?tab=accessibility) |
| `TrTable` | Tabela de exibição leve e responsiva (modo cards ou scroll), sem ordenação/seleção/paginação. | [Variantes](https://trama-ui-demo.web.app/#/especializados/tr-table?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/tr-table?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/tr-table?tab=accessibility) |
| `TrTimeline` | Linha do tempo cronológica para eventos e histórico. | [Variantes](https://trama-ui-demo.web.app/#/especializados/timeline?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/timeline?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/timeline?tab=accessibility) |
| `TrPdfViewer` | Visualizador integrado de documentos PDF. | [Variantes](https://trama-ui-demo.web.app/#/especializados/pdf-viewer?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/pdf-viewer?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/pdf-viewer?tab=accessibility) |
| `TrDocumentViewer` | Visualizador genérico para anexos e documentos. | [Variantes](https://trama-ui-demo.web.app/#/especializados/document-viewer?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/document-viewer?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/document-viewer?tab=accessibility) |
| `TrSideMenu` | Menu lateral clássico com controlador de seleção. | [Variantes](https://trama-ui-demo.web.app/#/especializados/side-menu?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/side-menu?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/side-menu?tab=accessibility) |
| `TrHtmlText` | Renderizador interno de conteúdo HTML seguro e estilizado. | [Variantes](https://trama-ui-demo.web.app/#/especializados/html-text?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/html-text?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/html-text?tab=accessibility) |
| `TrPagedGridView` | Grade paginada com carregamento incremental de itens. | [Variantes](https://trama-ui-demo.web.app/#/especializados/paged-grid-view?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/paged-grid-view?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/paged-grid-view?tab=accessibility) |
| `TrEnterpriseStatus` | Indicador de status corporativo e operacional. | [Variantes](https://trama-ui-demo.web.app/#/especializados/enterprise-status?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/enterprise-status?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/enterprise-status?tab=accessibility) |
| `TrFadingNetworkProductImage` | Imagem de produto com carregamento suave em fade e cache. | [Variantes](https://trama-ui-demo.web.app/#/especializados/fading-network-product-image?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/fading-network-product-image?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/fading-network-product-image?tab=accessibility) |
| `TrProductDescriptionWebview` | Exibe descrições ricas de produto em WebView integrada. | [Variantes](https://trama-ui-demo.web.app/#/especializados/product-description-webview?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/product-description-webview?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/product-description-webview?tab=accessibility) |
| `TrProductImageEmpty` | Placeholder padrão para produtos sem imagem cadastrada. | [Variantes](https://trama-ui-demo.web.app/#/especializados/product-image-empty?tab=variants) | [Código](https://trama-ui-demo.web.app/#/especializados/product-image-empty?tab=code) | [Acessibilidade](https://trama-ui-demo.web.app/#/especializados/product-image-empty?tab=accessibility) |

---

## Aplicativo de Exemplo (`example/`)

Quer rodar o catálogo completo localmente? O projeto [`example/`](https://github.com/jheimes-silveira/trama_ui/tree/master/example) é exatamente o mesmo app publicado na [Demo ao Vivo](https://trama-ui-demo.web.app):

```bash
cd example
flutter pub get
flutter run
```

---

## Skill para Agentes de IA (`trama-ui-screen-standards`)

Desenvolve com agentes de IA (Antigravity, Cursor, Claude Code, Codex, entre outros)? Este repositório disponibiliza a skill oficial **[`trama-ui-screen-standards`](https://github.com/jheimes-silveira/trama_ui/tree/master/.agents/skills/trama-ui-screen-standards)** pronta para uso.

**O que ela faz:** orienta o agente a criar, revisar e refatorar telas Flutter usando exclusivamente os componentes oficiais e os tokens dinâmicos (`TrTheme.of(context)`) do `trama_ui` — garantindo consistência visual, hierarquia de botões, suporte a temas claro/escuro/white-label e responsividade sem hardcoding.

**Use nos seus projetos multiplataforma:** você pode baixar a pasta [`trama-ui-screen-standards`](https://github.com/jheimes-silveira/trama_ui/tree/master/.agents/skills/trama-ui-screen-standards) (`SKILL.md` e `references/`) e copiá-la para o diretório de skills do seu projeto Flutter (por exemplo, `.agents/skills/trama-ui-screen-standards/`) para padronizar automaticamente as interfaces geradas por IA em **mobile, web e desktop**.

---

## Contribuindo

Contribuições são muito bem-vindas! Antes de abrir uma issue ou pull request, dê uma olhada no nosso [guia de contribuição](https://github.com/jheimes-silveira/trama_ui/blob/master/CONTRIBUTING.md) e no [Código de Conduta](https://github.com/jheimes-silveira/trama_ui/blob/master/CODE_OF_CONDUCT.md).

## Licença

Distribuído sob a licença **MIT** — veja [LICENSE](https://github.com/jheimes-silveira/trama_ui/blob/master/LICENSE) para mais detalhes.
