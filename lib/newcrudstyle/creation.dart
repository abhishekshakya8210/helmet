
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:helmet/newcrudstyle/crudtutorial.dart';
import 'package:helmet/newcrudstyle/reading.dart';

class Creation extends StatefulWidget {
  const Creation({super.key});

  @override
  State<Creation> createState() => _CreationState();
}

class _CreationState extends State<Creation> {
  TextEditingController emailcontroller  = TextEditingController();
  TextEditingController passwordcontroller  = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>
        Reading(
          emailcontroller: emailcontroller,
           passwordcontroller: passwordcontroller
           )));
      }
      
      ,child: Icon(Icons.add),),
      body: Center(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text('crud opration'),
            SizedBox(height: 20,),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                hintText: 'email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
             SizedBox(height: 20,),
            TextFormField(
              controller: passwordcontroller,
              
              decoration: InputDecoration(
                hintText: 'password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
          Crudtutorial().Creation(
            emailcontroller.text, passwordcontroller.text
            );
            }, 
            child: Text('send firebase'))
          ],
        ),
      ),),
    );
  }
}