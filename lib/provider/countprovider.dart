import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

class Countprovider with ChangeNotifier{
  int count = 0;
  void setvalue(){
    count++;
     notifyListeners();
  }
  
}