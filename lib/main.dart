import 'package:flutter/material.dart';
import 'widgets/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = "0";
  double num1 = 0;
  String operator = "";

  void onNumber(String value) {
    setState(() {
      display = display == "0" ? value : display + value;
    });
  }

  void onOperator(String op) {
    num1 = double.parse(display);
    operator = op;
    display = "0";
  }

  void onEqual() {
    double num2 = double.parse(display);
    double result = 0;

    switch (operator) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case 'x':
        result = num1 * num2;
        break;
      case '÷':
        if (num2 == 0) {
          display = "Error";
          return;
        }
        result = num1 / num2;
        break;
    }

    setState(() {
      display = result.toString().replaceAll(".0", "");
      operator = "";
    });
  }

  void clear() {
    setState(() {
      display = "0";
      num1 = 0;
      operator = "";
    });
  }

  void backspace() {
    setState(() {
      display = display.length > 1
          ? display.substring(0, display.length - 1)
          : "0";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff3f3f3),
      body: SafeArea(
        child: Column(
          children: [

            /// DISPLAY
            Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                display,
                style: const TextStyle(
                  fontSize: 52,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            const Divider(),

            /// BOTONES
            Expanded(
              child: Column(
                children: [

                  row(
                    BtnDark(text: 'C', onTap: (_) => clear()),
                    BtnDark(text: '⌫', onTap: (_) => backspace()),
                    BtnDark(text: '÷', onTap: onOperator),
                    BtnDark(text: 'x', onTap: onOperator),
                  ),

                  row(
                    BtnLight(text: '7', onTap: onNumber),
                    BtnLight(text: '8', onTap: onNumber),
                    BtnLight(text: '9', onTap: onNumber),
                    BtnDark(text: '-', onTap: onOperator),
                  ),

                  row(
                    BtnLight(text: '4', onTap: onNumber),
                    BtnLight(text: '5', onTap: onNumber),
                    BtnLight(text: '6', onTap: onNumber),
                    BtnDark(text: '+', onTap: onOperator),
                  ),

                  row(
                    BtnLight(text: '1', onTap: onNumber),
                    BtnLight(text: '2', onTap: onNumber),
                    BtnLight(text: '3', onTap: onNumber),
                    BtnEqual(onTap: onEqual),
                  ),

                  row(
                    BtnLight(text: '0', onTap: onNumber),
                    BtnLight(text: '.', onTap: onNumber),
                    const Spacer(),
                    const Spacer(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget row(Widget a, Widget b, Widget c, Widget d) {
    return Expanded(
      child: Row(children: [a, b, c, d]),
    );
  }
}
