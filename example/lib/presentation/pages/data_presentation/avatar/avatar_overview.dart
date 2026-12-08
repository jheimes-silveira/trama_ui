import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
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
          'Representação circular de usuário ou entidade com suporte a ImageProvider, fallback de iniciais/widget e placeholder seguro quando ambos estiverem ausentes.',
      componentPath: 'lib/src/components/avatar/tr_avatar.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Ajuste o diâmetro e alterne entre iniciais de fallback e placeholder padrão.',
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
                        semanticsLabel: 'Avatar de João Duarte',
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
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para representar pessoas e entidades com clareza e acessibilidade.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use fallback de iniciais em listas de pessoas',
                  description:
                      'Quando a foto é opcional, as iniciais mantêm a identidade visual mesmo offline ou durante o carregamento.',
                  example: const TrAvatar(
                    size: 40,
                    fallback: Text('MA'),
                    semanticsLabel: 'Marina Alves',
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Forneça semanticsLabel em avatares com significado',
                  description:
                      'Leitores de tela precisam identificar a pessoa ou entidade representada pelo avatar.',
                  example: const TrAvatar(
                    size: 48,
                    fallback: Text('JD'),
                    semanticsLabel: 'João Duarte, gerente de produto',
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrAvatar.raw para logos e ícones',
                  description:
                      'Quando não há imagem de usuário, o construtor raw permite renderizar qualquer widget com o mesmo tratamento circular.',
                  example: const TrAvatar.raw(
                    size: 48,
                    semanticsLabel: 'Conta da organização',
                    child: Icon(Icons.business),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use textos longos como fallback',
                  description:
                      'Limite o fallback a 1 ou 2 caracteres; nomes completos são cortados em avatares pequenos.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não omita rótulo em avatares informativos',
                  description:
                      'Um avatar decorativo ao lado do nome pode ficar sem rótulo, mas o avatar que substitui o nome precisa de semanticsLabel.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários comuns de produção mostrando o TrAvatar em contexto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Row(
                    children: <Widget>[
                      const TrAvatar(
                        size: 44,
                        fallback: Text('MA'),
                        semanticsLabel: 'Marina Alves',
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Marina Alves',
                              style: ds.typography.titleSmall.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Design Lead • Trama',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const TrBadge(
                        variant: TrBadgeVariant.secondary,
                        child: Text('Pro'),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const TrAvatar(
                        size: 36,
                        fallback: Text('JD'),
                        semanticsLabel: 'João Duarte',
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                    'João Duarte',
                                    style: ds.typography.labelLarge.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  'há 5 min',
                                  style: ds.typography.labelSmall.copyWith(
                                    color: ds.colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: ds.spacing.xxs),
                            Text(
                              'Podemos priorizar esse ajuste na próxima sprint?',
                              style: ds.typography.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Wrap(
                    spacing: ds.spacing.xs,
                    runSpacing: ds.spacing.xs,
                    children: const <Widget>[
                      TrAvatar(
                        size: 32,
                        fallback: Text('A'),
                        semanticsLabel: 'Ana',
                      ),
                      TrAvatar(
                        size: 32,
                        fallback: Text('B'),
                        semanticsLabel: 'Bruno',
                      ),
                      TrAvatar(
                        size: 32,
                        fallback: Text('C'),
                        semanticsLabel: 'Carla',
                      ),
                      TrAvatar.raw(
                        size: 32,
                        semanticsLabel: 'Mais 4 participantes',
                        child: Text('+4'),
                      ),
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
