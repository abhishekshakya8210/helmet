import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:helmet/crudopration/create.dart';
import 'package:helmet/realtimedatabase/creat.dart';

class DataScreen extends StatefulWidget {
  const DataScreen({super.key});

  @override
  State<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends State<DataScreen> {
  TextEditingController datacontroller = TextEditingController();

  
  final databaseReference = FirebaseDatabase.instance.ref('newpost-');
  bool  laoding= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateScreen()));
      },
      child: Icon(Icons.add),),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const SizedBox(height: 200),
              TextFormField(
              maxLines: 5,
                controller: datacontroller,
                decoration: InputDecoration(
                  hintText: 'send data',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  String id = DateTime.now().millisecondsSinceEpoch.toString();
                  databaseReference.child(id).set({
                    "ID": '122',
                    "Data": datacontroller.text, 
                  }).then((value) {
                    print('data uploaded');
                  }).onError((error, stackTrace) {
                    print('error: $error');
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
                      content: Text('data pass on firebase realtime')));

                      setState(() {
                        laoding =true;
                      });
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(350, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: Colors.blue,
                ),
                child: laoding?Center(child: CircularProgressIndicator(),): Text(
                  'Edite',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
