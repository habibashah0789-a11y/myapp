// import 'package:flutter/material.dart';

// class StudentFormScreen extends StatefulWidget {
//   StudentFormScreen({super.key});
//   @override
//   State<StudentFormScreen> createState() => _StudentFormScreen();
// }

// class _StudentFormScreen extends State<StudentFormScreen> {
//   String firstname = '';
//   String lastname = '';
//   String gender = 'Male';
//   String latestDegree = 'BS';
//   bool flutter = false;
//   bool PHP = false;
//   String selectedCity = "peshawar";
//   List<String> cities = ["peshawar", "lahore", "islamabad", "multan"];

//   TextEditingController fnameController = TextEditingController();
//   TextEditingController lnameController = TextEditingController();
//   final formkey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//       ),
//       body: Container(
//         margin: EdgeInsets.all(15),
//         padding: EdgeInsetsDirectional.symmetric(horizontal: 15, vertical: 17),
//         child: Form(
//           key: formkey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: fnameController,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Enter name";
//                   }
//                   return null;
//                 },
//                 decoration: InputDecoration(
//                   labelText: "Enter your name",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(50),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     //when u click on the input
//                     //the border radius becomes focucsed and also disappears
//                     borderRadius: BorderRadius.circular(0),
//                     borderSide: BorderSide(
//                       color: const Color.fromARGB(255, 92, 201, 9),
//                     ),
//                   ),
//                   suffixIcon: Icon(Icons.person),
//                   prefix: Text("Mr/Ms"), //icon appears in the box
//                 ),
//               ),
//               RadioListTile(
//                 title: Text("Male"),
//                 value: 'Male',
//                 groupValue: gender,
//                 onChanged: (value) {
//                   setState(() {
//                     gender = value!;
//                   });
//                 },
//               ),
//               RadioListTile(
//                 title: Text("female"),
//                 value: 'Female',
//                 groupValue: gender,
//                 onChanged: (value) {
//                   setState(() {
//                     gender = value!;
//                   });
//                 },
//               ),
//               RadioListTile(
//                 title: Text("BS"),
//                 value: 'BS',
//                 groupValue: latestDegree,
//                 onChanged: (value) {
//                   setState(() {
//                     latestDegree = value!;
//                   });
//                 },
//               ),
//               CheckboxListTile(
//                 title: Text("PHP"),
//                 value: PHP,
//                 onChanged: (value) {
//                   setState(() {
//                     PHP = value!;
//                     flutter = false;
//                   });
//                 },
//               ),
//               CheckboxListTile(
//                 title: Text("flutter"),
//                 value: flutter,
//                 onChanged: (value) {
//                   setState(() {
//                     flutter = value!;
//                     PHP = false;
//                   });
//                 },
//               ),
//               const Text("city"),
//               const SizedBox(height: 4),
//               DropdownButtonFormField<String>(
//                 value: selectedCity,
//                 items: cities.map((city) {
//                   return DropdownMenuItem(child: Text(city), value: city!);
//                 }).toList(),
//                 onChanged: (value) {
//                   setState(() {
//                     selectedCity = value!;
//                   });
//                 },
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   if(formkey.currentState!.validate()){
//                     name =fnamecontroller.text;
//                     if(flutter ||PHP){
//                       Navigatior.push(
//                         context,
//                         MaterialPageRoute(builder: (context){
//                           return StudentBio(context
//                           return )
//                         }))
//                       )
//                     }
//                     else{setState(() {Skillerror="";                      
//                        }
//                       );
//                     }
                  
//                   }
//                 },
//                 child: Text("Submit"),
//               ),
//             ],
//           ),
//         ),
//       ),
      
//     );
    
//   }
// }
