// import 'package:flutter/material.dart';

// class Customwigetscreen extends StatefulWidget {
//   const Customwigetscreen({super.key});

//   @override
//   State<Customwigetscreen> createState() => _CustomwigetscreenState();
// }

// class _CustomwigetscreenState extends State<Customwigetscreen> {
//    List<Map<String, dynamic>>  students= [
//     {"name":"Sidra","course":"flutter"},
//     {"name": "Zala",   "course":"dart"},
//     {"name": "Ayesha",  "course":"AI" },
    
    
     
//   ];


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(

//       appBar: AppBar(title:const Text("Student List"),
     
//      studentCard(name: students[0]["name"],course:students[0]["course"]),
//      studentCard(name: students[1]["name"],course:students[1]["course"]),
//      studentCard(name: students[2]["name"],course:students[2]["course"]),
     
     
//     ),
     

//     );
    
//    }


//    Widget studentCard ({
//     required String name,
//     required String course,
//     //required int age,
//   })
//   { return Card(
//      child: Container(
//       padding: EdgeInsets.only(top: 20,left:10,right: 10),
//       child: Column(
//        crossAxisAlignment: CrossAxisAlignment.start,
//        children: [
//         Row(children: [Text(name),Spacer(),Text(course)],)
//        ],




//       ),
//      ),
//   );

//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Counterdemoprefs extends StatefulWidget {
  const Counterdemoprefs({super.key});

  @override
  State<Counterdemoprefs> createState() => _CounterdemoprefsState();
}

class _CounterdemoprefsState extends State<Counterdemoprefs> {
  int counter1 = 0;
  int counter2 = 0;
  incrementCounter() async {
    setState(() {
      counter1++;
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt("counter1", counter1);
  }

  getLastValue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    int lastValue = prefs.getInt("counter1") ?? 0;
    setState(() {
      counter1 = lastValue;
    });
  }
  decrementCounter() async {
    setState(() {
      counter2--;
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt("counter2", counter2);
  }

  getLastValue2() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    int lastValue2 = prefs.getInt("counter2") ?? 0;
    setState(() {
      counter2 = lastValue2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Text("$counter1"),
            ElevatedButton(
              onPressed: () {
                incrementCounter();
              },
              child: Text("increment"),
            ),
            ElevatedButton(
              onPressed: () {
                getLastValue();
              },
              child: Text("get last value"),
            ),
            Text("$counter2"),
            ElevatedButton(
              onPressed: () {
                decrementCounter();
              },
              child: Text("decrement"),
            ),
            ElevatedButton(
              onPressed: () {
                getLastValue2();
              },
              child: Text("get last value"),
            ),
          ],
        ),
      ),
    );
  }
}