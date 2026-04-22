import 'package:flutter/material.dart';
import 'package:myapp/gridViewScreen.dart';
import 'package:myapp/stackScreen.dart';

import 'listTask.dart';


class newpage extends StatefulWidget {
  const newpage({super.key});

  @override
  State<newpage> createState() => _newpageState();
}

class _newpageState extends State<newpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   appBar:AppBar(),
   drawer: Drawer(
    child: ListView(
      children: [
        ListTile(
          title: Text("StackScreen"),
          onTap:(){
            Navigator.push(
              context, MaterialPageRoute(
                builder: (builder){
              return StackScreen();
            }
            )
            );
          }
        ),
        ListTile(
          title: Text("GridviewScreen"),
          onTap:(){
            Navigator.push(
              context, MaterialPageRoute(
                builder: (builder){
              return GridViewScreen();
            }
            )
            );
          }

        ),ListTile(
          title: Text("AppPage"),
          onTap:(){
            Navigator.push(
              context, MaterialPageRoute(
                builder: (builder){
              return MyAppPage(title: 'may app page',);
            }
            )
            );
          }
        )
  ],    
  ),
  ),
    );
  }
}
