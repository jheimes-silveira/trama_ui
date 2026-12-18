# Como Usar Temas no `trama_ui`

No `trama_ui`, o sistema de temas foi pensado para que você escreva suas telas **uma única vez** e elas se adaptem automaticamente ao modo claro, modo escuro ou a qualquer identidade visual configurada no app.

![Fluxo entre TrTokens e TrTheme.of(context)](../img/guia_tokens_fluxo.jpg)

---

## 1. Quando usar `TrTokens` vs `TrTheme.of(context)`

Você tem duas formas complementares de acessar os valores do Design System:

| Abordagem | Quando usar | Exemplo |
| :--- | :--- | :--- |
| **`TrTokens`** (estático) | Valores estruturais fixos que podem ser usados em `const`, como espaçamentos e raios padrão. | `const EdgeInsets.all(TrTokens.spaceMd)` |
| **`TrTheme.of(context)`** (reativo) | Cores, tipografia, bordas, sombras e espaçamentos que precisam reagir à troca de tema (claro/escuro ou white-label). | `TrTheme.of(context).colors.primary` |

> **Dica de segurança:** `TrTheme.of(context)` possui fallback automático e **nunca retorna `null`**, mesmo em testes isolados onde o `MaterialApp` não tenha sido configurado com `TrTheme`.

---

## 2. Lendo tokens dentro de um widget

Sempre que precisar estilizar um widget próprio para combinar com o restante do app, recupere o tema com `TrTheme.of(context)`:

```dart
@override
Widget build(BuildContext context) {
  final theme = TrTheme.of(context);

  return Container(
    padding: EdgeInsets.all(theme.spacing.md),
    decoration: BoxDecoration(
      color: theme.colors.surface,
      borderRadius: theme.borderRadius.md,
      border: Border.all(
        color: theme.colors.outline,
        width: theme.borderWidth,
      ),
      boxShadow: [theme.shadows.sm],
    ),
    child: Text(
      'Card totalmente integrado ao tema ativo',
      style: theme.typography.bodyMedium.copyWith(
        color: theme.colors.onSurface,
      ),
    ),
  );
}
```

### Principais propriedades disponíveis em `theme`

- **`theme.colors`**: paleta semântica (`primary`, `onPrimary`, `secondary`, `surface`, `onSurface`, `outline`, `error`, `success`, `warning` e variações).
- **`theme.typography`**: escala tipográfica completa (`display*`, `headline*`, `title*`, `body*`, `label*`).
- **`theme.spacing`**: escala de espaçamentos (`xxs` até `xxxl`).
- **`theme.borderRadius`**: raios de borda (`zero`, `xs`, `sm`, `md`, `lg`, `xl`, `full`).
- **`theme.shadows`**: níveis de elevação (`none`, `sm`, `md`, `lg`).
- **`theme.borderWidth`**: espessura padrão de bordas do tema ativo.

---

## 3. Alternando entre Claro e Escuro

Como `TrTheme.light()` e `TrTheme.dark()` implementam `lerp` nativamente, trocar `themeMode` no `MaterialApp` gera uma **transição animada suave** em todos os componentes:

```dart
ValueListenableBuilder<ThemeMode>(
  valueListenable: themeModeNotifier,
  builder: (context, mode, _) {
    return MaterialApp(
      theme: TrTheme.light(),
      darkTheme: TrTheme.dark(),
      themeMode: mode,
      home: const HomePage(),
    );
  },
);
```

---

## 4. Ajustes pontuais sem alterar o tema global

Precisa mudar o visual de **apenas um** botão, card ou scheduler em uma tela específica? Use `.inherit(theme)` no estilo do componente:

```dart
final theme = TrTheme.of(context);

TrButton(
  label: 'Ação especial',
  style: TrButtonStyle.inherit(theme).copyWith(
    // Personalize apenas o que precisa, herdando o restante do tema ativo
  ),
  onPressed: () {},
);
```

---

## Quer criar sua própria identidade visual?

- 🛠️ [Como implementar temas customizados e white-label](temas-como-implementar.md)
- 🚀 [Testar os 4 temas prontos na Demo ao Vivo](https://trama-ui-demo.web.app)
- ⬅️ [Voltar ao README principal](../../README.md)
