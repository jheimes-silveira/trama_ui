import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSearchField].
class SearchFieldOverviewPage extends StatefulWidget {
  /// Creates a [SearchFieldOverviewPage].
  const SearchFieldOverviewPage({super.key});

  @override
  State<SearchFieldOverviewPage> createState() =>
      _SearchFieldOverviewPageState();
}

class _SearchFieldOverviewPageState extends State<SearchFieldOverviewPage> {
  final _controller = TextEditingController();
  bool _autofocus = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSearchField',
      description:
          'Campo de busca arredondado com ícone e suporte a submit. Herda '
          'tokens de TrTheme e funciona em tema claro e escuro.',
      componentPath: 'lib/src/components/tr_search_field.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Digite para filtrar e observe o texto digitado.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Autofocus'),
                    value: _autofocus,
                    onChanged: (value) => setState(() => _autofocus = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrSearchField(
                    controller: _controller,
                    hintText: 'Buscar por nome...',
                    autofocus: _autofocus,
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (_) {},
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Consulta: "${_controller.text}"',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para campos de busca.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Aplique debounce na busca',
                  description:
                      'Evite chamadas a cada tecla; aguarde 300-500ms de inatividade.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Acione a busca com o teclado',
                  description:
                      'Use onSubmitted ou TextInputAction.search para executar com Enter.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não deixe o estado vazio sem feedback',
                  description:
                      'Mostre um EmptyState quando a busca não retornar resultados.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Aplicações típicas do campo de busca.',
            child: Column(
              children: <Widget>[
                TrCard(
                  title: const Text('Lista de clientes'),
                  subtitle: const Text('Busque e selecione um cliente'),
                  child: Column(
                    children: <Widget>[
                      TrSearchField(
                        hintText: 'Buscar cliente...',
                        onChanged: (_) {},
                      ),
                      SizedBox(height: ds.spacing.md),
                      const _ClientRow(name: 'Maria Santos'),
                      SizedBox(height: ds.spacing.sm),
                      const _ClientRow(name: 'Pedro Oliveira'),
                    ],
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

class _ClientRow extends StatelessWidget {
  const _ClientRow({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Row(
        children: <Widget>[
          TrIcon(TrIcons.account, size: 20, color: ds.colors.onSurfaceVariant),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ds.typography.bodyMedium,
            ),
          ),
          TrIcon(
            TrIcons.chevronRight,
            size: 20,
            color: ds.colors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
