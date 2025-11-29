import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  String? loginWith; 

  bool isLoading = false;

  Future<void> loginAPI() async {

    // Validation
    if (emailController.text.isEmpty || loginWith == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email and select login_with")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    var url = Uri.parse("https://admin.creasip.com/api/login");

    var response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": emailController.text,
        "login_with": loginWith,
      }),
    );

    setState(() {
      isLoading = false;
    });

    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    var data = jsonDecode(response.body);

    // Success
    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Success!")),
      );
    }
    // Error
    else {
      if (data["errors"] != null) {
        String errorText = data["errors"].toString(); // show all errors
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorText)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data["message"] ?? "Something went wrong")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login Page"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email or Phone",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Login With",
                border: OutlineInputBorder(),
              ),
              value: loginWith,
              items: const [
                DropdownMenuItem(value: "email", child: Text("Email")),
                DropdownMenuItem(value: "mobile", child: Text("Mobile")),
              ],
              onChanged: (value) {
                setState(() {
                  loginWith = value;
                });
              },
            ),

            const SizedBox(height: 20),

            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: loginAPI,
                    child: const Text("Login"),
                  ),
          ],
        ),
      ),
    );
  }
}
