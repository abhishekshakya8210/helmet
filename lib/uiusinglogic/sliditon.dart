import 'package:flutter/material.dart';
import 'package:helmet/provider/slideprovider.dart';
import 'package:provider/provider.dart';

class Sliditon extends StatefulWidget {
  const Sliditon({super.key});

  @override
  State<Sliditon> createState() => _SliditonState();
}

class _SliditonState extends State<Sliditon> {
 
  @override
  Widget build(BuildContext context) {
    final slideprovider = Provider.of<Slideprovider>(context);
    return Scaffold(
      body: Center(child:Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(height: 500,
                width: double.infinity,
                color: Colors.blue.withOpacity(slideprovider.value),
                ),
              ),
               Expanded(
            child: Container(height: 500,
            width: double.infinity,
            color: Colors.red.withOpacity(slideprovider.value),
            ),
          ),
       
            ],
          ),
             SizedBox(height: 30,),
          Slider(value: slideprovider.value, onChanged:(context){
            setState(() {
              slideprovider.value = context;
            });
            
          } )
        ],
      )),
    );
  }
}