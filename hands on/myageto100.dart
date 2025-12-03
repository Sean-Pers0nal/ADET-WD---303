import 'dart:io';

void main() {
  // Enter Name
  stdout.write("Enter your Nickname: ");
  String? nickname = stdin.readLineSync();

  // Enter Age
  stdout.write("Enter your Current Age: ");
  String? ageInput = stdin.readLineSync();

  
  int age = int.parse(ageInput!);

  // CAlculate Remaining Years
  int yearsLeft = 100 - age;

  
  print("Hello $nickname! You have $yearsLeft year(s) left before you reach 100.");
}
