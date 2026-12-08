import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrDateField].
class DateFieldOverviewPage extends StatefulWidget {
  /// Creates a [DateFieldOverviewPage].
  const DateFieldOverviewPage({super.key});

  @override
  State<DateFieldOverviewPage> createState() => _DateFieldOverviewPageState();
}

class _DateFieldOverviewPageState extends State<DateFieldOverviewPage> {
  bool _clearable = true;
  bool _readOnly = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDateField',
      description:
          'Campo de data com digitação mascarada (dd/MM/yyyy) e calendário '
          'localizado. Herda tokens de TrTheme e funciona em tema claro e escuro.',
      componentPath: 'lib/src/components/date_field/tr_date_field.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne limpeza e somente leitura com preview imediato.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Permitir limpar'),
                    value: _clearable,
                    onChanged: (value) => setState(() => _clearable = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Somente leitura'),
                    value: _readOnly,
                    onChanged: (value) => setState(() => _readOnly = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrDateField(
                    label: const Text('Data de nascimento'),
                    description:
                        const Text('Digite dd/MM/yyyy ou selecione no calendário.'),
                    initialDate: TrLocalDate(1995, 6, 20),
                    clearable: _clearable,
                    readOnly: _readOnly,
                    onChanged: (_) {},
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes de aplicação do campo de data.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use em formulários que exigem data exata',
                  description:
                      'Ideal para datas de nascimento, entrega, vencimento e agendamento.',
                  example: TrDateField(
                    label: const Text('Data de entrega'),
                    initialDate: TrLocalDate(2026, 1, 15),
                    onChanged: (_) {},
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Restrinja o intervalo quando fizer sentido',
                  description:
                      'Use start/end para impedir seleções fora da janela permitida.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para períodos complexos',
                  description:
                      'Para intervalos com hora ou múltiplas datas, prefira componentes dedicados de calendário.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Aplicações típicas do campo de data.',
            child: Column(
              children: <Widget>[
                TrCard(
                  title: const Text('Resumo do pedido'),
                  subtitle: const Text('Confirme a data de entrega'),
                  child: TrDateField(
                    label: const Text('Entrega prevista'),
                    initialDate: TrLocalDate(2026, 2, 1),
                    clearable: true,
                    onChanged: (_) {},
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  title: const Text('Agendamento de consulta'),
                  subtitle: const Text('Escolha o dia do atendimento'),
                  child: TrDateField(
                    label: const Text('Data da consulta'),
                    start: TrLocalDate.today(),
                    onChanged: (_) {},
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
