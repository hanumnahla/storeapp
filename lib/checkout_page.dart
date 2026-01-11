import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'models/menu_model.dart';

class CheckoutPage extends StatefulWidget {
  final List<KeranjangItem> keranjangItems;
  final int totalHarga;

  const CheckoutPage({
    Key? key,
    required this.keranjangItems,
    required this.totalHarga,
  }) : super(key: key);

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _noHpController = TextEditingController();
  final _alamatController = TextEditingController();
  final _catatanController = TextEditingController();

  String _metodePengantaran = 'Delivery';

  @override
  void dispose() {
    _namaController.dispose();
    _noHpController.dispose();
    _alamatController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  // Fungsi untuk launch URL WhatsApp
  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> _prosesCheckout() async {
    if (_formKey.currentState!.validate()) {
      // Generate ID pesanan
      String pesananId = 'WSL${DateTime.now().millisecondsSinceEpoch}';

      // Buat objek pesanan
      Pesanan pesanan = Pesanan(
        id: pesananId,
        items: widget.keranjangItems,
        totalHarga: widget.totalHarga,
        nama: _namaController.text,
        noHp: _noHpController.text,
        alamat: _alamatController.text,
        catatan: _catatanController.text,
        metodePengantaran: _metodePengantaran,
        tanggal: DateTime.now(),
        status: 'Menunggu',
      );

      // Simpan ke riwayat
      final prefs = await SharedPreferences.getInstance();
      List<String> riwayatList = prefs.getStringList('riwayat') ?? [];
      riwayatList.add(json.encode(pesanan.toJson()));
      await prefs.setStringList('riwayat', riwayatList);

      // Simpan notifikasi
      List<String> notifikasiList = prefs.getStringList('notifikasi') ?? [];
      Map<String, dynamic> notifikasi = {
        'id': pesananId,
        'icon': 'pending',
        'title': 'Pesanan Menunggu Konfirmasi',
        'message':
            'Pesanan #$pesananId sedang menunggu konfirmasi dari penjual',
        'time': DateTime.now().toIso8601String(),
        'isRead': false,
      };
      notifikasiList.insert(
        0,
        json.encode(notifikasi),
      ); // Tambah di paling atas
      await prefs.setStringList('notifikasi', notifikasiList);

      // Kosongkan keranjang
      await prefs.setStringList('keranjang', []);

      // Kirim ke WhatsApp
      await _kirimKeWhatsApp(pesanan);

      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Pesanan berhasil dibuat! Cek notifikasi untuk status pesanan.',
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _kirimKeWhatsApp(Pesanan pesanan) async {
    String nomorWarung = '6281916301959'; // Ganti dengan nomor warung Anda

    String pesan =
        '''
*PESANAN BARU - WARUNG SAMI LARIS*

*Kode Pesanan:* ${pesanan.id}
*Tanggal:* ${pesanan.tanggal.day}/${pesanan.tanggal.month}/${pesanan.tanggal.year} ${pesanan.tanggal.hour}:${pesanan.tanggal.minute}

*Data Pembeli:*
Nama: ${pesanan.nama}
No HP: ${pesanan.noHp}
Alamat: ${pesanan.alamat}

*Metode Pengantaran:* ${pesanan.metodePengantaran}

*Pesanan:*
''';

    for (var item in pesanan.items) {
      pesan +=
          '${item.menu.nama} x${item.jumlah} = Rp ${item.totalHarga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}\n';
    }

    pesan +=
        '''

*Total: Rp ${pesanan.totalHarga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}*
''';

    if (pesanan.catatan.isNotEmpty) {
      pesan += '\n*Catatan:* ${pesanan.catatan}';
    }

    // Buat URL WhatsApp dengan format yang benar
    String url =
        'https://wa.me/$nomorWarung?text=${Uri.encodeComponent(pesan)}';

    // Launch URL menggunakan fungsi _launchUrl
    try {
      await _launchUrl(Uri.parse(url));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Tidak dapat membuka WhatsApp: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 57, 191, 193),
        elevation: 0,
        title: const Text(
          'Checkout',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 57, 191, 193),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ringkasan Pesanan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          ...widget.keranjangItems.map((item) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.menu.nama} x${item.jumlah}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Rp ${item.totalHarga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          const Divider(color: Colors.white),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Rp ${widget.totalHarga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Data Pembeli',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _namaController,
                      decoration: InputDecoration(
                        labelText: 'Nama Lengkap',
                        prefixIcon: const Icon(Icons.person_outline),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama harus diisi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _noHpController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'Nomor HP',
                        prefixIcon: const Icon(Icons.phone_outlined),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nomor HP harus diisi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _alamatController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: 'Alamat Lengkap',
                        prefixIcon: const Icon(Icons.location_on_outlined),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (_metodePengantaran == 'Delivery' &&
                            (value == null || value.isEmpty)) {
                          return 'Alamat harus diisi untuk delivery';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _catatanController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: 'Catatan (Opsional)',
                        prefixIcon: const Icon(Icons.note_outlined),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Metode Pengantaran',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          RadioListTile<String>(
                            title: const Text('Delivery'),
                            subtitle: const Text('Diantar ke alamat Anda'),
                            value: 'Delivery',
                            groupValue: _metodePengantaran,
                            onChanged: (value) {
                              setState(() {
                                _metodePengantaran = value!;
                              });
                            },
                            activeColor: const Color.fromARGB(
                              255,
                              57,
                              191,
                              193,
                            ),
                          ),
                          const Divider(height: 1),
                          RadioListTile<String>(
                            title: const Text('Ambil di Tempat'),
                            subtitle: const Text('Ambil sendiri di warung'),
                            value: 'Ambil di Tempat',
                            groupValue: _metodePengantaran,
                            onChanged: (value) {
                              setState(() {
                                _metodePengantaran = value!;
                              });
                            },
                            activeColor: const Color.fromARGB(
                              255,
                              57,
                              191,
                              193,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: _prosesCheckout,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF25D366),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 2,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.chat, color: Colors.white, size: 24),
                            SizedBox(width: 12),
                            Text(
                              'Pesan via WhatsApp',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
