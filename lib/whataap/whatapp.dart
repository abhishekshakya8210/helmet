import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class WhatsAppLauncher extends StatelessWidget {
  WhatsAppLauncher({super.key});

  // 🔹 1. WhatsApp app ko sirf open karna
  Future<void> openWhatsApp() async {
    var url = Uri.parse("whatsapp://send");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      print("WhatsApp is not installed");
    }
  }

  // 🔹 2. WhatsApp ko specific number ke saath open karna
  Future<void> openWhatsAppToNumber(String phone, String message) async {
    var url = Uri.parse("whatsapp://send?phone=$phone&text=$message");

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      print("WhatsApp is not installed");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Open WhatsApp App"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔹 Button 1: Open WhatsApp App
            ElevatedButton(
              onPressed: () {
                openWhatsApp();
              },
              child: const Text(
                "Open WhatsApp",
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Button 2: Open WhatsApp Number + Message
            ElevatedButton(
              onPressed: () {
                openWhatsAppToNumber("+9648628225", "Hello Bro!");
              },
              child: const Text(
                "Send Message to Number",
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 40),

            // 🔹 Container Click
            GestureDetector(
              onTap: () {
                openWhatsApp();
              },
              child: Container(
                height: 60,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    "Open WhatsApp (Container)",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
