import 'package:flutter/material.dart';

void main() { 
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Calculator(),
  ));
}

class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  String result = "";

  void calculate(String op) {
    double a = double.tryParse(num1.text) ?? 0;
    double b = double.tryParse(num2.text) ?? 0;
    double res = 0;

    if (op == "+") res = a + b;
    if (op == "-") res = a - b;
    if (op == "*") res = a * b;
    if (op == "/") res = b != 0 ? a / b : 0;

    setState(() {
      result = "Result: $res";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter first number"),
            ),
            TextField(
              controller: num2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter second number"),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () => calculate("+"), child: Text("+")),
                ElevatedButton(onPressed: () => calculate("-"), child: Text("-")),
                ElevatedButton(onPressed: () => calculate("*"), child: Text("*")),
                ElevatedButton(onPressed: () => calculate("/"), child: Text("/")),
              ],
            ),
            SizedBox(height: 30),
            Text(result, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
 