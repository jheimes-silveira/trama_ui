# Primeiros Passos com o `trama_ui`

Bem-vindo! Este guia mostra, passo a passo, como instalar o `trama_ui`, configurar o tema e a localização no seu app Flutter e montar sua primeira tela usando os componentes da biblioteca.

---

## 1. Pré-requisitos

Antes de começar, confira se o seu ambiente atende às versões mínimas:

- **Dart SDK:** `^3.13.0`
- **Flutter:** `>=3.47.0`
- **Plataformas suportadas:** Android, iOS, Web, macOS, Windows e Linux.

> **Nota sobre o Flutter 3.47+:** A partir desta versão, os pacotes `Material` e `Cupertino` foram modularizados. Use `package:material_ui/material_ui.dart` e `package:cupertino_ui/cupertino_ui.dart` (já incluídos como dependências do `trama_ui`).

---

## 2. Instalação

Adicione o pacote pelo terminal:

```bash
flutter pub add trama_ui
```

Ou declare manualmente no seu `pubspec.yaml`:

```yaml
dependencies:
  trama_ui: ^0.3.0
```

Depois, baixe as dependências com `flutter pub get`.

---

## 3. Configurando o `MaterialApp`

Para que todos os componentes herdem cores, tipografia, espaçamentos e textos traduzidos (`pt_BR` por padrão, com suporte a `en`), configure o `TrTheme` e o `TrLocalizations` na raiz do seu app:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu App com Trama UI',
      theme: TrTheme.light(),
      darkTheme: TrTheme.dark(),
      themeMode: ThemeMode.system,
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

### O que acabou de acontecer?

1. `TrTheme.light()` e `TrTheme.dark()` injetam toda a paleta semântica, tipografia, espaçamentos, bordas e sombras no `ThemeData` via `ThemeExtension`.
2. `TrLocalizations.delegate` garante que mensagens padrão (como validações, calendários, paginação e acessibilidade) apareçam automaticamente no idioma do usuário.

---

## 4. Montando sua primeira tela

Agora você já pode usar os tokens (`TrTokens` e `TrTheme.of(context)`) e qualquer componente com prefixo `Tr`:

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

## Próximos passos

- 🎨 [Como usar temas no dia a dia](temas-como-usar.md)
- 🛠️ [Como implementar temas customizados e white-label](temas-como-implementar.md)
- 🧩 [Guia de componentes avançados (`TrScheduler`, `TrJsonView`, `TrSidebar`)](componentes-avancados.md)
- 🔄 [Novidades da 0.3.0 e notas de migração](migracao.md)
- ⬅️ [Voltar ao README principal](../../README.md)
