import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProScreen extends StatefulWidget {
  const ProScreen({super.key});

  @override
  State<ProScreen> createState() => _ProScreenState();
}

class _ProScreenState extends State<ProScreen> {
  Map<String, dynamic>? abhishek;

  Future<void> fatching() async {
    var response =
        await http.get(Uri.parse('https://api.restful-api.dev/objects/7'));

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      setState(() {
        abhishek = data; 
      });

    } else {
      print('error');
    }
  }

  @override
  void initState() {
    super.initState();
    fatching();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: abhishek == null
          ? Center(child: CircularProgressIndicator())
          : Card(
            child: Column(
                children: [
                  Text(
                    abhishek!["name"],    
                    style: TextStyle(fontSize: 24),
                  ),
                   Text(
                    abhishek!["id"],    
                    style: TextStyle(fontSize: 24),
                  ),
                   Text(
                    abhishek!["data"]['year'].toString(),   
                    style: TextStyle(fontSize: 24),
                  ),
                   Text(
                    abhishek!["data"]['price'].toString(),   
                    style: TextStyle(fontSize: 24),
                  ),
                  Text(
                    abhishek!["data"]['CPU model'],   
                    style: TextStyle(fontSize: 24),
                  ),
                  Text(
                    abhishek!["data"]['Hard disk size'],   
                    style: TextStyle(fontSize: 24),
                  ),
                ],
              ),
          ),
    );
  }
}
