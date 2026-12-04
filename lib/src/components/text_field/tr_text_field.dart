import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/src/helps/helps.dart';
import 'package:trama_ui/src/iconography/tr_icon_button.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

class TrTextField extends StatelessWidget {
  const TrTextField({
    required this.controller,
    super.key,
    this.decoration,
    this.style,
    this.focusNode,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.keyboardType,
    this.obscureText = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.textAlign = TextAlign.start,
    this.autofocus = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.enabled,
    this.showPasswordVisibilityToggle = false,
  });

  factory TrTextField.cpf({
    required TextEditingController controller,
    Key? key,
    InputDecoration? decoration,
    TextStyle? style,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool? enabled,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      decoration: decoration,
      style: style,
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
      inputFormatters: [
        TrBrazilDocumentMasks.cpf(),
      ],
    );
  }

  factory TrTextField.phone({
    required TextEditingController controller,
    Key? key,
    InputDecoration? decoration,
    TextStyle? style,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool? enabled,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      decoration: decoration,
      style: style,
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
      inputFormatters: const [TrBrazilPhoneTextInputFormatter()],
    );
  }

  factory TrTextField.email({
    required TextEditingController controller,
    Key? key,
    InputDecoration? decoration,
    TextStyle? style,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool? enabled,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      decoration: decoration,
      style: style,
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
    );
  }

  factory TrTextField.cpfOrCnpj({
    required TextEditingController controller,
    Key? key,
    InputDecoration? decoration,
    TextStyle? style,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool? enabled,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      decoration: decoration,
      style: style,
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
      inputFormatters: const [TrBrazilCpfCnpjTextInputFormatter()],
    );
  }

  factory TrTextField.password({
    required TextEditingController controller,
    Key? key,
    InputDecoration? decoration,
    TextStyle? style,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    bool autofocus = false,
    bool readOnly = false,
    bool? enabled,
    bool obscureText = true,
  }) {
    return TrTextField(
      key: key,
      controller: controller,
      decoration: decoration,
      style: style,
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
      showPasswordVisibilityToggle: true,
    );
  }

  final TextEditingController controller;
  final InputDecoration? decoration;
  final TextStyle? style;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onEditingComplete;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool autocorrect;
  final bool enableSuggestions;
  final TextAlign textAlign;
  final bool autofocus;
  final bool readOnly;
  final int maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final bool? enabled;
  final bool showPasswordVisibilityToggle;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    if (showPasswordVisibilityToggle) {
      return _TrTextFieldPassword(
        controller: controller,
        initialObscure: obscureText,
        decoration: decoration,
        style: style,
        focusNode: focusNode,
        textInputAction: textInputAction,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        onEditingComplete: onEditingComplete,
        textAlign: textAlign,
        autofocus: autofocus,
        readOnly: readOnly,
        maxLines: maxLines,
        maxLength: maxLength,
        enabled: enabled,
      );
    }

    return TextField(
      controller: controller,
      decoration: decoration,
      style:
          style ??
          theme.typography.bodyLarge.copyWith(color: theme.colors.onSurface),
      focusNode: focusNode,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      keyboardType: keyboardType,
      obscureText: obscureText,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      textAlign: textAlign,
      autofocus: autofocus,
      readOnly: readOnly,
      maxLines: maxLines,
      maxLength: maxLength,
      inputFormatters: inputFormatters,
      enabled: enabled,
    );
  }
}

class _TrTextFieldPassword extends StatefulWidget {
  const _TrTextFieldPassword({
    required this.controller,
    required this.initialObscure,
    this.decoration,
    this.style,
    this.focusNode,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.textAlign = TextAlign.start,
    this.autofocus = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.enabled,
  });

  final TextEditingController controller;
  final bool initialObscure;
  final InputDecoration? decoration;
  final TextStyle? style;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onEditingComplete;
  final TextAlign textAlign;
  final bool autofocus;
  final bool readOnly;
  final int maxLines;
  final int? maxLength;
  final bool? enabled;

  @override
  State<_TrTextFieldPassword> createState() => _TrTextFieldPasswordState();
}

class _TrTextFieldPasswordState extends State<_TrTextFieldPassword> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.initialObscure;
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final mergedDecoration = _mergeDecorationWithPasswordSuffix(
      widget.decoration,
      TrIconButton(
        onPressed: () => setState(() => _obscure = !_obscure),
        icon: _obscure ? TrIcons.visibility : TrIcons.visibilityOff,
        tooltip: _obscure ? 'Mostrar senha' : 'Ocultar senha',
        color: theme.colors.onSurfaceVariant,
        size: 20,
        visualDensity: VisualDensity.compact,
        style: IconButton.styleFrom(
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: EdgeInsetsDirectional.only(start: theme.spacing.xxs),
          minimumSize: Size.zero,
        ),
      ),
    );

    return TextField(
      controller: widget.controller,
      decoration: mergedDecoration,
      style:
          widget.style ??
          theme.typography.bodyLarge.copyWith(color: theme.colors.onSurface),
      focusNode: widget.focusNode,
      textInputAction: widget.textInputAction,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      onEditingComplete: widget.onEditingComplete,
      keyboardType: TextInputType.visiblePassword,
      obscureText: _obscure,
      autocorrect: false,
      enableSuggestions: false,
      textAlign: widget.textAlign,
      autofocus: widget.autofocus,
      readOnly: widget.readOnly,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      enabled: widget.enabled,
    );
  }
}

const BoxConstraints _kPasswordSuffixIconConstraints = BoxConstraints(
  minWidth: 40,
  maxWidth: 44,
  minHeight: 24,
  maxHeight: 28,
);

InputDecoration? _mergeDecorationWithPasswordSuffix(
  InputDecoration? decoration,
  Widget suffix,
) {
  final existing = decoration?.suffixIcon;
  final combined = existing == null
      ? suffix
      : Row(
          mainAxisSize: MainAxisSize.min,
          children: [existing, suffix],
        );

  if (decoration == null) {
    return InputDecoration(
      isDense: true,
      suffixIcon: combined,
      suffixIconConstraints: _kPasswordSuffixIconConstraints,
    );
  }

  return decoration.copyWith(
    suffixIcon: combined,
    suffixIconConstraints: _kPasswordSuffixIconConstraints,
  );
}
