import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

Widget punchTile(BuildContext context, DateTime ts, String kind, {double? lat, double? lng}) {
  final time = DateFormat('HH:mm:ss').format(ts);
  return ListTile(
    leading: Icon(kind == 'in' ? Icons.login : Icons.logout),
    title: Text('$time  —  ${kind == 'in' ? 'Entrata' : 'Uscita'}'),
    subtitle: (lat != null && lng != null) ? Text('Pos: ${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}') : null,
  );
}
