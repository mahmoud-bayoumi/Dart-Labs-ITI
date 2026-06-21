import 'dart:io';

void main() {
  print("Cehcking the sign of a number using ternary operator - Task 1");
  checkSignUsingTernaryOp();

  print("\nWorking with null safety - Task 2");
  workingWithNullSafety("Mahmoud");
  workingWithNullSafety(null);

  print("\nCalculating factorial using recursion - Task 3");
  try {
    print("Factorial of 5 is: ${factorial(5)}");
    print("Factorial of -3 is: ${factorial(-3)}");
  } catch (e) {
    print(e);
  }

  print("\nUsing generics to swap two variables - Task 4");

  print("Enter your first number:  ");
  var num = int.parse(stdin.readLineSync()!);

  print("Enter your second number:  ");
  var num2 = int.parse(stdin.readLineSync()!);
  var pair = Pair<int>(num, num2);
  print("Before swapping: first = ${pair.first}, second = ${pair.second}");
  swap(pair);
  print("After swapping: first = ${pair.first}, second = ${pair.second}");

  print("\nUsing named parameters with default values - Task 5");
  printUserDetails();
  printUserDetails(name: "Alice", age: 30, country: "USA");

  print("\nUsing higher-order functions - Task 6");
  var add = calculate('+');
  var subtract = calculate('-');
  var multiply = calculate('*');
  var divide = calculate('/');
  print("Addition: 5 + 3 = ${add(5, 3)}");
  print("Subtraction: 5 - 3 = ${subtract(5, 3)}");
  print("Multiplication: 5 * 3 = ${multiply(5, 3)}");
  print("Division: 5 / 3 = ${divide(5, 3)}");

  print("\n Check Even and Odd Number Function - Task 7");
  // var isEven = (int num) => num % 2 == 0;
  showEvenAndOddNum(isEven, 4);
  showEvenAndOddNum(isEven, 7);
}

void checkSignUsingTernaryOp() {
  print("Enter your number:  ");
  var num = int.parse(stdin.readLineSync()!);
  var result = num > 0
      ? "Positive"
      : num < 0
      ? "Negative"
      : "Zero";
  print("The number is: $result");
}

void workingWithNullSafety(String? name) {
  name = name ?? "Guest";
  print("Name is $name");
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

class Pair<T> {
  T first;
  T second;

  Pair(this.first, this.second);
}

void swap<T>(Pair<T> pair) {
  T temp = pair.first;
  pair.first = pair.second;
  pair.second = temp;
}

void printUserDetails({
  String? name = "Unknown",
  int? age = 0,
  String? country = "NA",
}) {
  print("Name: $name, Age: $age, Country: $country");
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

void showEvenAndOddNum(Function(int) isEven, int num) {
  if (isEven(num)) {
    print("$num is even");
  } else {
    print("$num is odd");
  }
}
