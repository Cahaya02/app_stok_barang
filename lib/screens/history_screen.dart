import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/stock_provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
        backgroundColor: Colors.blue,
      ),
      body: Consumer<StockProvider>(
        builder: (context, provider, _) {
          var filtered = provider.transaksi;
          if (_filter != 'Semua') {
            filtered = filtered.where((t) => t.tipe == _filter.toLowerCase()).toList();
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: FilterChip(
                        label: const Text('Semua'),
                        selected: _filter == 'Semua',
                        onSelected: (v) => setState(() => _filter = 'Semua'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilterChip(
                        label: const Text('Masuk'),
                        selected: _filter == 'Masuk',
                        onSelected: (v) => setState(() => _filter = 'Masuk'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilterChip(
                        label: const Text('Keluar'),
                        selected: _filter == 'Keluar',
                        onSelected: (v) => setState(() => _filter = 'Keluar'),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(child: Text('Tidak ada transaksi'))
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final t = filtered[index];
                          final isMasuk = t.tipe == 'masuk';
                          return Card(
                            child: ListTile(
                              leading: Container(
                                width: 45,
                                height: 45,
                                decoration: BoxDecoration(
                                  color: isMasuk
                                      ? Colors.green.shade100
                                      : Colors.red.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  isMasuk
                                      ? Icons.arrow_downward
                                      : Icons.arrow_upward,
                                  color: isMasuk ? Colors.green : Colors.red,
                                ),
                              ),
                              title: Text(t.namaBarang),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(DateFormat('dd MMM yyyy HH:mm')
                                      .format(t.tanggal)),
                                  if (t.keterangan.isNotEmpty)
                                    Text(t.keterangan),
                                ],
                              ),
                              trailing: Text(
                                '${isMasuk ? '+' : '-'}${t.jumlah}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: isMasuk ? Colors.green : Colors.red,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}