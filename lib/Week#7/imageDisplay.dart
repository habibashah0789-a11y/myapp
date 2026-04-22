import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class  GridImageDisplay  extends StatefulWidget {
  const  GridImageDisplay();

  @override
  State< GridImageDisplay> createState() => _GridImageDisplay();
}

class _GridImageDisplay extends State< GridImageDisplay> {



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: GridView(
       
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 1,
          mainAxisSpacing: 1,),
          children: [
            Image.asset("assets/images/download.jpg",fit:BoxFit.cover),
            Image.asset("assets/images/download.jpg",fit:BoxFit.cover),
            Image.asset("assets/images/download.jpg",fit:BoxFit.cover),
            Image.asset("assets/images/download.jpg",fit:BoxFit.cover),
            Text("HOURSES are my  favorite aninmlas", style:GoogleFonts.playwriteAr()),
            Text("HOURSES are my  favorite aninmlas", style:GoogleFonts.lato()),
            Text("HOURSES are my  favorite aninmlas", style:GoogleFonts.playwriteArGuides()),
            Text("HOURSES are my  favorite aninmlas", style:GoogleFonts.poppins(fontSize: 30)),
            
          ],
       
           
            ),
          );
       
  }
}