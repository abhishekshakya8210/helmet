import 'package:cloud_firestore/cloud_firestore.dart';

class Crudtutorial {
  CollectionReference  obj  = 
  FirebaseFirestore.instance.collection('proccess');

  Future<void>Creation(
    String email,
    String password

  ){
    return obj.add(
      {
        'email':email,
        'password':password
      }
    );

  }

  Stream<QuerySnapshot>Reading(){
    return obj.snapshots();
  }

  Future<void>Update(
    String email,
    String password,
    String id
  ){
 return obj.doc(id).update({
       'email':email,
        'password':password
    });
  }
}