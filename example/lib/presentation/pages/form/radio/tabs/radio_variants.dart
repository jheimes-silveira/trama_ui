import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrRadio`.
final class RadioVariants extends ComponentVariantsTab<TrRadio<String>> {
  /// Cria uma [RadioVariants].
  const RadioVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrRadio<String>>> get variants => [
    DocumentationVariant<TrRadio<String>>(
      name: 'Selecionado com Rótulo',
      description:
          'Estado ativo padrão com anel e ponto interno na cor primary.',
      example: DocumentationExample<TrRadio<String>>(
        title: 'Selecionado',
        description: 'value == groupValue.',
        componentBuilder: (context) => TrRadio<String>(
          value: 'email',
          groupValue: 'email',
          label: const Text('Notificar por e-mail'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrRadio<String>>(
      name: 'Não Selecionado com Descrição',
      description: 'Opção disponível acompanhada de texto auxiliar.',
      example: DocumentationExample<TrRadio<String>>(
        title: 'Não selecionado',
        description: 'value != groupValue.',
        componentBuilder: (context) => TrRadio<String>(
          value: 'sms',
          groupValue: 'email',
          label: const Text('Notificar por SMS'),
          description: const Text('Sujeito a tarifas da operadora'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrRadio<String>>(
      name: 'Com Erro de Validação',
      description: 'Borda em errorBorderColor e mensagem de erro abaixo.',
      example: DocumentationExample<TrRadio<String>>(
        title: 'Erro de validação',
        description: 'Exibe feedback imediato quando error é fornecido.',
        componentBuilder: (context) => TrRadio<String>(
          value: 'agree',
          groupValue: null,
          label: const Text('Pessoa Física (CPF)'),
          error: const Text('Selecione o tipo de cadastro'),
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrRadio<String>>(
      name: 'Desabilitado',
      description: 'Bloqueia interação e aplica tokens de cor desabilitados.',
      example: DocumentationExample<TrRadio<String>>(
        title: 'Desabilitado selecionado',
        description: 'enabled: false.',
        componentBuilder: (context) => const TrRadio<String>(
          value: 'legacy',
          groupValue: 'legacy',
          enabled: false,
          label: Text('Plano legado (indisponível)'),
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Selecionado',
      description: 'Exibe borda em selectedBorderColor e ponto central animado em dotColor.',
    ),
    StateItem(
      name: 'Não selecionado',
      description: 'Exibe apenas o anel externo em unselectedBorderColor sem ponto interno.',
    ),
    StateItem(
      name: 'Erro',
      description: 'Quando error != null e enabled == true, aplica errorBorderColor e TrLabelState.error.',
    ),
    StateItem(
      name: 'Desabilitado',
      description: 'Ignora onChanged e renderiza disabledBackgroundColor, disabledBorderColor e disabledDotColor.',
    ),
  ];
}
