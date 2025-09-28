void main() {
  //A.
  var list1 = [1, 2, 3];
  assert(list1.length == 3);
  assert(list1[1] == 2);
  print(list1.length);
  print(list1[1]);

  list1[1] = 1;
  assert(list1[1] == 1);
  print(list1[1]);

  //B.
  final list2 = List<String?>.filled(4, null);

  String nama = list2[1] = "Ghazy Nabil Alghifari";
  String nim = list2[2] = "707012400023";

  print("isi list setelah update $list2");

  assert(list2[1] == nama);
  assert(list2[2] == nim);

  print("data indeks ke 1 : ${list2[1]}");
  print("data indeks ke 2 : ${list2[2]}");
}
