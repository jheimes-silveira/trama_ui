import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrButton].
class ButtonOverviewPage extends StatefulWidget {
  /// Creates a [ButtonOverviewPage].
  const ButtonOverviewPage({super.key});

  @override
  State<ButtonOverviewPage> createState() => _ButtonOverviewPageState();
}

class _ButtonOverviewPageState extends State<ButtonOverviewPage> {
  TrButtonVariant _variant = TrButtonVariant.primary;
  bool _isLoading = false;
  int _clicks = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrButton',
      description: 'Botão interativo com 6 variantes semânticas, modo ícone (TrButton.icon) e estado isLoading com TrProgress.',
      componentPath: 'lib/src/components/button/tr_button.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description:
            'Teste variantes e o bloqueio de cliques durante isLoading.',
        child: TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Wrap(
                spacing: ds.spacing.sm,
                runSpacing: ds.spacing.sm,
                children: <Widget>[
                  for (final v in TrButtonVariant.values)
                    TrButton(
                      label: v.name,
                      variant: _variant == v
                          ? TrButtonVariant.primary
                          : TrButtonVariant.outline,
                      onPressed: () => setState(() => _variant = v),
                    ),
                ],
              ),
              SizedBox(height: ds.spacing.sm),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Estado isLoading'),
                value: _isLoading,
                onChanged: (value) => setState(() => _isLoading = value),
              ),
              SizedBox(height: ds.spacing.md),
              Wrap(
                spacing: ds.spacing.md,
                runSpacing: ds.spacing.md,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  TrButton(
                    label: 'Confirmar ($_clicks)',
                    variant: _variant,
                    isLoading: _isLoading,
                    onPressed: () => setState(() => _clicks++),
                  ),
                  TrButton.icon(
                    variant: _variant,
                    isLoading: _isLoading,
                    semanticsLabel: 'Adicionar',
                    onPressed: () => setState(() => _clicks++),
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
