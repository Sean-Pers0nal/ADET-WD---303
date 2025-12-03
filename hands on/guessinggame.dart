import 'dart:io';

void main() {
  // Implicitly declare the magic number
  const int magicNumber = 42;

  int attempts = 0;
  bool guessedCorrectly = false;

  print("Welcome to the Guessing Game!");
  print("Try to guess the magic number.\n");

  // Loop until the player guesses correctly
  while (!guessedCorrectly) {
    stdout.write("Enter your guess: ");
    String? input = stdin.readLineSync();

    // Convert input to integer
    int? guess = int.tryParse(input ?? "");

    if (guess == null) {
      print("Invalid input. Please enter a number.\n");
      continue;
    }

    attempts++;

    if (guess == magicNumber) {
      print("🎉 Access Granted! You guessed the magic number.");
      print("Total attempts: $attempts");
      guessedCorrectly = true;
    } else if (guess < magicNumber) {
      print("Too low! Try a higher number.\n");
    } else {
      print("Too high! Try a lower number.\n");
    }
  }
}
