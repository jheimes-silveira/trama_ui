# Contribuindo com o trama_ui

Obrigado pelo interesse em contribuir com o **trama_ui**! Este guia descreve o fluxo recomendado para reportar problemas, sugerir melhorias e enviar pull requests.

## Como Contribuir

1. Faça um fork do repositório em [github.com/jheimes-silveira/trama_ui](https://github.com/jheimes-silveira/trama_ui).
2. Crie uma branch descritiva a partir de `main`:
   ```bash
   git checkout -b feat/meu-componente
   ```
3. Faça suas alterações seguindo as convenções do projeto:
   - Classes públicas com prefixo `Tr` e arquivos em `snake_case` com prefixo `tr_`.
   - Todos os comentários e documentação Dartdoc (`///`) escritos em **Português Brasileiro (pt-BR)**.
   - Cobertura de testes unitários e de widget em `test/`.
4. Execute as verificações locais antes de abrir o PR:
   ```bash
   flutter pub get
   dart format --output=none --set-exit-if-changed lib test
   flutter analyze lib test
   flutter test
   ```
5. Envie commits seguindo o padrão [Conventional Commits](https://www.conventionalcommits.org/pt-br/) (ex.: `feat(button): adiciona variante outline`, `fix(select): corrige foco no teclado`).
6. Abra um Pull Request preenchendo o template padrão.

## Reportando Bugs ou Sugerindo Melhorias

Use os templates de Issue disponíveis em `.github/ISSUE_TEMPLATE/` fornecendo passos claros de reprodução, versão do Flutter/Dart e, quando aplicável, trechos mínimos de código.
