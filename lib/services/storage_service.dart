import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/stock_model.dart';

class StorageService {
  static const String stockKey = 'stock_list';
  static const String transaksiKey = 'transaksi_list';

  Future<List<StockModel>> getStockList() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(stockKey) ?? '[]';
    final jsonList = jsonDecode(jsonString) as List;
    return jsonList.map((item) => StockModel.fromJson(item)).toList();
  }

  Future<void> addStock(StockModel stock) async {
    final prefs = await SharedPreferences.getInstance();
    final stocks = await getStockList();
    stocks.add(stock);
    final jsonString = jsonEncode(stocks.map((s) => s.toJson()).toList());
    await prefs.setString(stockKey, jsonString);
  }

  Future<void> deleteStock(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final stocks = await getStockList();
    stocks.removeWhere((s) => s.id == id);
    final jsonString = jsonEncode(stocks.map((s) => s.toJson()).toList());
    await prefs.setString(stockKey, jsonString);
  }

  Future<void> updateStock(StockModel updatedStock) async {
    final prefs = await SharedPreferences.getInstance();
    final stocks = await getStockList();
    final index = stocks.indexWhere((s) => s.id == updatedStock.id);
    if (index != -1) {
      stocks[index] = updatedStock;
      final jsonString = jsonEncode(stocks.map((s) => s.toJson()).toList());
      await prefs.setString(stockKey, jsonString);
    }
  }

  Future<List<TransaksiModel>> getTransaksiList() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(transaksiKey) ?? '[]';
    final jsonList = jsonDecode(jsonString) as List;
    return jsonList.map((item) => TransaksiModel.fromJson(item)).toList();
  }

  Future<void> addTransaksi(TransaksiModel transaksi) async {
    final prefs = await SharedPreferences.getInstance();
    final transaksis = await getTransaksiList();
    transaksis.insert(0, transaksi);
    final jsonString =
        jsonEncode(transaksis.map((t) => t.toJson()).toList());
    await prefs.setString(transaksiKey, jsonString);
  }
}