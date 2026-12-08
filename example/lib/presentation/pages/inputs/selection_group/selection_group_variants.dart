import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for the selection group ([TrSelectGroup]).
class SelectionGroupVariantsPage extends StatefulWidget {
  /// Creates a [SelectionGroupVariantsPage].
  const SelectionGroupVariantsPage({super.key});

  @override
  State<SelectionGroupVariantsPage> createState() =>
      _SelectionGroupVariantsPageState();
}

class _SelectionGroupVariantsPageState
    extends State<SelectionGroupVariantsPage> {
  final TrSelectGroupController<String> _period =
      TrSelectGroupController<String>.radio(value: 'today');
  final TrSelectGroupController<String> _channels =
      TrSelectGroupController<String>.checkbox();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _period.dispose();
    _channels.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectGroup — Variantes',
      description: 'Modo rádio, modo checkbox e validação integrada ao Form.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Modo Rádio',
            description: 'Seleção exclusiva entre períodos.',
            child: TrSelectGroup<String>.radio(
              controller: _period,
              label: const Text('Período'),
              items: const <TrSelectGroupItem<String>>[
                TrSelectGroupItem<String>(value: 'today', label: Text('Hoje')),
                TrSelectGroupItem<String>(value: 'week', label: Text('Semana')),
                TrSelectGroupItem<String>(value: 'month', label: Text('Mês')),
              ],
            ),
          ),
          ComponentSection(
            title: 'Modo Checkbox com Validação',
            description: 'Exige ao menos um canal selecionado.',
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrSelectGroup<String>.checkbox(
                    controller: _channels,
                    label: const Text('Canais de notificação'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Selecione ao menos uma opção';
                      }
                      return null;
                    },
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'Email',
                        label: Text('E-mail'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'Push',
                        label: Text('Push'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'SMS',
                        label: Text('SMS'),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrButton(
                    label: 'Validar',
                    onPressed: () => _formKey.currentState?.validate(),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores disponíveis em TrSelectGroup.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrSelectGroup.radio()',
                  description: 'Seleção exclusiva renderizada com TrRadio.',
                ),
                VariantItem(
                  name: 'TrSelectGroup.checkbox()',
                  description: 'Seleção múltipla renderizada com TrCheckbox.',
                ),
                VariantItem(
                  name: 'validator',
                  description: 'Validação integrada ao Form do Flutter.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes para grupos de seleção.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira TrSelectGroup ao TrSelectionGroup',
                  description:
                      'TrSelectionGroup está depreciado; use TrSelectGroup em código novo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não misture modos no mesmo grupo',
                  description:
                      'Escolha rádio ou checkbox por grupo para manter a semântica clara.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
