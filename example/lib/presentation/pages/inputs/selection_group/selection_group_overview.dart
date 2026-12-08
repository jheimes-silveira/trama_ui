import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for the selection group.
///
/// Documenta o uso de [TrSelectGroup] no modo rádio (substituto do componente
/// depreciado `TrSelectionGroup`).
class SelectionGroupOverviewPage extends StatefulWidget {
  /// Creates a [SelectionGroupOverviewPage].
  const SelectionGroupOverviewPage({super.key});

  @override
  State<SelectionGroupOverviewPage> createState() =>
      _SelectionGroupOverviewPageState();
}

class _SelectionGroupOverviewPageState
    extends State<SelectionGroupOverviewPage> {
  final TrSelectGroupController<String> _status =
      TrSelectGroupController<String>.radio(value: 'all');

  @override
  void dispose() {
    _status.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectGroup',
      description:
          'Grupo de seleção com modos rádio (exclusivo) e checkbox (múltiplo). '
          'Substitui o componente depreciado TrSelectionGroup.',
      componentPath: 'lib/src/components/select_group/tr_select_group.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Filtro de status com seleção única.',
            child: TrCard(
              child: ListenableBuilder(
                listenable: _status,
                builder: (context, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      TrSelectGroup<String>.radio(
                        controller: _status,
                        label: const Text('Status'),
                        items: const <TrSelectGroupItem<String>>[
                          TrSelectGroupItem<String>(
                            value: 'all',
                            label: Text('Todos'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'active',
                            label: Text('Ativos'),
                          ),
                          TrSelectGroupItem<String>(
                            value: 'inactive',
                            label: Text('Inativos'),
                          ),
                        ],
                      ),
                      SizedBox(height: ds.spacing.md),
                      Text(
                        'Selecionado: ${_status.value.isEmpty ? 'nenhum' : _status.value.first}',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para grupos de seleção.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para poucas opções mutuamente exclusivas',
                  description:
                      'Filtros de status, período e tipo combinam com TrSelectGroup.radio.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use checkbox para múltipla escolha',
                  description:
                      'Canais de notificação e permissões pedem TrSelectGroup.checkbox.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para listas longas',
                  description:
                      'Com muitas opções, prefira dropdowns com busca (TrSelect).',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
