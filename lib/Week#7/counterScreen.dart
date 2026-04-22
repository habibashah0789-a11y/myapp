import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
 class CounterScreen extends StatefulWidget {
 const CounterScreen({super.key});


  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
   int 
     c1=0,
     c2=0;     
     
     
     
     void _increment1()async{
       setState(() {
         c1++;  
        }
      );
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setInt("counter1", c1);
     }
     getLastValue()async{
       final SharedPreferences prefs = await SharedPreferences.getInstance();
      int LastValue =prefs.getInt("counter1") ?? 0;
      setState(() {
        c1=LastValue;
      });      
     }
     
     
     
     void incrementC2()async{
      setState(() {
      c2++;     
          }
         );
         final SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setInt("counter2", c2);
          }
           void incrementc2(){
         setState(() {
         c2++;     
        }
      );
    }    
    startMyProcess(){
      getLastValue();
    }
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startMyProcess();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Row(children: [
      Column(
        children: [ 
          ElevatedButton(
        onPressed: 
        _increment1
      ,
       child:
        Text(
           "Inc C1")
               ),
              ElevatedButton(
             onPressed: (){
              
          incrementC2();
      },
       child:
         Text(
             "Inc C2")
               ),
            ],
          )     
        ],
      ),
    );
  }
}
