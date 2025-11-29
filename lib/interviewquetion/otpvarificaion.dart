import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class VerifyOtpPage extends StatefulWidget {
  const VerifyOtpPage({super.key});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  bool isLoading = false;

  Future<void> verifyOtpAPI() async {
    // Validations
    if (emailController.text.isEmpty || otpController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter both email and OTP")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    var url = Uri.parse("https://admin.creasip.com/api/verify-otp");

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

    
    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP Verified Successfully!")),
      );
    } 
    // Error
    else {
      if (data["errors"] != null) {
        String errorMsg = data["errors"].toString();
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMsg)));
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
        title: const Text("Verify OTP"),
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
                    onPressed: verifyOtpAPI,
                    child: const Text("Verify OTP"),
                  ),
          ],
        ),
      ),
    );
  }
}
