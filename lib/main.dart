import 'package:flutter/material.dart';
import 'pages/student_form_page.dart'; // Mengimpor halaman form siswa

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Siswa', // Judul aplikasi
      debugShowCheckedModeBanner: false, // Menyembunyikan banner debug
      theme: ThemeData(
        primarySwatch: Colors.blue, // Tema warna aplikasi
        visualDensity: VisualDensity
            .adaptivePlatformDensity, // Menyesuaikan density untuk setiap platform
      ),
      home: StudentFormPage(), // Halaman utama adalah StudentFormPage
    );
  }
}
