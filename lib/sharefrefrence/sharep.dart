import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Sharep extends StatefulWidget {
  const Sharep({super.key});

  @override
  State<Sharep> createState() => _SharepState();
}

class _SharepState extends State<Sharep> {
  TextEditingController namecontroller = TextEditingController();
  static const  keyname = 'name';

  var namevalue = "no value saved";

  @override
  void initState() {
    super.initState();
    getvalue();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: namecontroller,
                decoration: InputDecoration(
                    hintText: 'WRITE ANYTHING',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10))),
              ),
              const SizedBox(height: 20),

              // SAVE BUTTON
              ElevatedButton(
                  onPressed: () async {
                    var prefs = await SharedPreferences.getInstance();

                    // Save the value
                    await prefs.setString(keyname, namecontroller.text);

                    // update UI after saving
                    getvalue();
                  },
                  child: const Text('SAVE')),

              const SizedBox(height: 20),

              // SHOW SAVED VALUE
              Text(
                namevalue,
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // LOAD value from shared preferences
  void getvalue() async {
    var prefs = await SharedPreferences.getInstance();

    // mistake fixed → you wrote: namevalue = keyname ?? "no value saved";
    // correct one:
    namevalue = prefs.getString(keyname) ?? "no value saved";

    setState(() {});
  }
}
