import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTopSnackbar` (equivalentes em `TrToast`).
final class TopSnackbarVariants extends ComponentVariantsTab<TrToast> {
  /// Cria uma [TopSnackbarVariants].
  const TopSnackbarVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrToast>> get variants => [
    DocumentationVariant<TrToast>(
      name: 'Sucesso (showSuccess → TrToast.success)',
      description: 'Equivalente moderno para confirmações positivas.',
      example: DocumentationExample<TrToast>(
        title: 'Confirmação de sucesso',
        description: 'Substitui TrTopSnackbar.showSuccess.',
        componentBuilder: (_) => const TrToast.success(
          title: Text('Nota fiscal emitida'),
          description: Text('DANFE disponível para download.'),
        ),
      ),
    ),
    DocumentationVariant<TrToast>(
      name: 'Informativo (showInfo → TrToast)',
      description: 'Equivalente moderno para mensagens informativas neutras.',
      example: DocumentationExample<TrToast>(
        title: 'Mensagem informativa',
        description: 'Substitui TrTopSnackbar.showInfo.',
        componentBuilder: (_) => const TrToast(
          title: Text('Relatório em processamento'),
          description: Text('Avisaremos quando o PDF estiver pronto.'),
        ),
      ),
    ),
    DocumentationVariant<TrToast>(
      name: 'Erro (showError → TrToast.destructive)',
      description: 'Equivalente moderno para falhas e erros de operação.',
      example: DocumentationExample<TrToast>(
        title: 'Notificação de erro',
        description: 'Substitui TrTopSnackbar.showError.',
        componentBuilder: (_) => const TrToast.destructive(
          title: Text('Falha ao conectar'),
          description: Text('Verifique sua internet e tente novamente.'),
        ),
      ),
    ),
  ];
}
