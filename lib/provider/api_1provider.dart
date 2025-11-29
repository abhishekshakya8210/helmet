import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class Api1provider with ChangeNotifier{
    List abhishek = [];
  Future<void> abhishekapi()async{
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/'));
    var data = jsonDecode(response.body);
    if(response.statusCode==200){
  
        abhishek = data;
      notifyListeners();
    }
  }

}