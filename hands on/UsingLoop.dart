import 'dart:io';

void main() {
  int sum = 0;

  // Loop 10 numbers
  for (int i = 1; i <= 10; i++) {
    stdout.write("Enter number $i: ");
    String? input = stdin.readLineSync();

    int number = int.parse(input!);
    sum += number;
  }
  double average = sum / 10;
  print("The sum of the 10 numbers is: $sum");
  print("The average of the 10 numbers is: $average");
}
