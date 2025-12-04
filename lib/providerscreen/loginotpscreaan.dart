import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Loginotpscreaan extends StatefulWidget {
   Loginotpscreaan({super.key});

  @override
  State<Loginotpscreaan> createState() => _LoginotpscreaanState();
}

class _LoginotpscreaanState extends State<Loginotpscreaan> {
  String phone = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getdata();
  }
  void getdata()async{
    SharedPreferences sharepre =await SharedPreferences.getInstance();
    setState(() {
      final phone = sharepre.getString('phone')??'no empty';
    });
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(children: [
        Text(phone)
      ],),),
    );
  }
}