import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Variantes** do [TrDivider].
final class DividerVariants extends ComponentVariantsTab<TrDivider> {
  /// Cria uma [DividerVariants].
  const DividerVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrDivider>> get variants => [
    DocumentationVariant<TrDivider>(
      name: 'Horizontal (padrão)',
      description: 'Separa blocos empilhados em Column, ListView ou cards.',
      example: DocumentationExample<TrDivider>(
        title: 'Horizontal (padrão)',
        description:
            'Separa dados da empresa e responsável financeiro em um card de '
            'cadastro.',
        componentBuilder: (_) => const TrDivider.horizontal(),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Dados da empresa',
                style: ds.typography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Trama Tecnologia Ltda • CNPJ 12.345.678/0001-90',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              component,
              Text(
                'Responsável financeiro',
                style: ds.typography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'financeiro@trama.dev',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationVariant<TrDivider>(
      name: 'Vertical',
      description:
          'Divide ações, métricas ou metadados lado a lado em Row com altura '
          'definida.',
      example: DocumentationExample<TrDivider>(
        title: 'Vertical',
        description: 'Barra de ações inline com TrDivider.vertical().',
        componentBuilder: (_) => const TrDivider.vertical(),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return SizedBox(
            height: 36,
            child: Row(
              children: <Widget>[
                Text('Exportar CSV', style: ds.typography.bodyMedium),
                component,
                Text('Filtrar período', style: ds.typography.bodyMedium),
                const TrDivider.vertical(),
                Text('Atualizar', style: ds.typography.bodyMedium),
              ],
            ),
          );
        },
      ),
    ),
    DocumentationVariant<TrDivider>(
      name: 'Destaque primário (TrDividerStyle)',
      description:
          'Cor primária e espessura 2px para quebras estruturais importantes.',
      example: DocumentationExample<TrDivider>(
        title: 'Destaque primário',
        description:
            'Reforça a separação entre subtotal e total a pagar via '
            'TrDividerStyle.inherit(theme).copyWith(...).',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrDivider(
            style: TrDividerStyle.inherit(ds)
                .copyWith(color: ds.colors.primary, width: 2.0),
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Subtotal: R\$ 259,00', style: ds.typography.bodyMedium),
              component,
              Text(
                'Total a pagar: R\$ 240,00',
                style: ds.typography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationVariant<TrDivider>(
      name: 'Compacto (EdgeInsets.zero)',
      description:
          'Remove o padding externo para divisórias rentes em barras densas.',
      example: DocumentationExample<TrDivider>(
        title: 'Compacto sem padding externo',
        description: 'Divisor rente ao conteúdo em listas densas.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrDivider(
            style: TrDividerStyle.inherit(ds)
                .copyWith(padding: EdgeInsets.zero),
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Notificações por e-mail', style: ds.typography.bodyMedium),
              component,
              Text('Alertas de segurança', style: ds.typography.bodyMedium),
            ],
          );
        },
      ),
    ),
  ];
}
