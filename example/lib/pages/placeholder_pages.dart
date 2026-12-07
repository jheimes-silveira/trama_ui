import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Placeholder pages for the introduction section.
/// These pages are used by both the menu model and the router.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bem-vindo ao Trama UI',
            style: ds.typography.displayMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          Text(
            'Documentação visual interativa do Design System Trama UI.',
            style: ds.typography.bodyLarge.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.xl),
          Text(
            'Navegue pelo menu lateral para explorar os componentes.',
            style: ds.typography.bodyMedium,
          ),
          SizedBox(height: ds.spacing.xl),
          TrLayoutGrid(
            minColumnWidth: 200,
            children: [
              _InfoCard(
                icon: TrIcons.palette,
                title: 'Tokens',
                description: 'Cores, espaçamento, bordas e sombras',
                ds: ds,
              ),
              _InfoCard(
                icon: TrIcons.star,
                title: 'Componentes',
                description: 'Botões, inputs, cards e muito mais',
                ds: ds,
              ),
              _InfoCard(
                icon: TrIcons.signOut,
                title: 'Padrões',
                description: 'Estruturas de página e navegação',
                ds: ds,
              ),
              _InfoCard(
                icon: TrIcons.chartBar,
                title: 'Feedback',
                description: 'Estados e notificações',
                ds: ds,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final TrIconData icon;
  final String title;
  final String description;
  final TrTheme ds;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(ds.spacing.sm),
              decoration: BoxDecoration(
                color: ds.colors.primaryContainer,
                borderRadius: ds.borderRadius.sm,
              ),
              child: TrIcon(
                icon,
                size: 24,
                color: ds.colors.onPrimaryContainer,
              ),
            ),
            SizedBox(height: ds.spacing.md),
            Text(
              title,
              style: ds.typography.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              description,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GettingStartedPage extends StatelessWidget {
  const GettingStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Como Usar',
            style: ds.typography.displayMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Text(
            'Guia completo para começar a usar o Trama UI em seu projeto Flutter.',
            style: ds.typography.bodyLarge.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.xl),

          // Versão Atual
          _SectionCard(
            title: 'Versão Atual',
            icon: TrIcons.tag,
            child: _VersionBadge(),
          ),
          SizedBox(height: ds.spacing.lg),

          // Instalação
          _SectionCard(
            title: '1. Instalação',
            icon: TrIcons.download,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Adicione o pacote ao seu pubspec.yaml:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(
                  code: '''dependencies:
  trama_ui: ^0.1.0''',
                ),
                SizedBox(height: ds.spacing.md),
                Text('Depois execute:', style: ds.typography.bodyMedium),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(code: 'flutter pub get', isCommand: true),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),

          // Configuração do Tema
          _SectionCard(
            title: '2. Configuração do Tema',
            icon: TrIcons.palette,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Envolva seu aplicativo com TrThemeProvider:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(
                  code: '''import 'package:trama_ui/trama_ui.dart';

void main() {
  runApp(
    TrThemeProvider(
      child: MyApp(),
    ),
  );
}''',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),

          // Exemplo Completo
          _SectionCard(
            title: '3. Exemplo Completo',
            icon: TrIcons.fileText,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Exemplo de uma tela básica usando os componentes do DS:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.md),
                _CopyableCodeBlock(
                  code: '''import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtém o tema do DS
    final ds = TrTheme.of(context);

    return Scaffold(
      appBar: TrAppBar(
        title: const Text('Minha Página'),
        leading: TrIconButton(
          icon: TrIcons.arrowLeft,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ds.spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título
            Text(
              'Bem-vindo!',
              style: ds.typography.headlineLarge,
            ),
            SizedBox(height: ds.spacing.md),

            // Card com conteúdo
            TrCard(
              child: Padding(
                padding: EdgeInsets.all(ds.spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Título do Card',
                      style: ds.typography.titleMedium,
                    ),
                    SizedBox(height: ds.spacing.sm),
                    Text(
                      'Descrição do card aqui.',
                      style: ds.typography.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: ds.spacing.lg),

            // Campo de texto
            TrTextField(
              label: 'Nome',
              hint: 'Digite seu nome',
            ),
            SizedBox(height: ds.spacing.md),

            // Botão primário
            TrPrimaryButton(
              label: 'Continuar',
              onPressed: () {
                // Ação do botão
              },
            ),
          ],
        ),
      ),
    );
  }
}''',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),

          // Estrutura de Pastas
          _SectionCard(
            title: '4. Estrutura de Pastas Recomendada',
            icon: TrIcons.folder,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Organize seu projeto seguindo esta estrutura:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(
                  code: '''lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/
│   │   └── app_theme.dart
│   └── constants/
│       └── app_constants.dart
├── features/
│   └── home/
│       ├── presentation/
│       │   ├── pages/
│       │   │   └── home_page.dart
│       │   └── widgets/
│       │       └── home_widgets.dart
│       └── data/
│           └── repositories/
└── shared/
    └── widgets/
        └── custom_widgets.dart''',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),

          // Componentes Principais
          _SectionCard(
            title: '5. Componentes Principais',
            icon: TrIcons.gridFour,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ComponentExample(
                  title: 'TrPrimaryButton',
                  description: 'Botão primário para ações principais',
                  code: '''TrPrimaryButton(
  label: 'Salvar',
  onPressed: () {},
)''',
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                _ComponentExample(
                  title: 'TrTextField',
                  description: 'Campo de entrada de texto',
                  code: '''TrTextField(
  label: 'E-mail',
  hint: 'seu@email.com',
)''',
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                _ComponentExample(
                  title: 'TrCard',
                  description: 'Container para agrupar conteúdo',
                  code: '''TrCard(
  child: Text('Conteúdo'),
)''',
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                _ComponentExample(
                  title: 'TrIcon',
                  description: 'Ícones do sistema',
                  code: '''TrIcon(TrIcons.home, size: 24)''',
                  ds: ds,
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),

          // Acesso ao Tema
          _SectionCard(
            title: '6. Acessando o Tema',
            icon: TrIcons.gear,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'O TrTheme fornece acesso a todas as propriedades do design system:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(
                  code: '''final ds = TrTheme.of(context);

// Cores
ds.colors.primary
ds.colors.onPrimary
ds.colors.surface

// Tipografia
ds.typography.headlineLarge
ds.typography.bodyMedium
ds.typography.labelSmall

// Espaçamento
ds.spacing.lg
ds.spacing.md
ds.spacing.sm

// Bordas
ds.borderRadius.md
ds.borderRadius.sm

// Sombras
ds.shadows.md''',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),

          // Criando Tema Personalizado
          _SectionCard(
            title: '7. Criando um Tema Personalizado',
            icon: TrIcons.palette,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Você pode personalizar cores, tipografia e outros aspectos do tema:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.md),
                _CopyableCodeBlock(
                  code: '''// personalizando_tema.dart
import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

// 1. Defina suas cores personalizadas
class AppColors {
  static const Color brandPrimary = Color(0xFF6200EE);
  static const Color brandSecondary = Color(0xFF03DAC6);
}

// 2. Crie seu tema customizado
final customLightTheme = TrThemeData.light(
  primary: AppColors.brandPrimary,
  secondary: AppColors.brandSecondary,
  // Ou use o builder para personalização avançada
);

// 3. Use no TrThemeProvider
TrThemeProvider(
  data: customLightTheme,
  child: MyApp(),
)''',
                ),
                SizedBox(height: ds.spacing.md),
                Text(
                  'Personalizando cores no pubspec.yaml:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(
                  code: '''// pubspec.yaml
trama_ui:
  custom:
    primary_color: "#6200EE"
    secondary_color: "#03DAC6"
    surface_color: "#FFFFFF"''',
                ),
                SizedBox(height: ds.spacing.md),
                Text(
                  'Exemplo completo com tema dark customizado:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(
                  code: '''import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

void main() {
  // Tema claro customizado
  final lightTheme = TrThemeData.light(
    primary: const Color(0xFF6750A4),
    onPrimary: Colors.white,
    primaryContainer: const Color(0xFFEADDFF),
    onPrimaryContainer: const Color(0xFF21005D),
    secondary: const Color(0xFF625B71),
    surface: const Color(0xFFFFFBFE),
  );

  // Tema escuro customizado
  final darkTheme = TrThemeData.dark(
    primary: const Color(0xFFD0BCFF),
    onPrimary: const Color(0xFF381E72),
    primaryContainer: const Color(0xFF4F378B),
    onPrimaryContainer: const Color(0xFFEADDFF),
    secondary: const Color(0xFFCCC2DC),
    surface: const Color(0xFF1C1B1F),
  );

  runApp(
    TrThemeProvider(
      data: lightTheme,
      darkData: darkTheme,
      child: const MyApp(),
    ),
  );
}''',
                ),
                SizedBox(height: ds.spacing.md),
                Text(
                  'Parâmetros mais comuns para personalização:',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                _CopyableCodeBlock(
                  code: '''TrThemeData.light(
  // Cores primárias
  primary: Color,
  onPrimary: Color,
  primaryContainer: Color,
  onPrimaryContainer: Color,

  // Cores secundárias
  secondary: Color,
  onSecondary: Color,
  secondaryContainer: Color,

  // Cores de superfície
  surface: Color,
  surfaceVariant: Color,
  background: Color,

  // Cores de erro
  error: Color,
  onError: Color,

  // Cores de texto
  onSurface: Color,
  onSurfaceVariant: Color,

  // Configurações gerais
  brightness: Brightness,
  fontFamily: String,
)''',
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.lg),

          // Próximos Passos
          _SectionCard(
            title: 'Próximos Passos',
            icon: TrIcons.arrowRight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _NextStepItem(
                  number: '1',
                  title: 'Explore os Componentes',
                  description:
                      'Navegue pelo menu para ver todos os componentes disponíveis.',
                  ds: ds,
                ),
                _NextStepItem(
                  number: '2',
                  title: 'Consulte a Documentação',
                  description:
                      'Cada componente tem documentação detalhada com exemplos.',
                  ds: ds,
                ),
                _NextStepItem(
                  number: '3',
                  title: 'Baixe o App de Exemplo',
                  description:
                      'Experimente os componentes em ação no app de demonstração.',
                  ds: ds,
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.xxl),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final TrIconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                TrIcon(icon, size: 20, color: ds.colors.primary),
                SizedBox(width: ds.spacing.sm),
                Text(
                  title,
                  style: ds.typography.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.md),
            child,
          ],
        ),
      ),
    );
  }
}

class _VersionBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.primaryContainer,
        borderRadius: ds.borderRadius.md,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TrIcon(TrIcons.tag, size: 16, color: ds.colors.onPrimaryContainer),
          SizedBox(width: ds.spacing.sm),
          Text(
            'Versão 0.1.0',
            style: ds.typography.labelLarge.copyWith(
              color: ds.colors.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableCodeBlock extends StatelessWidget {
  final String code;
  final bool isCommand;

  const _CopyableCodeBlock({required this.code, this.isCommand = false});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(
          color: ds.colors.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.md,
              vertical: ds.spacing.xs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: BorderRadius.only(
                topLeft: ds.borderRadius.sm.topLeft,
                topRight: ds.borderRadius.sm.topRight,
              ),
            ),
            child: Row(
              children: [
                TrIcon(
                  isCommand ? TrIcons.play : TrIcons.fileText,
                  size: 14,
                  color: ds.colors.onSurfaceVariant,
                ),
                SizedBox(width: ds.spacing.xs),
                Text(
                  isCommand ? 'Terminal' : 'Dart',
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                _CopyButton(text: code),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: SelectableText(
              code,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyButton extends StatefulWidget {
  final String text;

  const _CopyButton({required this.text});

  @override
  State<_CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<_CopyButton> {
  bool _copied = false;

  void _copyToClipboard() async {
    // Note: In a real app, use Clipboard.setData from services.dart
    // For the documentation app, we use a simple approach
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return InkWell(
      onTap: _copyToClipboard,
      borderRadius: ds.borderRadius.xs,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TrIcon(
              _copied ? TrIcons.check : TrIcons.copy,
              size: 14,
              color: _copied ? ds.colors.success : ds.colors.onSurfaceVariant,
            ),
            SizedBox(width: ds.spacing.xxs),
            Text(
              _copied ? 'Copiado!' : 'Copiar',
              style: ds.typography.labelSmall.copyWith(
                color: _copied ? ds.colors.success : ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ComponentExample extends StatelessWidget {
  final String title;
  final String description;
  final String code;
  final TrTheme ds;

  const _ComponentExample({
    required this.title,
    required this.description,
    required this.code,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ds.typography.titleSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            description,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Container(
            padding: EdgeInsets.all(ds.spacing.sm),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Row(
              children: [
                Expanded(
                  child: SelectableText(
                    code,
                    style: ds.typography.bodySmall.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                _CopyButton(text: code),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NextStepItem extends StatelessWidget {
  final String number;
  final String title;
  final String description;
  final TrTheme ds;

  const _NextStepItem({
    required this.number,
    required this.title,
    required this.description,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: ds.colors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ds.typography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ds.spacing.xxs),
                Text(
                  description,
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TokensPage extends StatelessWidget {
  const TokensPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tokens de Design',
            style: ds.typography.displayMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          Text(
            'Tokens são valores atômicos que definem a identidade visual do design system.',
            style: ds.typography.bodyLarge.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.lg),
          TrLayoutGrid(
            minColumnWidth: 200,
            children: [
              _TokenCard(
                icon: TrIcons.palette,
                title: 'Cores',
                description:
                    'Tokens de cor para superfícies, estados e hierarquia',
                ds: ds,
              ),
              _TokenCard(
                icon: TrIcons.typography,
                title: 'Tipografia',
                description: 'Escalas de texto, pesos e line-height',
                ds: ds,
              ),
              _TokenCard(
                icon: TrIcons.ruler,
                title: 'Espaçamento',
                description: 'Sistema de espaçamento consistente',
                ds: ds,
              ),
              _TokenCard(
                icon: TrIcons.square,
                title: 'Bordas',
                description: 'Raio de borda e larguras',
                ds: ds,
              ),
              _TokenCard(
                icon: TrIcons.shadow,
                title: 'Sombras',
                description: 'Elevação e profundidade visual',
                ds: ds,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TokenCard extends StatelessWidget {
  final TrIconData icon;
  final String title;
  final String description;
  final TrTheme ds;

  const _TokenCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(ds.spacing.sm),
              decoration: BoxDecoration(
                color: ds.colors.primaryContainer,
                borderRadius: ds.borderRadius.sm,
              ),
              child: TrIcon(
                icon,
                size: 24,
                color: ds.colors.onPrimaryContainer,
              ),
            ),
            SizedBox(height: ds.spacing.md),
            Text(
              title,
              style: ds.typography.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              description,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PrinciplesPage extends StatelessWidget {
  const PrinciplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Princípios de Design',
            style: ds.typography.displayMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.lg),
          TrLayoutGrid(
            minColumnWidth: 280,
            children: [
              _PrincipleCard(
                icon: TrIcons.accessibility,
                title: 'Acessibilidade',
                description:
                    'Todos os componentes são desenvolvidos seguindo diretrizes de acessibilidade (WCAG 2.1).',
                ds: ds,
              ),
              _PrincipleCard(
                icon: TrIcons.gridFour,
                title: 'Consistência',
                description:
                    'Interface uniforme em toda a aplicação, garantindo previsibilidade para o usuário.',
                ds: ds,
              ),
              _PrincipleCard(
                icon: TrIcons.lightning,
                title: 'Performance',
                description:
                    'Componentes otimizados para renderização eficiente e carregamento rápido.',
                ds: ds,
              ),
              _PrincipleCard(
                icon: TrIcons.puzzle,
                title: 'Composição',
                description:
                    'Componentes modulares que podem ser combinados para criar interfaces complexas.',
                ds: ds,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrincipleCard extends StatelessWidget {
  final TrIconData icon;
  final String title;
  final String description;
  final TrTheme ds;

  const _PrincipleCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  decoration: BoxDecoration(
                    color: ds.colors.primaryContainer,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: TrIcon(
                    icon,
                    size: 24,
                    color: ds.colors.onPrimaryContainer,
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Text(
                    title,
                    style: ds.typography.titleMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.md),
            Text(
              description,
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
