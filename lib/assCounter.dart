import 'package:flutter/material.dart';



class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter1 = 0;
  int _counter2 = 0;
  void _incrementCounter1() {
    setState(() {
      _counter1++;
    });
  }
  void _incrementCounter2() {
    setState(() {
      _counter2++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dual Counter App"),
        backgroundColor: Colors.blueGrey[100],
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              "Counter 1 = $_counter1",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w200,
                color: Color.fromARGB(255, 1, 52, 52),
              ),
            ),
            Text(
              "Counter 2 is = $_counter2",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w200,
                color: Color.fromARGB(255, 1, 52, 52),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: _incrementCounter1,
            tooltip: 'Increment 1',
            child: const Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: _incrementCounter2,
            tooltip: 'Increment 2',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}