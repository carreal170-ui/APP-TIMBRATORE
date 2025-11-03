import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/timbrature_provider.dart';
import '../models/transfer.dart';
import 'package:intl/intl.dart';

class TransfersScreen extends StatefulWidget {
  const TransfersScreen({Key? key}) : super(key: key);
  @override
  State<TransfersScreen> createState() => _TransfersScreenState();
}

class _TransfersScreenState extends State<TransfersScreen> {
  final _formKey = GlobalKey<FormState>();
  String _type = 'Cliente';
  DateTime _start = DateTime.now();
  DateTime _end = DateTime.now().add(const Duration(hours:1));
  final TextEditingController _location = TextEditingController();
  final TextEditingController _notes = TextEditingController();

  Future<void> _showAddDialog(BuildContext ctx) async {
    _type = 'Cliente';
    _start = DateTime.now();
    _end = DateTime.now().add(const Duration(hours:1));
    _location.text = '';
    _notes.text = '';

    bool over200 = false;
    bool under200 = false;
    bool before7 = false;
    bool after20 = false;
    bool overnight = false;

    await showDialog(context: ctx, builder: (context) {
      return StatefulBuilder(builder: (context, setModalState) {
        return AlertDialog(
          title: const Text('Nuova Trasferta'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                DropdownButtonFormField<String>(
                  value: _type,
                  items: ['Cliente','Corso','Cantiere','Altro'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setModalState(() { _type = v ?? 'Cliente'; }),
                  decoration: const InputDecoration(labelText: 'Tipo'),
                ),
                TextFormField(
                  controller: _location,
                  decoration: const InputDecoration(labelText: 'Luogo'),
                  validator: (v) => (v == null || v.isEmpty) ? 'Inserisci luogo' : null,
                ),
                const SizedBox(height:12),
                const Text('Condizioni speciali:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height:6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    FilterChip(
                      selected: over200,
                      label: const Text('Oltre 200 km'),
                      selectedColor: Colors.amber,
                      onSelected: (val) => setModalState(() {
                        over200 = val;
                        if (val) under200 = false;
                      }),
                    ),
                    FilterChip(
                      selected: under200,
                      label: const Text('Entro 200 km'),
                      selectedColor: Colors.amber,
                      onSelected: (val) => setModalState(() {
                        under200 = val;
                        if (val) over200 = false;
                      }),
                    ),
                    FilterChip(
                      selected: before7,
                      label: const Text('Prima delle 07'),
                      selectedColor: Colors.amber,
                      onSelected: (val) => setModalState(() => before7 = val),
                    ),
                    FilterChip(
                      selected: after20,
                      label: const Text('Dopo le 20'),
                      selectedColor: Colors.amber,
                      onSelected: (val) => setModalState(() => after20 = val),
                    ),
                    FilterChip(
                      selected: overnight,
                      label: const Text('Pernottamento'),
                      selectedColor: Colors.amber,
                      onSelected: (val) => setModalState(() => overnight = val),
                    ),
                  ],
                ),
                const SizedBox(height:12),
                TextFormField(controller: _notes, decoration: const InputDecoration(labelText: 'Note (opzionale)')),
              ],),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Annulla')),
            ElevatedButton(onPressed: () async {
              if (!_formKey.currentState!.validate()) return;
              final provider = Provider.of<TimbratureProvider>(context, listen: false);
              final t = Transfer(
                type: _type,
                start: _start,
                end: _end,
                location: _location.text,
                notes: _notes.text.isEmpty ? null : _notes.text,
                over200km: over200,
                under200km: under200,
                before7: before7,
                after20: after20,
                overnight: overnight,
              );
              await provider.addTransfer(t);
              Navigator.of(context).pop();
            }, child: const Text('Salva')),
          ],
        );
      });
    });
  }
