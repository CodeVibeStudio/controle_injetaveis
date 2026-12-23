import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

/// Formatação dependente do idioma ativo. Os dados persistidos permanecem em
/// formato ISO/numérico; aqui só mudamos a exibição.
class CycleFormat {
  const CycleFormat._();

  static String get _language => LocaleSettings.currentLocale.languageCode;

  /// dd/MM/yyyy em PT/ES e MM/dd/yyyy em EN.
  static String date(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    final yyyy = d.year.toString().padLeft(4, '0');
    return _language == 'en' ? '$mm/$dd/$yyyy' : '$dd/$mm/$yyyy';
  }

  /// Número com separador decimal do idioma e sem zeros à direita.
  static String number(num value, {int decimals = 2}) {
    var text = value.toStringAsFixed(decimals);
    if (text.contains('.')) {
      text = text.replaceFirst(RegExp(r'0+$'), '');
      text = text.replaceFirst(RegExp(r'\.$'), '');
    }
    return _language == 'en' ? text : text.replaceAll('.', ',');
  }

  /// Aceita vírgula ou ponto como separador decimal.
  static double? parseDecimal(String raw) {
    return double.tryParse(raw.trim().replaceAll(',', '.'));
  }

  static Color hex(String value) {
    final cleaned = value.replaceFirst('#', '');
    return Color(int.parse(cleaned, radix: 16) | 0xFF000000);
  }
}
