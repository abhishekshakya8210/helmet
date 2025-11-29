import 'package:flutter/material.dart';

class CheckScreen extends StatefulWidget {
  const CheckScreen({super.key});

  @override
  State<CheckScreen> createState() => _CheckScreenState();
}

class _CheckScreenState extends State<CheckScreen> {
  bool isSelected = false;   
  String? isvalue;  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Card(
              color: Colors.pink.shade300,
              child: ListTile(
                leading: Checkbox(
                  value: isSelected,  

                  onChanged: (value) {
                    setState(() {
                      isSelected = value!;   
                    });
                  },
                ),
                title: Text('Is he right'),
              ),
            ),




            ////////////////////////////////        radio botton/////////
            
           SizedBox(height: 40,),
 // radio ke liye String use karna chahiye

RadioListTile(
  title: Text('male'),
  activeColor: Colors.blue,
  value: 'male',
  groupValue: isvalue,
  onChanged: (value) {
    setState(() {
      isvalue = value.toString();
    });
  },
),

RadioListTile(
  title: Text('female'),
  activeColor: Colors.blue,
  value: 'female',
  groupValue: isvalue,
  onChanged: (value) {
    setState(() {
      isvalue = value.toString();
    });
  },
),


          ],
        ),
      ),
    );
  }
}
