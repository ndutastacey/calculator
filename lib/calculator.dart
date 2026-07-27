import 'package:calculator/lifecycle.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() {
    return _CalculatorScreenState();
  }
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _num1Controller = TextEditingController();
  final _num2Controller = TextEditingController();
  String _result = "0";

  void _calculate(String operation) {
    final _num1 = double.tryParse(_num1Controller.text);
    final _num2 = double.tryParse(_num2Controller.text);

    setState(() {
      if (_num1 == null || _num2 == null) {
        _result = "Enter a valid number";
        return;
      }

      switch (operation) {
        case '+':
          _result = (_num1 + _num2).toString();
          break;
        case '-':
          _result = (_num1 - _num2).toString();
          break;
        case 'x':
          _result = (_num1 * _num2).toString();
          break;
        case '/':
          if (_num2 == 0) {
            _result = "Cannot divide by zero";
          } else {
            _result = (_num1 / _num2).toString();
          }
          break;
        default:
          _result = "Invalid operation";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _num1Controller,
              decoration: const InputDecoration(labelText: 'Enter num 1'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _num2Controller,
              decoration: const InputDecoration(labelText: 'Enter num 2'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalculatorButton(label: '+', onPressed: () => _calculate('+')),

                CalculatorButton(label: '-', onPressed: () => _calculate('-')),

                CalculatorButton(label: 'x', onPressed: () => _calculate('x')),

                CalculatorButton(label: '/', onPressed: () => _calculate('/')),
              ],
            ),
            const SizedBox(height: 40),
            Text(_result, style: TextStyle(fontSize: 20),),

            SizedBox(height: 64,),

            ElevatedButton(onPressed: (){
              Navigator.push(context, 
              MaterialPageRoute(builder: (context) => CounterScreen())
              );
            }, 
            child: Text("Lifecycle"))
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _num1Controller.dispose();
    _num2Controller.dispose();
    super.dispose();
  }
}

class CalculatorButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: Text(label));
  }
}