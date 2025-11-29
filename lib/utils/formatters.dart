import 'package:intl/intl.dart';

final NumberFormat _currencyFormatter =
NumberFormat.currency(locale: 'vi_VN', symbol: 'đ', decimalDigits: 0);

String formatCurrency(num value) {
  return _currencyFormatter.format(value);
}

String formatDate(DateTime dt) {
  return DateFormat('dd/MM/yyyy').format(dt);
}

String formatDateTime(DateTime dt) {
  return DateFormat('dd/MM/yyyy HH:mm').format(dt);
}
