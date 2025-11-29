import 'package:flutter/material.dart';

class Newcomponent extends StatefulWidget {
  const Newcomponent({super.key});

  @override
  State<Newcomponent> createState() => _NewcomponentState();
}

class _NewcomponentState extends State<Newcomponent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:ListView.builder(itemCount: 20,
        itemBuilder: (context,index){
        return ListTile(
          title: Text('data ${index+1}'),
          subtitle: Text('data ${index+20}'),
          t
        )
      })
    );
  }
}