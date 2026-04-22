import 'package:flutter/material.dart';

class Classtask extends StatefulWidget {
  const Classtask ();

  @override
  State<Classtask> createState() => _ClasstaskState();
}

class _ClasstaskState extends State<Classtask> {

  List<Map<String, dynamic>> Identity= [
    {
      "Student name": "Ali",
      "CURRENT semester": "2nd",
      "registration #": "12345",
      "Cgpa": "4.0",
      "university": "UET",
      "Department": "software"
    },
    {
      "Student name": "Ahmad",
      "CURRENT semester": "4nd",
      "registration #": "123456",
      "Cgpa": "2.1",
      "university": "UET",
      "Department": "electrical"
    },
    {
      "Student name": "Ayesha",
      "CURRENT semester": "3rd",
      "registration #": "1234567",
      "Cgpa": "3.8",
      "university": "fast",
      "Department": "ai"
    },
    {
      "Student name": "Abira",
      "CURRENT semester": "3rd",
      "registration #": "1234567",
      "Cgpa": "1.9",
      "university": "NUST",
      "Department": "software"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: Identity.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 230, 230, 230),
              border: Border.all(
                width: 2,
                color: const Color.fromARGB(255, 5, 240, 158),
              ),
            ),
            child: Column(
              children: [

                // Row 1
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Name: ${Identity[index]["Student name"]}",
                    style: TextStyle(
                      fontWeight:FontWeight.bold),),
                    
                    
                     const SizedBox(width: 20),
                     Icon(Icons.female),
                    
                    const Spacer(),
                    Text("Semester: ${Identity[index]["CURRENT semester"]}"),
                  ],
                ),

                // Row 2
                Row(
                  children: [
                    Text(
                      "Reg#: ${Identity[index]["registration #"]}",
                    style:TextStyle(
                      fontSize: 20,
                    color:Colors.blueGrey),
                    ),
                    const Spacer(),
                    Container(
                      color: Colors.amber,
                      child: Text("CGPA: ${Identity[index]["Cgpa"]}")),
                  ],
                ),
                const Divider(),
                // Row 3
                Row(
                  children: [
                    Text(Identity[index]["university"].toString()),
                    const Spacer(),
                    Text(Identity[index]["Department"].toString()),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}