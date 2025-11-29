import 'package:flutter/material.dart';
import 'package:helmet/crudopration/crudtutorial.dart';

class Delete extends StatelessWidget {
   Delete({super.key,
  required this.id,
  }
  );
  String id;

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
        Crudtutorial().Delete(id);
    }, icon: Icon(Icons.delete));
  }
}