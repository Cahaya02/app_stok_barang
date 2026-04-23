import 'package:flutter/foundation.dart';
import '../models/stock_model.dart';
import '../services/storage_service.dart';
import 'dart:async';

class StockProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  List<StockModel> _stocks = [];
  List<TransaksiModel> _transaksi = [];

  StockProvider() {
    _loadData();
  }

  List<StockModel> get stocks => _stocks;
  List<TransaksiModel> get transaksi => _transaksi;

  int get totalBarang => _stocks.length;
  int get stokWarning => _stocks.where((s) => s.isStokMinimum).length;
  int get nilaiTotal => _stocks.fold(0, (sum, s) => sum + s.nilaiStok);

  List<String> get kategoriList =>
      _stocks.map((s) => s.kategori).toSet().toList();

  Future<void> _loadData() async {
    _stocks = await _storageService.getStockList();
    _transaksi = await _storageService.getTransaksiList();
    notifyListeners();
  }

  Future<void> addStock(StockModel stock) async {
    await _storageService.addStock(stock);
    _stocks.add(stock);
    notifyListeners();
  }

  Future<void> deleteStock(String id) async {
    await _storageService.deleteStock(id);
    _stocks.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  Future<void> updateStock(StockModel stock) async {
    await _storageService.updateStock(stock);
    final index = _stocks.indexWhere((s) => s.id == stock.id);
    if (index != -1) {
      _stocks[index] = stock;
      notifyListeners();
    }
  }

  Future<void> addTransaksi(TransaksiModel transaksi, String idBarang) async {
    await _storageService.addTransaksi(transaksi);
    _transaksi.insert(0, transaksi);

    final stockIndex = _stocks.indexWhere((s) => s.id == idBarang);
    if (stockIndex != -1) {
      final stock = _stocks[stockIndex];
      int newQty = stock.kuantitas;

      if (transaksi.tipe == 'masuk') {
        newQty += transaksi.jumlah;
      } else {
        newQty -= transaksi.jumlah;
        if (newQty < 0) newQty = 0;
      }

      await updateStock(
        StockModel(
          id: stock.id,
          namaBarang: stock.namaBarang,
          kategori: stock.kategori,
          kuantitas: newQty,
          harga: stock.harga,
          stokMinimum: stock.stokMinimum,
          satuan: stock.satuan,
          deskripsi: stock.deskripsi,
        ),
      );
    }
    notifyListeners();
  }
}