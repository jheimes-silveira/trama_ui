# Rule Candidates — reestruturacao-introducao/v1

Sinais de convenção repetível coletados durante o run (consumo offline pela mineração). Não-bloqueantes.

## RC-001 — Semantics em cards tocáveis (source: staff-review, T1/P1)
- **Sinal**: convention_drift
- **Regra sugerida**: controle tocável (`TrTappable`/`TrCard`) com `semanticsLabel` abrangente envolve o conteúdo visual em `ExcludeSemantics`.
- **Evidência**: `IntroNavCard`/`NextStepCard` passaram `semanticsLabel` sem `ExcludeSemantics` e mesclaram título duplicado, descrição e nome do ícone no anúncio do leitor de tela, enquanto `BuiltWithChips` (mesmo arquivo) e `ThemeSelectorButton` seguiam o padrão correto.
- **Contexto**: T1 / widgets compartilhados da Introdução (`example/lib/presentation/pages/introduction/introduction_widgets.dart:172,279` — corrigido no ciclo de correção).
