import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dart Concepts Demo',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Controllers ------------------------------------------------------------
  final _signController = TextEditingController();
  final _nameController = TextEditingController();
  final _factorialController = TextEditingController();
  final _swapFirstController = TextEditingController();
  final _swapSecondController = TextEditingController();
  final _userNameController = TextEditingController();
  final _userAgeController = TextEditingController();
  final _userCountryController = TextEditingController();
  final _calcAController = TextEditingController();
  final _calcBController = TextEditingController();
  final _evenOddController = TextEditingController();

  // Output state -------------------------------------------------------------
  String _signResult = '';
  String _nullSafetyResult = '';
  String _factorialResult = '';
  String _swapResult = '';
  String _userDetailsResult = '';
  String _calcOperation = '+';
  String _calcResult = '';
  String _evenOddResult = '';

  @override
  void dispose() {
    _signController.dispose();
    _nameController.dispose();
    _factorialController.dispose();
    _swapFirstController.dispose();
    _swapSecondController.dispose();
    _userNameController.dispose();
    _userAgeController.dispose();
    _userCountryController.dispose();
    _calcAController.dispose();
    _calcBController.dispose();
    _evenOddController.dispose();
    super.dispose();
  }

  // Task 1 -------------------------------------------------------------------
  void _onCheckSign() {
    final input = int.tryParse(_signController.text);
    if (input == null) {
      setState(() => _signResult = 'Please enter a valid number');
      return;
    }
    setState(() => _signResult = checkSignUsingTernaryOp(input));
  }

  // Task 2 -------------------------------------------------------------------
  void _onCheckNullSafety() {
    final text = _nameController.text.trim();
    setState(
      () =>
          _nullSafetyResult = workingWithNullSafety(text.isEmpty ? null : text),
    );
  }

  // Task 3 -------------------------------------------------------------------
  void _onCalculateFactorial() {
    final input = int.tryParse(_factorialController.text);
    if (input == null) {
      setState(() => _factorialResult = 'Please enter a valid number');
      return;
    }
    try {
      setState(
        () => _factorialResult = 'Factorial of $input is: ${factorial(input)}',
      );
    } catch (e) {
      setState(() => _factorialResult = e.toString());
    }
  }

  // Task 4 -------------------------------------------------------------------
  void _onSwap() {
    final first = int.tryParse(_swapFirstController.text);
    final second = int.tryParse(_swapSecondController.text);
    if (first == null || second == null) {
      setState(() => _swapResult = 'Please enter two valid numbers');
      return;
    }
    final pair = Pair<int>(first, second);
    final before =
        'Before swapping: first = ${pair.first}, second = ${pair.second}';
    swap(pair);
    final after =
        'After swapping: first = ${pair.first}, second = ${pair.second}';
    setState(() => _swapResult = '$before\n$after');
  }

  // Task 5 -------------------------------------------------------------------
  void _onShowUserDetails() {
    final name = _userNameController.text.trim();
    final ageText = _userAgeController.text.trim();
    final country = _userCountryController.text.trim();
    setState(
      () => _userDetailsResult = printUserDetails(
        name: name.isEmpty ? null : name,
        age: ageText.isEmpty ? null : int.tryParse(ageText),
        country: country.isEmpty ? null : country,
      ),
    );
  }

  // Task 6 -------------------------------------------------------------------
  void _onCalculate() {
    final a = num.tryParse(_calcAController.text);
    final b = num.tryParse(_calcBController.text);
    if (a == null || b == null) {
      setState(() => _calcResult = 'Please enter two valid numbers');
      return;
    }
    try {
      final operationFn = calculate(_calcOperation);
      setState(() => _calcResult = 'Result: ${operationFn(a, b)}');
    } catch (e) {
      setState(() => _calcResult = e.toString());
    }
  }

  // Task 7 -------------------------------------------------------------------
  void _onCheckEvenOdd() {
    final input = int.tryParse(_evenOddController.text);
    if (input == null) {
      setState(() => _evenOddResult = 'Please enter a valid number');
      return;
    }
    setState(() => _evenOddResult = showEvenAndOddNum(isEven, input));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Dart Fundamentals Demo'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            title: 'Task 1 — Sign Check (Ternary Operator)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _signController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Enter a number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _onCheckSign,
                  child: const Text('Check Sign'),
                ),
                _buildResult(_signResult),
              ],
            ),
          ),
          _buildSection(
            title: 'Task 2 — Null Safety',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Enter a name (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _onCheckNullSafety,
                  child: const Text('Check Name'),
                ),
                _buildResult(_nullSafetyResult),
              ],
            ),
          ),
          _buildSection(
            title: 'Task 3 — Factorial (Recursion)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _factorialController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Enter a number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _onCalculateFactorial,
                  child: const Text('Calculate Factorial'),
                ),
                _buildResult(_factorialResult),
              ],
            ),
          ),
          _buildSection(
            title: 'Task 4 — Generics: Swap Two Variables',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _swapFirstController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'First number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _swapSecondController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Second number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: _onSwap, child: const Text('Swap')),
                _buildResult(_swapResult),
              ],
            ),
          ),
          _buildSection(
            title: 'Task 5 — Named Parameters With Defaults',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _userNameController,
                  decoration: const InputDecoration(
                    labelText: 'Name (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _userAgeController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Age (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _userCountryController,
                  decoration: const InputDecoration(
                    labelText: 'Country (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _onShowUserDetails,
                  child: const Text('Show User Details'),
                ),
                _buildResult(_userDetailsResult),
              ],
            ),
          ),
          _buildSection(
            title: 'Task 6 — Higher-Order Functions',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _calcAController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'First value',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _calcBController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Second value',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: _calcOperation,
                  decoration: const InputDecoration(
                    labelText: 'Operation',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: '+', child: Text('Addition (+)')),
                    DropdownMenuItem(
                      value: '-',
                      child: Text('Subtraction (-)'),
                    ),
                    DropdownMenuItem(
                      value: '*',
                      child: Text('Multiplication (*)'),
                    ),
                    DropdownMenuItem(value: '/', child: Text('Division (/)')),
                    DropdownMenuItem(value: '**', child: Text('Square (**)')),
                    DropdownMenuItem(value: '%', child: Text('Modulo (%)')),
                  ],
                  onChanged: (value) =>
                      setState(() => _calcOperation = value ?? '+'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _onCalculate,
                  child: const Text('Calculate'),
                ),
                _buildResult(_calcResult),
              ],
            ),
          ),
          _buildSection(
            title: 'Task 7 — Even or Odd Check',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _evenOddController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Enter a number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _onCheckEvenOdd,
                  child: const Text('Check'),
                ),
                _buildResult(_evenOddResult),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildResult(String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.indigo.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.indigo.shade100),
        ),
        child: Text(text),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Original logic — function names kept identical to the console version.
// Inputs now come from the UI instead of stdin, and results are returned
// as Strings instead of being printed, so they can be shown on screen.
// ---------------------------------------------------------------------------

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
