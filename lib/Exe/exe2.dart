void Exe2(){
  List<int> list = [1,2,3,4,5];

  print("List: $list");
  print("List length: ${list.length}");
  print("List first element: ${list[0]}");
  print("List last element: ${list[list.length - 1]}");

  list.add(6);
  print("List after adding 6: $list");

  list.removeAt(0);
  print("List after removing first element: $list");

  list.remove(5);
  print("List after removing 5: $list");

  int a = 10;
  int b = 20;
  print("a + b = ${a + b}");
  print("a - b = ${a - b}");
  print("a * b = ${a * b}");
  print("a / b = ${a / b}");

  Set<int> set = {1,2,3,4,5};
  print("Set: $set");
  print("Set length: ${set.length}");
  print("Set first element: ${set.elementAt(0)}");
  set.add(6);
  print("Set after adding 6: $set");
  set.remove(1);
  print("Set after removing 1: $set");

  Map<String, int> map = {
    "Nam": 8,
    "Duong" : 9,
    "Hoang" :10
  };

  print("List students mark: $map");
  print("Nam mark: ${map["Nam"]}");
}