import 'package:flutter/material.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:hive_ce_flutter/adapters.dart';
//import 'package:myapp/classtask.dart';
//import 'package:myapp/ctGridview.dart';
//import 'package:myapp/classtask.dart';
//import 'package:myapp/listTask.dart'; 
//import 'package:flutter/material.dart';
//import './counterScreen.dart';
//import 'student_form_screen.dart';
//import './stackScreen.dart';
//import 'tabBarscreen.dart';
//import 'ass28mrch.dart';
//import './student_form_screen.dart';
//import 'imageDisplay.dart';
//import 'counterScreen.dart';
//import 'package:myapp/ass4.dart';
//import 'ass4.dart'; 
//import 'assCounter.dart';
//import 'package:myapp/studentBio.dart';
//import 'SharedPreferences.dart';
//import 'package:myapp/todo_list1.dart';
//import 'package:myapp/todo_list2.dart';
//import 'package:myapp/restapi.dart';
//import 'package:myapp/futureBuilderScreeen.dart';
//import 'package:myapp/DetailUserpage.dar
//import 'package:myapp/Week#10/hive_demo_class.dart';
//import 'package:myapp/Week#10/HiveDemoform.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();     
  await Hive.initFlutter();
  await Hive.openLazyBox('StudentBox');
  await Hive.openLazyBox('StudentFormBox');

  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HiveDemoForm(), 
    );
  }
}
class MyTextFieldScreen extends StatefulWidget {
  const MyTextFieldScreen({super.key, required this.title});
  final String title;
  @override
  State<MyTextFieldScreen> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyTextFieldScreen> {
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      
      _counter++;
    });
  }
  @override
  Widget build(BuildContext context) {   
    return Scaffold(
      appBar: AppBar(      
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,       
        title: Text(widget.title),
       ),
       body:ListView( 
        children: [
          Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ),  Text( "some.item",style: TextStyle(fontSize: 40,),
          ), 
        ],
      )
    );
  }
}