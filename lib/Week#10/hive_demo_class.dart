import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class HiveDemoClass extends StatefulWidget {
  const HiveDemoClass({super.key});

  @override
  State<HiveDemoClass> createState() => _HiveDemoClassState();
}

class _HiveDemoClassState extends State<HiveDemoClass> {
  TextEditingController nameController = TextEditingController();
  String _name = "";

  late LazyBox studentBox;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startProcess();
  }

  startProcess() {
    studentBox = Hive.lazyBox('studentBox');
  }

  saveName() async {
    await studentBox.put('name', nameController.text);
  }

  getName() async {
    String name = await studentBox.get('name', defaultValue: "No Data Found");
    setState(() {
      _name = name;
    });
  }

  deleteName() async {
    await studentBox.delete('name');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(label: Text("Your Name")),
          ),
          Row(
            children: [
              ElevatedButton(
                  onPressed: () {
                    saveName();
                  },
                  child: Text("Save")),
              ElevatedButton(
                  onPressed: () {
                    getName();
                  },
                  child: Text("Load")),
              ElevatedButton(
                  onPressed: () {
                    deleteName();
                  },
                  child: Text("Delete")),
            ],
          ),
          Text("$_name")
        ],
      ),
    );
  }
}
