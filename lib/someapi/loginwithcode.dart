import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:helmet/provider/loginprovider.dart';
import 'package:helmet/someapi/otp.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class Loginwithcode extends StatelessWidget {
  const Loginwithcode({super.key});

  @override
  Widget build(BuildContext context) {
    final loginprovider = Provider.of<Loginprovider>(context);
    return Scaffold(
      body: Center(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: loginprovider.formkey,
          child: Column(
            children: [
              SizedBox(height: 50,),
              Text('Login with api',style: TextStyle(fontSize: 30,color: Colors.purple,fontWeight: FontWeight.bold),),
              SizedBox(height: 30,),
              TextFormField(
                controller: loginprovider.fullnamecontroller,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'enter your fullname';
                  }
                },
                decoration: InputDecoration(
                hintText: 'full name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
                ),
              ),
               SizedBox(height: 15,),
              TextFormField(
                controller: loginprovider.emailcontroller,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'enter your email';
                  }else if(!value.contains('@gmail.com')){
                    return 'enter your valid @gmail.com';
                  }
                },
                decoration: InputDecoration(
                hintText: 'email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
                ),
              ),
               SizedBox(height: 15,),
              TextFormField(
                maxLength: 10,
                controller: loginprovider.mobilecontroller,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'enter your mobile number';
                  }else if(value.length<10){
                    return 'please enter your mobile number';
                  }
                },
                decoration: InputDecoration(
                hintText: 'mobile',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){
                if(loginprovider.formkey.currentState!.validate()){
                  loginprovider.login(context);
                }else{
                  print('error');
                }
              },
              style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.purple,shape: 
              RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
               child:loginprovider.loading?Center(child: CircularProgressIndicator(color: Colors.white,),):
                Text('Login Now',style: TextStyle(
                fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),)),
            ],
          ),
        ),
      ),),
    );
  }
}