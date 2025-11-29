import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:helmet/providerscreen/dumiapi.dart';
import 'package:http/http.dart' as http;

class Objext extends StatefulWidget {
  const Objext({super.key});

  @override
  State<Objext> createState() => _ObjextState();
}

class _ObjextState extends State<Objext> {
  List abhi =  [];
  Future<void>fatchingdata()async{
    var response = await http.get(Uri.parse('https://api.restful-api.dev/objects'));
    var data = jsonDecode(response.body);
    if(response.statusCode==200){
      setState(() {
        abhi = data;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fatchingdata();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: abhi.isEmpty?Center(child: CircularProgressIndicator(),):
      ListView.builder(
        itemCount: abhi.length,
        itemBuilder: (context,index){
        return Card(
          child: Column(
            children: [
              Text(abhi[index]['id']),
              Text(abhi[index]['name']),
              Text(abhi[index]['data']['color']),
              Text(abhi[index]['data']['capacity']),
              
              
             
              

            ],
          ),
        );
      })
    );
  }
}