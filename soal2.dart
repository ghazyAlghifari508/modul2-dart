void main() {
  // Data awal
  var prodi = {
    'Sistem Informasi',
    'Teknologi Rekayasa Multimedia',
    'Sistem Informasi Kota Cerdas',
    'Sistem Informasi',
  };
  print('Data awal prodi: $prodi');

  // Menyalin ke Set bertipe String
  Set<String> prodiSet = prodi;
  print('Set setelah penyalinan: $prodiSet');

  // Menambahkan data dengan .add()
  prodiSet.add('Nama: Ghazy Nabil Alghifari');
  print('Setelah .add(): $prodiSet');

  // Menambahkan beberapa data sekaligus dengan .addAll()
  prodiSet.addAll({'Kelas: 48-03', 'NIM: 707012400023'});
  print('Setelah .addAll(): $prodiSet');
}
