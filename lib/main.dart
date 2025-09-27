import 'package:flutter/material.dart';
import 'string_calculator.dart';

void main() {
  runApp(const StringCalculatorApp());
}

class StringCalculatorApp extends StatelessWidget {
  const StringCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'String Calculator - TDD Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const StringCalculatorHomePage(),
    );
  }
}

class StringCalculatorHomePage extends StatefulWidget {
  const StringCalculatorHomePage({super.key});

  @override
  State<StringCalculatorHomePage> createState() => _StringCalculatorHomePageState();
}

class _StringCalculatorHomePageState extends State<StringCalculatorHomePage> {
  final TextEditingController _controller = TextEditingController();
  final StringCalculator _calculator = StringCalculator();
  String _result = '';
  String _errorMessage = '';

  void _calculate() {
    setState(() {
      _errorMessage = '';
      try {
        final result = _calculator.add(_controller.text);
        _result = 'Result: $result';
      } catch (e) {
        _errorMessage = 'Error: $e';
        _result = '';
      }
    });
  }

  void _clear() {
    setState(() {
      _controller.clear();
      _result = '';
      _errorMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('String Calculator - TDD Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'String Calculator',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Enter numbers separated by commas, newlines, or custom delimiters:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'e.g., 1,2,3 or 1\n2,3 or //;\n1;2;3',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _calculate,
                    child: const Text('Calculate'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _clear,
                    child: const Text('Clear'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_result.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _result,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            if (_errorMessage.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _errorMessage,
                  style: const TextStyle(fontSize: 16, color: Colors.red),
                ),
              ),
            const SizedBox(height: 20),
            const Text(
              'Examples:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('• Empty string: "" → 0'),
            const Text('• Single number: "5" → 5'),
            const Text('• Multiple numbers: "1,2,3" → 6'),
            const Text('• With newlines: "1\\n2,3" → 6'),
            const Text('• Custom delimiter: "//;\\n1;2;3" → 6'),
            const Text('• Negative numbers: "1,-2,3" → Error'),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}