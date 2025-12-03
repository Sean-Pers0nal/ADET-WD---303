import 'dart:io';

void main() {
  // Enter Name
  stdout.write("Enter your Name: ");
  String? name = stdin.readLineSync();

  // Ask age
  stdout.write("Enter your age: ");
  String? input = stdin.readLineSync();

  // Validate input before parsing
  if (input == null || input.isEmpty) {
    print("Age input cannot be empty.");
    return;
  }

  int? age = int.tryParse(input);
  if (age == null) {
    print("Invalid age. Please enter a number.");
    return;
  }

  // Voting age 
  int votingAge = 18;

  //Print Name
  print("Hello $name!");
  
  // Decision
  if (age >= votingAge) {
    print("You are qualified to vote.");
  } else {
    int yearsLeft = votingAge - age;
    print("You are not qualified to vote.");
    print("You can vote after $yearsLeft year(s).");
  }
}
