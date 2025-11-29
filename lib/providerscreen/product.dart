import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:helmet/providerscreen/dumiapi.dart';
import 'package:http/http.dart' as http;

class Product1 extends StatefulWidget {
  const Product1({super.key});

  @override
  State<Product1> createState() => _Product1State();
}

class _Product1State extends State<Product1> {
  List abhi =  [];
  Future<void>fatchingdata()async{
    var response = await http.get(Uri.parse('https://fakestoreapi.com/carts'));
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
              Text(abhi[index]['id'].toString()),
              Text(abhi[index]['userId'].toString()),
              Text(abhi[index]['data'].toString()),
               Text(abhi[index]['products'].toString()),
              
             
              

            ],
          ),
        );
      })
    );
  }
}