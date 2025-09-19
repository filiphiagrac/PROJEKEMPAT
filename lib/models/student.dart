class Student {
  final String nisn;
  final String nama;
  final String jenisKelamin;
  final String agama;
  final String tempatLahir;
  final DateTime tanggalLahir;
  final String noHp;
  final String nik;
  final String alamat;
  final String namaAyah;
  final String namaIbu;
  final String? namaWali;
  final String alamatOrtu;

  Student({
    required this.nisn,
    required this.nama,
    required this.jenisKelamin,
    required this.agama,
    required this.tempatLahir,
    required this.tanggalLahir,
    required this.noHp,
    required this.nik,
    required this.alamat,
    required this.namaAyah,
    required this.namaIbu,
    this.namaWali,
    required this.alamatOrtu,
  });

  // Contoh method untuk konversi Student ke Map (misal untuk simpan ke database)
  Map<String, dynamic> toMap() {
    return {
      'nisn': nisn,
      'nama': nama,
      'jenisKelamin': jenisKelamin,
      'agama': agama,
      'tempatLahir': tempatLahir,
      'tanggalLahir': tanggalLahir.toIso8601String(),
      'noHp': noHp,
      'nik': nik,
      'alamat': alamat,
      'namaAyah': namaAyah,
      'namaIbu': namaIbu,
      'namaWali': namaWali,
      'alamatOrtu': alamatOrtu,
    };
  }

  // Contoh factory constructor untuk buat Student dari Map
  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      nisn: map['nisn'],
      nama: map['nama'],
      jenisKelamin: map['jenisKelamin'],
      agama: map['agama'],
      tempatLahir: map['tempatLahir'],
      tanggalLahir: DateTime.parse(map['tanggalLahir']),
      noHp: map['noHp'],
      nik: map['nik'],
      alamat: map['alamat'],
      namaAyah: map['namaAyah'],
      namaIbu: map['namaIbu'],
      namaWali: map['namaWali'],
      alamatOrtu: map['alamatOrtu'],
    );
  }
}
