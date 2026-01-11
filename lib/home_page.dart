import 'package:flutter/material.dart';
import 'login.dart';
import 'detail_makanan.dart';
import 'keranjang_page.dart';
import 'riwayat_page.dart';
import 'profile_page.dart';
import 'notifikasi_page.dart';
import 'models/menu_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const BerandaPage(),
    const KeranjangPage(),
    const RiwayatPage(),
    const ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 10,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: const Color.fromARGB(255, 57, 191, 193),
            unselectedItemColor: const Color.fromARGB(255, 19, 18, 18),
            showSelectedLabels: true,
            showUnselectedLabels: true,
            elevation: 0,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: 'Beranda',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                label: 'Keranjang',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long_outlined),
                label: 'Riwayat',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: 'Profil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BerandaPage extends StatefulWidget {
  const BerandaPage({Key? key}) : super(key: key);

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  String selectedCategory = 'Semua';
  List<MenuModel> menuList = [
    // NASI GORENG
    MenuModel(
      nama: 'Nasi Goreng Ayam',
      harga: 12000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_ayam.jpg',
      deskripsi: 'Nasi goreng dengan potongan ayam segar dan bumbu spesial',
    ),
    MenuModel(
      nama: 'Nasi Goreng Telor',
      harga: 12000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_telur.jpg',
      deskripsi: 'Nasi goreng dengan telor dadar yang lezat',
    ),
    MenuModel(
      nama: 'Nasi Goreng Ati',
      harga: 12000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_ati.jpg',
      deskripsi: 'Nasi goreng dengan ati ampela yang gurih',
    ),
    MenuModel(
      nama: 'Nasi Goreng Bakso',
      harga: 12000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_bakso.jpg',
      deskripsi: 'Nasi goreng dengan bakso sapi pilihan',
    ),
    MenuModel(
      nama: 'Nasi Goreng Rempelo',
      harga: 12000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_rempelo.jpg',
      deskripsi: 'Nasi goreng dengan rempelo yang empuk',
    ),
    MenuModel(
      nama: 'Nasi Goreng Sosis',
      harga: 14000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_sosis.jpg',
      deskripsi: 'Nasi goreng dengan sosis premium',
    ),
    MenuModel(
      nama: 'Nasi Goreng Campur',
      harga: 14000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_campur.jpg',
      deskripsi: 'Nasi goreng dengan campuran berbagai topping',
    ),
    MenuModel(
      nama: 'Nasi Goreng Special',
      harga: 17000,
      kategori: 'Nasi Goreng',
      gambar: 'images/nasgor_spesial.jpg',
      deskripsi: 'Nasi goreng spesial dengan topping lengkap',
    ),
    // PENYETAN + NASI
    MenuModel(
      nama: 'Penyetan Ayam',
      harga: 20000,
      kategori: 'Penyetan',
      gambar: 'images/ayam_penyet.jpg',
      deskripsi: 'Ayam goreng dengan sambal pedas khas penyetan',
    ),
    MenuModel(
      nama: 'Penyetan Bebek',
      harga: 35000,
      kategori: 'Penyetan',
      gambar: 'images/penyet_bebek.jpg',
      deskripsi: 'Bebek goreng dengan sambal pedas mantap',
    ),
    MenuModel(
      nama: 'Penyetan Lele',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/lele_penyet.jpg',
      deskripsi: 'Lele goreng crispy dengan sambal penyetan',
    ),
    MenuModel(
      nama: 'Penyetan Rempelo',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/rempelo.jpg',
      deskripsi: 'Rempelo empuk dengan sambal pedas',
    ),
    MenuModel(
      nama: 'Penyetan Ati',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/ati_penyet.jpg',
      deskripsi: 'Ati goreng dengan sambal khas penyetan',
    ),
    MenuModel(
      nama: 'Penyetan Bakso',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/penyetan_bakso.jpg',
      deskripsi: 'Bakso goreng dengan sambal pedas',
    ),
    MenuModel(
      nama: 'Penyetan Telor',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/penyetan_telor.jpg',
      deskripsi: 'Telor dengan sambal penyetan yang mantap',
    ),
    MenuModel(
      nama: 'Penyetan Tempe/Tahu',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/penyetan_tempe_tahu.jpg',
      deskripsi: 'Tempe dan tahu goreng dengan sambal pedas',
    ),
    MenuModel(
      nama: 'Penyetan Terong',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/penyetan_terong.jpg',
      deskripsi: 'Terong goreng dengan sambal khas',
    ),
    MenuModel(
      nama: 'Penyetan Kepala',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/penyetan_kepala.jpg',
      deskripsi: 'Kepala ayam goreng dengan sambal penyetan',
    ),
    MenuModel(
      nama: 'Penyetan Sayap',
      harga: 10000,
      kategori: 'Penyetan',
      gambar: 'images/penyetan_sayap.jpg',
      deskripsi: 'Sayap ayam goreng dengan sambal pedas',
    ),
    // BAKARAN + NASI
    MenuModel(
      nama: 'Bakaran Ayam',
      harga: 23000,
      kategori: 'Bakaran',
      gambar: 'images/bakaran_ayam.jpg',
      deskripsi: 'Ayam bakar dengan bumbu kecap manis',
    ),
    MenuModel(
      nama: 'Bakaran Bebek',
      harga: 38000,
      kategori: 'Bakaran',
      gambar: 'images/bakaran_bebek.jpg',
      deskripsi: 'Bebek bakar dengan bumbu spesial',
    ),
    MenuModel(
      nama: 'Bakaran Lele',
      harga: 13000,
      kategori: 'Bakaran',
      gambar: 'images/bakaran_lele.jpg',
      deskripsi: 'Lele bakar dengan bumbu khas',
    ),
    MenuModel(
      nama: 'Bakaran Bakso',
      harga: 11000,
      kategori: 'Bakaran',
      gambar: 'images/bakaran_bakso.jpg',
      deskripsi: 'Bakso bakar dengan saus spesial',
    ),
    MenuModel(
      nama: 'Bakaran Sayap',
      harga: 12000,
      kategori: 'Bakaran',
      gambar: 'images/bakaran_sayap.jpg',
      deskripsi: 'Sayap ayam bakar dengan bumbu meresap',
    ),
    // GONGSO + NASI
    MenuModel(
      nama: 'Gongso Ayam',
      harga: 23000,
      kategori: 'Gongso',
      gambar: 'images/gongso_ayam.jpg',
      deskripsi: 'Ayam gongso dengan bumbu khas yang pedas',
    ),
    MenuModel(
      nama: 'Gongso Bakso',
      harga: 12000,
      kategori: 'Gongso',
      gambar: 'images/gongso_bakso.jpg',
      deskripsi: 'Bakso gongso dengan kuah pedas gurih',
    ),
    MenuModel(
      nama: 'Gongso Sosis',
      harga: 12000,
      kategori: 'Gongso',
      gambar: 'images/gongso_sosis.jpg',
      deskripsi: 'Sosis gongso dengan bumbu meresap',
    ),
    MenuModel(
      nama: 'Gongso Ati',
      harga: 12000,
      kategori: 'Gongso',
      gambar: 'images/gongso_ati.jpg',
      deskripsi: 'Ati gongso dengan bumbu kaya rasa',
    ),
    MenuModel(
      nama: 'Gongso Telor',
      harga: 12000,
      kategori: 'Gongso',
      gambar: 'images/gongso_telur.jpg',
      deskripsi: 'Telor gongso dengan bumbu pedas manis',
    ),
    MenuModel(
      nama: 'Gongso Sayap',
      harga: 12000,
      kategori: 'Gongso',
      gambar: 'images/gongso_sayap.jpg',
      deskripsi: 'Sayap ayam gongso dengan bumbu meresap',
    ),
    // MINUMAN
    MenuModel(
      nama: 'Es Teh',
      harga: 3000,
      kategori: 'Minuman',
      gambar: 'images/esteh.jpg',
      deskripsi: 'Es teh manis segar',
    ),
    MenuModel(
      nama: 'Es Good Day',
      harga: 3000,
      kategori: 'Minuman',
      gambar: 'images/goodday.jpg',
      deskripsi: 'Es kopi good day yang segar',
    ),
    MenuModel(
      nama: 'Es Milo',
      harga: 4000,
      kategori: 'Minuman',
      gambar: 'images/esmilo.jpg',
      deskripsi: 'Es milo coklat yang nikmat',
    ),
    MenuModel(
      nama: 'Es Hilo',
      harga: 4000,
      kategori: 'Minuman',
      gambar: 'images/eshilo.jpg',
      deskripsi: 'Es hilo susu tinggi kalsium',
    ),
    MenuModel(
      nama: 'Es Susu',
      harga: 4000,
      kategori: 'Minuman',
      gambar: 'images/es_susu.jpg',
      deskripsi: 'Es susu segar dan creamy',
    ),
    MenuModel(
      nama: 'Es Jeruk',
      harga: 5000,
      kategori: 'Minuman',
      gambar: 'images/es_jeruk.jpg',
      deskripsi: 'Es jeruk peras segar',
    ),
  ];

  List<MenuModel> get filteredMenu {
    if (selectedCategory == 'Semua') {
      return menuList;
    }
    return menuList.where((menu) => menu.kategori == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 57, 191, 193),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Hey Foodies!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              'Mau makan apa hari ini?',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, size: 28),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotifikasiPage()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 24, 145, 147),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari makanan...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Category Filter
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildCategoryChip('Semua'),
                _buildCategoryChip('Nasi Goreng'),
                _buildCategoryChip('Penyetan'),
                _buildCategoryChip('Bakaran'),
                _buildCategoryChip('Gongso'),
                _buildCategoryChip('Minuman'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Grid Menu
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: filteredMenu.length,
              itemBuilder: (context, index) {
                return _buildMenuCard(filteredMenu[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    bool isSelected = selectedCategory == category;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(category),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            selectedCategory = category;
          });
        },
        backgroundColor: Colors.white,
        selectedColor: const Color.fromARGB(255, 57, 191, 193),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildMenuCard(MenuModel menu) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailMakananPage(menu: menu),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              child: Image.asset(
                menu.gambar,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 120,
                    color: Colors.grey[300],
                    child: const Icon(Icons.restaurant, size: 50),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rp ${menu.harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 57, 191, 193),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
