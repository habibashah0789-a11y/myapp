import 'package:flutter/material.dart';

class  GridViewScreen  extends StatefulWidget {
  const  GridViewScreen();

  @override
  State< GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State< GridViewScreen> {

  List<Map<String, dynamic>> identity= [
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
      body: GridView.builder(
        itemCount:identity.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,),
        itemBuilder: (context, i) {
          return Container(      //container kai seraf child hota hay
            margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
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
                    Text("Name: ${identity[i]["Student name"]}",
                    style: TextStyle(
                      fontWeight:FontWeight.bold),),
                    
                    
                    const SizedBox(width:2),
                     Icon(Icons.female),
                     Icon(Icons.male),
                    const Spacer(),
                    Text("Semester: ${identity[i]["CURRENT semester"]}"),
                  ],
                ),

                // Row 2
                Row(
                  children: [
                    Text(
                      "Reg#: ${identity[i]["registration #"]}",
                    style:TextStyle(
                      fontSize: 10,
                    color:Colors.blueGrey),
                    ),
                    const Spacer(),
                    Text("CGPA: ${identity[i]["Cgpa"]}"),
                  ],
                ),
                const Divider(),
                // Row 3
                Row(
                  children: [
                    Text(identity[i]["university"].toString()),
                    const Spacer(),
                    Text(identity[i]["Department"].toString()),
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