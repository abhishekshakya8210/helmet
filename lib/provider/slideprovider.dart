import 'package:flutter/material.dart';

class Slideprovider with ChangeNotifier{
  double value =  0.1;
  

  void newvalue(context){
    value = context;
    notifyListeners();
  }
}