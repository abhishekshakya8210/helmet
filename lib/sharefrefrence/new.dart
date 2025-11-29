import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NewScreen extends StatefulWidget {
  const NewScreen({super.key});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  TextEditingController namecontroller =  TextEditingController();
  static const keyname  ="name";
  var namevalue = "no value avalble";

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    getvalue();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(
              height: 50,
            ),
                Text('shaves data',style: TextStyle(fontSize: 30,color: Colors.blue,fontWeight: FontWeight.bold),),
                SizedBox(height: 30,),
                TextFormField(
                  controller: namecontroller,
                  decoration: InputDecoration(
                    hintText: 'search',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                  ),
                ),
                SizedBox(height: 20,),
                ElevatedButton(onPressed: ()async{

                  var sharep = await SharedPreferences.getInstance();
                  await sharep.setString(keyname, namecontroller.text);
                  getvalue();
                }, child: Text('saved')),
                SizedBox(height: 30,),
                Text(namevalue,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.redAccent),)
        
          ],
        ),
      ),),
    );
  }
  
  void getvalue() async{
      var sharep = await SharedPreferences.getInstance();
      namevalue=sharep.getString(keyname)??"no value avalvle";
      setState(() {
        
      });

  }
}