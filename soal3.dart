void main() {
  // Map awal
  var identitas = {'Nama': 'Nama Saidara', 'NIM': '12143123', 'Kelas': 'A'};

  var kampus = {
    1: 'Sistem Informasi Kota Cerdas',
    2: 'FITT',
    3: 'Tel-U',
    'Kampus': 1,
  };

  print('Identitas awal: $identitas');
  print('Kampus awal: $kampus');

  // Membuat Map baru dari identitas
  var mhs1 = Map<String, String>.from(
    identitas.map((key, value) => MapEntry(key, value.toString())),
  );

  mhs1['Nama'] = 'Deidara';
  mhs1['NIM'] = '11101013103';
  mhs1['Kota'] = 'Bandung';

  // Menambahkan Asal Sekolah
  mhs1['Asal Sekolah'] = 'SMA Negeri 1 Bandung';

  // Membuat Map baru dari kampus
  var mhs2 = Map<dynamic, String>.from(
    kampus.map((key, value) => MapEntry(key, value.toString())),
  );

  mhs2[2] = 'Fakultas Ilmu Terapan';
  mhs2[10] = 'Telkom University';
  mhs2[18] = 'Kampus Utama';

  // Menambahkan Asal Kota Saudara
  mhs2['Asal Kota Saudara'] = 'Bandung';

  // Cetak hasil akhir
  print('Data mhs1 akhir: $mhs1');
  print('Data mhs2 akhir: $mhs2');
}
