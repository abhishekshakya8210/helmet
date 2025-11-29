

import 'package:flutter/material.dart';
import 'package:helmet/firebaseauthanti/login.dart';
import 'package:helmet/firebaseauthanti/splashservices.dart';

class SplashScreeen extends StatefulWidget {
  const SplashScreeen({super.key});

  @override
  State<SplashScreeen> createState() => _SplashScreeenState();
}

class _SplashScreeenState extends State<SplashScreeen> {

  Splashservices splashservices = Splashservices();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
    });
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Text('Make practice',style: TextStyle(fontSize: 35,
      fontWeight: FontWeight.bold,color: Colors.pink),),),
    );
  }
}