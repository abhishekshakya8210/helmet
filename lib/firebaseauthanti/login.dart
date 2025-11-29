

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart' ;
import 'package:helmet/crudopration/create.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailcontroller  = TextEditingController();
  TextEditingController passwordcontroller  = TextEditingController();
  final formkey = GlobalKey<FormState>();
  ValueNotifier<bool> toggle  = ValueNotifier<bool>(false);
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool loading = false;
     void Login(String email,String password)async{
      try{
        await _auth.createUserWithEmailAndPassword(
          email: email, 
          password: password
          );
          
         
      }on FirebaseAuthException catch (e){
        print(e.toString());
      }

     }
  @override
  Widget build(BuildContext context) {
    final screenheight =  MediaQuery.of(context).size.height;
     final screenwidht =  MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                      SizedBox(
                        height: screenheight*0.1,
                        
                      ),
                      Text('Login Using Authantication',style: TextStyle(fontSize: 30,color: Colors.pink,fontWeight: FontWeight.bold),),
                      SizedBox(
                         height: screenheight*0.04,
                         
                      ),
                      TextFormField(
                        controller: emailcontroller,
                        validator: (value) {
                          if(value==null||value.isEmpty){
                            return ' Please enter your email';
                          }else if(!value.contains('@gmail.com')){
                            return 'Please enter your valid email @gmail.com';
                          }
                        },
                        decoration: InputDecoration(
                          hintText: 'email',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          )
                        ),
                      ),
                       SizedBox(
                         height: screenheight*0.02,
                         
                      ),
                      ValueListenableBuilder(
                        valueListenable: toggle, 
                        builder: (context,value,child){
                          return TextFormField(
                        controller: passwordcontroller,
                        obscureText: !toggle.value,
                        validator: (value) {
                          if(value==null||value.isEmpty){
                            return ' Please enter your password';
                          }else if(value.length<8){
                            return 'Please enter more then 8 digit';
                          }
                        },
                        decoration: InputDecoration(
                          hintText: 'Password',
                          
                          suffixIcon: GestureDetector(
                            onTap: () {
                              toggle.value =  !toggle.value;
                            },
                            child: Icon(toggle.value? Icons.visibility_off_outlined:
                              Icons.visibility)),
                          
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          )
                        ),
                      );
                      
                        }),
                      SizedBox(
                         height: screenheight*0.02,
                         
                      ),
                      ElevatedButton(onPressed: (){
                       if(formkey.currentState!.validate()){
                        Login(emailcontroller.text, passwordcontroller.text);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(backgroundColor: Colors.greenAccent,
                            content: Text('Login susseccfully ')));
                               setState(() {
                              loading = true;
                            });
                            Future.delayed(Duration(seconds: 2),(){
                           
                               Navigator.push(context, MaterialPageRoute(builder: (context)=>Create()));
                            });
                       }else{
                         ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(backgroundColor: Colors.red,
                            content: Text('Login susseccfully ')));
                             setState(() {
                              loading = false;
                            });
                       
                       }
                      },
                      style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),
                  backgroundColor: Colors.blue,
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
                       child: loading?Center(child: CircularProgressIndicator(color: Colors.white,),):
                       Text('Login',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),))
              ],
            ),
          ),
        ),
      ),
    );
  }
}