import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/stock_model.dart';
import '../providers/stock_provider.dart';

class AddStockScreen extends StatefulWidget {
  const AddStockScreen({Key? key}) : super(key: key);

  @override
  State<AddStockScreen> createState() => _AddStockScreenState();
}

class _AddStockScreenState extends State<AddStockScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController namaCtrl,
      kategoriCtrl,
      qtyCtrl,
      hargaCtrl,
      minCtrl,
      satuanCtrl,
      deskCtrl;

  @override
  void initState() {
    super.initState();
    namaCtrl = TextEditingController();
    kategoriCtrl = TextEditingController();
    qtyCtrl = TextEditingController();
    hargaCtrl = TextEditingController();
    minCtrl = TextEditingController();
    satuanCtrl = TextEditingController();
    deskCtrl = TextEditingController();
  }

  @override
  void dispose() {
    namaCtrl.dispose();
    kategoriCtrl.dispose();
    qtyCtrl.dispose();
    hargaCtrl.dispose();
    minCtrl.dispose();
    satuanCtrl.dispose();
    deskCtrl.dispose();
    super.dispose();
  }

  void _addStock() {
    if (_formKey.currentState!.validate()) {
      final stock = StockModel(
        id: DateTime.now().toString(),
        namaBarang: namaCtrl.text,
        kategori: kategoriCtrl.text.isEmpty ? 'Umum' : kategoriCtrl.text,
        kuantitas: int.parse(qtyCtrl.text),
        harga: int.parse(hargaCtrl.text.isEmpty ? '0' : hargaCtrl.text),
        stokMinimum: int.parse(minCtrl.text.isEmpty ? '10' : minCtrl.text),
        satuan: satuanCtrl.text.isEmpty ? 'pcs' : satuanCtrl.text,
        deskripsi: deskCtrl.text,
      );

      context.read<StockProvider>().addStock(stock);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Barang berhasil ditambahkan!')),
      );

      namaCtrl.clear();
      kategoriCtrl.clear();
      qtyCtrl.clear();
      hargaCtrl.clear();
      minCtrl.clear();
      satuanCtrl.clear();
      deskCtrl.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Barang'),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  controller: namaCtrl,
                  decoration: InputDecoration(
                    labelText: 'Nama Barang *',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  validator: (v) =>
                      v!.isEmpty ? 'Nama barang harus diisi' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: kategoriCtrl,
                  decoration: InputDecoration(
                    labelText: 'Kategori',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: qtyCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Kuantitas *',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  validator: (v) =>
                      v!.isEmpty ? 'Kuantitas harus diisi' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: hargaCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Harga',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: minCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Stok Minimum',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: satuanCtrl,
                  decoration: InputDecoration(
                    labelText: 'Satuan',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: deskCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Deskripsi',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _addStock,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Tambah Barang',
                        style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}