import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Mcsquerprovider with ChangeNotifier{
 
  TextEditingController   phonecontroller =  TextEditingController();
  final keyform = GlobalKey<FormState>();
  void login( String phone)async{
      var response = await http.post(Uri.parse('https://pathak-testing.onrender.com/api/otp/send'),
      headers: {
        "Content-Type": "application/json"
      },
      body: jsonEncode({
       
        "phone":phone,
        
      }),
      
      );
      if(response.statusCode==200){
        try{
                 print('login successfully: ${response.body}');
                
        }catch(e){
  print('login faild: ${e.toString()}');
        }
      }else{
         print('login faild: ${response.body}');

      }
    

   
  
  }
  
}