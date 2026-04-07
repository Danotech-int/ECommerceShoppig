import 'dart:io';
import 'dart:math';

void main() {
  print("Enter a number ");
  String num1 = stdin.readLineSync() ?? '';
  print("Enter another number ");
  String num2 = stdin.readLineSync() ?? '';
  print(
    int.parse(num1) + int.parse(num2)
  );
}
