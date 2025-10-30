import 'package:flutter/material.dart';
import "./models/explainer.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  // 🧩 Add controllers for text input
  final TextEditingController msg1Controller = TextEditingController();
  final TextEditingController msg2Controller = TextEditingController();

  // 🧩 To hold the displayed message
  String displayMessage = "";

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // 🧠 Function to update Explanation from input fields
  void _updateExplanation() {
    setState(() {
      var explanation = Explanation(
        msg1Controller.text,
        msg2Controller.text,
      );
      displayMessage = explanation.message();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('You have pushed the button this many times:'),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              const SizedBox(height: 20),

              // 🔹 Text input for msg1
              TextFormField(
                controller: msg1Controller,
                decoration: const InputDecoration(
                  labelText: "Enter msg1",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),

              // 🔹 Text input for msg2
              TextFormField(
                controller: msg2Controller,
                decoration: const InputDecoration(
                  labelText: "Enter msg2",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Button to display Explanation message
              ElevatedButton(
                onPressed: _updateExplanation,
                child: const Text("Show Message"),
              ),

              const SizedBox(height: 20),

              // 🔹 Display the result
              Text(
                displayMessage.isEmpty
                    ? "Enter details above"
                    : displayMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
