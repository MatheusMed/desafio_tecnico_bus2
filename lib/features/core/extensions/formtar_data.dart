import 'package:intl/intl.dart';

extension FormtarData on String {
  String formatIsoDate() {
    final dateTime = DateTime.parse(this).toLocal();
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }
}
