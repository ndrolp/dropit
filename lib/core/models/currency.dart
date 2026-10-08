import 'package:intl/intl.dart';

const currencyCodes = ['EUR', 'USD', 'GBP', 'BRL', 'MXN', 'ARS', 'CLP', 'COP'];

String formatCurrency({
  required double amount,
  required String currencyCode,
  required String locale,
}) => NumberFormat.currency(locale: locale, name: currencyCode).format(amount);
