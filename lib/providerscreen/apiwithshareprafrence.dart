import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:helmet/providerscreen/otpshare.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Apiwithshareprafrence extends StatefulWidget {
  const Apiwithshareprafrence({super.key});

  @override
  State<Apiwithshareprafrence> createState() => _ApiwithshareprafrenceState();
}

class _ApiwithshareprafrenceState extends State<Apiwithshareprafrence> {
  TextEditingController phonecontroller = TextEditingController();
  login(String phone)async{
    try{
  final response =  await http.post(Uri.parse('https://pathak-testing.onrender.com/api/otp/send'),
  headers: {
    "Content-Type":"application/json",
  },
  body: jsonEncode({
    "phone":phone,
  }));
  if(response.statusCode==200){
    print('login ${response.body}');
  }else{
    print('login errror ${response.body}');
  }
    }catch(e){
      print('errorr ${e.toString()}');

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
               TextFormField(
                maxLength: 10,
                controller: phonecontroller,
                decoration: InputDecoration(
                  hintText: 'phone',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  )
                ),
               ),
               SizedBox(height: 20,),
               ElevatedButton(onPressed: ()async{
                SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
                sharedPreferences.setString("phone",phonecontroller.text);
               login(phonecontroller.text);
               Navigator.push(context, MaterialPageRoute(builder: (context)=>Otpsharescreen(phone: phonecontroller.text)));
               }, 
               style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.redAccent,
               shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
               child: Text('send otp',style: TextStyle(
                fontWeight: FontWeight.bold,fontSize: 20,color: Colors.white),))
            ],
          ),
        ),
      ),
    );
  }
}