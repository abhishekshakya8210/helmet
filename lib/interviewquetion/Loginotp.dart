import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class VerifyLoginOtpPage extends StatefulWidget {
  const VerifyLoginOtpPage({super.key});

  @override
  State<VerifyLoginOtpPage> createState() => _VerifyLoginOtpPageState();
}

class _VerifyLoginOtpPageState extends State<VerifyLoginOtpPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  bool isLoading = false;

  Future<void> verifyLoginOtpAPI() async {
    // Simple validation
    if (emailController.text.isEmpty || otpController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email and OTP both are required")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    var url = Uri.parse("https://admin.creasip.com/api/verify-login-otp");

    var response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": emailController.text,
        "otp": otpController.text,
      }),
    );

    setState(() {
      isLoading = false;
    });

    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    var data = jsonDecode(response.body);

    // Success Case
    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login OTP Verified Successfully!")),
      );
    } 
    
    // Error Case
    else {
      if (data["errors"] != null) {
        String errorMessage = data["errors"].toString();
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMessage)));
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
        title: const Text("Verify Login OTP"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: otpController,
              decoration: const InputDecoration(
                labelText: "Enter OTP",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: verifyLoginOtpAPI,
                    child: const Text("Verify OTP"),
                  ),
          ],
        ),
      ),
    );
  }
}
