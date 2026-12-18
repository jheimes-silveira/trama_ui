import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrSwitch`.
final class SwitchOverview extends ComponentOverviewTab<TrSwitch> {
  /// Cria uma [SwitchOverview].
  const SwitchOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _SwitchPlayground();

  @override
  List<DocumentationDoAndDont<TrSwitch>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.do_,
      title: 'Use TrSwitch para configurações com efeito imediato',
      description:
          'Ideal para ativar/desativar notificações, modo escuro ou recursos '
          'que entram em vigor no instante da alternância.',
      example: DocumentationExample<TrSwitch>(
        title: 'Preferência de efeito imediato',
        description: 'Alternância instantânea de alertas.',
        componentBuilder: (context) => TrSwitch(
          value: true,
          label: const Text('Notificações push'),
          description: const Text(
            'Receba alertas em tempo real no dispositivo',
          ),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.do_,
      title: 'Escreva rótulos afirmativos que descrevam o estado ligado',
      description:
          'Evite frases negativas como "Não enviar e-mails"; prefira '
          '"Receber resumo semanal".',
      example: DocumentationExample<TrSwitch>(
        title: 'Rótulo afirmativo claro',
        description: 'Fica óbvio o que acontece quando ligado.',
        componentBuilder: (context) => TrSwitch(
          value: true,
          label: const Text('Autenticação em dois fatores'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.do_,
      title: 'Use TrSwitchFormField quando precisar de validação em Form',
      description:
          'Integra validator, onSaved e autovalidateMode diretamente ao Form '
          'do Flutter.',
      code: '''
TrSwitchFormField(
  initialValue: false,
  label: const Text('Ativar cobrança recorrente'),
  validator: (v) => v == true ? null : 'Obrigatório para este plano',
)''',
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSwitch para aceitar termos em formulários com botão Salvar',
      description:
          'Para aceite de termos ou seleção em listas que exigem confirmação '
          'posterior, prefira TrCheckbox.',
      code: '''
// Para aceite de termos em formulários, prefira TrCheckbox.''',
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.dont_,
      title: 'Não use rótulos ambíguos com dupla negação',
      description:
          'Rótulos como "Desativar bloqueio" confundem o usuário sobre o '
          'efeito do estado ligado.',
      code: '''
// Evite: label: Text('Desativar modo silencioso')
// Prefira: label: Text('Modo silencioso')''',
    ),
    DocumentationDoAndDont<TrSwitch>(
      type: DoAndDontType.dont_,
      title: 'Não omita onChanged sem definir enabled: false',
      description:
          'Deixar onChanged nulo com enabled: true mantém aparência ativa '
          'porém sem resposta ao clique.',
      code: '''
// Correto para estado somente leitura/desabilitado:
const TrSwitch(value: true, enabled: false, label: Text('Bloqueado'))''',
    ),
  ];

  @override
  List<DocumentationExample<TrSwitch>> get realExamples => [
    DocumentationExample<TrSwitch>(
      title: 'Segurança — Autenticação em Dois Fatores (2FA)',
      description:
          'Configuração crítica com rótulo direto e explicação do impacto.',
      componentBuilder: (context) => TrSwitch(
        value: true,
        label: const Text('Verificação em duas etapas'),
        description: const Text(
          'Solicitar código TOTP ao entrar em novo dispositivo',
        ),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSwitch>(
      title: 'Privacidade — Perfil Público',
      description: 'Controle desligado por padrão para preservar privacidade.',
      componentBuilder: (context) => TrSwitch(
        value: false,
        label: const Text('Exibir perfil nos resultados de busca'),
        description: const Text(
          'Permite que outros membros encontrem sua conta',
        ),
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSwitch>(
      title: 'Administração — Recurso Bloqueado pelo Plano',
      description: 'Switch desabilitado indicando restrição de permissão.',
      componentBuilder: (context) => const TrSwitch(
        value: false,
        enabled: false,
        label: Text('Auditoria avançada de logs'),
        description: Text('Disponível apenas no plano Enterprise'),
      ),
    ),
  ];
}

class _SwitchPlayground extends StatefulWidget {
  const _SwitchPlayground();

  @override
  State<_SwitchPlayground> createState() => _SwitchPlaygroundState();
}

class _SwitchPlaygroundState extends State<_SwitchPlayground> {
  bool _notifications = true;
  bool _autoBackup = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TrSwitch(
          value: _notifications,
          label: const Text('Alertas de segurança'),
          description: const Text('Notificar acessos suspeitos por e-mail'),
          onChanged: (v) => setState(() => _notifications = v),
        ),
        SizedBox(height: ds.spacing.sm),
        TrSwitch(
          value: _autoBackup,
          label: const Text('Backup automático diário'),
          description: const Text('Executa às 03:00 sem interromper o uso'),
          onChanged: (v) => setState(() => _autoBackup = v),
        ),
      ],
    );
  }
}
