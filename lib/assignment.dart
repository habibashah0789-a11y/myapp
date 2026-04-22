import 'package:flutter/material.dart';

class Assignment extends StatefulWidget {
  const Assignment({super.key, required String title});

  @override
  State<Assignment> createState() => _AssignmentState();
}
class _AssignmentState extends State<Assignment> {
  List<Map<String,dynamic>>food=[
    {'name':'burger',"prize":250,'categery':'fast food'},
  {'name':'burger1',"prize":2500,'categery':'street food'},
];
  @override
  Widget build(
    BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body:ListView.builder(
        itemCount:food.length,
        itemBuilder:(
          context, index){
          return Container(
            margin:
             EdgeInsets.symmetric(
              horizontal: 10,vertical: 5),
            padding:
             EdgeInsets.symmetric(
              horizontal:3,vertical:4),
            decoration:
             BoxDecoration(
              color: Color.fromARGB(0, 139, 189, 4),   //simple border
            border:Border.all(
              width: 2,color: Color.fromARGB(0, 194, 122, 14))),
             child: Row(
              children: [
              CircleAvatar(       
                child:Text(
                  "${index+1}")),
              SizedBox(
                width:10,),
              Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                Text(
                  food[index]["name"],style:TextStyle(
                    fontWeight: FontWeight.bold
                ),
                ),
                  Text(
                  food[index]["categery"],style:TextStyle(
                    fontWeight: FontWeight.bold
                ),                  
                )
              ],
              ),
              Spacer(),
              Text(
                "Rs. ${food[index]["prize"]}")
              ],
             ),
          );
        }
      )
    );   
  }
}

  