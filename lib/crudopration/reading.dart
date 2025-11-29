import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:helmet/crudopration/crudtutorial.dart';
import 'package:helmet/crudopration/delete.dart';
import 'package:helmet/crudopration/update.dart';

class Readding extends StatefulWidget {
  const Readding({
    super.key,
    required this.namecontroller,
    required this.emailcontroller,
  });

  final TextEditingController namecontroller;
  final TextEditingController emailcontroller;

  @override
  State<Readding> createState() => _ReaddingState();
}

class _ReaddingState extends State<Readding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: Crudtutorial().Radding(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<DocumentSnapshot> data = snapshot.data!.docs;

            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                DocumentSnapshot eachDoc = data[index];
                String id = eachDoc.id;

                Map<String, dynamic> dataDoc =
                    eachDoc.data() as Map<String, dynamic>;
                String name = dataDoc['Name'];
                String email = dataDoc['Email'];

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(
                        (index + 1).toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(name),
                    subtitle: Text(email),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min, // ✅ Important fix
                      children: [
                        Update(
                          namecontroller: widget.namecontroller, // ✅ fixed
                          emailcontroller: widget.emailcontroller,
                          id: id,
                        ),
                        const SizedBox(width: 10),
                        Delete(id: id),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
