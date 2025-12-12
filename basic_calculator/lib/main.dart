import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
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

  void pressNumber(String num) {
    setState(() {
      if (display == "0") {
        display = num;
      } else {
        display += num;
      }
    });
  }

  void clearDisplay() {
    setState(() {
      display = "0";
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
          ],
        ),
      ),
    );
  }

  Widget numBtn(String n) {
    return btn(n, onTap: () => pressNumber(n));
  }

  Widget opBtn(String op) {
    return btn(op, onTap: () {});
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
