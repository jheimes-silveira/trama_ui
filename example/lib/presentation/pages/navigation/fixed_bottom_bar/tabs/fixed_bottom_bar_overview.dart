import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _framedBar(BuildContext context, TrFixedBottomBar bar) {
  final ds = TrTheme.of(context);
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: bar,
  );
}

/// Aba Visão Geral da documentação de `TrFixedBottomBar`.
final class FixedBottomBarOverview
    extends ComponentOverviewTab<TrFixedBottomBar> {
  /// Cria uma [FixedBottomBarOverview].
  const FixedBottomBarOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _FixedBottomBarPlayground();

  @override
  List<DocumentationDoAndDont<TrFixedBottomBar>> get usageDoAndDont => [
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.do_,
      title: 'Use isLoadingPositive durante envios assíncronos',
      description:
          'Bloqueia cliques duplicados automaticamente enquanto exibe spinner '
          'no botão primário.',
      example: DocumentationExample<TrFixedBottomBar>(
        title: 'Estado de envio',
        description: 'Botão positivo em carregamento.',
        componentBuilder: (_) => TrFixedBottomBar(
          style: TrFixedBottomBarStyle.row,
          textNegative: 'Voltar',
          onPressedNegative: () {},
          textPositive: 'Enviando...',
          onPressedPositive: () {},
          isLoadingPositive: true,
        ),
        contextBuilder: _framedBar,
      ),
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.do_,
      title:
          'Desabilite onPressedPositive quando o formulário estiver inválido',
      description:
          'Passar null sinaliza claramente que há campos pendentes antes de '
          'continuar.',
      example: DocumentationExample<TrFixedBottomBar>(
        title: 'Ação positiva bloqueada',
        description: 'Mantém ação secundária disponível para retornar.',
        componentBuilder: (_) => TrFixedBottomBar(
          style: TrFixedBottomBarStyle.row,
          textNegative: 'Cancelar',
          onPressedNegative: () {},
          textPositive: 'Salvar',
          onPressedPositive: null,
        ),
        contextBuilder: _framedBar,
      ),
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.do_,
      title:
          'Escolha column para textos longos em mobile e row para ações curtas',
      description:
          'O modo column evita truncamento de rótulos extensos em telas '
          'estreitas.',
      code: '''
TrFixedBottomBar(
  style: isCompact ? TrFixedBottomBarStyle.column : TrFixedBottomBarStyle.row,
  textNegative: 'Cancelar',
  onPressedNegative: _cancel,
  textPositive: 'Salvar alterações',
  onPressedPositive: _save,
)''',
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.dont_,
      title: 'Não coloque textos longos demais em textPositive no modo row',
      description:
          'Mesmo com flex: 2, rótulos extensos no modo linha podem quebrar ou '
          'ficar apertados em smartphones.',
      code: '''
// Evite no modo row:
TrFixedBottomBar(
  style: TrFixedBottomBarStyle.row,
  textPositive: 'Confirmar cadastro e enviar contrato agora',
  onPressedPositive: _submit,
)''',
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.dont_,
      title: 'Não omita feedback visual ao disparar requisições longas',
      description:
          'Sem isLoadingPositive ou isLoadingNegative, o usuário pode tocar '
          'várias vezes no botão.',
      code: '''
// Prefira vincular ao estado de carregamento:
TrFixedBottomBar(
  textPositive: 'Salvar',
  isLoadingPositive: _isSaving,
  onPressedPositive: _save,
)''',
    ),
    DocumentationDoAndDont<TrFixedBottomBar>(
      type: DoAndDontType.dont_,
      title: 'Não use TrFixedBottomBar como barra de navegação entre abas',
      description:
          'Para alternar entre destinos principais da aplicação, utilize '
          'TrBottomNavigationBar.',
      code: '''
// Para navegação por abas, use TrBottomNavigationBar em vez de TrFixedBottomBar.''',
    ),
  ];

  @override
  List<DocumentationExample<TrFixedBottomBar>> get realExamples => [
    DocumentationExample<TrFixedBottomBar>(
      title: 'Rodapé de Formulário — Modo Linha',
      description: 'Ação secundária à esquerda e ação primária em destaque.',
      componentBuilder: (_) => TrFixedBottomBar(
        style: TrFixedBottomBarStyle.row,
        textNegative: 'Cancelar',
        onPressedNegative: () {},
        textPositive: 'Salvar alterações',
        onPressedPositive: () {},
      ),
      contextBuilder: _framedBar,
    ),
    DocumentationExample<TrFixedBottomBar>(
      title: 'Confirmação de Pedido — Modo Coluna com Texto',
      description:
          'Legenda informativa acima dos botões empilhados verticalmente.',
      componentBuilder: (_) => TrFixedBottomBar(
        style: TrFixedBottomBarStyle.column,
        text: 'Ao confirmar, a cobrança será processada imediatamente.',
        textPositive: 'Confirmar pagamento',
        onPressedPositive: () {},
        textNegative: 'Revisar itens',
        onPressedNegative: () {},
      ),
      contextBuilder: _framedBar,
    ),
    DocumentationExample<TrFixedBottomBar>(
      title: 'Ação Única — Somente Botão Positivo',
      description: 'Ideal para telas de revisão ou aceite de termos.',
      componentBuilder: (_) => TrFixedBottomBar(
        style: TrFixedBottomBarStyle.row,
        textPositive: 'Continuar',
        onPressedPositive: () {},
      ),
      contextBuilder: _framedBar,
    ),
  ];
}

class _FixedBottomBarPlayground extends StatefulWidget {
  const _FixedBottomBarPlayground();

  @override
  State<_FixedBottomBarPlayground> createState() =>
      _FixedBottomBarPlaygroundState();
}

class _FixedBottomBarPlaygroundState extends State<_FixedBottomBarPlayground> {
  TrFixedBottomBarStyle _style = TrFixedBottomBarStyle.row;
  bool _loading = false;
  bool _showInfoText = false;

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
            ChoiceChip(
              label: const Text('Row'),
              selected: _style == TrFixedBottomBarStyle.row,
              onSelected: (_) =>
                  setState(() => _style = TrFixedBottomBarStyle.row),
            ),
            ChoiceChip(
              label: const Text('Column'),
              selected: _style == TrFixedBottomBarStyle.column,
              onSelected: (_) =>
                  setState(() => _style = TrFixedBottomBarStyle.column),
            ),
            FilterChip(
              label: const Text('Loading positivo'),
              selected: _loading,
              onSelected: (v) => setState(() => _loading = v),
            ),
            FilterChip(
              label: const Text('Texto info'),
              selected: _showInfoText,
              onSelected: (v) => setState(() => _showInfoText = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        _framedBar(
          context,
          TrFixedBottomBar(
            style: _style,
            text: _showInfoText
                ? 'Confirme os dados antes de prosseguir.'
                : null,
            textNegative: 'Cancelar',
            onPressedNegative: () {},
            textPositive: _loading ? 'Salvando...' : 'Salvar',
            onPressedPositive: () {},
            isLoadingPositive: _loading,
          ),
        ),
      ],
    );
  }
}
