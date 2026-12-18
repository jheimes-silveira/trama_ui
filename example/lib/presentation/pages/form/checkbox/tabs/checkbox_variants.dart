import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrCheckbox`.
final class CheckboxVariants extends ComponentVariantsTab<TrCheckbox> {
  /// Cria uma [CheckboxVariants].
  const CheckboxVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrCheckbox>> get variants => [
    DocumentationVariant<TrCheckbox>(
      name: 'Marcado (value: true)',
      description: 'Preenchimento em colors.primary com ícone de confirmação em onPrimary.',
      example: DocumentationExample<TrCheckbox>(
        title: 'Checkbox marcado',
        description: 'Estado selecionado padrão.',
        componentBuilder: (context) => TrCheckbox(
          value: true,
          label: const Text('Notificações por e-mail'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrCheckbox>(
      name: 'Desmarcado (value: false)',
      description: 'Superfície neutra com borda outline aguardando seleção.',
      example: DocumentationExample<TrCheckbox>(
        title: 'Checkbox desmarcado',
        description: 'Estado inicial sem seleção.',
        componentBuilder: (context) => TrCheckbox(
          value: false,
          label: const Text('Lembrar este dispositivo'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrCheckbox>(
      name: 'Com erro de validação',
      description: 'Aplica errorBorderColor na caixa e propaga TrLabelState.error ao rótulo.',
      example: DocumentationExample<TrCheckbox>(
        title: 'Checkbox com erro',
        description: 'Destaca pendência obrigatória em formulários.',
        componentBuilder: (context) => TrCheckbox(
          value: false,
          label: const Text('Aceito a Política de Privacidade'),
          error: const Text('Campo obrigatório.'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrCheckbox>(
      name: 'Desabilitado (enabled: false)',
      description:
          'Bloqueia interação e aplica cores desabilitadas do TrCheckboxStyle.',
      example: DocumentationExample<TrCheckbox>(
        title: 'Checkbox desabilitado',
        description: 'Visualização somente leitura.',
        componentBuilder: (context) => const TrCheckbox(
          value: true,
          enabled: false,
          label: Text('Sincronização automática ativada'),
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Desmarcado',
      description: 'Fundo uncheckedBackgroundColor e borda borderColor.',
    ),
    StateItem(
      name: 'Marcado',
      description: 'Fundo checkedBackgroundColor e ícone em checkColor.',
    ),
    StateItem(
      name: 'Erro',
      description: 'Borda em errorBorderColor e TrLabel em TrLabelState.error.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Cores desabilitadas e interação bloqueada.',
    ),
  ];
}
