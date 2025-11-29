import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class MassageScreen extends StatefulWidget {
  const MassageScreen({super.key});

  @override
  State<MassageScreen> createState() => _MassageScreenState();
}

class _MassageScreenState extends State<MassageScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionconroller =  TextEditingController();
  final keyform = GlobalKey<FormState>();
  bool loading = false;
  void login(String title, String Discription)async{
    try{
     var response = await http.post(Uri.parse('https://try-beeceptor.free.beeceptor.com/todos'),
     headers: {
      "Content-Type":"application/json",
     },
     body: jsonEncode({
      "title":titleController.text,
      "description":descriptionconroller.text
     }),
          
     );
     if(response.statusCode==200||response.statusCode==201){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text("body responce ${response.body}"))
      );
     }else{
       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text("exaptions ${response.body}"))
      );
     
     }

    }catch(e){
       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text("error responce ${e.toString()}"))
      );
     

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

                SizedBox(
                  height: 40,
                ),
                TextFormField(
                  controller: titleController,
                  validator: (value) {
                    if(value==null||value.isEmpty){
                      return 'enter your title';
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'title'
                  ),
                ),
                SizedBox(height: 15,),
                TextFormField(
                  controller:descriptionconroller,
                  validator: (value) {
                    if(value==null||value.isEmpty){
                      return 'enter your title';
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'Discription'
                  ),
                ),
                SizedBox(height: 25,),
                ElevatedButton(onPressed: (){
                  if(keyform.currentState!.validate()){
                    login(titleController.text,
                     descriptionconroller.text);
                  }else{
                    print('eror');
                  }
                }, 
                style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
                child: Text('Submit',style: TextStyle(
                  fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),)),
              ],
            ),
          ),
        )
      ),
    );
  }
}