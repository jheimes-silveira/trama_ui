import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for the canonical [TrCard].
class CardOverviewPage extends StatefulWidget {
  /// Creates a [CardOverviewPage].
  const CardOverviewPage({super.key});

  @override
  State<CardOverviewPage> createState() => _CardOverviewPageState();
}

class _CardOverviewPageState extends State<CardOverviewPage> {
  bool _interactive = true;
  bool _showImage = true;
  int _tapCount = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCard',
      description:
          'Container de superfície estruturado com slots opcionais de imagem, título, subtítulo e corpo, além de interação acessível via TrTappable.',
      componentPath: 'lib/src/components/card/tr_card.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Configure slots estruturais e teste a interatividade via toque ou teclado.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Card interativo (onTap)'),
                    value: _interactive,
                    onChanged: (value) => setState(() => _interactive = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir mídia superior (image)'),
                    value: _showImage,
                    onChanged: (value) => setState(() => _showImage = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrCard(
                    onTap: _interactive
                        ? () => setState(() => _tapCount++)
                        : null,
                    image: _showImage
                        ? Container(
                            height: 110,
                            color: ds.colors.primaryContainer,
                            alignment: Alignment.center,
                            child: TrIcon(
                              TrIcons.image,
                              size: 36,
                              color: ds.colors.onPrimaryContainer,
                            ),
                          )
                        : null,
                    title: const Text('Plano Enterprise Trama'),
                    subtitle: const Text(
                      'Infraestrutura completa de design tokens e acessibilidade.',
                    ),
                    child: Text(
                      _interactive
                          ? 'Toques registrados: $_tapCount'
                          : 'Card estático (sem handler de clique).',
                      style: ds.typography.labelLarge.copyWith(
                        color: ds.colors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
