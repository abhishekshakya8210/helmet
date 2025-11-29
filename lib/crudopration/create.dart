

import 'package:flutter/material.dart' ;
import 'package:helmet/crudopration/crudtutorial.dart';
import 'package:helmet/crudopration/reading.dart';

class Create extends StatefulWidget {
  const Create({super.key});

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  TextEditingController emailcontroller  = TextEditingController();
  TextEditingController namecontroller  = TextEditingController();
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    final screenheight =  MediaQuery.of(context).size.height;
     final screenwidht =  MediaQuery.of(context).size.width;
    return Scaffold(
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.pink,
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Readding(
            namecontroller: namecontroller,
             emailcontroller: emailcontroller)));
        },
      child: Icon(Icons.add,color: Colors.white,),),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: 
             Column(
              children: [
                      SizedBox(
                        height: screenheight*0.1,
                        
                      ),
                      Text('Crud opration',style: TextStyle(fontSize: 30,color: Colors.pink,fontWeight: FontWeight.bold),),
                      SizedBox(
                         height: screenheight*0.04,
                         
                      ),
                      TextFormField(
                        controller: namecontroller,
                        decoration: InputDecoration(
                          hintText: 'name',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          )
                        ),
                      ),
                       SizedBox(
                         height: screenheight*0.02,
                         
                      ),
                      TextFormField(
                        controller: emailcontroller,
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
                      ElevatedButton(onPressed: (){
                        Crudtutorial().Create(
                          namecontroller.text, 
                          emailcontroller.text);
                      
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(backgroundColor: Colors.greenAccent,
                            content: Text('Create susseccfully ')));
                      
                         
                        
                       
                      },
                      style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),
                  backgroundColor: Colors.pink,
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
                       child: loading?Center(child: CircularProgressIndicator(color: Colors.white
                       ,),):
                       Text('Create',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),))
              ],
            ),
          ),
        ),
      
    );
  }
}