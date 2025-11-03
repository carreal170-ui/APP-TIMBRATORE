  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trasferte')),
      body: Consumer<TimbratureProvider>(
        builder: (context, provider, _) {
          final transfers = provider.transfers;
          if (transfers.isEmpty) {
            return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('Nessuna trasferta registrata.'),
              const SizedBox(height:8),
              ElevatedButton.icon(onPressed: () => _showAddDialog(context), icon: const Icon(Icons.add), label: const Text('Aggiungi Trasferta')),
            ]));
          }

          final total = transfers.length;
          final overnightCount = transfers.where((t) => t.overnight).length;
          final over200Count = transfers.where((t) => t.over200km).length;
          final before7Count = transfers.where((t) => t.before7).length;
          final after20Count = transfers.where((t) => t.after20).length;

          return Column(
            children: [
              const SizedBox(height:8),
              ElevatedButton.icon(onPressed: () => _showAddDialog(context), icon: const Icon(Icons.add), label: const Text('Aggiungi Trasferta')),
              const SizedBox(height:8),
              Expanded(
                child: ListView.builder(
                  itemCount: transfers.length,
                  itemBuilder: (context, index) {
                    final t = transfers[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal:8, vertical:4),
                      color: Colors.grey[900],
                      child: ListTile(
                        leading: const Icon(Icons.card_travel, color: Colors.amber),
                        title: Text('${t.type} — ${t.location}'),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${DateFormat('yyyy-MM-dd HH:mm').format(t.start)} → ${DateFormat('yyyy-MM-dd HH:mm').format(t.end)}'),
                            if (t.notes != null && t.notes!.isNotEmpty) Text(t.notes!),
                            const SizedBox(height:4),
                            Wrap(
                              spacing:6,
                              runSpacing:4,
                              children: [
                                if (t.over200km) Chip(label: const Text('>200 km'), backgroundColor: Colors.amber[700], labelStyle: const TextStyle(color: Colors.black)),
                                if (t.under200km) Chip(label: const Text('<200 km'), backgroundColor: Colors.amber[400], labelStyle: const TextStyle(color: Colors.black)),
                                if (t.before7) Chip(label: const Text('<07:00'), backgroundColor: Colors.blue[400], labelStyle: const TextStyle(color: Colors.white)),
                                if (t.after20) Chip(label: const Text('>20:00'), backgroundColor: Colors.indigo[500], labelStyle: const TextStyle(color: Colors.white)),
                                if (t.overnight) Chip(label: const Text('Pernottamento'), backgroundColor: Colors.deepPurple[400], labelStyle: const TextStyle(color: Colors.white)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Riepilogo finale
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[850],
                  border: const Border(top: BorderSide(color: Colors.amber, width: 1)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Riepilogo trasferte', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height:6),
                    Text('Totale trasferte: $total'),
                    Text('Oltre 200 km: $over200Count'),
                    Text('Prima delle 07: $before7Count'),
                    Text('Dopo le 20: $after20Count'),
                    Text('Con pernottamento: $overnightCount'),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
