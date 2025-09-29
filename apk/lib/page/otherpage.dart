import 'package:flutter/material.dart';
import 'package:uasmobile/auth/login.dart';

// Modifikasi untuk menerima data namaPanjang, username, dan idSiswa
class OtherPage extends StatelessWidget {
  final String namaPanjang;
  final String username;
  final int idSiswa;

  // Konstruktor untuk menerima data dari MainPage
  const OtherPage({super.key, 
    required this.namaPanjang,
    required this.username,
    required this.idSiswa,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool isTablet = screenWidth >= 820 && screenHeight >= 1180;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: Text(
          'Lainnya',
          style: TextStyle(
            fontSize: isTablet ? 24 : 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        elevation: 0,
      ),
      // Mengubah warna background pada body di sini
      body: Container(
        color: const Color(0xFFF3E5F5), // Menyesuaikan warna background body
        child: Column(
          children: [
            // Section dengan background gambar tanpa efek blur
            Container(
              width: screenWidth,
              height: 250,  // Atur tinggi sesuai dengan kebutuhan
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/bg-profil.png'), // Ganti dengan path gambar yang diupload
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                color: Colors.black.withOpacity(0.4), // Efek transparansi hitam
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // CircleAvatar di tengah
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/images/anin.png'), // Ganti dengan path gambar logo sekolah Anda
                      ),
                      SizedBox(height: 12),
                      // Menampilkan nama lengkap yang diteruskan dari MainPage
                      Text(
                        namaPanjang, // Menampilkan nama lengkap yang diteruskan dari MainPage
                        style: TextStyle(
                          fontSize: isTablet ? 24 : 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Section dengan 7 tombol dan padding
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: isTablet ? 10.0 : 10.0,
                  bottom: isTablet ? 10.0 : 10.0,
                  left: isTablet ? 20.0 : 5.0,
                  right: isTablet ? 20.0 : 5.0,
                ),
                child: ListView(
                  children: [
                    _buildMenuItem(Icons.dashboard, 'Control Panel', isTablet),
                    _buildMenuItem(Icons.edit, 'Edit Profil', isTablet),
                    _buildMenuItem(Icons.lock, 'Ubah Password', isTablet),
                    _buildMenuItem(Icons.phone_android, 'Perangkat Seluler', isTablet),
                    _buildMenuItem(Icons.feedback, 'Kritik dan Saran', isTablet),
                    _buildMenuItem(Icons.info, 'Tentang Aplikasi', isTablet),
                    _buildMenuItem(Icons.exit_to_app, 'Logout', isTablet, () {
                      // Aksi ketika logout ditekan, kembali ke halaman login
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi untuk membuat item menu dengan rounded corners dan margin dinamis berdasarkan isTablet
  Widget _buildMenuItem(IconData icon, String label, bool isTablet, [VoidCallback? onTap]) {
    return Card(
      margin: EdgeInsets.only(
        top: isTablet ? 10.0 : 5.0,
        bottom: isTablet ? 10.0 : 4.0,
        left: isTablet ? 20.0 : 3.0,
        right: isTablet ? 20.0 : 3.0,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0), // Mengatur rounded corners
      ),
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: const Color.fromARGB(255, 0, 0, 0), size: isTablet ? 40.0 : 18.0),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
        ),
        onTap: onTap ?? () {
          // Default action if no onTap is provided
          print('Navigating to $label');
        },
      ),
    );
  }
}
