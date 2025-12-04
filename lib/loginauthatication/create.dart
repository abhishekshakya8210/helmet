
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class Createscreen extends StatefulWidget {
  const Createscreen({super.key});

  @override
  State<Createscreen> createState() => _CreatescreenState();
}

class _CreatescreenState extends State<Createscreen> {
  TextEditingController emailcontroller  = TextEditingController();
  TextEditingController passwordcontroller  = TextEditingController();
  final   FirebaseAuth _auth = FirebaseAuth.instance;
 void login(String email ,String password)async{
  try{
    await _auth.createUserWithEmailAndPassword(email: email, password: password);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('login successufly')),
    );

  }on FirebaseAuthException catch(e){
    print(e.toString());
  }
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text('Login Authatication'),
            SizedBox(height: 20,),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
             SizedBox(height: 20,),
            TextFormField(
              controller: passwordcontroller,
              
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
          login(emailcontroller.text, passwordcontroller.text);
            }, 
            child: Text('login'))
          ],
        ),
      ),),
    );
  }
}