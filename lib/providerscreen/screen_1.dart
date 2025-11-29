import 'package:flutter/material.dart';
import 'package:helmet/provider/countprovider.dart';
import 'package:provider/provider.dart';

class CountScreeen extends StatelessWidget {
  const CountScreeen({super.key});

  // int count = 0;
  @override
  Widget build(BuildContext context) {
    final countprovider =  Provider.of<Countprovider>(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
       countprovider.setvalue();
      },
      child: Icon(Icons.add),),
      body: Center(child: Text(countprovider.count.toString(),style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),)
      ,
    );
  }
}