import 'dart:collection';

void main() {
  // Bagian awal
  Queue<String> antrian = Queue<String>();
  antrian.addAll(['Budi', 'Ani', 'Citra']);

  print('Daftar antrian awal:');
  print(antrian);

  // Bagian B
  antrian.add('Dewi');
  antrian.addFirst('Eko');

  print('\nAntrian setelah penambahan data:');
  print(antrian);

  // Bagian D - Queue baru untuk NIM
  Queue<int> nimQueue = Queue<int>();
  nimQueue.addAll([7, 0, 7, 0, 1, 2, 4, 0, 0, 0, 2, 3]);

  print('\nQueue NIM awal:');
  print(nimQueue);

  print('\nProses mengeluarkan elemen satu per satu:');
  while (nimQueue.isNotEmpty) {
    var removed = nimQueue.removeFirst();
    print('Mengeluarkan: $removed');
  }

  print('\nQueue setelah kosong:');
  print(nimQueue);
}
