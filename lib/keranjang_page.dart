import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'models/menu_model.dart';
import 'checkout_page.dart';
import 'detail_makanan.dart';

class KeranjangPage extends StatefulWidget {
  const KeranjangPage({Key? key}) : super(key: key);

  @override
  State<KeranjangPage> createState() => _KeranjangPageState();
}

class _KeranjangPageState extends State<KeranjangPage> {
  List<KeranjangItem> keranjangItems = [];
  List<bool> selectedItems = [];
  bool selectAll = false;

  @override
  void initState() {
    super.initState();
    _loadKeranjang();
  }

  Future<void> _loadKeranjang() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('keranjang') ?? [];

    setState(() {
      keranjangItems = data
          .map((e) => KeranjangItem.fromJson(json.decode(e)))
          .toList();
      selectedItems = List<bool>.filled(keranjangItems.length, false);
      selectAll = false;
    });
  }

  Future<void> _saveKeranjang() async {
    final prefs = await SharedPreferences.getInstance();
    final data = keranjangItems.map((e) => json.encode(e.toJson())).toList();
    await prefs.setStringList('keranjang', data);
  }

  void _updateJumlah(int index, int change) {
    setState(() {
      keranjangItems[index].jumlah += change;
      if (keranjangItems[index].jumlah <= 0) {
        keranjangItems.removeAt(index);
        selectedItems.removeAt(index);
      }
    });
    _saveKeranjang();
  }

  void _hapusItem(KeranjangItem item) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Hapus Item',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Apakah Anda yakin ingin menghapus "${item.menu.nama}" dari keranjang?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Batal',
                style: TextStyle(color: Color.fromARGB(255, 117, 113, 113)),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                Navigator.pop(context);

                setState(() {
                  keranjangItems.removeWhere(
                    (e) => e.menu.nama == item.menu.nama,
                  );
                  selectedItems = List<bool>.filled(
                    keranjangItems.length,
                    false,
                  );
                  selectAll = false;
                });

                await _saveKeranjang();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Item dihapus dari keranjang'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              child: const Text('Hapus', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _toggleSelectAll(bool? value) {
    setState(() {
      selectAll = value ?? false;
      selectedItems = List<bool>.filled(keranjangItems.length, selectAll);
    });
  }

  void _toggleItemSelection(int index, bool? value) {
    setState(() {
      selectedItems[index] = value ?? false;
      selectAll = selectedItems.every((e) => e);
    });
  }

  int get totalHarga {
    int total = 0;
    for (int i = 0; i < keranjangItems.length; i++) {
      if (selectedItems[i]) {
        total += keranjangItems[i].totalHarga;
      }
    }
    return total;
  }

  List<KeranjangItem> get selectedKeranjangItems {
    List<KeranjangItem> selected = [];
    for (int i = 0; i < keranjangItems.length; i++) {
      if (selectedItems[i]) selected.add(keranjangItems[i]);
    }
    return selected;
  }

  void _showDetailMakanan(KeranjangItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailMakananPage(menu: item.menu),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 57, 191, 193),
        elevation: 0,
        title: const Text(
          'Keranjang Belanja',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: keranjangItems.isEmpty
          ? const Center(child: Text('Keranjang Kosong'))
          : Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  color: Colors.white,
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectAll,
                        onChanged: _toggleSelectAll,
                        activeColor: const Color.fromARGB(255, 57, 191, 193),
                      ),
                      const Text('Pilih Semua'),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: keranjangItems.length,
                    itemBuilder: (_, index) {
                      final item = keranjangItems[index];
                      return _buildKeranjangItem(item, index);
                    },
                  ),
                ),
                _buildBottomCheckout(),
              ],
            ),
    );
  }

  Widget _buildKeranjangItem(KeranjangItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Checkbox(
            value: selectedItems[index],
            onChanged: (v) => _toggleItemSelection(index, v),
          ),
          GestureDetector(
            onTap: () => _showDetailMakanan(item),
            child: Image.asset(
              item.menu.gambar,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.menu.nama,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Rp ${item.menu.harga}'),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () => _updateJumlah(index, -1),
                    ),
                    Text(item.jumlah.toString()),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => _updateJumlah(index, 1),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _hapusItem(item),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomCheckout() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 10,
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Pembayaran',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Text(
                  'Rp ${totalHarga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 57, 191, 193),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: selectedKeranjangItems.isEmpty
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CheckoutPage(
                              keranjangItems: selectedKeranjangItems,
                              totalHarga: totalHarga,
                            ),
                          ),
                        ).then((_) => _loadKeranjang());
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedKeranjangItems.isEmpty
                      ? Colors.grey[300]
                      : const Color.fromARGB(255, 57, 191, 193),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  disabledBackgroundColor: Colors.grey[300],
                ),
                child: Text(
                  selectedKeranjangItems.isEmpty
                      ? 'Pilih item untuk checkout'
                      : 'Checkout (${selectedKeranjangItems.length} item)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: selectedKeranjangItems.isEmpty
                        ? Colors.grey[600]
                        : Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
