import 'dart:io';

// Operation functions (return values)
double getSum(double a, double b) => a + b;
double getDifference(double a, double b) => a - b;
double getProduct(double a, double b) => a * b;
double getQuotient(double a, double b) => a / b;

// Safe input helpers
double readNumber(String prompt) {
  while (true) {
    stdout.write(prompt);
    final line = stdin.readLineSync();
    final value = double.tryParse((line ?? '').trim());
    if (value != null) return value;
    print("Invalid number. Please enter a valid numeric value.\n");
  }
}

String readChoice() {
  stdout.write("Enter choice (1-5): ");
  return (stdin.readLineSync() ?? '').trim();
}

void main() {
  while (true) {
    // Get numbers safely
    final num1 = readNumber("Enter first number: ");
    final num2 = readNumber("Enter second number: ");

    // Menu
    print("\nSelect operation:");
    print("[1] Sum");
    print("[2] Difference");
    print("[3] Product");
    print("[4] Quotient");
    print("[5] Exit");

    final choice = readChoice();
    print(""); // spacing

    switch (choice) {
      case "1":
        print("Sum = ${getSum(num1, num2)}\n");
        break;
      case "2":
        print("Difference = ${getDifference(num1, num2)}\n");
        break;
      case "3":
        print("Product = ${getProduct(num1, num2)}\n");
        break;
      case "4":
        if (num2 == 0) {
          print("Error: Division by zero is not allowed.\n");
        } else {
          print("Quotient = ${getQuotient(num1, num2)}\n");
        }
        break;
      case "5":
        print("Exiting program...");
        return;
      default:
        print("Invalid choice. Please select 1-5.\n");
    }
  }
}
