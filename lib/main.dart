import 'package:flutter/material.dart';

void main() {
  runApp(const DreamCafeApp());
}

class DreamCafeApp extends StatelessWidget {
  const DreamCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sweet & Savory Dream Cafe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD87A96),
          primary: const Color(0xFFD87A96),
          secondary: const Color(0xFFF4A261),
          surface: const Color(0xFFFFF9FA),
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class MenuItemModel {
  String id;
  String nama;
  String kategori;
  String harga;
  String deskripsi;
  IconData icon;
  Color warnaKartu;

  MenuItemModel({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
    required this.icon,
    required this.warnaKartu,
  });
}

class UserProfile {
  static String nama = 'Nama Mahasiswa';
  static String nimEmail = 'NIM: 23010001 | mahasiswa@rokania.ac.id';
}

var daftarMenuGlobal = [
  MenuItemModel(
    id: '1',
    nama: 'Strawberry Cloud Pancake',
    kategori: 'Sweet Dessert',
    harga: 'Rp 28.000',
    deskripsi: 'Pancake lembut tiga lapis dengan krim vanila dan stroberi segar.',
    icon: Icons.cake_rounded,
    warnaKartu: const Color(0xFFFFE4EC),
  ),
  MenuItemModel(
    id: '2',
    nama: 'Creamy Truffle Carbonara',
    kategori: 'Savory Main',
    harga: 'Rp 35.000',
    deskripsi: 'Spaghetti dengan saus krim keju parmesan dan smoked beef.',
    icon: Icons.ramen_dining_rounded,
    warnaKartu: const Color(0xFFFFF0D9),
  ),
  MenuItemModel(
    id: '3',
    nama: 'Matcha Berry Latte',
    kategori: 'Signature Drink',
    harga: 'Rp 22.000',
    deskripsi: 'Perpaduan matcha premium Jepang dengan susu segar.',
    icon: Icons.local_cafe_rounded,
    warnaKartu: const Color(0xFFE3F5E8),
  ),
];

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _handleAuth() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigationPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9FA),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE4EC),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFD87A96), width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD87A96).withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.storefront_rounded, size: 50, color: Color(0xFFD87A96)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Sweet & Savory\nDream Cafe',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF4A353B)),
                ),
                const SizedBox(height: 8),
                Text('Katalog Menu Makanan & Minuman', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                const SizedBox(height: 35),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFFD87A96)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFD87A96)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _handleAuth,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD87A96),
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('Masuk', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var pages = [
      BerandaPage(onChanged: () => setState(() {})),
      TambahEditDataPage(onSaved: () => setState(() => _selectedIndex = 0)),
      const ProfilPage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFFFE4EC),
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: Color(0xFFD87A96)),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle_rounded, color: Color(0xFFD87A96)),
            label: 'Tambah',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded, color: Color(0xFFD87A96)),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class BerandaPage extends StatefulWidget {
  final VoidCallback onChanged;
  const BerandaPage({super.key, required this.onChanged});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9FA),
      appBar: AppBar(
        title: const Text('Beranda Katalog Cafe', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A353B))),
        backgroundColor: const Color(0xFFFFF9FA),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView.builder(
          itemCount: daftarMenuGlobal.length,
          itemBuilder: (context, index) {
            var item = daftarMenuGlobal[index];
            return Card(
              color: Colors.white,
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: item.warnaKartu,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item.icon, color: const Color(0xFF4A353B), size: 30),
                ),
                title: Text(item.nama, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF4A353B))),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(item.kategori, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                    const SizedBox(height: 4),
                    Text(item.harga, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD87A96))),
                  ],
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                onTap: () async {
                  await Navigator.push(context, MaterialPageRoute(builder: (context) => DetailDataPage(item: item)));
                  setState(() {});
                  widget.onChanged();
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class DetailDataPage extends StatelessWidget {
  final MenuItemModel item;
  const DetailDataPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9FA),
      appBar: AppBar(
        title: const Text('Detail Menu', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFFF9FA),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: item.warnaKartu,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(item.icon, size: 80, color: const Color(0xFF4A353B)),
            ),
            const SizedBox(height: 20),
            Text(item.nama, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4A353B))),
            const SizedBox(height: 6),
            Text('${item.kategori}  |  ${item.harga}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFFD87A96))),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 10),
            const Text('Deskripsi:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 6),
            Text(item.deskripsi, style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.4)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus Menu', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                onPressed: () {
                  daftarMenuGlobal.removeWhere((e) => e.id == item.id);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TambahEditDataPage extends StatefulWidget {
  final VoidCallback? onSaved;
  const TambahEditDataPage({super.key, this.onSaved});

  @override
  State<TambahEditDataPage> createState() => _TambahEditDataPageState();
}

class _TambahEditDataPageState extends State<TambahEditDataPage> {
  final _namaCtrl = TextEditingController();
  final _hargaCtrl = TextEditingController();

  void _simpan() {
    if (_namaCtrl.text.isNotEmpty && _hargaCtrl.text.isNotEmpty) {
      daftarMenuGlobal.add(
        MenuItemModel(
          id: DateTime.now().toString(),
          nama: _namaCtrl.text,
          kategori: 'Menu Baru Cafe',
          harga: _hargaCtrl.text,
          deskripsi: 'Menu spesial baru buatan kafe.',
          icon: Icons.fastfood_rounded,
          warnaKartu: const Color(0xFFFFF0D9),
        ),
      );
      if (widget.onSaved != null) widget.onSaved!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9FA),
      appBar: AppBar(
        title: const Text('Tambah Data Menu', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFFF9FA),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _namaCtrl,
              decoration: InputDecoration(
                labelText: 'Nama Menu',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _hargaCtrl,
              decoration: InputDecoration(
                labelText: 'Harga (Contoh: Rp 30.000)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _simpan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD87A96),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Simpan Data', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9FA),
      appBar: AppBar(
        title: const Text('Profil Mahasiswa', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFFF9FA),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFFFE4EC),
              child: Icon(Icons.person_rounded, size: 54, color: Color(0xFFD87A96)),
            ),
            const SizedBox(height: 14),
            Text(UserProfile.nama, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF4A353B))),
            const SizedBox(height: 4),
            Text(UserProfile.nimEmail, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
            const SizedBox(height: 30),
            Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: const Icon(Icons.info_outline, color: Color(0xFFD87A96)),
                title: const Text('Tentang Aplikasi'),
                subtitle: const Text('Sweet & Savory Dream Cafe v1.0'),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                label: const Text('Keluar Aplikasi', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}