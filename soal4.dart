void main() {
  // Bagian A
  List<int?> list1 = [1, 2, 3];
  var list2 = [0, ...list1];

  print(list1);
  print(list2);
  print(list2.length);

  // Bagian B
  List<int?> list_1 = list1;
  list_1 = [2, 1, null];
  print(list_1);

  var list3 = [0, ...?list1];
  print(list3);
  print(list3.length);

  // Bagian D - NIM
  var nim = [7, 0, 7, 0, 1, 2, 4, 0, 0, 0, 2, 3];
  print('NIM: $nim');
}
