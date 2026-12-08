import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTextFormField].
class TextFormFieldOverviewPage extends StatefulWidget {
  /// Creates a [TextFormFieldOverviewPage].
  const TextFormFieldOverviewPage({super.key});

  @override
  State<TextFormFieldOverviewPage> createState() =>
      _TextFormFieldOverviewPageState();
}

class _TextFormFieldOverviewPageState extends State<TextFormFieldOverviewPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTextFormField',
      description:
          'Wrapper FormField em torno de TrTextField que integra validator, '
          'onSaved e autovalidateMode com estilização de erro via TrTheme.',
      componentPath: 'lib/src/components/text_form_field/tr_text_form_field.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Valide o formulário com o botão abaixo.',
            child: TrCard(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    TrTextFormField(
                      label: const Text('Nome obrigatório'),
                      hint: 'Digite seu nome',
                      clearable: true,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Campo obrigatório';
                        }
                        return null;
                      },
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
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes de aplicação em formulários.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use sempre dentro de um Form',
                  description:
                      'TrTextFormField depende do Form para propagar validação e onSaved.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira-o a TrTextField em formulários validados',
                  description:
                      'Quando houver regras de validação, use o wrapper de FormField.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não duplique validação manual',
                  description:
                      'Evite validar o mesmo campo em botões e no validator ao mesmo tempo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
