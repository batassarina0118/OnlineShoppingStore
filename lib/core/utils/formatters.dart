import 'package:intl/intl.dart';

String formatNpr(double value) => 'Rs. ${NumberFormat('#,##0').format(value)}';

String formatDate(DateTime d) => DateFormat('d MMM yyyy').format(d);
