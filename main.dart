from pathlib import Path

# Dart program content
dart_code = """import 'dart:io';

void main() async {
  // =============== STRING MANIPULATION ==================
  print("Enter a string:");
  String input = stdin.readLineSync() ?? "";

  // Concatenation
  String greeting = "Hello, " + input;

  // Interpolation
  String interpolated = "Your input was: $input";

  // Substring extraction
  String substring = input.length > 3 ? input.substring(0, 3) : input;

  // Case conversion
  String upper = input.toUpperCase();
  String lower = input.toLowerCase();

  // Reverse string
  String reversed = input.split('').reversed.join();

  // String length
  int length = input.length;

  // Display string results
  print("\\n=== String Manipulation ===");
  print("Concatenation: $greeting");
  print("Interpolation: $interpolated");
  print("Substring (first 3 chars): $substring");
  print("Uppercase: $upper");
  print("Lowercase: $lower");
  print("Reversed: $reversed");
  print("Length: $length");

  // =============== COLLECTIONS ==================
  print("\\n=== Collections Demo ===");

  // List (allows duplicates, maintains order)
  List<String> stringList = [input, reversed, upper];
  stringList.add("Example");
  print("List items:");
  for (var item in stringList) {
    print(" - $item");
  }

  // Set (unique values only)
  Set<String> stringSet = {input, reversed, upper, input};
  print("\\nSet items (no duplicates):");
  stringSet.forEach((item) => print(" - $item"));

  // Map (key-value pairs)
  Map<String, dynamic> stringMap = {
    "original": input,
    "reversed": reversed,
    "length": length,
  };
  print("\\nMap contents:");
  stringMap.forEach((key, value) {
    print(" $key : $value");
  });

  // =============== FILE HANDLING ==================
  print("\\n=== File Handling ===");
  try {
    File inputFile = File('input.txt');
    await inputFile.writeAsString("User input: $input");

    File outputFile = File('output.txt');
    await outputFile.writeAsString("Processed data:\\n"
        "Uppercase: $upper\\nLowercase: $lower\\nReversed: $reversed\\nLength: $length");

    // Read from the written output file
    String readData = await outputFile.readAsString();
    print("Read from output.txt:\\n$readData");

    print("Files written and read successfully!");
  } catch (e) {
    print("Error handling file: $e");
  }

  // =============== DATE AND TIME ==================
  print("\\n=== Date and Time ===");
  DateTime now = DateTime.now();
  DateTime futureDate = now.add(Duration(days: 7));
  DateTime pastDate = now.subtract(Duration(days: 3));

  print("Current DateTime: $now");
  print("7 days later: $futureDate");
  print("3 days ago: $pastDate");

  Duration diff = futureDate.difference(pastDate);
  print("Difference between future and past: ${diff.inDays} days");

  // =============== FINAL APPLICATION ==================
  print("\\n=== Final Application ===");

  // Combine all utilities into one record
  Map<String, dynamic> record = {
    "input": input,
    "reversed": reversed,
    "length": length,
    "timestamp": now.toString()
  };

  // Store in a list collection
  List<Map<String, dynamic>> records = [];
  records.add(record);

  // Save to a file
  File logFile = File('log.txt');
  await logFile.writeAsString("Log entry:\\n${records.first}\\n");

  print("Data saved to log.txt successfully!");
}
"""
