import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:helmet/someapi/otp.dart';
import 'package:http/http.dart' as http;

class Loginprovider with ChangeNotifier {
  TextEditingController fullnamecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController mobilecontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();

  bool loading = false;

  // ✅ FIXED — login function properly outside
  Future<void> login(BuildContext context) async {
    loading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://staging.easymotorbike.asia/api/v1/signup'),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "fullname": fullnamecontroller.text.trim(),
          "email": emailcontroller.text.trim(),
          "mobile_code": "91+",
          "mobile": mobilecontroller.text.trim(),
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text('Login successfully'),
          ),
        );

        Future.delayed(Duration(seconds: 2), () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Otp()),
          );
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text('Error: ${response.body}'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Exception: ${e.toString()}'),
        ),
      );
    }

    loading = false;
    notifyListeners();
  }
}
