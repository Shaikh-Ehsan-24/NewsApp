
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/screen/home_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}



class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
     Timer(Duration(seconds: 7), (){
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>  HomeScreen()));
     });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          children: [
            Image.asset("assets/images/news one.jpg",height: 700,),
            Text("Top Headlines",style: GoogleFonts.lato(letterSpacing: 1),),
            SizedBox(height: 20,),
            SpinKitChasingDots(color: Colors.blue,)
          ],
        ),
    );
  }
}
