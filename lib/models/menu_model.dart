class MenuModel {
  final String nama;
  final int harga;
  final String kategori;
  final String gambar;
  final String deskripsi;

  MenuModel({
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.gambar,
    required this.deskripsi,
  });

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'harga': harga,
      'kategori': kategori,
      'gambar': gambar,
      'deskripsi': deskripsi,
    };
  }

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      nama: json['nama'],
      harga: json['harga'],
      kategori: json['kategori'],
      gambar: json['gambar'],
      deskripsi: json['deskripsi'],
    );
  }
}

class KeranjangItem {
  final MenuModel menu;
  int jumlah;

  KeranjangItem({required this.menu, this.jumlah = 1});

  int get totalHarga => menu.harga * jumlah;

  Map<String, dynamic> toJson() {
    return {'menu': menu.toJson(), 'jumlah': jumlah};
  }

  factory KeranjangItem.fromJson(Map<String, dynamic> json) {
    return KeranjangItem(
      menu: MenuModel.fromJson(json['menu']),
      jumlah: json['jumlah'],
    );
  }
}

class Pesanan {
  final String id;
  final List<KeranjangItem> items;
  final int totalHarga;
  final String nama;
  final String noHp;
  final String alamat;
  final String catatan;
  final String metodePengantaran; // 'Delivery' atau 'Ambil di Tempat'
  final DateTime tanggal;
  String status; // 'Menunggu', 'Diproses', 'Selesai'

  Pesanan({
    required this.id,
    required this.items,
    required this.totalHarga,
    required this.nama,
    required this.noHp,
    required this.alamat,
    required this.catatan,
    required this.metodePengantaran,
    required this.tanggal,
    this.status = 'Menunggu',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => item.toJson()).toList(),
      'totalHarga': totalHarga,
      'nama': nama,
      'noHp': noHp,
      'alamat': alamat,
      'catatan': catatan,
      'metodePengantaran': metodePengantaran,
      'tanggal': tanggal.toIso8601String(),
      'status': status,
    };
  }

  factory Pesanan.fromJson(Map<String, dynamic> json) {
    return Pesanan(
      id: json['id'],
      items: (json['items'] as List)
          .map((item) => KeranjangItem.fromJson(item))
          .toList(),
      totalHarga: json['totalHarga'],
      nama: json['nama'],
      noHp: json['noHp'],
      alamat: json['alamat'],
      catatan: json['catatan'],
      metodePengantaran: json['metodePengantaran'],
      tanggal: DateTime.parse(json['tanggal']),
      status: json['status'],
    );
  }
}
