import 'package:flutter/material.dart';
import 'package:helmet/practiceapiandmanythinks/mcsquerotp.dart';
import 'package:helmet/provider/mcsquerprovider.dart';
import 'package:provider/provider.dart';


class Mcsquere extends StatefulWidget {
  const Mcsquere({super.key});

  @override
  State<Mcsquere> createState() => _McsquereState();
}

class _McsquereState extends State<Mcsquere> {


  @override
  Widget build(BuildContext context) {
    final mcsquerprovider = Provider.of<Mcsquerprovider>(context);
    return Scaffold(
  body:Padding(
    padding: const EdgeInsets.all(16.0),
    child: Center(child: Form(
      key: mcsquerprovider.keyform,
      child: Column(
        children: [
          SizedBox(height: 30,),
          Text('Login',style: TextStyle(fontSize: 20),),
            SizedBox(height: 30,),
        
          TextFormField(
            keyboardType: TextInputType.number,
            maxLength: 10,
            controller: mcsquerprovider.phonecontroller,
            validator: (value) {
              if(value==null||value.isEmpty){
                return 'enter your mobile';
              }
            },
            decoration: InputDecoration(
              hintText: 'mobile'
            ),
          ),
          ElevatedButton(onPressed: (){
            if(mcsquerprovider.keyform.currentState!.validate()){
              mcsquerprovider.login(
                mcsquerprovider.phonecontroller.text,
              );
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Mcsquerotp(phone: mcsquerprovider.phonecontroller.text)));
            }
          },
          style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.blue,shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10)
          )),
           child: Text('Login',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),))
        ],
      ),
    )),
  )
);
 }
}