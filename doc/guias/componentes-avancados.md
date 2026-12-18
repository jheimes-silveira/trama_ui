# Componentes Avançados

Alguns componentes do `trama_ui` oferecem recursos ricos para cenários complexos de produto, como agendas interativas, edição de JSON e navegação multinível. Este guia reúne os detalhes práticos de cada um.

---

## 1. `TrScheduler` — Calendário avançado com eventos

O **`TrScheduler`** foi criado para telas que precisam de **eventos com horário** (agendas de clínicas, reservas, grades de aula, rituais de time). Ele oferece 4 visualizações (**Dia**, **Semana/Multi-dia**, **Mês** e **Agenda**), eventos arrastáveis e redimensionáveis, faixa de dia inteiro, linha do horário atual e overlay "+N mais" — tudo tematizado pelo `TrTheme` sem dependências externas.

> **Quando usar `TrCalendar` em vez de `TrScheduler`?**  
> Se você precisa apenas **selecionar datas** (dia, mês ou intervalo, sem horários), prefira o `TrCalendar`, que é mais leve e direto.

### Exemplo de uso (dois controllers + configurações de vista)

```dart
import 'package:trama_ui/trama_ui.dart';

// 1) Fonte de dados dos eventos (use DateTime.utc para horários consistentes).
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
      isAllDay: true,
    ),
  ],
);

// 2) Controle de navegação, vista ativa e seleção.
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
      // Arrastar concluiu: persista event.start e event.end.
    },
  ),
)
```

### Recursos úteis
- **Trocar a vista mantendo a data:** `controller.viewConfiguration = const TrSchedulerMonthViewConfiguration();`
- **Eventos ricos:** estenda `TrSchedulerEvent` e sobrescreva `copyWithData` para preservar seus dados ao arrastar/redimensionar.
- **Somente leitura:** passe `allowReorder: false` no widget ou `TrSchedulerEventInteraction.readOnly()` no evento.
- **Demo interativa:** [Ver `TrScheduler` ao vivo](https://trama-ui-demo.web.app/#/components/data-presentation/scheduler?tab=variants)

---

## 2. `TrJsonView` — Editor JSON (árvore + texto)

O **`TrJsonView`** é um editor completo para telas de **configuração/backoffice** e **inspeção de payloads**. Ele alterna entre vista em **árvore** (edição inline, adicionar/duplicar/remover nós, badges de tipo) e vista de **texto** (números de linha e marcadores de erro), com busca (`Ctrl/⌘+F`, `F3`/`Shift+F3`, `Esc`), desfazer/refazer e parser próprio com diagnósticos precisos.

### Exemplo de uso

```dart
import 'package:trama_ui/trama_ui.dart';

// Uso mínimo (altura limitada obrigatória: Expanded ou SizedBox).
SizedBox(
  height: 520,
  child: TrJsonView(
    json: '{"tema": "escuro", "limite": 250}',
    onChanged: (value) => salvar(value), // chamado apenas quando o JSON é válido
    onTextChanged: (text) => rascunho = text,
    onErrorsChanged: (errors) => temErros = errors.isNotEmpty,
  ),
)

// Com controller para ações externas (formatar, minificar, ordenar chaves):
final controller = TrJsonViewController(text: '{"b":1,"a":2}');
controller.format(); // ou minify() / sortKeys()
controller.goToDiagnostic(0);
```

### Recursos úteis
- **Modos:** `TrJsonViewMode.tree` (padrão) e `TrJsonViewMode.text`, trocáveis via `controller.toggleMode()`.
- **Edições programáticas por caminho tipado:** `updateValue(TrJsonPath.parse(r'$.tema'), 'claro')`, `renameKey`, `addChild`, `removeAt`, `duplicate`, `changeType`.
- **Segurança:** texto inválido nunca lança exceção; os erros vão para `onErrorsChanged` (`List<TrJsonDiagnostic>`).
- **Demo interativa:** [Ver `TrJsonView` ao vivo](https://trama-ui-demo.web.app/#/components/data-presentation/json-view?tab=variants)

---

## 3. `TrSidebar` — Navegação multinível (Desktop/Web e Mobile)

O **`TrSidebar`** cobre tanto painéis administrativos desktop/web quanto apps mobile:
- Navegação multinível (`subGroups`) com painel secundário recolhível ou sublista interna (`TrSidebarSubMenuMode`).
- Busca integrada com paleta de comandos (`Ctrl+K`).
- Ação principal genérica (`TrSidebarAction`), internacionalização (`TrSidebarLabels`) e menu de perfil flutuante (`TrPortal`).
- Modo mobile autônomo com barra flutuante em pílula, FAB separado e gaveta com drill-down em subníveis.
- **Demo interativa:** [Ver `TrSidebar` ao vivo](https://trama-ui-demo.web.app/#/components/navigation/sidebar?tab=variants)

---

- ⬅️ [Voltar ao README principal](../../README.md)
