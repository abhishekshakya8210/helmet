import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:helmet/providerscreen/loginotpscreaan.dart';
import 'package:http/http.dart' as http;
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

class Otpsharescreen extends StatefulWidget {
  String phone;
   Otpsharescreen({super.key,
   required this.phone});

  @override
  State<Otpsharescreen> createState() => _OtpsharescreenState();
}

class _OtpsharescreenState extends State<Otpsharescreen> {
  TextEditingController otpcontroller = TextEditingController();
  login(String phone,String otp)async{
    try{
  final response =  await http.post(Uri.parse('https://pathak-testing.onrender.com/api/otp/verify'),
  headers: {
    "Content-Type":"application/json",
  },
  body: jsonEncode({
    "phone":phone,
    "otp":otpcontroller.text,
  }));
  if(response.statusCode==200){
    var data = jsonDecode(response.body);
    String? userId = data['userId']?.toString();
    print('successfully ${response.body}');
    print('userid = ${userId}');
  }else{
    print('otp errror ${response.body}');
  }
    }catch(e){
      print('errorr ${e.toString()}');

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            otpcontroller.text=verificationCode;
        }, // end onSubmit
    ),

             SizedBox(height: 20,),
             ElevatedButton(onPressed: (){
             login(widget.phone,otpcontroller.text);
             Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginotpscreaan()));
             }, 
             style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.redAccent,
             shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
             child: Text('send otp',style: TextStyle(
              fontWeight: FontWeight.bold,fontSize: 20,color: Colors.white),))
          ],
        ),
      ),
    );
  }
}