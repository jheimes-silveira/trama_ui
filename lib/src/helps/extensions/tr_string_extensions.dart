/// Extensões utilitárias de [String] para limpeza e formatação de documentos e telefones.
extension TrStringFormattingExtensions on String {
  /// Retorna apenas os dígitos numéricos da string.
  String get onlyDigits => replaceAll(RegExp('[^0-9]'), '');

  /// Formata a string como telefone brasileiro (`(##) ####-####` ou `(##) #####-####`).
  String get formattedBrazilPhone {
    final digits = onlyDigits;
    final limited = digits.length > 11 ? digits.substring(0, 11) : digits;
    final buffer = StringBuffer();

    for (var i = 0; i < limited.length; i++) {
      if (i == 0) buffer.write('(');
      if (i == 2) buffer.write(') ');
      if (limited.length <= 10 && i == 6) buffer.write('-');
      if (limited.length == 11 && i == 7) buffer.write('-');
      buffer.write(limited[i]);
    }

    return buffer.toString();
  }

  /// Formata a string como CPF (`###.###.###-##`).
  String get formattedCpf {
    final digits = onlyDigits;
    final limited = digits.length > 11 ? digits.substring(0, 11) : digits;
    final buffer = StringBuffer();

    for (var i = 0; i < limited.length; i++) {
      if (i == 3 || i == 6) buffer.write('.');
      if (i == 9) buffer.write('-');
      buffer.write(limited[i]);
    }

    return buffer.toString();
  }

  /// Formata a string como CNPJ (`##.###.###/####-##`).
  String get formattedCnpj {
    final digits = onlyDigits;
    final limited = digits.length > 14 ? digits.substring(0, 14) : digits;
    final buffer = StringBuffer();

    for (var i = 0; i < limited.length; i++) {
      if (i == 2 || i == 5) buffer.write('.');
      if (i == 8) buffer.write('/');
      if (i == 12) buffer.write('-');
      buffer.write(limited[i]);
    }

    return buffer.toString();
  }

  /// Formata dinamicamente como CPF (até 11 dígitos) ou CNPJ (12 a 14 dígitos).
  String get formattedCpfOrCnpj {
    final digits = onlyDigits;
    return digits.length <= 11 ? formattedCpf : formattedCnpj;
  }
}
