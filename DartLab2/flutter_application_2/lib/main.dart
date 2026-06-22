import 'package:flutter/material.dart';
import 'package:flutter_application_2/Models/Pet.dart';
import 'package:flutter_application_2/string_extenstion.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dart Tasks UI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const TasksHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TasksHomePage extends StatefulWidget {
  const TasksHomePage({super.key});

  @override
  State<TasksHomePage> createState() => _TasksHomePageState();
}

class _TasksHomePageState extends State<TasksHomePage> {
  String _inputText = "";

  final List<Pet> myPets = [Dog("Buddy"), Cat("Whiskers"), Parrot("Polly")];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Dart Tasks Showcase'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildTask1Card(),
          const SizedBox(height: 24),
          _buildTask2Card(),
        ],
      ),
    );
  }

  Widget _buildTask1Card() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Task 1: String Extensions',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Divider(),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Type something to test...',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _inputText = value;
                });
              },
            ),
            const SizedBox(height: 16),
            _buildResultRow('Title Case:', _inputText.toTitleCase()),
            _buildResultRow('Reversed:', _inputText.reverse()),
            _buildResultRow(
              'Is Valid Email:',
              _inputText.isEmpty ? '...' : _inputText.isValidEmail().toString(),
              color: _inputText.isValidEmail() ? Colors.green : Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String result, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              result,
              style: TextStyle(
                color: color ?? Colors.black87,
                fontWeight: color != null ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTask2Card() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Task 2: Pet Hierarchy & Mixins',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Divider(),
            ...myPets.map((pet) => _buildPetTile(pet)),
          ],
        ),
      ),
    );
  }

  Widget _buildPetTile(Pet pet) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${pet.name} (${pet.runtimeType})',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8.0,
            children: [
              if (pet is Walkable)
                ElevatedButton.icon(
                  icon: const Icon(Icons.directions_walk),
                  label: const Text('Walk'),
                  onPressed: () {
                    (pet as Walkable).walk(); // Calls your print statement
                    _showActionToast('${pet.runtimeType} Walking...');
                  },
                ),
              if (pet is Swimmable)
                ElevatedButton.icon(
                  icon: const Icon(Icons.pool),
                  label: const Text('Swim'),
                  onPressed: () {
                    (pet as Swimmable).swim();
                    _showActionToast('${pet.runtimeType} Swimming...');
                  },
                ),
              if (pet is Flyable)
                ElevatedButton.icon(
                  icon: const Icon(Icons.flight),
                  label: const Text('Fly'),
                  onPressed: () {
                    (pet as Flyable).fly();
                    _showActionToast('${pet.runtimeType} Flying...');
                  },
                ),
              if (pet is Talkable)
                ElevatedButton.icon(
                  icon: const Icon(Icons.record_voice_over),
                  label: const Text('Talk'),
                  onPressed: () {
                    (pet as Talkable).talk();
                    _showActionToast('${pet.runtimeType} Talking...');
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _showActionToast(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
