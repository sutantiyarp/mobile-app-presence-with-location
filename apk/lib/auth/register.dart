import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// Import halaman Login

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Fungsi untuk menangani proses registrasi
  Future<void> _register() async {
    final response = await http.post(
      Uri.parse('http://127.0.0.1:3000/register'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'email': _emailController.text,
        'password': _passwordController.text,
      }),
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pendaftaran berhasil!')),
      );
      Navigator.pop(context); // Kembali ke halaman login setelah berhasil
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pendaftaran gagal!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool isTablet = screenWidth >= 820 && screenHeight >= 1180;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Colors.purple[50], // Warna latar belakang
        ),
        padding: EdgeInsets.only(
          top: isTablet ? 20.0 : 60.0, // Menambahkan margin pada teks
          left: 10.0,
          right: 10.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Mengatur posisi kolom agar di tengah
          children: <Widget>[
            Center(
              child: Image.asset(
                'assets/images/ASW.png', // Ganti dengan path gambar yang sesuai
                height: isTablet ? 100 : 200, // Sesuaikan ukuran gambar
              ),
            ),
            SizedBox(height: isTablet ? 50 : 10),
            Align(
              alignment: Alignment.center, // Menempatkan teks di tengah
              child: Text(
                'Daftar',
                style: TextStyle(
                  fontSize: isTablet ? 48 : 28,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
            ),
            SizedBox(height: isTablet ? 60 : 20),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle: TextStyle(
                  color: Colors.purple[900],
                  fontSize: isTablet ? 30 : 13,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                prefixIcon: Icon(Icons.email, color: Colors.purple[900]),
              ),
              style: TextStyle(fontSize: isTablet ? 30 : 18),
            ),
            SizedBox(height: isTablet ? 40 : 20),
            TextField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Password',
                labelStyle: TextStyle(
                  color: Colors.purple[900],
                  fontSize: isTablet ? 30 : 13,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                prefixIcon: Icon(Icons.lock, color: Colors.purple[900]),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: Colors.purple[900],
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              style: TextStyle(fontSize: isTablet ? 30 : 18),
            ),
            SizedBox(height: isTablet ? 40 : 20),
            TextField(
              controller: _confirmPasswordController,
              obscureText: !_isConfirmPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Ulangi Password',
                labelStyle: TextStyle(
                  color: Colors.purple[900],
                  fontSize: isTablet ? 30 : 13,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                prefixIcon: Icon(Icons.lock, color: Colors.purple[900]),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: Colors.purple[900],
                  ),
                  onPressed: () {
                    setState(() {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    });
                  },
                ),
              ),
              style: TextStyle(fontSize: isTablet ? 30 : 18),
            ),
            SizedBox(height: isTablet ? 70 : 30),
            ElevatedButton(
              onPressed: _register,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: isTablet ? 25 : 20, horizontal: isTablet ? 80 : 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
                elevation: 5,
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
              child: Text(
                'Daftar',
                style: TextStyle(
                  fontSize: isTablet ? 30 : 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: isTablet ? 40 : 20),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Kembali ke halaman login
              },
              child: Text(
                'Sudah punya akun? Login',
                style: TextStyle(
                  fontSize: isTablet ? 18 : 14, // Menyesuaikan ukuran font untuk tablet
                  fontWeight: isTablet ? FontWeight.bold : FontWeight.normal, // Menyesuaikan ketebalan font
                  color: Colors.purple[900], // Menyesuaikan warna teks
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
