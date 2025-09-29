import 'package:flutter/material.dart';

class SchoolPage extends StatelessWidget {
  const SchoolPage({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool isTablet = screenWidth >= 820 && screenHeight >= 1180;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: Text(
          'Info Sekolah',
          style: TextStyle(
            fontSize: isTablet ? 24 : 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        elevation: 0,
      ),
      body: Container(
        color: const Color(0xFFF3E5F5), // Menambahkan warna background body
        child: Column(
          children: [
            // Section dengan background gambar tanpa efek blur
            Container(
              width: screenWidth,
              height: 250,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/bg-profil.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                color: Colors.black.withOpacity(0.4),  // Optional: bisa diganti atau dihapus
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/images/sekolah.png'),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'SMA Kristen Petra 2',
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

            // Section pertama - 4 box (2 kiri atas-bawah, 2 kanan atas-bawah)
            Padding(
              padding: EdgeInsets.only(
                    top: isTablet ? 10.0 : 14.0,
                    bottom: isTablet ? 10.0 : 6.0,
                    left: isTablet ? 20.0 : 8.0,
                    right: isTablet ? 20.0 : 8.0,
                  ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _buildInfoBox('Kepala Sekolah', 'Tuti Werdiningsih', const Color(0xFFFF5ED7), 180, 70, isTablet),
                        SizedBox(height: 8),
                        _buildInfoBox('Peserta Didik', 'Jumlah: 2250', const Color(0xFFFF5E61), 180, 70, isTablet),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      children: [
                        _buildInfoBox('Tenaga Kependidikan', 'Jumlah: 156', const Color(0xFF7614FF), 180, 70, isTablet),
                        SizedBox(height: 8),
                        _buildInfoBox('Tenaga Teknis', 'Jumlah: 16', const Color(0xFFFF5ED7), 180, 70, isTablet),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Section kedua - Box dengan Email, Alamat, dan No Telepon
            Padding(
              padding: EdgeInsets.only(
                    top: isTablet ? 10.0 : 5.0,
                    bottom: isTablet ? 10.0 : 5.0,
                    left: isTablet ? 20.0 : 0.0,
                    right: isTablet ? 20.0 : 0.0,
                  ),
              child: Container(
                padding: EdgeInsets.only(
                    top: isTablet ? 10.0 : 10.0,
                    bottom: isTablet ? 10.0 : 10.0,
                    left: isTablet ? 20.0 : 22.0,
                    right: isTablet ? 20.0 : 22.0,
                  ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Periode Aktif:   Genap, 2025/2026', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('NPSN:   20282326'),
                    Text('Email:   namasekolah@email.com'),
                    Text('Alamat:  jl. nama alamat nomor berapa kecamatan'),
                    Text('No Telp:  082313458234'),
                    Text('No Fax:   34198732391'),
                    Text('Website:  websitesekolahapa'),
                  ],
                ),
              ),
            ),

            // Section ketiga - 3 box dengan icon dan teks bersebelahan
            Padding(
              padding: EdgeInsets.only(
                    top: isTablet ? 10.0 : 10.0,
                    bottom: isTablet ? 10.0 : 10.0,
                    left: isTablet ? 20.0 : 10.0,
                    right: isTablet ? 20.0 : 10.0,
                  ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: _buildContactBox(Icons.phone, 'Telepon', isTablet)),
                  SizedBox(width: 5),
                  Expanded(child: _buildContactBox(Icons.email, 'Email', isTablet)),
                  SizedBox(width: 5),
                  Expanded(child: _buildContactBox(Icons.web, 'Website', isTablet)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi untuk membuat box informasi dengan label dan data
  Widget _buildInfoBox(String label, String data, Color textColor, double width, double height, bool isTablet) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.only(
        top: isTablet ? 10.0 : 10.0,
        bottom: isTablet ? 10.0 : 0.0,
        left: isTablet ? 20.0 : 10.0,
        right: isTablet ? 20.0 : 10.0,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.12),
            spreadRadius: 1,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: textColor,
            ),
          ),
          SizedBox(height: 4),
          Text(
            data,
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi untuk membuat box kontak (Telepon, Email, Website) dengan icon dan teks berdampingan
  Widget _buildContactBox(IconData icon, String label, bool isTablet) {
    return Container(
      width: 70,
      height: 40,
      padding: EdgeInsets.only(
        top: isTablet ? 10.0 : 6.0,
        bottom: isTablet ? 10.0 : 6.0,
        left: isTablet ? 20.0 : 2.0,
        right: isTablet ? 20.0 : 2.0,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.12),
            spreadRadius: 1,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color.fromARGB(255, 0, 0, 0), size: isTablet ? 30 : 24),
          SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
          ),
        ],
      ),
    );
  }
}
