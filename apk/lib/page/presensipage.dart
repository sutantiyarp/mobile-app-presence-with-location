import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart'; // Untuk mendapatkan lokasi terkini
import 'package:http/http.dart' as http;
import 'dart:convert';

class PresensiPage extends StatefulWidget {
  final int idSiswa;
  final String waktuMasuk;
  final String waktuPulang;
  final bool isPresensiHadir;
  final String namaPanjang; // Tambahkan variabel untuk nama lengkap

  const PresensiPage({super.key, 
    required this.idSiswa,
    required this.waktuMasuk,
    required this.waktuPulang,
    required this.isPresensiHadir,
    required this.namaPanjang, // Menerima nama lengkap
  });

  @override
  _PresensiPageState createState() => _PresensiPageState();
}

class _PresensiPageState extends State<PresensiPage> {
  String latLng = "Lokasi belum tersedia"; // Menyimpan lat/lng
  String waktuMasuk = '';
  String waktuPulang = '';
  bool isPresensiHadir = false;
  bool isJamMasukTercatat = false; // Menandakan apakah jam masuk sudah tercatat
  bool isJamPulangTercatat = false; // Menandakan apakah jam pulang sudah tercatat

  @override
  void initState() {
    super.initState();
    // Initialize with the values passed from HomePage
    waktuMasuk = widget.waktuMasuk;
    waktuPulang = widget.waktuPulang;
    isPresensiHadir = widget.isPresensiHadir;
    _getCurrentLocation();
  }

  // Fungsi untuk mendapatkan lokasi terkini
  void _getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    setState(() {
      latLng = "Latitude: ${position.latitude}, Longitude: ${position.longitude}";
    });
  }

  // Fungsi untuk mengirimkan data presensi ke server
  void _sendPresensiToServer(String jamMasuk, String jamPulang) async {
    final response = await http.post(
      Uri.parse('http://127.0.0.1:3000/add-absensi'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'id_siswa': widget.idSiswa,
        'tanggal_presensi': DateTime.now().toString().split(' ')[0],
        'jam_masuk': jamMasuk,
        'jam_pulang': jamPulang,
        'status_absensi': 'Hadir', // Ganti sesuai dengan status absensi
      }),
    );

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Presensi berhasil ditambahkan')));
      setState(() {
        isPresensiHadir = true;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal menambah data presensi')));
    }
  }

  // Fungsi untuk mengatur waktu hadir dan waktu pulang
  void _setPresensiTimes() async {
    // Jika jam masuk belum tercatat
    if (!isJamMasukTercatat) {
      // Ambil waktu sekarang untuk jam masuk
      final now = TimeOfDay.now();
      String jamMasuk = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
      setState(() {
        waktuMasuk = jamMasuk;
        isJamMasukTercatat = true; // Tandai bahwa jam masuk sudah tercatat
        isPresensiHadir = true; // Ubah status menjadi HADIR
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Jam Masuk Tercatat: $waktuMasuk')));
    } 
    // Jika jam masuk sudah tercatat, maka lanjutkan ke jam pulang
    else if (!isJamPulangTercatat) {
      // Ambil waktu sekarang untuk jam pulang
      final nowPulang = TimeOfDay.now();
      String jamPulang = "${nowPulang.hour.toString().padLeft(2, '0')}:${nowPulang.minute.toString().padLeft(2, '0')}";
      setState(() {
        waktuPulang = jamPulang;
        isJamPulangTercatat = true; // Tandai bahwa jam pulang sudah tercatat
      });

      // Kirim data presensi ke backend setelah jam masuk dan jam pulang tercatat
      _sendPresensiToServer(waktuMasuk, waktuPulang);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Jam Pulang Tercatat: $waktuPulang')));
    }
  }

  @override
  Widget build(BuildContext context) {
    String currentDate = DateTime.now().toString().split(' ')[0]; // Mendapatkan tanggal saat ini

    return Scaffold(
      appBar: AppBar(
        title: Text('Presensi Page'),
        backgroundColor: const Color.fromARGB(255, 255, 64, 207),
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // Ikon panah kiri
          onPressed: () {
            // Mengirimkan data kembali ke halaman sebelumnya (HomePage)
            Navigator.pop(context, {
              'status': isPresensiHadir ? 'HADIR' : 'TIDAK HADIR',
              'jam_masuk': waktuMasuk,
              'jam_pulang': waktuPulang,
            });
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nama Lengkap: ${widget.namaPanjang}', // Menampilkan nama lengkap
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              latLng,  // Menampilkan lat/lng
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              'Status Presensi: ${isPresensiHadir ? 'HADIR' : 'TIDAK HADIR'}',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              'Jam Masuk: $waktuMasuk',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              'Jam Pulang: $waktuPulang',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              'Tanggal: $currentDate', // Menampilkan tanggal
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 30),
            Center(  // Membuat tombol presensi berada di tengah
              child: ElevatedButton(
                onPressed: _setPresensiTimes,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 50),
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                child: Text(isJamMasukTercatat ? 'Tekan untuk Jam Pulang' : 'Tekan untuk Jam Masuk'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
