import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:http/http.dart' as http;

class Otp extends StatefulWidget {
   Otp({super.key});


  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  TextEditingController Otpcontroller = TextEditingController();
  void  login( String email, String otp)async{
    try{
        final responce = await http.post(Uri.parse('https://staging.easymotorbike.asia/api/v1/signup'),
    headers: {
      "Content-Type":"application/json"
    },
    body: jsonEncode({
     
      "email":"naina@gmail.com",
      
      "otp":otp,
    }),
    );
    if(responce.statusCode==200){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text('otp  successfully'))
          
      );
     
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('otp else error${responce.body}'))
      );
      
    }
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('otp failed${e.toString()}'))
      );
      
    

    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(
        children: [
          SizedBox(height: 40,),
          Text('Otp page',style: TextStyle(fontSize: 30,color: Colors.purple,fontWeight: FontWeight.bold),),
          SizedBox(height: 30,),

         OtpTextField(
          
        numberOfFields: 5,
        borderColor: Color(0xFF512DA8),
        //set to true to show as box or false to show as dash
        showFieldAsBox: true, 
        //runs when a code is typed in
        onCodeChanged: (String code) {
            //handle validation or checks here           
        },
        //runs when every textfield is filled
        onSubmit: (String verificationCode){
            showDialog(
                context: context,
                builder: (context){
                return AlertDialog(
                    title: Text("Verification Code"),
                    content: Text('Code entered is $verificationCode'),
                );
                }
            );
        }, // end onSubmit
    ),
    
   SizedBox(height: 30,),
   ElevatedButton(onPressed: (){
               
              },
              style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.purple,shape: 
              RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
               child:
                Text('submit',style: TextStyle(
                fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),)),
        ],
      )),
    );
  }
}