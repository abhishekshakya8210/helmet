import 'package:flutter/material.dart';
import 'package:helmet/provider/slideprovider.dart';
import 'package:provider/provider.dart';

class SlidScreeen extends StatefulWidget {
  const SlidScreeen({super.key});

  @override
  State<SlidScreeen> createState() => _SlidScreeenState();
}

class _SlidScreeenState extends State<SlidScreeen> {
  //double value = 0.1;
  @override
  Widget build(BuildContext context) {
    final slideprovider = Provider.of<Slideprovider>(context);
    return Scaffold(
      body: Center(child:Column(children: [
        SizedBox(height: 20,),
        Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                height: 500,
                    color: Colors.blue.withOpacity(slideprovider.value),
                 child: Center(child: Text('DATA = 12'),),
                    ),
            ),
             Expanded(
              child: Container(
                height: 500,
                    color: Colors.red.withOpacity(slideprovider.value),
                 child: Center(child: Text('DATA = 32'),),
                    ),
            ),
          ],
        ),

        Slider(value: slideprovider.value, onChanged: (context){
        slideprovider.newvalue(context);
        })
      ],)),
    );
  }
}