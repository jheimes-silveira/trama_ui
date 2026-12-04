# trama_ui — Project & AgentSpec Guidelines (Antigravity IDE)

## Sobre o Projeto

- **Nome**: `trama_ui`
- **Stack**: Flutter / Dart (`sdk: ^3.11.4`)
- **Testes**: `flutter test` (`flutter_test`)
- **Lint**: `flutter analyze` (`flutter_lints: ^6.0.0`, configurado em `analysis_options.yaml`)

## AgentSpec Framework (Adaptado para Antigravity IDE)

Este projeto utiliza o **AgentSpec Framework** para Spec-Driven Development (SDD), miniSpec, TaskCard e governança de ADRs, instalado nativamente em `.agents/`:

- **Regras**: `.agents/rules/*.md` (descobertas automaticamente pelo Antigravity)
- **Skills**: `.agents/skills/agent-spec-*/SKILL.md` (descobertas automaticamente pelo Antigravity via progressive disclosure)
- **Personas de Subagentes**: `.agents/agents/*.md`
  - `flutter-developer` (`.agents/agents/flutter-developer.md`) — Executor padrão da stack Flutter/Dart
  - `agent-spec-qa-validator` (`.agents/agents/agent-spec-qa-validator.md`) — Gate 1 (validação funcional + execução de `flutter test`)
  - `agent-spec-qa-test-generator` (`.agents/agents/agent-spec-qa-test-generator.md`) — Gerador de testes
  - `agent-spec-staff-architecture-review` (`.agents/agents/agent-spec-staff-architecture-review.md`) — Gate 2 (revisão arquitetural, ADRs e regras)

### Como Orquestrar Subagentes no Antigravity IDE

Quando uma skill orquestradora (`agent-spec-sdd-run-tasks`, `agent-spec-minispec-run-tasks`, `agent-spec-taskcard-run`) precisar delegar uma tarefa a um subagente (executor ou gate):

1. Leia o arquivo de definição da persona em `.agents/agents/<agent_name>.md`.
2. Registre o subagente na conversa com `define_subagent` usando o conteúdo do arquivo como `SystemPrompt` (habilitando `EnableWriteTools: true` para executores e `agent-spec-qa-validator` / `agent-spec-qa-test-generator`, e `EnableWriteTools: false` para `agent-spec-staff-architecture-review`).
3. Invoque com `invoke_subagent` passando o contrato de entrada definido pela skill orquestradora.
4. **Mapeamento de modelos no Antigravity**:
   - Padrão (`sonnet` nas specs originais) → `Model: "inherit"`
   - Escalação em Critical Paths (`opus` nas specs originais) → `Model: "pro"`

### Início Rápido

- **Discovery / Escolha de estratégia**: peça ao agente para usar a skill `agent-spec-pre-refinement` com a descrição da feature ou ideia.
- **Execução de tasks**: use `flutter-developer` como `agent_name` padrão nas skills `agent-spec-taskcard-run`, `agent-spec-minispec-run-tasks` e `agent-spec-sdd-run-tasks`.
- **Artefatos gerados**: salvos em `docs/specs/`, `docs/prds/` e `docs/adr/` conforme `.agents/rules/agent-spec-workflow-rules.md`.
