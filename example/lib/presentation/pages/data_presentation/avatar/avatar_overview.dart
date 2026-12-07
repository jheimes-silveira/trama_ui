import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrAvatar].
class AvatarOverviewPage extends StatefulWidget {
  /// Creates an [AvatarOverviewPage].
  const AvatarOverviewPage({super.key});

  @override
  State<AvatarOverviewPage> createState() => _AvatarOverviewPageState();
}

class _AvatarOverviewPageState extends State<AvatarOverviewPage> {
  double _size = 48.0;
  bool _withInitials = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAvatar',
      description:
          'RepresentaÃ§Ã£o circular de usuÃ¡rio ou entidade com suporte a ImageProvider, fallback de iniciais/widget e placeholder seguro quando ambos estiverem ausentes.',
      componentPath: 'lib/src/components/avatar/tr_avatar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Ajuste o diÃ¢metro e alterne entre iniciais de fallback e placeholder padrÃ£o.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final candidate in const <double>[32, 40, 48, 64])
                        TrButton(
                          label: '${candidate.toInt()}px',
                          variant: _size == candidate
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _size = candidate),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir iniciais de fallback ("JD")'),
                    value: _withInitials,
                    onChanged: (value) =>
                        setState(() => _withInitials = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: <Widget>[
                      TrAvatar(
                        size: _size,
                        fallback: _withInitials ? const Text('JD') : null,
                        semanticsLabel: 'Avatar de JoÃ£o Duarte',
                      ),
                      SizedBox(width: ds.spacing.md),
                      Expanded(
                        child: Text(
                          _withInitials
                              ? 'Exibindo fallback textual estilizado.'
                              : 'Sem imagem e sem fallback: renderiza placeholder seguro com TrIcons.user.',
                          style: ds.typography.bodyMedium,
                        ),
                      ),
                    ],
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
