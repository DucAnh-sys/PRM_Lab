
Future<String> fakeLoading() async {
  await Future.delayed(const Duration(seconds: 1));
  return "Loaded data successfully!";
}

Stream<int> numberStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(const Duration(milliseconds: 300));
    yield i;
  }
}

Future<void> Exe5() async {
  print("Start loading...");
  String result = await fakeLoading();
  print("Result: $result");
  print("Loading finished.");

  String? maybeName;
  String displayName = maybeName ?? "Default Name";
  print("displayName (using ??): $displayName");

  print("maybeName length (using ?): ${maybeName?.length}");

  String? maybeGreeting = "Hello";
  String sureGreeting = maybeGreeting!;
  print("sureGreeting (using !): $sureGreeting");

  print("Stream started:");
  await for (final value in numberStream()) {
    print("  Stream value: $value");
  }
  print("Stream ended.");
}
