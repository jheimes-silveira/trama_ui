import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _frame(
  BuildContext context,
  TrScaffold scaffold, {
  double height = 160,
}) {
  final ds = TrTheme.of(context);
  return Container(
    height: height,
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: scaffold,
  );
}

/// Aba Variantes da documentação de `TrScaffold`.
final class ScaffoldVariants extends ComponentVariantsTab<TrScaffold> {
  /// Cria uma [ScaffoldVariants].
  const ScaffoldVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrScaffold>> get variants => [
    DocumentationVariant<TrScaffold>(
      name: 'Básico (body / child)',
      description:
          'Estrutura mínima com fundo herdado de TrScaffoldStyle.backgroundColor '
          'e padding opcional via childPad.',
      example: DocumentationExample<TrScaffold>(
        title: 'Página simples',
        description: 'Conteúdo centralizado com childPad: true.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            childPad: true,
            child: Center(
              child: Text(
                'Conteúdo principal',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          );
        },
        contextBuilder: (context, component) =>
            _frame(context, component, height: 130),
      ),
    ),
    DocumentationVariant<TrScaffold>(
      name: 'Com Header e Footer',
      description: 'Fixa cabeçalho acima e rodapé abaixo do conteúdo principal expandido.',
      example: DocumentationExample<TrScaffold>(
        title: 'Fluxo de etapas',
        description: 'Header superior e footer de confirmação.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            header: Container(
              padding: EdgeInsets.all(ds.spacing.sm),
              color: ds.colors.surface,
              child: Text(
                'Etapa 1 — Dados',
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
            footer: Container(
              padding: EdgeInsets.all(ds.spacing.sm),
              color: ds.colors.surface,
              child: Text(
                'Continuar',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.primary,
                ),
              ),
            ),
            child: Center(
              child: Text(
                'Formulário',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
          );
        },
        contextBuilder: (context, component) => _frame(context, component),
      ),
    ),
    DocumentationVariant<TrScaffold>(
      name: 'Com Sidebar Persistente',
      description:
          'Adiciona coluna lateral com sidebarBackgroundColor e borda '
          'divisória automática.',
      example: DocumentationExample<TrScaffold>(
        title: 'Layout SaaS',
        description: 'Sidebar à esquerda do conteúdo principal.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            sidebar: SizedBox(
              width: 88,
              child: Center(
                child: Text(
                  'Sidebar',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            ),
            child: Center(
              child: Text(
                'Área de trabalho',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
          );
        },
        contextBuilder: (context, component) =>
            _frame(context, component, height: 140),
      ),
    ),
    DocumentationVariant<TrScaffold>(
      name: 'Estilo Customizado (TrScaffoldStyle)',
      description:
          'Personaliza cores de superfície, childPadding e decorações de '
          'header/footer via TrScaffoldStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrScaffold>(
        title: 'Header decorado',
        description: 'Aplica headerDecoration e childPadding customizados.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            style: TrScaffoldStyle.inherit(ds).copyWith(
              headerDecoration: BoxDecoration(
                color: ds.colors.primary.withValues(alpha: 0.1),
              ),
              childPadding: EdgeInsets.all(ds.spacing.md),
            ),
            header: Padding(
              padding: EdgeInsets.all(ds.spacing.sm),
              child: Text(
                'Cabeçalho destacado',
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.primary,
                ),
              ),
            ),
            childPad: true,
            child: Center(
              child: Text(
                'Conteúdo com padding customizado',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
        contextBuilder: (context, component) =>
            _frame(context, component, height: 150),
      ),
    ),
  ];
}
