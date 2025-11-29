import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class CastomScreen extends StatefulWidget {
  const CastomScreen({super.key});

  @override
  State<CastomScreen> createState() => _CastomScreenState();
}

class _CastomScreenState extends State<CastomScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final keyform  =GlobalKey<FormState>();
   void login(String email,String password)async{
    try{
      var   response = await http.post(Uri.parse('https://dummyjson.com/test'),
      headers: {
        "Content-Type":"application/json",

      },
      body: jsonEncode({
        "email":email,
        "password":password
      }),
         );

         if(response.statusCode==200){
           ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
          backgroundColor: Colors.green,
          content: Text('Login successfully${response.body}')));
          print(response.body);

         }else{
                ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
          backgroundColor: Colors.red,
          content: Text('Login failed${response.body}')));
          print('Login failed${response.body}');
         }
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('catch error ${e.toString()}')),
          
      );
      print('catch error ${e.toString()}');
    }
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: keyform,
            child: Column(
              children: [
                SizedBox(height: 30,),
                Text('Login api ',style: TextStyle(fontSize: 30,color: Colors.blue,fontWeight: FontWeight.bold),),
                SizedBox(height: 20,),
                TextFormField(
                  controller: emailcontroller,
                  validator: (value) {
                    if(value==null||value.isEmpty){
                      return 'please enter your email';
                    }else if(!value.contains('@gmail.com')){
                      return 'please enter your valid email';
                    }
                  
                  },
                  decoration: InputDecoration(
                    hintText: 'email',
                  ),
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: passwordcontroller,
                  validator: (value) {
                    if(value==null||value.isEmpty){
                      return 'please enter your password';
                    }else if(value.length<8){
                      return 'please enter your password more then 8 digit';
                    }
                  
                  },
                  decoration: InputDecoration(
                    hintText: 'password',
                  ),
                ),
                SizedBox(height: 30,),
                ElevatedButton(onPressed: (){
                  if(keyform.currentState!.validate()){
                     login(emailcontroller.text, passwordcontroller.text);

                  }else{
                    print('validate error');
                  }
                }, 

                style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
                child: Text('Login',style: TextStyle(color: Colors.white),))
              ],
            ),
          ),
        )
      ),
    );
  }
}