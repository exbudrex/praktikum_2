import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Aktivitas 2',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

// MainPage: Mengelola Bottom Navigation Bar untuk berpindah layar
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 2; // Default langsung membuka ProfileScreen untuk mempermudah cek hasil

  final List<Widget> _screens = [
    const HomeScreen(),    // Screen 1
    const MovieScreen(),   // Screen 2
    const ProfileScreen(), // Screen 3
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF3EA6FE), // Warna biru terang sesuai gambar mock-up
        selectedItemColor: Colors.black,          // Item aktif berwarna hitam
        unselectedItemColor: Colors.black54,      // Item tidak aktif berwarna hitam pudar
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,      // Menjaga background warna tetap solid
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_creation),
            label: 'Movie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN HOME ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.8, 
          ),
          itemCount: 6, 
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://picsum.photos/seed/${index + 1}/300/400',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.image, size: 50, color: Colors.grey),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// --- HALAMAN MOVIE ---
class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://picsum.photos/seed/movie/400/600',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.image, size: 100, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: 200,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE0E0E0),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  'Play',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- HALAMAN PROFILE (DATA DATA SUDAH DIPERBARUI) ---
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. Background lengkungan biru muda di atas dan bawah
          Positioned.fill(
            child: CustomPaint(
              painter: BackgroundPainter(),
            ),
          ),
          
          // 2. Konten Data Profil
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 16),
                // Judul Atas
                const Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'serif',
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 32),
                
                // Foto / Avatar Lingkaran Profil
                Center(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F7FF),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black12, width: 1),
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      size: 70,
                      color: Color(0xFF3EA6FE),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                
                // Daftar Informasi dengan Garis Pembatas
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(), // Mematikan scroll agar rapi statis
                    children: [
                      _buildProfileItem(Icons.person_outline, "Mohamad Ferdiansyah"),
                      _buildProfileItem(Icons.phone_outlined, "1462300143"),
                      _buildProfileItem(Icons.mail_outline, "mohamadferdiansyah2003@gmail.com"),
                      _buildProfileItem(Icons.location_on_outlined, "Surabaya"),
                      _buildProfileItem(Icons.camera_alt_outlined, "pab2025"),
                      const Divider(height: 1, color: Colors.black12), // Garis penutup paling bawah
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi Helper untuk membuat baris detail item profil
  Widget _buildProfileItem(IconData icon, String value) {
    return Column(
      children: [
        const Divider(height: 1, color: Colors.black12), // Garis pembatas horizontal
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFF3EA6FE), size: 28), // Ikon Berwarna Biru
              const SizedBox(width: 24),
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'serif',
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis, // Menghindari overflow jika teks terlalu panjang
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Custom Painter untuk menggambar bentuk oval melengkung di latar belakang
class BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFEAF3FF) // Warna biru pastel transparan lembut
      ..style = PaintingStyle.fill;

    // Pola Lengkungan Atas
    final topPath = Path();
    topPath.lineTo(0, size.height * 0.14);
    topPath.quadraticBezierTo(
      size.width / 2, 
      size.height * 0.30, 
      size.width, 
      size.height * 0.14
    );
    topPath.lineTo(size.width, 0);
    topPath.close();
    canvas.drawPath(topPath, paint);

    // Pola Lengkungan Bawah
    final bottomPath = Path();
    bottomPath.moveTo(0, size.height);
    bottomPath.lineTo(0, size.height * 0.86);
    bottomPath.quadraticBezierTo(
      size.width / 2, 
      size.height * 0.70, 
      size.width, 
      size.height * 0.86
    );
    bottomPath.lineTo(size.width, size.height);
    bottomPath.close();
    canvas.drawPath(bottomPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}