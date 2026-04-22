import 'package:flutter/material.dart';

class MyListTask extends StatefulWidget {
  const MyListTask({super.key});

  @override
  State<MyListTask> createState() => _MyListTaskState();
}

class _MyListTaskState extends State<MyListTask> {
  List<String> _countries = [
    "Afghanistan",
    "Albania",
    "Algeria",
    "Andorra",
    "Angola",
    "Antigua and Barbuda",
    "Argentina",
    "Armenia",
    "Australia",
    "Austria",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListView Practice"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: _countries.length,
        itemBuilder: (context, index) {
          return Container(
            // height: 50,
            padding: EdgeInsets.only(bottom: 16, top: 16, left: 8),
            margin: EdgeInsets.only(bottom: 16),
            color: Colors.amber,
            child: Text(_countries[index]),
          );
        },
      ),
    );
  }
}
