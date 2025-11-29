import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Diya extends StatefulWidget {
  const Diya({super.key});

  @override
  State<Diya> createState() => _DiyaState();
}

class _DiyaState extends State<Diya> {
  List isvalue = [];

   Future<void>fachingdataapi()async{
    var response = await http.get(Uri.parse('https://fakestoreapi.com/products/'));
    var data = jsonDecode(response.body);
    if(response.statusCode==200){
      setState(() {
         isvalue = data;
      });
     
    }

  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fachingdataapi();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isvalue.isEmpty?Center(child: CircularProgressIndicator(),):
      ListView.builder(
        itemCount: isvalue.length,
        itemBuilder: (context,index){
        return Card(
          child: Column(
            children: [
              Text(isvalue[index]['id'].toString()),
              Text(isvalue[index]['price'].toString()),
              Text(isvalue[index]['title']),
              Text(isvalue[index]['description']),
              Text(isvalue[index]['category']),
              Text(isvalue[index]['rating']['rate'].toString()),
              Text(isvalue[index]['rating']['count'].toString()),

              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Image(image: NetworkImage(isvalue[index]['image'])))
              
            ],
          ),
        );
      })
    );
  }
}