import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrSelectMenuTile`.
final class SelectMenuTileOverview
    extends ComponentOverviewTab<TrSelectMenuTile<String>> {
  /// Cria uma [SelectMenuTileOverview].
  const SelectMenuTileOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _SelectMenuTilePlayground();

  @override
  List<DocumentationDoAndDont<TrSelectMenuTile<String>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.do_,
      title: 'Use para preferências em linha dentro de telas de configurações',
      description:
          'Mantém a escolha compacta em uma única linha de TrTile e abre o '
          'menu popover sob demanda.',
      example: DocumentationExample<TrSelectMenuTile<String>>(
        title: 'Seletor de idioma',
        description: 'Valor atual aparece automaticamente em details.',
        componentBuilder: (context) => const TrSelectMenuTile<String>(
          prefix: TrIcon(TrIcons.tune),
          title: Text('Idioma'),
          initialValue: 'pt-BR',
          options: [
            TrSelectMenuTileOption(
              value: 'pt-BR',
              title: Text('Português (BR)'),
            ),
            TrSelectMenuTileOption(value: 'en-US', title: Text('English (US)')),
            TrSelectMenuTileOption(value: 'es-ES', title: Text('Español')),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.do_,
      title: 'Use detailsBuilder quando quiser formatar o resumo exibido',
      description:
          'Útil para exibir abreviações ou texto de fallback quando nenhum '
          'valor está selecionado.',
      example: DocumentationExample<TrSelectMenuTile<String>>(
        title: 'Resumo customizado com fallback',
        description: 'Exibe "Não definido" quando value é null.',
        componentBuilder: (context) => TrSelectMenuTile<String>(
          prefix: const TrIcon(TrIcons.notifications),
          title: const Text('Fuso horário'),
          detailsBuilder: (context, value) => Text(value ?? 'Não definido'),
          options: const [
            TrSelectMenuTileOption(
              value: 'BRT',
              title: Text('Brasília (UTC-3)'),
            ),
            TrSelectMenuTileOption(value: 'UTC', title: Text('UTC (UTC+0)')),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.do_,
      title: 'Passe value + onChange para controle externo do estado',
      description:
          'Quando o valor vem de um store ou cubit, forneça value e atualize-o '
          'em onChange para manter uma única fonte de verdade.',
      code: '''
TrSelectMenuTile<String>(
  title: const Text('Tema'),
  value: currentTheme,
  onChange: (next) => setState(() => currentTheme = next),
  options: const [
    TrSelectMenuTileOption(value: 'light', title: Text('Claro')),
    TrSelectMenuTileOption(value: 'dark', title: Text('Escuro')),
  ],
)''',
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use para seleção múltipla',
      description:
          'TrSelectMenuTile fecha o popover ao selecionar uma opção e suporta '
          'apenas um valor ativo; para multi-seleção use TrSelectTileGroup.',
      code: '''
// Para seleção múltipla, prefira TrSelectTileGroup(multiSelect: true).''',
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.dont_,
      title: 'Não passe options com títulos extensos sem detailsBuilder',
      description:
          'Por padrão, option.title é refletido em details; textos muito longos '
          'competem por espaço com o title principal do tile.',
      code: '''
// Use detailsBuilder para exibir uma versão curta do valor selecionado:
detailsBuilder: (context, value) => Text(shortLabel(value)),''',
    ),
    DocumentationDoAndDont<TrSelectMenuTile<String>>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de dar dispose em TrPopoverController externo',
      description:
          'Se você passar controller manualmente, o ciclo de vida e o dispose '
          'são de responsabilidade do chamador.',
      code: '''
@override
void dispose() {
  _popoverController.dispose();
  super.dispose();
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrSelectMenuTile<String>>> get realExamples => [
    DocumentationExample<TrSelectMenuTile<String>>(
      title: 'Preferências — Tema da Interface',
      description:
          'Alterna entre Claro, Escuro e Sistema diretamente na linha.',
      componentBuilder: (context) => const TrSelectMenuTile<String>(
        prefix: TrIcon(TrIcons.palette),
        title: Text('Aparência'),
        subtitle: Text('Define o esquema de cores do aplicativo'),
        initialValue: 'system',
        options: [
          TrSelectMenuTileOption(value: 'system', title: Text('Sistema')),
          TrSelectMenuTileOption(value: 'light', title: Text('Claro')),
          TrSelectMenuTileOption(value: 'dark', title: Text('Escuro')),
        ],
      ),
    ),
    DocumentationExample<TrSelectMenuTile<String>>(
      title: 'Privacidade — Visibilidade do Perfil',
      description:
          'Menu com subtítulos nas opções para explicar cada nível de acesso.',
      componentBuilder: (context) => const TrSelectMenuTile<String>(
        prefix: TrIcon(TrIcons.account),
        title: Text('Visibilidade'),
        initialValue: 'team',
        options: [
          TrSelectMenuTileOption(
            value: 'public',
            title: Text('Público'),
            subtitle: Text('Qualquer pessoa com o link'),
          ),
          TrSelectMenuTileOption(
            value: 'team',
            title: Text('Apenas equipe'),
            subtitle: Text('Membros da organização'),
          ),
          TrSelectMenuTileOption(
            value: 'private',
            title: Text('Privado'),
            subtitle: Text('Somente você'),
          ),
        ],
      ),
    ),
    DocumentationExample<TrSelectMenuTile<String>>(
      title: 'Configuração Bloqueada — Desabilitado',
      description: 'Exibe o valor atual sem permitir abrir o menu popover.',
      componentBuilder: (context) => const TrSelectMenuTile<String>(
        prefix: TrIcon(TrIcons.visibility),
        title: Text('Região de armazenamento'),
        subtitle: Text('Definida pelo administrador da conta'),
        initialValue: 'sa-east-1',
        enabled: false,
        options: [
          TrSelectMenuTileOption(value: 'sa-east-1', title: Text('São Paulo')),
          TrSelectMenuTileOption(value: 'us-east-1', title: Text('Virgínia')),
        ],
      ),
    ),
  ];
}

class _SelectMenuTilePlayground extends StatefulWidget {
  const _SelectMenuTilePlayground();

  @override
  State<_SelectMenuTilePlayground> createState() =>
      _SelectMenuTilePlaygroundState();
}

class _SelectMenuTilePlaygroundState extends State<_SelectMenuTilePlayground> {
  String _selected = 'daily';
  bool _enabled = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            FilterChip(
              label: const Text('Habilitado'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrSelectMenuTile<String>(
          prefix: const TrIcon(TrIcons.bell),
          title: const Text('Resumo por e-mail'),
          subtitle: const Text('Toque para abrir o menu de opções'),
          value: _selected,
          enabled: _enabled,
          onChange: (value) => setState(() => _selected = value),
          options: const [
            TrSelectMenuTileOption(
              value: 'realtime',
              title: Text('Tempo real'),
            ),
            TrSelectMenuTileOption(value: 'daily', title: Text('Diário')),
            TrSelectMenuTileOption(value: 'weekly', title: Text('Semanal')),
            TrSelectMenuTileOption(value: 'off', title: Text('Desativado')),
          ],
        ),
      ],
    );
  }
}
