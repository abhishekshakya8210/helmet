import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:helmet/newcrudstyle/crudtutorial.dart';
import 'package:helmet/newcrudstyle/delete.dart';
import 'package:helmet/newcrudstyle/update.dart';
import 'package:http/http.dart';

class Reading extends StatefulWidget {
   Reading({super.key,
  required this.emailcontroller,
  required this.passwordcontroller,
  });

  TextEditingController emailcontroller;
  TextEditingController passwordcontroller;

  @override
  State<Reading> createState() => _ReadingState();
}

class _ReadingState extends State<Reading> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(stream: Crudtutorial().Reading(),
       builder: (context,snapshot){
        if(snapshot.hasData){
          List data  = snapshot.data!.docs;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context,index){
              DocumentSnapshot eachDoc =  data[index];
              String id = eachDoc.id;
              Map<String, dynamic> dataDoc =
                    eachDoc.data() as Map<String, dynamic>;

              String email =  eachDoc['email'];
               String password =  eachDoc['password'];


               return Card(child: ListTile(
                title: Text(email),
                subtitle: Text(password),
                trailing: Container(
                  width: 200,
                  //color: Colors.blueGrey,
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Update(
                        emailcontroller: widget.emailcontroller,
                         passwordcontroller:widget.passwordcontroller,
                          id: id
                          ),
                          // Delete(id: 
                          // id),
                    ],
                  ),
                ),
               ),);
            
          });

        }return
          Center(
            child: CircularProgressIndicator(),
          );
        
       }
       )
    );
  }
}