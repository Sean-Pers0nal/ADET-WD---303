import 'dart:io';

// Operation functions
double getSum(double a, double b) => a + b;
double getDifference(double a, double b) => a - b;
double getProduct(double a, double b) => a * b;
double getQuotient(double a, double b) => a / b;

void main() {
  // Get numbers
  stdout.write("Enter first number: ");
  double num1 = double.parse(stdin.readLineSync()!);

  stdout.write("Enter second number: ");
  double num2 = double.parse(stdin.readLineSync()!);

  // Menu
  print("\nSelect operation:");
  print("1. Sum");
  print("2. Difference");
  print("3. Product");
  print("4. Quotient");

  stdout.write("Enter choice (1-4): ");
  String choice = stdin.readLineSync()!.trim();

  switch (choice) {
    case "1":
      print("Sum = ${getSum(num1, num2)}");
      break;
    case "2":
      print("Difference = ${getDifference(num1, num2)}");
      break;
    case "3":
      print("Product = ${getProduct(num1, num2)}");
      break;
    case "4":
      if (num2 == 0) {
        print("Error: Division by zero is not allowed.");
      } else {
        print("Quotient = ${getQuotient(num1, num2)}");
      }
      break;
    default:
      print("Invalid choice.");
  }
   print("");
  print("Program finished."); 
}
