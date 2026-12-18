import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrAlert`.
final class AlertVariants extends ComponentVariantsTab<TrAlert> {
  /// Cria uma [AlertVariants].
  const AlertVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrAlert>> get variants => [
    DocumentationVariant<TrAlert>(
      name: 'Default (TrAlertVariant.default_)',
      description:
          'Alerta informativo neutro com superfície surface, borda outline e '
          'ícone TrIcons.info.',
      example: DocumentationExample<TrAlert>(
        title: 'Informativo padrão',
        description: 'Usado para avisos contextuais sem urgência.',
        componentBuilder: (_) => const TrAlert(
          title: Text('Política de privacidade atualizada'),
          subtitle: Text(
            'Consulte o resumo das alterações antes do próximo ciclo.',
          ),
        ),
      ),
    ),
    DocumentationVariant<TrAlert>(
      name: 'Success (TrAlert.success)',
      description:
          'Alerta positivo com tokens successContainer / success e ícone '
          'TrIcons.checkCircle.',
      example: DocumentationExample<TrAlert>(
        title: 'Confirmação de sucesso',
        description: 'Indica conclusão bem-sucedida de uma operação.',
        componentBuilder: (_) => const TrAlert.success(
          title: Text('Conciliação concluída'),
          subtitle: Text('Todos os 42 títulos foram baixados corretamente.'),
        ),
      ),
    ),
    DocumentationVariant<TrAlert>(
      name: 'Warning (TrAlert.warning)',
      description:
          'Alerta de cautela com tokens warningContainer / warning e ícone '
          'TrIcons.warning.',
      example: DocumentationExample<TrAlert>(
        title: 'Aviso de atenção',
        description: 'Sinaliza risco ou ação preventiva necessária.',
        componentBuilder: (_) => const TrAlert.warning(
          title: Text('Limite do plano próximo'),
          subtitle: Text('Você utilizou 90% da cota mensal de envios.'),
        ),
      ),
    ),
    DocumentationVariant<TrAlert>(
      name: 'Destructive (TrAlert.destructive)',
      description:
          'Alerta crítico com tokens errorContainer / error e ícone '
          'TrIcons.error.',
      example: DocumentationExample<TrAlert>(
        title: 'Erro crítico',
        description: 'Comunica falhas bloqueantes ou erros de validação.',
        componentBuilder: (_) => const TrAlert.destructive(
          title: Text('Erro ao salvar alterações'),
          subtitle: Text(
            'O servidor retornou código 503. Tente novamente em alguns segundos.',
          ),
        ),
      ),
    ),
  ];
}
