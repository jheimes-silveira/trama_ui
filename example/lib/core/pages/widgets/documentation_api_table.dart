import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../models/documentation_api_reference.dart';

/// Tabela responsiva de construtores de um componente na aba Código,
/// organizada com [TrTable].
///
/// Em telas largas exibe as colunas tabulares; em larguras compactas alterna
/// automaticamente para o modo cards usando a assinatura como coluna principal.
final class DocumentationConstructorTable extends StatelessWidget {
  /// Cria uma [DocumentationConstructorTable].
  const DocumentationConstructorTable({super.key, required this.constructors});

  /// Construtores públicos do componente (incluindo o padrão).
  final List<DocumentationConstructor> constructors;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrTable<DocumentationConstructor>(
      responsive: TrTableResponsive.cards,
      semanticLabel: 'Tabela de construtores',
      rows: constructors,
      columns: [
        TrTableColumn<DocumentationConstructor>(
          label: 'Construtor',
          primary: true,
          flex: 2,
          minWidth: 160,
          cellBuilder: (context, row) => _CodeBadge(
            text: row.signature,
            backgroundColor: ds.colors.primaryContainer,
            foregroundColor: ds.colors.onPrimaryContainer,
          ),
        ),
        TrTableColumn<DocumentationConstructor>(
          label: 'Quando usar',
          flex: 2,
          minWidth: 160,
          cellBuilder: (context, row) => Text(
            row.whenToUse,
            style: ds.typography.bodySmall.copyWith(color: ds.colors.onSurface),
          ),
        ),
        TrTableColumn<DocumentationConstructor>(
          label: 'Parâmetros obrigatórios',
          flex: 1,
          minWidth: 120,
          cellBuilder: (context, row) => Text(
            row.requiredParameters.isEmpty
                ? 'nenhum'
                : row.requiredParameters.join(', '),
            style: ds.typography.bodySmall.copyWith(
              fontFamily: row.requiredParameters.isEmpty ? null : 'monospace',
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
        TrTableColumn<DocumentationConstructor>(
          label: 'Diferenças para o padrão',
          flex: 2,
          minWidth: 180,
          cellBuilder: (context, row) => Text(
            row.differencesFromDefault,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

/// Tabela responsiva de parâmetros públicos de um componente ou `*Style`,
/// organizada com [TrTable].
///
/// Exibe nome, tipo, obrigatoriedade, nulidade, valor padrão, disponibilidade
/// (quando há construtores nomeados) e descrição. Em larguras compactas alterna
/// automaticamente para o modo cards usando o nome do parâmetro como coluna
/// principal.
final class DocumentationParameterTable extends StatelessWidget {
  /// Cria uma [DocumentationParameterTable].
  const DocumentationParameterTable({
    super.key,
    required this.parameters,
    this.showAvailableIn = false,
  });

  /// Parâmetros públicos na ordem de declaração no código-fonte.
  final List<DocumentationParameter> parameters;

  /// Exibe a coluna "Disponível em" quando o componente possui construtores
  /// nomeados.
  final bool showAvailableIn;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrTable<DocumentationParameter>(
      responsive: TrTableResponsive.cards,
      semanticLabel: 'Tabela de parâmetros',
      rows: parameters,
      columns: [
        TrTableColumn<DocumentationParameter>(
          label: 'Parâmetro',
          primary: true,
          flex: 2,
          minWidth: 130,
          cellBuilder: (context, row) => _CodeBadge(
            text: row.name,
            backgroundColor: ds.colors.primaryContainer,
            foregroundColor: ds.colors.onPrimaryContainer,
          ),
        ),
        TrTableColumn<DocumentationParameter>(
          label: 'Tipo',
          flex: 2,
          minWidth: 130,
          cellBuilder: (context, row) => Text(
            row.type,
            style: ds.typography.labelSmall.copyWith(
              fontFamily: 'monospace',
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
        TrTableColumn<DocumentationParameter>(
          label: 'Obrigatório',
          width: 96,
          cellBuilder: (context, row) => _BooleanBadge(
            value: row.isRequired,
            trueBackgroundColor: ds.colors.errorContainer,
            trueForegroundColor: ds.colors.onErrorContainer,
          ),
        ),
        TrTableColumn<DocumentationParameter>(
          label: 'Aceita null',
          width: 96,
          cellBuilder: (context, row) => _BooleanBadge(
            value: row.acceptsNull,
            trueBackgroundColor: ds.colors.secondaryContainer,
            trueForegroundColor: ds.colors.onSecondaryContainer,
          ),
        ),
        TrTableColumn<DocumentationParameter>(
          label: 'Valor padrão',
          flex: 2,
          minWidth: 120,
          cellBuilder: (context, row) => Text(
            row.defaultValue,
            style: ds.typography.labelSmall.copyWith(
              fontFamily: 'monospace',
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
        if (showAvailableIn)
          TrTableColumn<DocumentationParameter>(
            label: 'Disponível em',
            flex: 2,
            minWidth: 120,
            cellBuilder: (context, row) => Text(
              row.availableIn.isEmpty ? '—' : row.availableIn.join(', '),
              style: ds.typography.labelSmall.copyWith(
                fontFamily: row.availableIn.isEmpty ? null : 'monospace',
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        TrTableColumn<DocumentationParameter>(
          label: 'Descrição',
          flex: 3,
          minWidth: 180,
          cellBuilder: (context, row) => Text(
            row.description,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

/// Mini-tabela responsiva de valores de um enum público na aba Código,
/// organizada com [TrTable].
final class DocumentationEnumTable extends StatelessWidget {
  /// Cria uma [DocumentationEnumTable].
  const DocumentationEnumTable({super.key, required this.enumReference});

  /// Referência do enum e seus valores.
  final DocumentationEnumReference enumReference;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrTable<DocumentationEnumValue>(
      responsive: TrTableResponsive.scroll,
      semanticLabel: 'Valores de ${enumReference.name}',
      rows: enumReference.values,
      columns: [
        TrTableColumn<DocumentationEnumValue>(
          label: 'Valor',
          primary: true,
          flex: 2,
          minWidth: 160,
          cellBuilder: (context, row) => _CodeBadge(
            text: row.name,
            backgroundColor: ds.colors.primaryContainer,
            foregroundColor: ds.colors.onPrimaryContainer,
          ),
        ),
        TrTableColumn<DocumentationEnumValue>(
          label: 'Descrição',
          flex: 3,
          minWidth: 200,
          cellBuilder: (context, row) => Text(
            row.description,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _CodeBadge extends StatelessWidget {
  const _CodeBadge({
    required this.text,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String text;
  final Color backgroundColor;
  final Color foregroundColor;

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
        text,
        style: ds.typography.labelSmall.copyWith(
          fontFamily: 'monospace',
          fontWeight: FontWeight.w600,
          color: foregroundColor,
        ),
      ),
    );
  }
}

class _BooleanBadge extends StatelessWidget {
  const _BooleanBadge({
    required this.value,
    required this.trueBackgroundColor,
    required this.trueForegroundColor,
  });

  final bool value;
  final Color trueBackgroundColor;
  final Color trueForegroundColor;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.xs,
        vertical: ds.spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: value ? trueBackgroundColor : ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.xs,
      ),
      child: Text(
        value ? 'Sim' : 'Não',
        style: ds.typography.labelSmall.copyWith(
          fontWeight: value ? FontWeight.w600 : FontWeight.w400,
          color: value ? trueForegroundColor : ds.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
