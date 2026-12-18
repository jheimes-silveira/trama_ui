import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class DocumentationPage extends StatelessWidget {
  const DocumentationPage({
    super.key,
    required this.title,
    required this.description,
    required this.child,
    this.componentPath,
  });

  final String title;
  final String description;
  final Widget child;
  final String? componentPath;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = TrBreakpoints.isMobile(screenWidth)
        ? ds.spacing.md
        : (screenWidth >= TrBreakpoints.desktop
              ? ds.spacing.xl
              : ds.spacing.lg);
    final verticalPadding = TrBreakpoints.isMobile(screenWidth)
        ? ds.spacing.md
        : ds.spacing.lg;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: ds.typography.headlineLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              Text(
                description,
                style: ds.typography.bodyLarge.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              if (componentPath != null) ...[
                SizedBox(height: ds.spacing.sm),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.sm,
                    vertical: ds.spacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.xs,
                  ),
                  child: Text(
                    componentPath!,
                    style: ds.typography.labelSmall.copyWith(
                      fontFamily: 'monospace',
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
              SizedBox(height: ds.spacing.xl),
              child,
              SizedBox(height: ds.spacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}

class ComponentSection extends StatelessWidget {
  const ComponentSection({
    super.key,
    required this.title,
    required this.description,
    required this.child,
  });

  final String title;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: ds.spacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ds.typography.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            description,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          child,
        ],
      ),
    );
  }
}

class ParamRow extends StatelessWidget {
  const ParamRow({
    super.key,
    required this.param,
    required this.type,
    this.defaultValue,
    required this.description,
    this.isRequired = false,
    this.isNullable,
    this.availableIn,
  });

  final String param;
  final String type;
  final String? defaultValue;
  final String description;
  final bool isRequired;

  /// Indica se o tipo do parâmetro aceita `null` (`Sim` / `Não`).
  final bool? isNullable;

  /// Construtores em que o parâmetro está disponível (ex.: `'Todos'`, `'TrDivider()'`).
  final String? availableIn;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final showRichMetadata = isNullable != null || availableIn != null;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: ds.spacing.sm,
            runSpacing: ds.spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (isRequired && !showRichMetadata)
                Text(
                  '*',
                  style: TextStyle(
                    color: ds.colors.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              _MetaBadge(
                label: param,
                backgroundColor: ds.colors.primaryContainer,
                textColor: ds.colors.onPrimaryContainer,
                monospace: true,
                bold: true,
              ),
              _MetaBadge(
                label: type,
                backgroundColor: ds.colors.secondaryContainer,
                textColor: ds.colors.onSecondaryContainer,
                monospace: true,
              ),
              if (showRichMetadata)
                _MetaBadge(
                  label: isRequired ? 'Obrigatório: Sim' : 'Obrigatório: Não',
                  backgroundColor: isRequired
                      ? ds.colors.errorContainer
                      : ds.colors.surfaceContainerHighest,
                  textColor: isRequired
                      ? ds.colors.onErrorContainer
                      : ds.colors.onSurfaceVariant,
                ),
              if (isNullable != null)
                _MetaBadge(
                  label: isNullable! ? 'Aceita null: Sim' : 'Aceita null: Não',
                  backgroundColor: ds.colors.surfaceContainerHighest,
                  textColor: ds.colors.onSurfaceVariant,
                ),
              if (defaultValue != null)
                _MetaBadge(
                  label: showRichMetadata
                      ? 'Padrão: $defaultValue'
                      : defaultValue!,
                  backgroundColor: ds.colors.surfaceContainerHighest,
                  textColor: ds.colors.onSurface,
                  monospace: true,
                ),
              if (availableIn != null)
                _MetaBadge(
                  label: 'Disponível em: $availableIn',
                  backgroundColor: ds.colors.tertiaryContainer,
                  textColor: ds.colors.onTertiaryContainer,
                ),
            ],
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
    );
  }
}

class _MetaBadge extends StatelessWidget {
  const _MetaBadge({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.monospace = false,
    this.bold = false,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final bool monospace;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.xs,
        vertical: ds.spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: ds.borderRadius.xs,
      ),
      child: Text(
        label,
        style: ds.typography.labelSmall.copyWith(
          fontFamily: monospace ? 'monospace' : null,
          fontWeight: bold ? FontWeight.w600 : null,
          color: textColor,
        ),
      ),
    );
  }
}

/// Linha da tabela de construtores de um componente na aba Código.
class ConstructorRow extends StatelessWidget {
  const ConstructorRow({
    super.key,
    required this.signature,
    required this.whenToUse,
    required this.requiredParams,
    required this.differencesFromDefault,
  });

  final String signature;
  final String whenToUse;
  final String requiredParams;
  final String differencesFromDefault;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: ds.spacing.sm,
            runSpacing: ds.spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _MetaBadge(
                label: signature,
                backgroundColor: ds.colors.primaryContainer,
                textColor: ds.colors.onPrimaryContainer,
                monospace: true,
                bold: true,
              ),
              _MetaBadge(
                label: 'Obrigatórios: $requiredParams',
                backgroundColor: ds.colors.surfaceContainerHighest,
                textColor: ds.colors.onSurfaceVariant,
              ),
            ],
          ),
          SizedBox(height: ds.spacing.xs),
          Text.rich(
            TextSpan(
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurface,
              ),
              children: [
                const TextSpan(
                  text: 'Quando usar: ',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(
                  text: whenToUse,
                  style: TextStyle(color: ds.colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text.rich(
            TextSpan(
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurface,
              ),
              children: [
                const TextSpan(
                  text: 'Diferenças para o padrão: ',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(
                  text: differencesFromDefault,
                  style: TextStyle(color: ds.colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Bloco de código oficial da documentação, renderizado com [TrJsonView.code].
///
/// Centraliza título, tema claro/escuro derivado de [TrTheme], altura máxima,
/// rolagem horizontal, numeração de linhas e cópia exata do snippet Dart.
class DocumentationCodeBlock extends StatelessWidget {
  const DocumentationCodeBlock({
    super.key,
    required this.code,
    this.title,
    this.language = 'dart',
    this.maxHeight = 360,
    this.showLineNumbers = true,
  });

  final String code;
  final String? title;
  final String language;
  final double? maxHeight;
  final bool showLineNumbers;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrJsonView.code(
      code: code,
      title: title,
      language: language,
      maxHeight: maxHeight,
      showLineNumbers: showLineNumbers,
      theme: trJsonViewThemeFromTrTheme(ds),
      onCopied: () {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          const SnackBar(
            content: Text('Código copiado para a área de transferência!'),
            duration: Duration(seconds: 2),
          ),
        );
      },
    );
  }
}

class UsageRule extends StatelessWidget {
  const UsageRule({super.key, required this.rule, required this.description});

  final String rule;
  final String description;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.checkCircle, size: 16, color: ds.colors.success),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
                children: [
                  TextSpan(
                    text: '$rule: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
