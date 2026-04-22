import 'package:flutter/material.dart';

class StudentBio extends StatefulWidget {
  String name = '';
  String degree = '';
  final bool skills;
  String selectedCity = '';

  StudentBio({
    required this.name,
    required this.degree,
    required this.skills,
    required this.selectedCity,
  });

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  @override
  State<StudentBio> createState() => _StudentBio();
}

class _StudentBio extends State<StudentBio> {
  // void submitForm() {
  //   print("Form submitted");
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),

      body: Column(children: [build_Form()]),
    );
  }
  Widget build_Form() {
    return Card(
      child: Column(
        children: [
          Text("The name is ${widget.name}"),
          Text("The degree is ${widget.degree}"),
          Text("The skill of php is ${widget.skills}"),
          Text("The city is ${widget.selectedCity}"),
        ],
      ),
    );
  }
}
