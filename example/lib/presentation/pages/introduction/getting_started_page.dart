import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../app_router.dart';
import '../../widgets/documentation_widgets.dart';
import 'introduction_widgets.dart';

const String _setupSnippet = '''return MaterialApp(
  title: 'App com Trama UI',
  theme: TrTheme.light(),
  darkTheme: TrTheme.dark(),
  supportedLocales: TrLocalizations.supportedLocales,
  localizationsDelegates: const [
    TrLocalizations.delegate,
    DefaultMaterialLocalizations.delegate,
    DefaultWidgetsLocalizations.delegate,
  ],
  home: const HomePage(),
);''';

const String _firstScreenSnippet = '''TrCard(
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
)''';

const String _brandThemeSnippet = '''final brandTheme = TrTheme.light(
  colors: TrColors.light().copyWith(
    primary: const Color(0xFFB91C1C),
    secondary: const Color(0xFF111111),
    surface: const Color(0xFFFFFFFF),
  ),
  borderRadius: const TrBorderRadius(
    zero: BorderRadius.zero,
    xs: BorderRadius.zero,
    sm: BorderRadius.zero,
    md: BorderRadius.zero,
    lg: BorderRadius.zero,
    xl: BorderRadius.zero,
    full: BorderRadius.zero,
  ),
  spacing: TrSpacing.regular().copyWith(md: 18, lg: 26),
  shadows: const TrShadows(
    none: BoxShadow(color: Colors.transparent),
    sm: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(2, 2)),
    md: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(4, 4)),
    lg: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(6, 6)),
  ),
  borderWidth: 2.0,
  fontFamily: 'Space Grotesk',
);''';

const String _buttonSnippet = '''TrButton(
  label: 'Salvar',
  variant: TrButtonVariant.primary,
  onPressed: () {},
)''';

const String _textFieldSnippet = '''TrTextField.cpf(
  label: const Text('CPF'),
  clearable: true,
)''';

const String _cardSnippet = '''TrCard(
  title: Text('Cadastro rápido', style: theme.typography.titleLarge),
  subtitle: const Text('Componentes tematizados com validação e feedback.'),
  child: const Text('Conteúdo do card'),
)''';

const String _toastSnippet = '''showTrToast(
  context: context,
  title: const Text('Salvo com sucesso'),
  description: const Text('Os dados foram atualizados.'),
  variant: TrToastVariant.success,
)''';

/// Guia de primeiros passos: instalação, configuração de tema e
/// localização, primeira tela funcional e personalização de marca.
class GettingStartedPage extends StatelessWidget {
  /// Cria uma [GettingStartedPage].
  const GettingStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Como Usar',
      description:
          'Do pub add à primeira tela: instalação, tema e localização, '
          'prévia interativa e personalização de marca com a API atual '
          'da biblioteca.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildVersionBadge(ds),
          SizedBox(height: ds.spacing.lg),
          ComponentSection(
            title: '1. Instalação',
            description:
                'Adicione o pacote com flutter pub add trama_ui ou declare '
                'a dependência no pubspec.yaml e execute flutter pub get.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IntroCodeBlock(
                  code: 'flutter pub add trama_ui',
                  label: 'Terminal',
                  isCommand: true,
                ),
                SizedBox(height: ds.spacing.md),
                const IntroCodeBlock(
                  code: 'dependencies:\n  trama_ui: ^0.1.1',
                  label: 'pubspec.yaml',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: '2. Configuração do tema e localização',
            description:
                'Passe TrTheme.light() e TrTheme.dark() ao MaterialApp, '
                'junto de TrLocalizations.supportedLocales e dos delegates '
                'de localização.',
            child: const IntroCodeBlock(code: _setupSnippet),
          ),
          ComponentSection(
            title: '3. Sua primeira tela',
            description:
                'O mesmo formulário do exemplo, funcionando de verdade logo '
                'abaixo: digite um CPF e toque em Salvar.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IntroCodeBlock(code: _firstScreenSnippet),
                SizedBox(height: ds.spacing.md),
                _buildLivePreview(context, ds),
              ],
            ),
          ),
          ComponentSection(
            title: '4. Personalize sua marca',
            description:
                'Redefina cores, bordas, espaçamento, sombras, espessura de '
                'borda e fonte a partir do tema, sem reescrever nenhuma tela.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IntroCodeBlock(code: _brandThemeSnippet),
                SizedBox(height: ds.spacing.md),
                Text(
                  'Dá para testar os 4 temas do catálogo agora mesmo, '
                  'alternando ao vivo entre as combinações claro e escuro.',
                  style: ds.typography.bodyMedium,
                ),
                SizedBox(height: ds.spacing.sm),
                TrButton(
                  label: 'Testar os temas',
                  variant: TrButtonVariant.secondary,
                  onPressed: () => context.go('/${AppRoutes.tokens}'),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Componentes principais',
            description:
                'As peças do dia a dia, com snippets reais prontos para copiar.',
            child: TrLayoutGrid(
              minColumnWidth: 320,
              children: [
                _buildComponentExample(
                  ds,
                  title: 'TrButton',
                  code: _buttonSnippet,
                ),
                _buildComponentExample(
                  ds,
                  title: 'TrTextField',
                  code: _textFieldSnippet,
                ),
                _buildComponentExample(ds, title: 'TrCard', code: _cardSnippet),
                _buildComponentExample(
                  ds,
                  title: 'TrToast / showTrToast',
                  code: _toastSnippet,
                ),
              ],
            ),
          ),
          NextStepCard(
            title: 'Tokens de Design',
            description:
                'Cores, tipografia, espaçamento, bordas e sombras em um só lugar.',
            nextRoute: '/${AppRoutes.tokens}',
          ),
        ],
      ),
    );
  }

  Widget _buildVersionBadge(TrTheme ds) {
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
            'trama_ui: ^0.1.1',
            style: ds.typography.labelLarge.copyWith(
              color: ds.colors.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLivePreview(BuildContext context, TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Prévia interativa',
          style: ds.typography.titleSmall.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: ds.spacing.sm),
        Align(
          alignment: Alignment.topLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: TrCard(
              title: Text('Cadastro rápido', style: ds.typography.titleLarge),
              subtitle: const Text(
                'Componentes tematizados com validação e feedback.',
              ),
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TrTextField.cpf(label: const Text('CPF'), clearable: true),
                    SizedBox(height: ds.spacing.md),
                    TrButton(
                      label: 'Salvar',
                      variant: TrButtonVariant.primary,
                      onPressed: () {
                        showTrToast(
                          context: context,
                          title: const Text('Salvo com sucesso'),
                          description: const Text(
                            'Os dados foram atualizados.',
                          ),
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
      ],
    );
  }

  Widget _buildComponentExample(
    TrTheme ds, {
    required String title,
    required String code,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: ds.typography.titleSmall.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: ds.spacing.xs),
        IntroCodeBlock(code: code),
      ],
    );
  }
}
