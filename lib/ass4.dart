import 'package:flutter/material.dart';


class MyFoodMenuScreen extends StatefulWidget {
  const  MyFoodMenuScreen({super.key, required this.title});
 final String title;
  @override
  State<MyFoodMenuScreen> createState() => _MyFoodMenuScreen();
} //State<MyMenuPage> createState() => _MyMenuPageState();
class _MyFoodMenuScreen extends State<MyFoodMenuScreen> {
  List<Map<String,String>>foods= [
    {"name":"Zinger Burger"!,   "price":"3.4Rs",         "category":"fast food"!},
    {"name":"pizza"!,           "price":"2.4Rs",         "category":"fast food"!},
    {"name":"chips"!,           "price":"10Rs",            "category":"fast food"!},
    {"name":"Zinger Burger"!,   "price":"3.4Rs",         "category":"fast food"!},
    {"name":"pizza"!,           "price":"2.4Rs",         "category":"fast food"!},
    {"name":"chips"!,           "price":"10Rs",            "category":"fast food"!},
  ]; 
  @override
  Widget build(BuildContext context) {        
    return Scaffold(      
      appBar: AppBar(         
        backgroundColor:Theme.of(context).colorScheme.inversePrimary,   
        title: Text(widget.title),
      ),
      body: ListView.builder(  
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];          
          return Container(   
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            margin: EdgeInsets.only(bottom:8),
            decoration: BoxDecoration(
              color:   Color.fromARGB(255, 8, 108, 145),
              borderRadius: BorderRadius.circular(16),
              border: Border(
                left: BorderSide(
                  color:  Color.fromARGB(255, 48, 83, 98), // 🎨 orange accent stripe
                  width:5,  
                                 
                 )                      
                 ),
                  ),
                  child: ListTile(
  title: Text(
    food['name']!,
    style: TextStyle(color: const Color.fromARGB(255, 1, 13, 20)),
  ),
  subtitle: Text(food['category']!),
  leading: CircleAvatar(child: Text('${index + 1}')),
  trailing: Text('Rs ${food['price']}'),
),
             /* child:ListTile(
                   title:Text(
                   food['Name']!,
                   style: TextStyle(color: Colors.blueGrey),
              ),
              subtitle: Text(food['Category']!),
              leading: CircleAvatar(child: Text('${index + 1}')),
              trailing: Text('\$${food['Price']}'),
             ),*/
          );
        },
      ),
    );
  }
}



