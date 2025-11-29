import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  
  final ref = FirebaseDatabase.instance.ref('newpost-');
  TextEditingController namecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [

            // Search bar
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: namecontroller,
                decoration: InputDecoration(
                  hintText: 'Search items',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onChanged: (value) {
                  setState(() {}); // refresh list when typing
                },
              ),
            ),

            // List
            Expanded(
              child: FirebaseAnimatedList(
                query: ref,
                itemBuilder: (context, snapshot, animation, index) {

                  String data = snapshot.child("Data").value.toString();

                  // search filter
                  if (namecontroller.text.isNotEmpty &&
                      !data.toLowerCase().contains(
                        namecontroller.text.toLowerCase(),
                      )) {
                    return SizedBox(); // hide item
                  }

                  return ListTile(
                    title: Text(snapshot.child('Data').value.toString()),
                    subtitle: Text(snapshot.child('ID').value.toString()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
