import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrToast`.
final class ToastVariants extends ComponentVariantsTab<TrToast> {
  /// Cria uma [ToastVariants].
  const ToastVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrToast>> get variants => [
    DocumentationVariant<TrToast>(
      name: 'Padrão (TrToastVariant.default_)',
      description: 'Superfície neutra para informações gerais.',
      example: DocumentationExample<TrToast>(
        title: 'Toast neutro',
        description: 'Usa colors.surface e ícone informativo.',
        componentBuilder: (context) => const TrToast(
          title: Text('Link copiado'),
          description: Text(
            'O endereço foi copiado para a área de transferência.',
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrToast>(
      name: 'Sucesso (TrToast.success)',
      description: 'Confirmação positiva com tokens successContainer/success.',
      example: DocumentationExample<TrToast>(
        title: 'Toast de sucesso',
        description: 'Confirma conclusão de operação.',
        componentBuilder: (context) => const TrToast.success(
          title: Text('Fatura paga'),
          description: Text('Comprovante enviado por e-mail.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrToast>(
      name: 'Aviso (TrToast.warning)',
      description: 'Alerta preventivo com tokens warningContainer/warning.',
      example: DocumentationExample<TrToast>(
        title: 'Toast de aviso',
        description: 'Chama atenção sem bloquear o fluxo.',
        componentBuilder: (context) => const TrToast.warning(
          title: Text('Conexão instável'),
          description: Text('Tentando reconectar automaticamente.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrToast>(
      name: 'Destrutivo / Erro (TrToast.destructive)',
      description: 'Feedback de erro com tokens errorContainer/error.',
      example: DocumentationExample<TrToast>(
        title: 'Toast de erro',
        description: 'Informa falha na operação.',
        componentBuilder: (context) => const TrToast.destructive(
          title: Text('Permissão negada'),
          description: Text('Solicite acesso ao administrador do workspace.'),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
  ];
}
