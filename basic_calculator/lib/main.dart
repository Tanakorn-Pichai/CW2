import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String display = "0";

  double? firstNumber;
  String? operator;
  bool shouldClear = false;

  void pressNumber(String num) {
    setState(() {
      if (shouldClear) {
        display = num;
        shouldClear = false;
      } else if (display == "0") {
        display = num;
      } else {
        display += num;
      }
    });
  }

  void pressOperator(String op) {
    firstNumber = double.parse(display);
    operator = op;
    shouldClear = true;
  }

  void calculate() {
    if (firstNumber == null || operator == null) return;

    double secondNumber = double.parse(display);
    double result = 0;

    switch (operator) {
      case "+":
        result = firstNumber! + secondNumber;
        break;
      case "-":
        result = firstNumber! - secondNumber;
        break;
      case "*":
        result = firstNumber! * secondNumber;
        break;
      case "/":
        result = secondNumber == 0 ? 0 : firstNumber! / secondNumber;
        break;
      case "^":
        result = math.pow(firstNumber!, secondNumber).toDouble();
        break;
    }

    setState(() {
      display = result.toString().endsWith(".0")
          ? result.toInt().toString()
          : result.toString();
      firstNumber = null;
      operator = null;
    });
  }

  void percent() {
    setState(() {
      display = (double.parse(display) / 100).toString();
    });
  }

  void squareRoot() {
    setState(() {
      double value = double.parse(display);
      display = value < 0 ? "0" : math.sqrt(value).toString();
    });
  }

  void deleteOne() {
    setState(() {
      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = "0";
      }
    });
  }

  void clearDisplay() {
    setState(() {
      display = "0";
      firstNumber = null;
      operator = null;
      shouldClear = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator"), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Text(
              display,
              style: const TextStyle(fontSize: 70, color: Colors.red),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [numBtn("7"), numBtn("8"), numBtn("9"), opBtn("+")],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [numBtn("4"), numBtn("5"), numBtn("6"), opBtn("-")],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [numBtn("1"), numBtn("2"), numBtn("3"), opBtn("*")],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                numBtn("0"),
                btn(
                  "C",
                  color: Colors.deepPurple,
                  textColor: Colors.white,
                  onTap: clearDisplay,
                ),
                opBtn("="),
                opBtn("/"),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [opBtn("DEL"), opBtn("%"), opBtn("^"), opBtn("√")],
            ),
          ],
        ),
      ),
    );
  }

  Widget numBtn(String n) {
    return btn(n, onTap: () => pressNumber(n));
  }

  Widget opBtn(String op) {
    Color bgColor = const Color(0xFFE0D4FA);
    Color txtColor = Colors.black;

    if (op == "DEL") {
      bgColor = const Color.fromARGB(255, 69, 114, 240);
      txtColor = Colors.white;
    } else if (op == "C") {
      bgColor = Colors.deepPurple;
      txtColor = Colors.white;
    } else if (["%", "^", "√"].contains(op)) {
      bgColor = const Color.fromARGB(255, 247, 36, 36);
      txtColor = Colors.white;
    }

    return btn(
      op,
      color: bgColor,
      textColor: txtColor,
      onTap: () {
        if (op == "=") {
          calculate();
        } else if (op == "DEL") {
          deleteOne();
        } else if (op == "%") {
          percent();
        } else if (op == "√") {
          squareRoot();
        } else {
          pressOperator(op);
        }
      },
    );
  }

  Widget btn(
    String text, {
    Color color = const Color(0xFFE0D4FA),
    Color textColor = Colors.black,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(text, style: TextStyle(fontSize: 28, color: textColor)),
        ),
      ),
    );
  }
}
