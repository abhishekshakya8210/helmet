import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:helmet/provider/api_1provider.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class ApiScreeen_1 extends StatefulWidget {
  const ApiScreeen_1({super.key});

  @override
  State<ApiScreeen_1> createState() => _ApiScreeen_1State();
}

class _ApiScreeen_1State extends State<ApiScreeen_1> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<Api1provider>(context,listen: false).abhishekapi();
  }

  @override
  Widget build(BuildContext context) {
    final api1provider = Provider.of<Api1provider>(context);
    return Scaffold(
      body: api1provider.abhishek.isEmpty?Center(child: CircularProgressIndicator(),):
      ListView.builder(itemBuilder: (context ,index){
        return Card(child: ListTile(
          title: Text(api1provider.abhishek[index]['title']),
          subtitle: Text(api1provider.abhishek[index]['body']),
        ),);
      }),
    );
  }
}