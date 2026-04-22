import 'package:flutter/material.dart';
import './counterScreen.dart';
import './listTask.dart';
import './ctGridview.dart';
import './stackScreen.dart';


class TabBarScreen extends StatefulWidget {
  const TabBarScreen ({super.key});

  @override
  State<TabBarScreen> createState() => _TabBarScreen();
}

class _TabBarScreen extends State<TabBarScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length:3,
     child:Scaffold(
      appBar: AppBar(
        title: Text("TAB BAR"),
           //bottom: TabBar(
           //tabs:[
           // Tab(child:Icon(Icons.abc)),
            //Tab(child:Icon(Icons.home)),  
            //Tab(child:Icon(Icons.person)),                          
          //]
        //),
       ),
       bottomNavigationBar: BottomAppBar(
        child:TabBar(
          tabs:[
              Tab(icon:Icon(Icons.abc)),
              Tab(icon:Icon(Icons.abc)),
              Tab(icon:Icon(Icons.abc)),       
            ] 
           ) ,
        ),

       body: TabBarView( 
         children:[ 
           StackScreen(),
           GridViewScreen(),
           MyAppPage(title: "abc")
          ]
        ),
        )          
      );
  }
}