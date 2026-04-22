import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class HiveDemoForm extends StatefulWidget {
  const HiveDemoForm({super.key});

  @override
  State<HiveDemoForm> createState() => _HiveDemoFormState();
}

class _HiveDemoFormState extends State<HiveDemoForm> {

  final  studentNameController = TextEditingController();
  final studentProjectController = TextEditingController();
  final studentDescriptionController = TextEditingController();
  final teammember1Controller = TextEditingController();
  final teammember2Controller = TextEditingController();
 

  String _studentname = "";
  String _projectname = "";
  String _descriptionname = "";
  String _teammember1 = "";
  String _teammember2 = "";

  late LazyBox studentFormBox;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startProcess();
  }

  startProcess() {
    studentFormBox = Hive.lazyBox('StudentFormBox');
  }
  Future<void> saveName() async {
    Map<String,String> studentData = {
      'studentname':studentNameController.text,
      'projectname':studentProjectController.text,
      'descriptionname':studentDescriptionController.text,
      "teammember1": teammember1Controller.text,
      "teammember2": teammember2Controller.text,
    }

    await studentFormBox.put('studentData', studentData);

  }

  saveName() async {
    await studentFormBox.put('studentname', studentnameController.text);
  }

  getName() async {
    String studentname = await studentFormBox.get('studentname', defaultValue: "No Data Found");
    setState(() {
      _name = studentname;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(
            controller: studentNameController,
            decoration: InputDecoration(label: Text("Your Student Name")),
          ),
          TextField(
            controller: studentProjectController,
            decoration: InputDecoration(label: Text("Your Project Name")),
          ),
          TextField(
            controller: studentDescriptionController,
            decoration: InputDecoration(label: Text("Your Description")),
          ),
          TextField(
            controller: teammember1Controller,
            decoration: InputDecoration(label: Text("Team Member 1")),
          ),
          TextField(
            controller: teammember2Controller,
            decoration: InputDecoration(label: Text("Team Member 2")),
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
              //ElevatedButton(
                 // onPressed: () {
                 //   deleteName();
                 // },
                  //child: Text("Delete")),
            ],
          ),
          Text("$_name")
        ],
      ),
    );
  }
}
