import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'presensipage.dart';  // Pastikan halaman PresensiPage sudah diimpor

class HomePage extends StatefulWidget {
  final String namaPanjang;
  final String username;
  final int idSiswa;
  final String? waktuMasuk;
  final String? waktuPulang;
  final bool isPresensiHadir;

  const HomePage({super.key, 
    required this.namaPanjang,
    required this.username,
    required this.idSiswa,
    this.waktuMasuk,
    this.waktuPulang,
    this.isPresensiHadir = false,
    });

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String waktuMasuk = '';
  String waktuPulang = '';
  bool isPresensiHadir = false;

  @override
  void initState() {
    super.initState();
    if (widget.waktuMasuk != null && widget.waktuPulang != null) {
      waktuMasuk = widget.waktuMasuk!;
      waktuPulang = widget.waktuPulang!;
      isPresensiHadir = widget.isPresensiHadir;
    }
  }

  void _goToPresensiPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PresensiPage(
          idSiswa: widget.idSiswa,
          waktuMasuk: waktuMasuk,
          waktuPulang: waktuPulang,
          isPresensiHadir: isPresensiHadir,
          namaPanjang: widget.namaPanjang,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        isPresensiHadir = result['status'] == 'HADIR';
        waktuMasuk = result['jam_masuk'];
        waktuPulang = result['jam_pulang'];
      });
    }
  }

  // Fungsi untuk menekan tombol presensi
  void presensi() {
    setState(() {
      if (!isPresensiHadir) {
        isPresensiHadir = true;
        waktuMasuk = TimeOfDay.now().format(context);
      } else {
        waktuPulang = TimeOfDay.now().format(context);
        isPresensiHadir = false;
      }
      kirimDataAbsensi();
    });
  }

  // Fungsi untuk mengirim data absensi ke server
  void kirimDataAbsensi() async {
    final response = await http.post(
      Uri.parse('http://127.0.0.1:3000/add-absensi'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'id_siswa': widget.idSiswa,
        'tanggal_presensi': DateTime.now().toString().split(' ')[0],
        'jam_masuk': waktuMasuk,
        'jam_pulang': waktuPulang,
        'status_absensi': isPresensiHadir ? 'Hadir' : 'Tidak Hadir',
      }),
    );

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Data absensi berhasil ditambahkan')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal menambah data absensi')));
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool isTablet = screenWidth >= 820 && screenHeight >= 1180;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: Text(
          'Hello, ${widget.namaPanjang}',
          style: TextStyle(
            fontSize: isTablet ? 24 : 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        elevation: 0,
        toolbarHeight: isTablet ? 100 : 60,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            iconSize: isTablet ? 40.0 : 30.0,
            onPressed: () {
              print('Notifikasi Ditekan');
            },
          ),
        ],
      ),
      body: SizedBox.expand(
        child: Container(
          color: const Color(0xFFFFFFFF),
          child: Column(
            children: [
              // Gambar yang akan ditampilkan di bawah navbar
              SizedBox(
                width: screenWidth,
                height: isTablet ? 430 : 230,
                child: Image.asset(
                  'assets/images/StayHome.jpg',
                  fit: BoxFit.cover,
                ),
              ),

              // Card untuk menampilkan biodata
              Container(
                margin: EdgeInsets.all(0),
                child: SizedBox(
                  width: isTablet ? 550 : 320,
                  child: Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                        bottomLeft: Radius.circular(0),
                        bottomRight: Radius.circular(0),
                      ),
                    ),
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: isTablet ? 10 : 10,
                        bottom: isTablet ? 0 : 0,
                        left: isTablet ? 0 : 0,
                        right: isTablet ? 0 : 0
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Biodata',
                            style: TextStyle(
                              fontSize: isTablet ? 24 : 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.purple[900],
                            ),
                          ),
                          SizedBox(height: 10),
                          CircleAvatar(
                            radius: isTablet ? 46 : 36,
                            backgroundImage: AssetImage('assets/images/ASW.png'),
                          ),
                          SizedBox(height: 10),
                          Text(
                            widget.namaPanjang,
                            style: TextStyle(
                              fontSize: isTablet ? 24 : 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.purple[900],
                            ),
                          ),
                          SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: GestureDetector(
                            onTap: _goToPresensiPage,
                              child: Card(
                                margin: EdgeInsets.all(0),
                                color: const Color.fromARGB(255, 255, 64, 207),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    top: isTablet ? 5 : 5,
                                    bottom: isTablet ? 5 : 5,
                                    left: isTablet ? 15 : 15.0,
                                    right: isTablet ? 15 : 15.0,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Status Presensi:',
                                            style: TextStyle(
                                              fontSize: isTablet ? 24 : 14,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            isPresensiHadir ? 'HADIR' : 'TIDAK HADIR',
                                            style: TextStyle(
                                              fontSize: isTablet ? 20 : 12,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Hadir: $waktuMasuk',
                                            style: TextStyle(
                                              fontSize: isTablet ? 21 : 12,
                                              color: Colors.white,
                                            ),
                                          ),
                                          Text(
                                            'Pulang: $waktuPulang',
                                            style: TextStyle(
                                              fontSize: isTablet ? 21 : 12,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(width: 5),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Icon(
                                            Icons.arrow_forward_ios,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),  // Space between the card and menu
              
              // Menu Section
              Container(
                width: screenWidth,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(0),
                    topRight: Radius.circular(0),
                    bottomLeft: Radius.circular(0),
                    bottomRight: Radius.circular(0),
                  ),
                ),
                child: Column(
                  children: [
                    // Align the "Menu" text to the left
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Menu',
                          style: TextStyle(
                            fontSize: isTablet ? 24 : 18,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    // Menu Items
                    Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        _buildMenuItem(Icons.person, 'BIODATA', const Color(0xFFFF5ED7), Colors.white, 24),
                        _buildMenuItem(Icons.credit_card, 'ID CARD', const Color(0xFFA15EFF), Colors.white, 24),
                        _buildMenuItem(Icons.campaign, 'BERITA', const Color(0xFFFF5E9E), Colors.white, 28),
                        _buildMenuItem(Icons.calendar_today, 'PRESENSI', const Color(0xFFFF5E61), Colors.white, 24),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String label, Color avatarBackgroundColor, Color iconColor, double iconSize) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14), // Mengatur jarak hanya horizontal
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: avatarBackgroundColor,
            radius: 30,
            child: Icon(
              icon,
              color: iconColor,
              size: iconSize,  // Mengatur ukuran ikon sesuai parameter
            ),
          ),
          SizedBox(height: 12), // Mengubah jarak antara icon dan label
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
