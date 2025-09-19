import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Data Siswa',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StudentFormPage(),
    );
  }
}

class StudentFormPage extends StatefulWidget {
  const StudentFormPage({super.key});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();

  int _currentStep = 0;

  // Controllers
  final TextEditingController nisnController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  String? jenisKelamin;
  String? agama;
  final TextEditingController tempatLahirController = TextEditingController();
  DateTime? tanggalLahir;
  final TextEditingController tanggalLahirController = TextEditingController();

  final TextEditingController noHpController = TextEditingController();
  final TextEditingController nikController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();

  final TextEditingController namaAyahController = TextEditingController();
  final TextEditingController namaIbuController = TextEditingController();
  final TextEditingController namaWaliController = TextEditingController();
  final TextEditingController alamatOrtuController = TextEditingController();

  final TextEditingController jurusanController = TextEditingController();
  final TextEditingController kelasController = TextEditingController();
  String? semester;
  String? status;

  void _pickTanggalLahir() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: tanggalLahir ?? DateTime(2005),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        tanggalLahir = picked;
        tanggalLahirController.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        return nisnController.text.length == 10 &&
            namaController.text.isNotEmpty &&
            jenisKelamin != null &&
            agama != null &&
            tempatLahirController.text.isNotEmpty &&
            tanggalLahir != null;
      case 1:
        if (noHpController.text.length < 12 ||
            noHpController.text.length > 15 ||
            !RegExp(r'^\d+$').hasMatch(noHpController.text)) {
          return false;
        }
        if (nikController.text.length != 16) {
          return false;
        }
        if (alamatController.text.isEmpty) {
          return false;
        }
        return true;
      case 2:
        if (namaAyahController.text.isEmpty || namaIbuController.text.isEmpty) {
          return false;
        }
        return true;
      case 3:
        return true; // Konfirmasi step selalu valid
      case 4:
        return jurusanController.text.isNotEmpty &&
            kelasController.text.isNotEmpty &&
            semester != null &&
            status != null;
      default:
        return false;
    }
  }

  void _continue() {
    if (_validateCurrentStep()) {
      if (_currentStep < 4) {
        setState(() => _currentStep += 1);
      } else {
        _submitAllData();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mohon lengkapi form dengan benar')),
      );
    }
  }

  void _cancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    }
  }

  void _submitAllData() {
    Map<String, dynamic> studentData = {
      'nisn': nisnController.text,
      'nama': namaController.text,
      'jenis_kelamin': jenisKelamin,
      'agama': agama,
      'tempat_lahir': tempatLahirController.text,
      'tanggal_lahir': tanggalLahir?.toIso8601String(),
      'no_hp': noHpController.text,
      'nik': nikController.text,
      'alamat': alamatController.text,
      'nama_ayah': namaAyahController.text,
      'nama_ibu': namaIbuController.text,
      'nama_wali': namaWaliController.text,
      'alamat_ortu': alamatOrtuController.text,
      'jurusan': jurusanController.text,
      'kelas': kelasController.text,
      'semester': semester,
      'status': status,
      // tanggal_daftar dihilangkan
    };

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudentDetailPage(studentData: studentData),
      ),
    );

    _resetForm();
  }

  void _resetForm() {
    nisnController.clear();
    namaController.clear();
    jenisKelamin = null;
    agama = null;
    tempatLahirController.clear();
    tanggalLahir = null;
    tanggalLahirController.clear();
    noHpController.clear();
    nikController.clear();
    alamatController.clear();
    namaAyahController.clear();
    namaIbuController.clear();
    namaWaliController.clear();
    alamatOrtuController.clear();
    jurusanController.clear();
    kelasController.clear();
    semester = null;
    status = null;

    setState(() {
      _currentStep = 0;
    });
  }

  @override
  void dispose() {
    nisnController.dispose();
    namaController.dispose();
    tempatLahirController.dispose();
    tanggalLahirController.dispose();
    noHpController.dispose();
    nikController.dispose();
    alamatController.dispose();
    namaAyahController.dispose();
    namaIbuController.dispose();
    namaWaliController.dispose();
    alamatOrtuController.dispose();
    jurusanController.dispose();
    kelasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Data Siswa'),
      ),
      body: Form(
        key: _formKey,
        child: Stepper(
          currentStep: _currentStep,
          onStepContinue: _continue,
          onStepCancel: _cancel,
          steps: [
            Step(
              title: const Text('Data Siswa'),
              isActive: _currentStep >= 0,
              content: Column(
                children: [
                  TextFormField(
                    controller: nisnController,
                    decoration: const InputDecoration(labelText: 'NISN'),
                    maxLength: 10,
                    keyboardType: TextInputType.number,
                  ),
                  TextFormField(
                    controller: namaController,
                    decoration: const InputDecoration(labelText: 'Nama Lengkap'),
                  ),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Jenis Kelamin'),
                    initialValue: jenisKelamin,
                    items: const [
                      DropdownMenuItem(value: 'Laki-laki', child: Text('Laki-laki')),
                      DropdownMenuItem(value: 'Perempuan', child: Text('Perempuan')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        jenisKelamin = value;
                      });
                    },
                  ),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Agama'),
                    initialValue: agama,
                    items: const [
                      DropdownMenuItem(value: 'Islam', child: Text('Islam')),
                      DropdownMenuItem(value: 'Kristen', child: Text('Kristen')),
                      DropdownMenuItem(value: 'Katolik', child: Text('Katolik')),
                      DropdownMenuItem(value: 'Hindu', child: Text('Hindu')),
                      DropdownMenuItem(value: 'Budha', child: Text('Budha')),
                      DropdownMenuItem(value: 'Konghucu', child: Text('Konghucu')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        agama = value;
                      });
                    },
                  ),
                  TextFormField(
                    controller: tempatLahirController,
                    decoration: const InputDecoration(labelText: 'Tempat Lahir'),
                  ),
                  TextFormField(
                    readOnly: true,
                    controller: tanggalLahirController,
                    decoration: InputDecoration(
                      labelText: 'Tanggal Lahir',
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: _pickTanggalLahir,
                      ),
                    ),
                    onTap: _pickTanggalLahir,
                  ),
                ],
              ),
            ),
            Step(
              title: const Text('Kontak & Identitas'),
              isActive: _currentStep >= 1,
              content: Column(
                children: [
                  TextFormField(
                    controller: noHpController,
                    decoration: const InputDecoration(labelText: 'No. Telp./HP'),
                    keyboardType: TextInputType.phone,
                    maxLength: 15,
                  ),
                  TextFormField(
                    controller: nikController,
                    decoration: const InputDecoration(labelText: 'NIK'),
                    maxLength: 16,
                    keyboardType: TextInputType.number,
                  ),
                  TextFormField(
                    controller: alamatController,
                    decoration: const InputDecoration(labelText: 'Alamat Lengkap'),
                    maxLines: 3,
                  ),
                ],
              ),
            ),
            Step(
              title: const Text('Orang Tua / Wali'),
              isActive: _currentStep >= 2,
              content: Column(
                children: [
                  TextFormField(
                    controller: namaAyahController,
                    decoration: const InputDecoration(labelText: 'Nama Ayah'),
                  ),
                  TextFormField(
                    controller: namaIbuController,
                    decoration: const InputDecoration(labelText: 'Nama Ibu'),
                  ),
                  TextFormField(
                    controller: namaWaliController,
                    decoration: const InputDecoration(labelText: 'Nama Wali (Opsional)'),
                  ),
                  TextFormField(
                    controller: alamatOrtuController,
                    decoration: const InputDecoration(labelText: 'Alamat Orang Tua/Wali'),
                  ),
                ],
              ),
            ),
            Step(
              title: const Text('Konfirmasi'),
              isActive: _currentStep >= 3,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('NISN: ${nisnController.text}'),
                  Text('Nama: ${namaController.text}'),
                  Text('Jenis Kelamin: $jenisKelamin'),
                  Text('Agama: $agama'),
                  Text('Tempat Lahir: ${tempatLahirController.text}'),
                  Text('Tanggal Lahir: ${tanggalLahir == null ? '' : '${tanggalLahir!.day}/${tanggalLahir!.month}/${tanggalLahir!.year}'}'),
                  Text('No HP: ${noHpController.text}'),
                  Text('NIK: ${nikController.text}'),
                  Text('Alamat: ${alamatController.text}'),
                  const SizedBox(height: 10),
                  Text('Nama Ayah: ${namaAyahController.text}'),
                  Text('Nama Ibu: ${namaIbuController.text}'),
                  Text('Nama Wali: ${namaWaliController.text}'),
                  Text('Alamat Orang Tua/Wali: ${alamatOrtuController.text}'),
                ],
              ),
            ),
            Step(
              title: const Text('Data Tambahan'),
              isActive: _currentStep >= 4,
              content: Column(
                children: [
                  TextFormField(
                    controller: jurusanController,
                    decoration: const InputDecoration(labelText: 'Jurusan'),
                  ),
                  TextFormField(
                    controller: kelasController,
                    decoration: const InputDecoration(labelText: 'Kelas'),
                    maxLength: 5,
                  ),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Semester'),
                    initialValue: semester,
                    items: const [
                      DropdownMenuItem(value: 'Ganjil', child: Text('Ganjil')),
                      DropdownMenuItem(value: 'Genap', child: Text('Genap')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        semester = value;
                      });
                    },
                  ),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Status'),
                    initialValue: status,
                    items: const [
                      DropdownMenuItem(value: 'Aktif', child: Text('Aktif')),
                      DropdownMenuItem(value: 'Cuti', child: Text('Cuti')),
                      DropdownMenuItem(value: 'Drop Out', child: Text('Drop Out')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        status = value;
                      });
                    },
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

class StudentDetailPage extends StatelessWidget {
  final Map<String, dynamic> studentData;

  const StudentDetailPage({super.key, required this.studentData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Data Siswa')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: studentData.entries.map((entry) {
            String key = entry.key.replaceAll('_', ' ').toUpperCase();
            String value = entry.value?.toString() ?? '-';

            // Format tanggal dari ISO string jadi DD/MM/YYYY
            if (key.contains("TANGGAL") && entry.value != null) {
              try {
                DateTime dt = DateTime.parse(entry.value);
                value = '${dt.day}/${dt.month}/${dt.year}';
              } catch (_) {}
            }

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      '$key:',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: Text(
                      value,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}