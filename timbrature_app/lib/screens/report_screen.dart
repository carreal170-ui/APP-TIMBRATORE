import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/timbrature_provider.dart';
import 'package:intl/intl.dart';
import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({Key? key}) : super(key: key);
  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  DateTime selected = DateTime.now();

  Future<void> _exportMonth(BuildContext context) async {
    final provider = Provider.of<TimbratureProvider>(context, listen: false);
    final year = selected.year;
    final month = selected.month;

    final punches = await provider.punchesForMonth(year, month);
    final transfers = await provider.transfersForMonth(year, month);

    var excel = Excel.createExcel();
    final s1 = excel['Timbrature'];
    s1.appendRow(['ID', 'Timestamp', 'Tipo', 'Latitude', 'Longitude']);
    for (var i = 0; i < punches.length; i++) {
      final p = punches[i];
      s1.appendRow([p.id ?? '', DateFormat('yyyy-MM-dd HH:mm:ss').format(p.timestamp), p.kind, p.latitude?.toString() ?? '', p.longitude?.toString() ?? '']);
    }

    final s2 = excel['Trasferte'];
    s2.appendRow(['ID', 'Tipo', 'Inizio', 'Fine', 'Luogo', 'Note', 'Oltre200', 'Entro200', 'Prima07', 'Dopo20', 'Pernottamento']);
    for (var i = 0; i < transfers.length; i++) {
      final t = transfers[i];
      s2.appendRow([t.id ?? '', t.type, DateFormat('yyyy-MM-dd HH:mm').format(t.start), DateFormat('yyyy-MM-dd HH:mm').format(t.end), t.location, t.notes ?? '', t.over200km ? 'Sì' : '', t.under200km ? 'Sì' : '', t.before7 ? 'Sì' : '', t.after20 ? 'Sì' : '', t.overnight ? 'Sì' : '']);
    }

    final bytes = excel.encode();
    if (bytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Errore nella generazione file')));
      return;
    }

    final dir = await getApplicationDocumentsDirectory();
    final filename = 'report_${year}_${month.toString().padLeft(2,'0')}.xlsx';
    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Esportato: $filename')));
    await Share.shareXFiles([XFile(file.path)], text: 'Report timbrature $year-${month.toString().padLeft(2,'0')}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report Mensile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListTile(
              title: const Text('Mese da esportare'),
              subtitle: Text(DateFormat('yyyy - MMMM').format(selected)),
              trailing: IconButton(
                icon: const Icon(Icons.calendar_month),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: selected,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                    helpText: 'Seleziona una data (mese usato per esportare)',
                  );
                  if (picked != null) {
                    setState(() {
                      selected = DateTime(picked.year, picked.month, 1);
                    });
                  }
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.download),
              label: const Text('Esporta in Excel (.xlsx)'),
              onPressed: () => _exportMonth(context),
            ),
            const SizedBox(height: 8),
            const Text('Il file viene salvato nella cartella dei documenti dell\'app e quindi aperto per condivisione.'),
          ],
        ),
      ),
    );
  }
}
