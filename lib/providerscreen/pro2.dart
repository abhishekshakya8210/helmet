import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:helmet/providerscreen/dumy2.dart';
import 'package:http/http.dart' as http;

class Pro2Screen extends StatefulWidget {
  const Pro2Screen({super.key});

  @override
  State<Pro2Screen> createState() => _Pro2ScreenState();
}

class _Pro2ScreenState extends State<Pro2Screen> {
  List name  =[];
  Future<void>fatchingapi()async{
   var response =  await http.get(Uri.parse("https://api.restful-api.dev/objects"));
   var data = jsonDecode(response.body);
   if(response.statusCode==200){
    setState(() {
      name = data;
    });
   }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fatchingapi();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: name.isEmpty?Center(child: CircularProgressIndicator(),):
      ListView.builder(
        itemCount: name.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context,index){
        return Card(
          child: Column(children: [
            Text(name[index]['id']),
            Text(name[index]['name']),
            Text(name[index]['data']['color']),
            Text(name[index]['data']['capacity']),

          ],),
        );
      })
    );
  }
}