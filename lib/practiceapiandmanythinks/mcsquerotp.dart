import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:http/http.dart' as http;

class Mcsquerotp extends StatefulWidget {
  String phone;
   Mcsquerotp({super.key,
  required this.phone});

  @override
  State<Mcsquerotp> createState() => _McsquerotpState();
}

class _McsquerotpState extends State<Mcsquerotp> {
  TextEditingController otpcontroller = TextEditingController();
  void otpscreen(String phone , String otp)async{
    try{
      var response = await http .post(Uri.parse('https://pathak-testing.onrender.com/api/otp/verify'),
      headers: {
        "Content-Type":"application/json"
      },
      body:jsonEncode({
         "phone":phone,
        "otp":otpcontroller.text
      })
      );  
      if(response.statusCode==200){
        var data = jsonDecode(response.body);
        String? userId =  data['userId']?.toString();
        print('otp successfully ${response.body}');
      }else{
        print('otp failed ${response.body}');
      }


    }catch(e){
      print(e.toString());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Center(child:  Column(
        children: [
          SizedBox(height: 30,),
          Text('otp',style: TextStyle(fontSize: 20),),
            SizedBox(height: 30,),
        OtpTextField(
        numberOfFields: 4,
        borderColor: Color(0xFF512DA8),
        //set to true to show as box or false to show as dash
        showFieldAsBox: true, 
        //runs when a code is typed in
        onCodeChanged: (String code) {
            //handle validation or checks here           
        },
        //runs when every textfield is filled
        onSubmit: (String verificationCode){
           otpcontroller.text =verificationCode;
        }, // end onSubmit
    ),
         
          SizedBox(height: 30,),
          ElevatedButton(onPressed: (){
           otpscreen(widget.phone, otpcontroller.text);
            
          },
          style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.blue,shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10)
          )),
           child: Text('Login',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),))
        ],
      ),
    )),
  
    );
  }
}