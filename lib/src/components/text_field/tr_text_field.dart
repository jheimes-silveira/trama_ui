import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/src/components/label/tr_label.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field_style.dart';
import 'package:trama_ui/src/helps/helps.dart';
import 'package:trama_ui/src/iconography/tr_icon_button.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Builder para widgets personalizados de prefixo ou sufixo dentro de [TrTextField].
typedef TrTextFieldAffixBuilder =
    Widget Function(BuildContext context, TrTextFieldStyle style);

/// Um campo de entrada de texto tematizado que integra [TrLabel], botão de
/// limpeza opcional, builders de prefixo/sufixo, bloqueio estrito de
/// `readOnly`/`enabled` e factories de domínio brasileiro (`cpf`, `phone`,
/// `email`, `cpfOrCnpj`, `password`).
class TrTextField extends StatefulWidget {
  /// Cria um [TrTextField].
  const TrTextField({
    this.controller,
    this.initialValue,
    this.label,
    this.description,
    this.error,
    this.hint,
    this.decoration,
    this.style,
    this.textStyle,
    this.focusNode,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.onTap,
    this.keyboardType,
    this.obscureText = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.textAlign = TextAlign.start,
    this.autofocus = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.inputFormatters,
    this.enabled = true,
    this.clearable = false,
    this.showPasswordVisibilityToggle = false,
    this.prefixBuilder,
    this.suffixBuilder,
    this.semanticsLabel,
    super.key,
  }) : assert(
         controller == null || initialValue == null,
         'Cannot provide both a controller and an initialValue to TrTextField.',
       );

  /// Cria um campo de texto com máscara de CPF brasileiro (`000.000.000-00`).
  factory TrTextField.cpf({
    TextEditingController? controller,
    String? initialValue,
    Widget? label,
    Widget? description,
    Widget? error,
    String? hint,
    InputDecoration? decoration,
    TrTextFieldStyle? style,
    TextStyle? textStyle,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool enabled = true,
    bool clearable = false,
    TrTextFieldAffixBuilder? prefixBuilder,
    TrTextFieldAffixBuilder? suffixBuilder,
    Key? key,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      description: description,
      error: error,
      hint: hint ?? '000.000.000-00',
      decoration: decoration,
      style: style,
      textStyle: textStyle,
      focusNode: focusNode,
      textInputAction: textInputAction ?? TextInputAction.next,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      keyboardType: TextInputType.number,
      autocorrect: false,
      enableSuggestions: false,
      autofocus: autofocus,
      readOnly: readOnly,
      enabled: enabled,
      clearable: clearable,
      prefixBuilder: prefixBuilder,
      suffixBuilder: suffixBuilder,
      inputFormatters: <TextInputFormatter>[
        TrBrazilDocumentMasks.cpf(),
      ],
    );
  }

  /// Cria um campo de texto com máscara de telefone brasileiro (`(00) 00000-0000`).
  factory TrTextField.phone({
    TextEditingController? controller,
    String? initialValue,
    Widget? label,
    Widget? description,
    Widget? error,
    String? hint,
    InputDecoration? decoration,
    TrTextFieldStyle? style,
    TextStyle? textStyle,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool enabled = true,
    bool clearable = false,
    TrTextFieldAffixBuilder? prefixBuilder,
    TrTextFieldAffixBuilder? suffixBuilder,
    Key? key,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      description: description,
      error: error,
      hint: hint ?? '(00) 00000-0000',
      decoration: decoration,
      style: style,
      textStyle: textStyle,
      focusNode: focusNode,
      textInputAction: textInputAction ?? TextInputAction.next,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      keyboardType: TextInputType.phone,
      autocorrect: false,
      enableSuggestions: false,
      autofocus: autofocus,
      readOnly: readOnly,
      enabled: enabled,
      clearable: clearable,
      prefixBuilder: prefixBuilder,
      suffixBuilder: suffixBuilder,
      inputFormatters: const <TextInputFormatter>[
        TrBrazilPhoneTextInputFormatter(),
      ],
    );
  }

  /// Cria um campo de texto para e-mail com `TextInputType.emailAddress`.
  factory TrTextField.email({
    TextEditingController? controller,
    String? initialValue,
    Widget? label,
    Widget? description,
    Widget? error,
    String? hint,
    InputDecoration? decoration,
    TrTextFieldStyle? style,
    TextStyle? textStyle,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool enabled = true,
    bool clearable = false,
    TrTextFieldAffixBuilder? prefixBuilder,
    TrTextFieldAffixBuilder? suffixBuilder,
    Key? key,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      description: description,
      error: error,
      hint: hint,
      decoration: decoration,
      style: style,
      textStyle: textStyle,
      focusNode: focusNode,
      textInputAction: textInputAction ?? TextInputAction.next,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      keyboardType: TextInputType.emailAddress,
      autocorrect: false,
      enableSuggestions: false,
      autofocus: autofocus,
      readOnly: readOnly,
      enabled: enabled,
      clearable: clearable,
      prefixBuilder: prefixBuilder,
      suffixBuilder: suffixBuilder,
    );
  }

  /// Cria um campo de texto com máscara dinâmica para CPF ou CNPJ brasileiro.
  factory TrTextField.cpfOrCnpj({
    TextEditingController? controller,
    String? initialValue,
    Widget? label,
    Widget? description,
    Widget? error,
    String? hint,
    InputDecoration? decoration,
    TrTextFieldStyle? style,
    TextStyle? textStyle,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool enabled = true,
    bool clearable = false,
    TrTextFieldAffixBuilder? prefixBuilder,
    TrTextFieldAffixBuilder? suffixBuilder,
    Key? key,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      description: description,
      error: error,
      hint: hint ?? 'CPF ou CNPJ',
      decoration: decoration,
      style: style,
      textStyle: textStyle,
      focusNode: focusNode,
      textInputAction: textInputAction ?? TextInputAction.next,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      keyboardType: TextInputType.number,
      autocorrect: false,
      enableSuggestions: false,
      autofocus: autofocus,
      readOnly: readOnly,
      enabled: enabled,
      clearable: clearable,
      prefixBuilder: prefixBuilder,
      suffixBuilder: suffixBuilder,
      inputFormatters: const <TextInputFormatter>[
        TrBrazilCpfCnpjTextInputFormatter(),
      ],
    );
  }

  /// Cria um campo de texto para senha com alternância de visibilidade.
  factory TrTextField.password({
    TextEditingController? controller,
    String? initialValue,
    Widget? label,
    Widget? description,
    Widget? error,
    String? hint,
    InputDecoration? decoration,
    TrTextFieldStyle? style,
    TextStyle? textStyle,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool enabled = true,
    bool obscureText = true,
    bool clearable = false,
    TrTextFieldAffixBuilder? prefixBuilder,
    TrTextFieldAffixBuilder? suffixBuilder,
    Key? key,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      description: description,
      error: error,
      hint: hint,
      decoration: decoration,
      style: style,
      textStyle: textStyle,
      focusNode: focusNode,
      textInputAction: textInputAction ?? TextInputAction.done,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      keyboardType: TextInputType.visiblePassword,
      obscureText: obscureText,
      autocorrect: false,
      enableSuggestions: false,
      autofocus: autofocus,
      readOnly: readOnly,
      enabled: enabled,
      clearable: clearable,
      showPasswordVisibilityToggle: true,
      prefixBuilder: prefixBuilder,
      suffixBuilder: suffixBuilder,
    );
  }

  /// Controlador externo opcional. Se omitido, um controlador interno é usado.
  final TextEditingController? controller;

  /// Texto inicial opcional quando [controller] é omitido.
  final String? initialValue;

  /// Rótulo opcional renderizado acima do campo via [TrLabel].
  final Widget? label;

  /// Descrição auxiliar opcional renderizada abaixo do campo via [TrLabel].
  final Widget? description;

  /// Widget de erro de validação opcional renderizado abaixo do campo via [TrLabel].
  final Widget? error;

  /// Texto de placeholder opcional exibido quando o campo está vazio.
  final String? hint;

  /// Sobrescrita opcional de [InputDecoration] bruto para personalização avançada.
  final InputDecoration? decoration;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrTextFieldStyle.inherit].
  final TrTextFieldStyle? style;

  /// Sobrescrita direta opcional do estilo de texto para o texto editável.
  final TextStyle? textStyle;

  /// Nó de foco opcional.
  final FocusNode? focusNode;

  /// Botão de ação do teclado virtual.
  final TextInputAction? textInputAction;

  /// Chamado quando o texto muda enquanto estiver editável.
  final ValueChanged<String>? onChanged;

  /// Chamado quando o usuário envia o texto.
  final ValueChanged<String>? onSubmitted;

  /// Chamado quando a edição é concluída.
  final VoidCallback? onEditingComplete;

  /// Chamado quando o campo de texto é tocado.
  final VoidCallback? onTap;

  /// Tipo de teclado para entrada de texto.
  final TextInputType? keyboardType;

  /// Se o texto é ocultado (por exemplo, senhas).
  final bool obscureText;

  /// Se a autocorreção está habilitada.
  final bool autocorrect;

  /// Se as sugestões de entrada estão habilitadas.
  final bool enableSuggestions;

  /// Alinhamento horizontal do texto.
  final TextAlign textAlign;

  /// Se este campo solicita foco imediatamente.
  final bool autofocus;

  /// Se a edição de texto é estritamente bloqueada mantendo o estado focável.
  final bool readOnly;

  /// Número máximo de linhas.
  final int maxLines;

  /// Número mínimo de linhas.
  final int? minLines;

  /// Limite opcional de caracteres.
  final int? maxLength;

  /// Formatadores de entrada opcionais.
  final List<TextInputFormatter>? inputFormatters;

  /// Se este campo é interativo.
  final bool enabled;

  /// Se um botão de limpeza é exibido quando não vazio e editável.
  final bool clearable;

  /// Se um ícone de alternância de visibilidade de senha é exibido.
  final bool showPasswordVisibilityToggle;

  /// Builder opcional para um widget inicial dentro da entrada.
  final TrTextFieldAffixBuilder? prefixBuilder;

  /// Builder opcional para um widget final dentro da entrada.
  final TrTextFieldAffixBuilder? suffixBuilder;

  /// Rótulo semântico opcional.
  final String? semanticsLabel;

  @override
  State<TrTextField> createState() => _TrTextFieldState();
}

class _TrTextFieldState extends State<TrTextField> {
  TextEditingController? _internalController;
  late bool _obscure;

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;

  bool get _isLocked => widget.readOnly || !widget.enabled;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
    if (widget.controller == null) {
      _internalController = TextEditingController(
        text: widget.initialValue ?? '',
      );
    }
    _effectiveController.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(covariant TrTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.obscureText != oldWidget.obscureText &&
        !widget.showPasswordVisibilityToggle) {
      _obscure = widget.obscureText;
    }
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onTextChanged);

      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TextEditingController(
          text: widget.initialValue ?? '',
        );
      }
      _effectiveController.addListener(_onTextChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onTextChanged);
    _internalController?.dispose();
    _internalController = null;
    super.dispose();
  }

  void _onTextChanged() {
    if (mounted && widget.clearable) {
      setState(() {});
    }
  }

  void _handleChanged(String value) {
    if (_isLocked) {
      return;
    }
    widget.onChanged?.call(value);
  }

  void _handleClear() {
    if (_isLocked) {
      return;
    }
    _effectiveController.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final l10n = TrLocalizations.of(context);
    final effectiveStyle = widget.style ?? TrTextFieldStyle.inherit(theme);
    final hasError = widget.error != null;

    final OutlineInputBorder restingBorder = OutlineInputBorder(
      borderRadius: effectiveStyle.borderRadius,
      borderSide: effectiveStyle.borderWidth > 0
          ? BorderSide(
              color: hasError
                  ? effectiveStyle.errorBorderColor
                  : effectiveStyle.borderColor,
              width: effectiveStyle.borderWidth,
            )
          : BorderSide.none,
    );
    final OutlineInputBorder focusedBorder = OutlineInputBorder(
      borderRadius: effectiveStyle.borderRadius,
      borderSide: BorderSide(
        color: hasError
            ? effectiveStyle.errorBorderColor
            : effectiveStyle.focusedBorderColor,
        width: effectiveStyle.focusedBorderWidth,
      ),
    );
    final OutlineInputBorder disabledBorder = OutlineInputBorder(
      borderRadius: effectiveStyle.borderRadius,
      borderSide: effectiveStyle.borderWidth > 0
          ? BorderSide(
              color: effectiveStyle.disabledBorderColor,
              width: effectiveStyle.borderWidth,
            )
          : BorderSide.none,
    );

    final suffixChildren = <Widget>[];
    if (widget.clearable &&
        !_isLocked &&
        _effectiveController.text.isNotEmpty) {
      suffixChildren.add(
        TrIconButton(
          onPressed: _handleClear,
          icon: TrIcons.close,
          tooltip: l10n.clearLabel,
          color: effectiveStyle.iconColor,
          size: 18,
          visualDensity: VisualDensity.compact,
          style: IconButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            minimumSize: const Size(28, 28),
            padding: EdgeInsets.zero,
          ),
        ),
      );
    }
    if (widget.showPasswordVisibilityToggle) {
      suffixChildren.add(
        TrIconButton(
          onPressed: widget.enabled
              ? () => setState(() => _obscure = !_obscure)
              : null,
          icon: _obscure ? TrIcons.visibility : TrIcons.visibilityOff,
          tooltip: _obscure ? 'Mostrar senha' : 'Ocultar senha',
          color: widget.enabled
              ? effectiveStyle.iconColor
              : effectiveStyle.disabledIconColor,
          size: 20,
          visualDensity: VisualDensity.compact,
          style: IconButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            minimumSize: const Size(32, 32),
            padding: EdgeInsets.zero,
          ),
        ),
      );
    }
    if (widget.suffixBuilder != null) {
      suffixChildren.add(widget.suffixBuilder!(context, effectiveStyle));
    }

    final Widget? builtSuffix = switch (suffixChildren.length) {
      0 => null,
      1 => suffixChildren.first,
      _ => Row(mainAxisSize: MainAxisSize.min, children: suffixChildren),
    };

    final Widget? builtPrefix = widget.prefixBuilder?.call(
      context,
      effectiveStyle,
    );

    final baseDecoration = InputDecoration(
      isDense: true,
      filled: true,
      fillColor: widget.enabled
          ? effectiveStyle.fillColor
          : effectiveStyle.disabledFillColor,
      hintText: widget.hint,
      hintStyle: effectiveStyle.hintTextStyle,
      contentPadding: effectiveStyle.contentPadding,
      border: restingBorder,
      enabledBorder: restingBorder,
      focusedBorder: focusedBorder,
      disabledBorder: disabledBorder,
      errorBorder: restingBorder,
      focusedErrorBorder: focusedBorder,
      prefixIcon: builtPrefix,
      suffixIcon: builtSuffix,
      suffixIconConstraints: builtSuffix != null
          ? const BoxConstraints(minWidth: 36, minHeight: 32)
          : null,
    );

    final InputDecoration effectiveDecoration = widget.decoration == null
        ? baseDecoration
        : widget.decoration!.copyWith(
            prefixIcon: widget.decoration!.prefixIcon ?? builtPrefix,
            suffixIcon: _combineSuffix(
              widget.decoration!.suffixIcon,
              builtSuffix,
            ),
          );

    final List<TextInputFormatter>? effectiveFormatters = _isLocked
        ? const <TextInputFormatter>[_LockedTextInputFormatter()]
        : widget.inputFormatters;

    Widget field = TextField(
      controller: _effectiveController,
      decoration: effectiveDecoration,
      style:
          widget.textStyle ??
          (widget.enabled
              ? effectiveStyle.textStyle
              : effectiveStyle.disabledTextStyle),
      cursorColor: effectiveStyle.cursorColor,
      focusNode: widget.focusNode,
      textInputAction: widget.textInputAction,
      onChanged: _handleChanged,
      onSubmitted: _isLocked ? null : widget.onSubmitted,
      onEditingComplete: _isLocked ? null : widget.onEditingComplete,
      onTap: widget.enabled ? widget.onTap : null,
      keyboardType: widget.keyboardType,
      obscureText: widget.showPasswordVisibilityToggle
          ? _obscure
          : widget.obscureText,
      autocorrect: widget.autocorrect,
      enableSuggestions: widget.enableSuggestions,
      textAlign: widget.textAlign,
      autofocus: widget.autofocus,
      readOnly: widget.readOnly,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      maxLength: widget.maxLength,
      inputFormatters: effectiveFormatters,
      enabled: widget.enabled,
    );

    if (widget.semanticsLabel != null) {
      field = Semantics(
        label: widget.semanticsLabel,
        textField: true,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        child: field,
      );
    }

    if (widget.label == null &&
        widget.description == null &&
        widget.error == null) {
      return field;
    }

    final TrLabelState labelState = !widget.enabled
        ? TrLabelState.disabled
        : (hasError ? TrLabelState.error : TrLabelState.normal);

    return TrLabel(
      axis: TrLabelAxis.vertical,
      state: labelState,
      label: widget.label,
      description: widget.description,
      error: widget.error,
      style: effectiveStyle.labelStyle,
      expands: true,
      child: field,
    );
  }
}

Widget? _combineSuffix(Widget? existing, Widget? added) {
  if (existing == null) return added;
  if (added == null) return existing;
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[existing, added],
  );
}

class _LockedTextInputFormatter extends TextInputFormatter {
  const _LockedTextInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return oldValue;
  }
}
