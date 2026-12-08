import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview, interactive playground, usage guidelines and real-world examples
/// for [TrAlert].
class AlertOverviewPage extends StatefulWidget {
  /// Creates an [AlertOverviewPage].
  const AlertOverviewPage({super.key});

  @override
  State<AlertOverviewPage> createState() => _AlertOverviewPageState();
}

class _AlertOverviewPageState extends State<AlertOverviewPage> {
  TrAlertVariant _variant = TrAlertVariant.default_;
  bool _showSubtitle = true;
  bool _useCustomIcon = false;
  bool _compactStyle = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final (String titleText, String subtitleText) = switch (_variant) {
      TrAlertVariant.default_ => (
        'Nova versão do catálogo disponível',
        'Revise os novos tokens de cor e tipografia antes de publicar a release.',
      ),
      TrAlertVariant.destructive => (
        'Falha ao processar o pagamento',
        'O cartão informado foi recusado pela operadora. Tente outro meio.',
      ),
      TrAlertVariant.warning => (
        'Certificado digital próximo do vencimento',
        'Renove o certificado A1 em até 5 dias úteis para evitar bloqueio fiscal.',
      ),
      TrAlertVariant.success => (
        'Integração sincronizada com sucesso',
        'Todos os 142 pedidos pendentes foram importados para o ERP.',
      ),
    };

    final baseStyle = TrAlertStyle.inherit(ds, variant: _variant);
    final effectiveStyle = _compactStyle
        ? baseStyle.copyWith(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xs,
            ),
            borderWidth: 0,
          )
        : null;

    return DocumentationPage(
      title: 'TrAlert',
      description:
          'Banner de feedback contextual usado para comunicar estados importantes '
          'diretamente no fluxo da página (informações, avisos, erros ou confirmações). '
          'Herda automaticamente cores semânticas, bordas, espaçamentos e tipografia do '
          'TrTheme nos temas claro e escuro, e anuncia mudanças em leitores de tela via '
          'Semantics(liveRegion: true).',
      componentPath: 'lib/src/components/alert/tr_alert.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre as 4 variantes semânticas, subtítulo, ícone customizado '
                'e densidade de estilo para inspecionar o comportamento em tempo real.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final variant in TrAlertVariant.values)
                        TrButton(
                          label: _variantLabel(variant),
                          variant: _variant == variant
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _variant = variant),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir subtítulo'),
                    value: _showSubtitle,
                    onChanged: (value) =>
                        setState(() => _showSubtitle = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Usar ícone customizado'),
                    value: _useCustomIcon,
                    onChanged: (value) =>
                        setState(() => _useCustomIcon = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Estilo compacto sem borda'),
                    value: _compactStyle,
                    onChanged: (value) =>
                        setState(() => _compactStyle = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrAlert(
                    variant: _variant,
                    title: Text(titleText),
                    subtitle: _showSubtitle ? Text(subtitleText) : null,
                    icon: _useCustomIcon
                        ? const TrIcon(TrIcons.notifications)
                        : null,
                    style: effectiveStyle,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para escolher o TrAlert no momento certo e evitar '
                'ruído visual na interface.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                const DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Comunique feedback persistente no contexto da tarefa',
                  description:
                      'Use TrAlert no topo de formulários, seções de configuração ou '
                      'painéis financeiros quando o usuário precisa ler a orientação '
                      'enquanto age na tela.',
                  example: TrAlert.warning(
                    title: Text('Ambiente de homologação ativo'),
                    subtitle: Text(
                      'As notas emitidas aqui não possuem validade fiscal.',
                    ),
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine título objetivo com subtítulo acionável',
                  description:
                      'Escreva um título curto que resuma o estado e use o subtítulo '
                      'para indicar o próximo passo ou impacto real.',
                  example: TrAlert.destructive(
                    title: Text('Não foi possível salvar o cadastro'),
                    subtitle: Text(
                      'Corrija o CPF informado e tente enviar novamente.',
                    ),
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use a variante semântica fiel à gravidade do evento',
                  description:
                      'Reserve destructive para falhas bloqueantes, warning para '
                      'riscos preveníveis, success para confirmações e default_ para '
                      'orientações neutras.',
                  example: TrAlert.success(
                    title: Text('Backup concluído'),
                    subtitle: Text(
                      'Última cópia armazenada hoje às 09:15.',
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não empilhe vários alertas simultâneos na mesma tela',
                  description:
                      'Múltiplos banners competem por atenção e disparam anúncios '
                      'concorrentes em liveRegion. Consolide mensagens relacionadas '
                      'em um único alerta ou priorize o mais crítico.',
                  example: Column(
                    children: <Widget>[
                      const TrAlert.destructive(
                        title: Text('Erro 1: campo obrigatório'),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      const TrAlert.warning(
                        title: Text('Aviso 2: limite próximo'),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      const TrAlert(
                        title: Text('Info 3: nova atualização'),
                      ),
                    ],
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para confirmações efêmeras ou diálogos bloqueantes',
                  description:
                      'Para feedbacks rápidos que somem sozinhos ("Copiado!"), prefira '
                      'um Toast/SnackBar. Para decisões destrutivas que exigem '
                      'confirmação explícita, use um Dialog.',
                  code:
                      '// Evite exibir TrAlert apenas para avisar "Link copiado".\n'
                      '// Prefira TrToast / SnackBar para feedback transitório.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não sobrescreva cores com baixo contraste fora do TrTheme',
                  description:
                      'Evite combinações manuais de fundo e texto que quebrem a '
                      'legibilidade no modo escuro. Derive sempre de TrAlertStyle.inherit.',
                  example: TrAlert(
                    title: const Text('Texto com contraste comprometido'),
                    subtitle: const Text(
                      'Cores fixas ignoram o tema ativo e dificultam a leitura.',
                    ),
                    style: TrAlertStyle.inherit(ds).copyWith(
                      backgroundColor: const Color(0xFFEEEEEE),
                      borderColor: const Color(0xFFDDDDDD),
                      titleTextStyle: ds.typography.titleSmall.copyWith(
                        color: const Color(0xFFAAAAAA),
                      ),
                      subtitleTextStyle: ds.typography.bodyMedium.copyWith(
                        color: const Color(0xFFBBBBBB),
                      ),
                      iconColor: const Color(0xFFAAAAAA),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Como o TrAlert se integra a fluxos reais de produto preservando '
                'hierarquia visual e responsividade.',
            child: Column(
              children: <Widget>[
                _CheckoutFailureExampleCard(ds: ds),
                SizedBox(height: ds.spacing.md),
                _SecurityCertificateExampleCard(ds: ds),
                SizedBox(height: ds.spacing.md),
                _IntegrationSyncExampleCard(ds: ds),
                SizedBox(height: ds.spacing.md),
                _MaintenanceNoticeExampleCard(ds: ds),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _variantLabel(TrAlertVariant variant) {
    return switch (variant) {
      TrAlertVariant.default_ => 'Default',
      TrAlertVariant.destructive => 'Destructive',
      TrAlertVariant.warning => 'Warning',
      TrAlertVariant.success => 'Success',
    };
  }
}

class _CheckoutFailureExampleCard extends StatelessWidget {
  const _CheckoutFailureExampleCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Checkout — Pagamento',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                'R\$ 489,90',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.md),
          const TrAlert.destructive(
            title: Text('Pagamento não autorizado'),
            subtitle: Text(
              'A operadora recusou o cartão final 4821. Verifique o limite ou '
              'selecione Pix para aprovação imediata.',
            ),
          ),
          SizedBox(height: ds.spacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Cartão de crédito •••• 4821',
                  style: ds.typography.bodyMedium.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: ds.spacing.sm),
              TrButton(
                label: 'Trocar método',
                variant: TrButtonVariant.outline,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SecurityCertificateExampleCard extends StatelessWidget {
  const _SecurityCertificateExampleCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Emissão Fiscal — Certificado A1',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                'Vence em 5 dias',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.warning,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.md),
          const TrAlert.warning(
            title: Text('Renovação necessária em breve'),
            subtitle: Text(
              'Envie o novo arquivo .pfx antes de 14/12 para evitar interrupção '
              'na emissão de NF-e.',
            ),
          ),
        ],
      ),
    );
  }
}

class _IntegrationSyncExampleCard extends StatelessWidget {
  const _IntegrationSyncExampleCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Integrações — ERP Financeiro',
                  style: ds.typography.titleSmall.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                'Ativo',
                style: ds.typography.labelMedium.copyWith(
                  color: ds.colors.success,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.md),
          const TrAlert.success(
            title: Text('Sincronização concluída'),
            subtitle: Text(
              '142 lançamentos importados e conciliados sem divergências.',
            ),
          ),
        ],
      ),
    );
  }
}

class _MaintenanceNoticeExampleCard extends StatelessWidget {
  const _MaintenanceNoticeExampleCard({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Painel de Operações',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          const TrAlert(
            icon: TrIcon(TrIcons.notifications),
            title: Text('Janela de manutenção programada'),
            subtitle: Text(
              'No domingo, das 02h às 04h (BRT), relatórios em lote podem '
              'apresentar fila temporária.',
            ),
          ),
        ],
      ),
    );
  }
}
