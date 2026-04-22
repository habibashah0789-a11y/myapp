import 'package:flutter/material.dart';

class assignment extends StatefulWidget {
  const assignment({super.key});

  @override
  State<assignment> createState() => _assignmentState();
}

class _assignmentState extends State<assignment> {

  List<Map<String, dynamic>> students = [
    {
      "name": "hamza",
      "reg no": "swe0094",
      "current semester": "4",
      "cgpa": "3.5",
      "dept": "ai",
      "university": "UET Peshawar"
    },
    {
      "name": "adam",
      "reg no": "swe0021",
      "current semester": "2",
      "cgpa": "1.4",
      "dept": "CS",
      "university": "UET Peshawar"
    },
    {
      "name": "ahmad",
      "reg no": "swe0121",
      "current semester": "1",
      "cgpa": "2.1",
      "dept": "software",
      "university": "NUST"
    },
    {
      "name": "umar",
      "reg no": "swe01321",
      "current semester": "7",
      "cgpa": "4.0",
      "dept": "software",
      "university": "FAST"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: students.length,
        // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //   crossAxisCount: 3,
        // crossAxisSpacing: 10,
        // mainAxisSpacing: 10),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 76, 175, 173),
              border: Border.all(
                width: 2,
                color: const Color.fromARGB(255, 150, 200, 0),
              ),
            ),
            child: Row(
              children: [
                //CircleAvatar(child: Text("${index + 1}")),
                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Name + Semester
                      Row(
                        children: [
                          Text(
                            students[index]["name"],
                            
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            
                           ),
                           Icon(Icons.male),
                           const Spacer(),
                           Text(
                            
                            "Semester: ${students[index]["current semester"]}",
                          ),
                        ],
                      ),

                      const SizedBox(height: 5),

                      // Reg no + CGPA
                      Row(
                        children: [
                          Text("Reg no: ${students[index]["reg no"]}"),
                          const Spacer(),
                          CircleAvatar(
                            radius: 20,
                            child: Text("${students[index]["cgpa"]}"),
                          ),
                        ],
                      ),

                      const Divider(
                        color: Colors.black,
                        thickness: 1,
                      ),

                      // University + Dept
                      Row(
                        children: [
                          Text("University: ${students[index]["university"]}"),
                          const Spacer(),
                          Text("Dept: ${students[index]["dept"]}"),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}