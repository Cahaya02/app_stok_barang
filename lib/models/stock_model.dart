class StockModel {
  final String id;
  final String namaBarang;
  final String kategori;
  final int kuantitas;
  final int harga;
  final int stokMinimum;
  final String satuan;
  final String deskripsi;

  StockModel({
    required this.id,
    required this.namaBarang,
    required this.kategori,
    required this.kuantitas,
    required this.harga,
    required this.stokMinimum,
    required this.satuan,
    this.deskripsi = '',
  });

  bool get isStokMinimum => kuantitas <= stokMinimum;
  int get nilaiStok => kuantitas * harga;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'namaBarang': namaBarang,
      'kategori': kategori,
      'kuantitas': kuantitas,
      'harga': harga,
      'stokMinimum': stokMinimum,
      'satuan': satuan,
      'deskripsi': deskripsi,
    };
  }

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'],
      namaBarang: json['namaBarang'],
      kategori: json['kategori'],
      kuantitas: json['kuantitas'],
      harga: json['harga'],
      stokMinimum: json['stokMinimum'],
      satuan: json['satuan'],
      deskripsi: json['deskripsi'] ?? '',
    );
  }
}

class TransaksiModel {
  final String id;
  final String idBarang;
  final String namaBarang;
  final int jumlah;
  final String tipe;
  final DateTime tanggal;
  final String keterangan;

  TransaksiModel({
    required this.id,
    required this.idBarang,
    required this.namaBarang,
    required this.jumlah,
    required this.tipe,
    required this.tanggal,
    this.keterangan = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'idBarang': idBarang,
      'namaBarang': namaBarang,
      'jumlah': jumlah,
      'tipe': tipe,
      'tanggal': tanggal.toIso8601String(),
      'keterangan': keterangan,
    };
  }

  factory TransaksiModel.fromJson(Map<String, dynamic> json) {
    return TransaksiModel(
      id: json['id'],
      idBarang: json['idBarang'],
      namaBarang: json['namaBarang'],
      jumlah: json['jumlah'],
      tipe: json['tipe'],
      tanggal: DateTime.parse(json['tanggal']),
      keterangan: json['keterangan'] ?? '',
    );
  }
}