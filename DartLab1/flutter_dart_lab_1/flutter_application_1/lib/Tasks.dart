
import 'package:flutter_application_1/models/Pair.dart';

String checkSignUsingTernaryOp(int num) {
  return num > 0
      ? "Positive"
      : num < 0
      ? "Negative"
      : "Zero";
}

String workingWithNullSafety(String? name) {
  name = name ?? "Guest";
  return "Name is $name";
}

num factorial(int num) {
  if (num < 0) {
    throw ArgumentError("Negative numbers are not allowed");
  } else if (num == 0 || num == 1) {
    return 1;
  } else {
    return num * factorial(num - 1);
  }
}



void swap<T>(Pair<T> pair) {
  T temp = pair.first;
  pair.first = pair.second;
  pair.second = temp;
}

String printUserDetails({
  String? name = "Unknown",
  int? age = 0,
  String? country = "NA",
}) {
  return "Name: $name, Age: $age, Country: $country";
}

Function calculate(String operation) {
  switch (operation) {
    case '+':
      return (num a, num b) => a + b;
    case '-':
      return (num a, num b) => a - b;
    case '*':
      return (num a, num b) => a * b;
    case '/':
      return (num a, num b) => a / b;
    case "**":
      return (num a, num b) => a * a;
    case '%':
      return (num a, num b) => a % b;
    default:
      throw ArgumentError("Invalid operation");
  }
}


bool isEven(int num) {
  return num % 2 == 0;
}


String showEvenAndOddNum(bool Function(int) isEven, int num) {
  return isEven(num) ? "$num is even" : "$num is odd";
  
}

