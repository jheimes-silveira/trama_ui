import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Um wrapper [FormField] em torno de [TrTextField] integrando `validator`,
/// `onSaved`, `autovalidateMode` e estilização de erro via `TrColors.error`.
class TrTextFormField extends FormField<String> {
  /// Cria um [TrTextFormField].
  TrTextFormField({
    this.controller,
    String? initialValue,
    Widget? label,
    Widget? description,
    String? hint,
    TrTextFieldStyle? style,
    TextStyle? textStyle,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    TextInputType? keyboardType,
    bool obscureText = false,
    bool autocorrect = true,
    bool enableSuggestions = true,
    TextAlign textAlign = TextAlign.start,
    bool autofocus = false,
    bool readOnly = false,
    int maxLines = 1,
    int? minLines,
    int? maxLength,
    List<TextInputFormatter>? inputFormatters,
    bool clearable = false,
    bool showPasswordVisibilityToggle = false,
    TrTextFieldAffixBuilder? prefixBuilder,
    TrTextFieldAffixBuilder? suffixBuilder,
    String? semanticsLabel,
    super.onSaved,
    super.validator,
    super.autovalidateMode,
    super.enabled = true,
    super.restorationId,
    super.key,
  }) : assert(
         controller == null || initialValue == null,
         'Cannot provide both a controller and an initialValue to TrTextFormField.',
       ),
       super(
         initialValue: controller?.text ?? initialValue ?? '',
         builder: (FormFieldState<String> field) {
           final state = field as _TrTextFormFieldState;
           final theme = TrTheme.of(field.context);
           final errorWidget = field.errorText == null
               ? null
               : Text(
                   field.errorText!,
                   style: theme.typography.bodySmall.copyWith(
                     color: theme.colors.error,
                   ),
                 );

           return TrTextField(
             controller: state._effectiveController,
             label: label,
             description: description,
             error: errorWidget,
             hint: hint,
             style: style,
             textStyle: textStyle,
             focusNode: focusNode,
             textInputAction: textInputAction,
             onChanged: (value) {
               field.didChange(value);
               onChanged?.call(value);
             },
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
             minLines: minLines,
             maxLength: maxLength,
             inputFormatters: inputFormatters,
             enabled: enabled,
             clearable: clearable,
             showPasswordVisibilityToggle: showPasswordVisibilityToggle,
             prefixBuilder: prefixBuilder,
             suffixBuilder: suffixBuilder,
             semanticsLabel: semanticsLabel,
           );
         },
       );

  /// Controlador externo opcional de edição de texto.
  final TextEditingController? controller;

  @override
  FormFieldState<String> createState() => _TrTextFormFieldState();
}

class _TrTextFormFieldState extends FormFieldState<String> {
  TextEditingController? _internalController;

  TrTextFormField get _widget => super.widget as TrTextFormField;

  TextEditingController get _effectiveController =>
      _widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (_widget.controller == null) {
      _internalController = TextEditingController(text: value ?? '');
    } else {
      _widget.controller!.addListener(_handleControllerChanged);
    }
  }

  @override
  void didUpdateWidget(covariant TrTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_widget.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_handleControllerChanged);
      if (_widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
        _widget.controller!.addListener(_handleControllerChanged);
        setValue(_widget.controller!.text);
      } else {
        _internalController = TextEditingController(text: value ?? '');
      }
    }
  }

  @override
  void dispose() {
    _widget.controller?.removeListener(_handleControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    super.dispose();
  }

  @override
  void reset() {
    super.reset();
    _effectiveController.text = value ?? '';
  }

  void _handleControllerChanged() {
    if (_effectiveController.text != value) {
      didChange(_effectiveController.text);
    }
  }
}
