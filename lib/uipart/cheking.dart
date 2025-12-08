import 'package:flutter/material.dart';

class Cheking extends StatefulWidget {
  const Cheking({super.key});

  @override
  State<Cheking> createState() => _ChekingState();
}

class _ChekingState extends State<Cheking> {
  bool inselect = false;
  String? gender; // null initially

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            
            // Checkbox
            Card(
              child: CheckboxListTile(
                checkColor: Colors.white,
                activeColor: Colors.red,
                title: Text('God is real'),
                subtitle: Text('Believe in god one day god solve all problems?'),
                value: inselect,
                onChanged: (value) {
                  setState(() {
                    inselect = value!;
                  });
                },
              ),
            ),

            SizedBox(height: 20),

            // Radio
            Card(
              child: Column(
                children: [
                  RadioListTile(
                    title: Text('Male'),
                    value: "Male",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value.toString();
                      });
                    },
                  ),
                  RadioListTile(
                    title: Text('Female'),
                    value: "Female",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value.toString();
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
