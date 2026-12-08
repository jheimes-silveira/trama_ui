import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSelectGroup].
class SelectGroupVariantsPage extends StatelessWidget {
  /// Creates a [SelectGroupVariantsPage].
  const SelectGroupVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final customStyle = TrSelectGroupStyle.inherit(ds).copyWith(
      itemSpacing: ds.spacing.lg,
      radioStyle: TrRadioStyle.inherit(ds).copyWith(
        selectedBorderColor: ds.colors.secondary,
        dotColor: ds.colors.secondary,
        size: 24,
        dotSize: 12,
      ),
      checkboxStyle: TrCheckboxStyle.inherit(ds).copyWith(
        checkedBackgroundColor: ds.colors.secondary,
        checkedBorderColor: ds.colors.secondary,
        size: 24,
      ),
    );

    return DocumentationPage(
      title: 'TrSelectGroup — Variantes',
      description:
          'Modos rádio e checkbox, descrições auxiliares, validação integrada ao Form, estados desabilitados e customização via TrSelectGroupStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Modo Rádio (exclusivo)',
            description:
                'Renderiza TrRadio por item. Apenas uma opção fica selecionada por vez.',
            child: TrCard(
              child: TrSelectGroup<String>.radio(
                initialValue: 'today',
                label: const Text('Período'),
                items: const <TrSelectGroupItem<String>>[
                  TrSelectGroupItem<String>(
                    value: 'today',
                    label: Text('Hoje'),
                  ),
                  TrSelectGroupItem<String>(
                    value: 'week',
                    label: Text('Esta semana'),
                  ),
                  TrSelectGroupItem<String>(
                    value: 'month',
                    label: Text('Este mês'),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Modo Checkbox (múltiplo)',
            description:
                'Renderiza TrCheckbox por item, permitindo combinar várias opções.',
            child: TrCard(
              child: TrSelectGroup<String>.checkbox(
                initialValue: const <String>{'Email', 'Push'},
                label: const Text('Canais de notificação'),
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
            ),
          ),
          ComponentSection(
            title: 'Com descrição auxiliar',
            description:
                'Cada item pode exibir uma descrição secundária abaixo do rótulo para dar contexto.',
            child: TrCard(
              child: TrSelectGroup<String>.radio(
                initialValue: 'anual',
                label: const Text('Plano de assinatura'),
                description: const Text('Você pode alterar depois.'),
                items: const <TrSelectGroupItem<String>>[
                  TrSelectGroupItem<String>(
                    value: 'mensal',
                    label: Text('Mensal'),
                    description: Text('R\$ 49 cobrados todo mês.'),
                  ),
                  TrSelectGroupItem<String>(
                    value: 'anual',
                    label: Text('Anual'),
                    description: Text('R\$ 470 à vista · economize 20%.'),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Validação com Form',
            description:
                'Exige ao menos uma opção em modo checkbox através do validator do FormField.',
            child: const _ValidationDemo(),
          ),
          ComponentSection(
            title: 'Grupo desabilitado',
            description:
                'Com enabled: false todos os itens ficam não interativos e o rótulo esmaece.',
            child: TrCard(
              child: TrSelectGroup<String>.radio(
                enabled: false,
                initialValue: 'pro',
                label: const Text('Plano atual (somente leitura)'),
                items: const <TrSelectGroupItem<String>>[
                  TrSelectGroupItem<String>(
                    value: 'pro',
                    label: Text('Pro'),
                  ),
                  TrSelectGroupItem<String>(
                    value: 'enterprise',
                    label: Text('Enterprise'),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Item individualmente desabilitado',
            description:
                'Marque enabled: false em um TrSelectGroupItem para restringir apenas aquela opção.',
            child: TrCard(
              child: TrSelectGroup<String>.checkbox(
                initialValue: const <String>{'view'},
                items: const <TrSelectGroupItem<String>>[
                  TrSelectGroupItem<String>(
                    value: 'view',
                    label: Text('Visualizar relatórios'),
                  ),
                  TrSelectGroupItem<String>(
                    value: 'billing',
                    label: Text('Gerenciar cobrança'),
                    description: Text('Disponível apenas para administradores.'),
                    enabled: false,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Estilo customizado via TrSelectGroupStyle',
            description:
                'Ajuste espaçamento entre itens e cores dos controles derivando os tokens do TrTheme.',
            child: TrCard(
              child: TrSelectGroup<String>.radio(
                style: customStyle,
                initialValue: 'a',
                label: const Text('Indicador de destaque'),
                items: const <TrSelectGroupItem<String>>[
                  TrSelectGroupItem<String>(
                    value: 'a',
                    label: Text('Opção A'),
                  ),
                  TrSelectGroupItem<String>(
                    value: 'b',
                    label: Text('Opção B'),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores e recursos disponíveis em TrSelectGroup.',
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
                  name: 'TrSelectGroupMode.radio',
                  description: 'Modo padrão gerado pelo construtor padrão.',
                ),
                VariantItem(
                  name: 'controller',
                  description:
                      'TrSelectGroupController opcional para ler/controlar a seleção.',
                ),
                VariantItem(
                  name: 'validator',
                  description: 'Validação integrada ao Form do Flutter.',
                ),
                VariantItem(
                  name: 'style',
                  description: 'Sobrescrita opcional de TrSelectGroupStyle.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Estados',
            description: 'Estados visuais herdados dos controles internos.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'normal',
                  description: 'Grupo interativo com controles em contraste do tema.',
                ),
                StateItem(
                  name: 'disabled',
                  description:
                      'enabled: false desabilita o grupo e esmaece rótulos.',
                ),
                StateItem(
                  name: 'error',
                  description:
                      'validator retorna mensagem; o rótulo e o texto de erro assumem colors.error.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ValidationDemo extends StatefulWidget {
  const _ValidationDemo();

  @override
  State<_ValidationDemo> createState() => _ValidationDemoState();
}

class _ValidationDemoState extends State<_ValidationDemo> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TrSelectGroupController<String> _channels =
      TrSelectGroupController<String>.checkbox();

  @override
  void dispose() {
    _channels.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Form(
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
          Align(
            alignment: Alignment.centerLeft,
            child: TrButton(
              label: 'Validar',
              onPressed: () => _formKey.currentState?.validate(),
            ),
          ),
        ],
      ),
    );
  }
}
