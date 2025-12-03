import 'dart:io';

void main() {
  // the correct passcode
  const String correctPasscode = "1234";

  // 3 attempts
  int attempts = 0;
  bool accessGranted = false;

  while (attempts < 3) {
    stdout.write("Enter passcode: ");
    String? input = stdin.readLineSync();

    if (input == correctPasscode) {
      print("Access Granted");
      accessGranted = true;
      break; // Exit loop if correct
    } else {
      print("Access Denied ");
      attempts++;
    }
  }

  // If all attempts used and still incorrect
  if (!accessGranted && attempts == 3) {
    print("---------------ACCOUNT LOCKED---------------------");
  }
}
