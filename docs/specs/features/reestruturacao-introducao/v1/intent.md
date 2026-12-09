# INTENT – Reestruturação da Categoria Introdução

## 1. Identificação
- **Nome da Tarefa / Feature**: Reestruturação da categoria Introdução no aplicativo de demonstração
- **Autor**: Usuário
- **Data**: 2026-12-09
- **Status**: Draft
- **Relacionados**: `seletor-multi-temas/v1`, `padronizacao-doc-componentes/v1`

---

## 2. Contexto & Motivação
- A categoria **Introdução** — primeira impressão de qualquer pessoa que abre a demonstração — é composta por 4 páginas placeholder estáticas, rasas e parcialmente quebradas: *Bem-vindo* exibe cards que não navegam nem evidenciam os diferenciais reais da biblioteca; *Como usar* apresenta versão defasada, exemplos de código com APIs inexistentes ou obsoletas e um botão de cópia que não copia nada — quem tenta seguir o guia falha logo no primeiro contato; *Tokens de Design* mostra cards não clicáveis com frases genéricas, sem explicar o papel dos tokens nem conectar às páginas detalhadas de *Fundamentos*; *Princípios* lista frases curtas sem comprovar na prática como cada pilar funciona em situações reais.
- Quem sente o impacto: desenvolvedores que querem adotar a biblioteca, que perdem tempo e confiança ao seguir um guia quebrado; e líderes técnicos ou designers avaliando o projeto, que não percebem rapidamente por que um Design System resolve problemas reais de escala, consistência e marca.
- Por que agora: o catálogo já amadureceu com o seletor multi-temas e a padronização das páginas de componentes; manter a Introdução como placeholder enfraquece a porta de entrada de todo o projeto. Se nada for feito, a primeira experiência de quem abre a demonstração continuará sendo uma vitrine estática que não convence nem orienta.

---

## 3. Objetivo
- Transformar as 4 páginas da categoria Introdução (*Bem-vindo*, *Como usar*, *Tokens de Design* e *Princípios*) em uma experiência coesa, confiável, educativa, interativa e navegável, que explique o porquê de usar um Design System, comprove suas vantagens em situações reais e conduza o visitante naturalmente ao restante do catálogo.

---

## 4. Resultado Esperado
- Cada página cumpre um papel único e complementar, sem duplicar o conteúdo detalhado da seção *Fundamentos*: *Bem-vindo* é a vitrine e proposta de valor; *Como usar* é o onboarding prático confiável; *Tokens de Design* ensina o conceito e o impacto prático dos tokens, encaminhando a referência detalhada para *Fundamentos*; *Princípios* prova os pilares do Design System em decisões reais de interface.
- *Bem-vindo* oferece duas portas de entrada claras — para quem quer começar a codar e para quem está avaliando o Design System — com cenários reais onde um Design System gera vantagem (produtos multi-marca, times em crescimento, formulários brasileiros, acessibilidade nativa) e uma mini-interface real que reage aos 4 temas do catálogo.
- *Como usar* está 100% alinhado à interface atual da biblioteca (instalação, configuração de tema e localização, primeira tela funcional e personalização de marca), sem APIs obsoletas ou fictícias, com cópia funcional para a área de transferência com feedback visual e prévia interativa real nos passos centrais.
- *Tokens de Design* explica a diferença entre valores fixos e tokens semânticos por meio de um comparativo manipulável ao vivo — o bloco com valores fixos quebra identidade e contraste ao trocar de tema enquanto o bloco com tokens se adapta — e oferece atalhos diretos para as 5 páginas de *Fundamentos*.
- *Princípios* mantém os 4 pilares atuais (Acessibilidade, Consistência, Performance e Composição), demonstrados em cenários reais interativos do tipo "Faça vs. Evite".
- A navegação é contextual em três níveis: cards de resumo clicáveis, etiquetas navegáveis nos exemplos reais apontando para a documentação de cada componente utilizado e um caminho sequencial de "próximo passo" entre as 4 páginas da Introdução.
- As demonstrações de tema dentro das páginas afetam o tema global do aplicativo, com o mesmo efeito do seletor no topo, permitindo ao visitante experimentar a troca de marca sem sair da página.
- Todas as páginas e exemplos funcionam com legibilidade (contraste acessível validado) e responsividade em desktop e mobile, nos 4 temas do catálogo em modo claro e escuro.

---

## 5. Restrições
- A entrega atua exclusivamente no aplicativo de demonstração, sem alterar a interface pública da biblioteca.
- Os 4 itens da Introdução permanecem separados no menu lateral, preservando a taxonomia atual do catálogo.
- O conteúdo detalhado de *Fundamentos* não é duplicado dentro de *Tokens de Design*; a Introdução ensina o conceito e navega para a referência.
- A seção "Estrutura de Pastas Recomendada" é removida de *Como usar*, focando o guia estritamente na integração e no uso da biblioteca.
- Os textos permanecem em português brasileiro, seguindo o restante do aplicativo de demonstração, e a versão exibida no guia reflete a versão atual da biblioteca.
- Fora desta entrega: editor livre de temas com exportação, tour guiado com progresso persistido, assistente gerador de código inicial, seletor de perfil que reescreve o conteúdo e alterações nas páginas de *Fundamentos* ou de outros componentes do catálogo.

---

## 6. Checklist Final
- [x] INTENT descreve apenas O QUE / POR QUE
- [x] Objetivo claro e mensurável
- [x] Sem detalhes de implementação ou arquitetura
- [x] Resultado esperado específico
- [x] Restrições explícitas
- [x] Pronto para definição de SCOPE
