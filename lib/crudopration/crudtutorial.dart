import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Crudtutorial {
  final CollectionReference obj  = 
  FirebaseFirestore.instance.collection('tyag');

  Future<void> Create(
    String name,
    String email,

  ){
    return obj.add({
      "Name":name,
      "Email":email,
    }

    );

  }

  Stream<QuerySnapshot>Radding(){
    return obj.snapshots();
  }



  Future<void >Update(
    String name,
    String email,
    String id,
  ){
    return obj.doc(id).update({
       "Name":name,
      "Email":email,
    });
  }
   

   Future<void>Delete(String id){
    return obj.doc(id).delete();
   }

}