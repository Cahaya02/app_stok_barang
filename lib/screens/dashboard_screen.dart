import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/stock_provider.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.blue,
      ),
      body: Consumer<StockProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selamat Datang',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(DateFormat('dd MMMM yyyy').format(DateTime.now())),
                  const SizedBox(height: 24),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: [
                      StatCard(
                        title: 'Total Barang',
                        value: provider.totalBarang.toString(),
                        icon: Icons.inventory_2,
                        color: Colors.blue,
                      ),
                      StatCard(
                        title: 'Stok Warning',
                        value: provider.stokWarning.toString(),
                        icon: Icons.warning,
                        color: Colors.orange,
                      ),
                      StatCard(
                        title: 'Total Nilai Stok',
                        value: 'Rp${provider.nilaiTotal}',
                        icon: Icons.attach_money,
                        color: Colors.green,
                      ),
                      StatCard(
                        title: 'Transaksi',
                        value: provider.transaksi.length.toString(),
                        icon: Icons.swap_horiz,
                        color: Colors.purple,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Transaksi Terbaru',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  if (provider.transaksi.isEmpty)
                    const Center(child: Text('Tidak ada transaksi'))
                  else
                    ...provider.transaksi.take(5).map((t) => ListTile(
                          leading: Icon(
                            t.tipe == 'masuk'
                                ? Icons.arrow_downward
                                : Icons.arrow_upward,
                            color: t.tipe == 'masuk' ? Colors.green : Colors.red,
                          ),
                          title: Text(t.namaBarang),
                          subtitle: Text(
                            DateFormat('dd MMM yyyy HH:mm').format(t.tanggal),
                          ),
                          trailing: Text(
                            '${t.tipe == 'masuk' ? '+' : '-'}${t.jumlah}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color:
                                  t.tipe == 'masuk' ? Colors.green : Colors.red,
                            ),
                          ),
                        )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}