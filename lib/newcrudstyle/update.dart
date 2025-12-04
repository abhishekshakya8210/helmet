import 'package:flutter/material.dart';
import 'package:helmet/newcrudstyle/crudtutorial.dart';

class Update extends StatelessWidget {
  

   Update({super.key,
   required this.emailcontroller,
   required this.passwordcontroller,
   required this.id,
  
  });
  
TextEditingController emailcontroller;
TextEditingController passwordcontroller;
String id;


  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      showDialog(context: context, builder: (context){
        return AboutDialog(
          children: [
                Column(
          children: [
            Text('crud opration'),
            SizedBox(height: 20,),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                hintText: 'email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
             SizedBox(height: 20,),
            TextFormField(
              controller: passwordcontroller,
              
              decoration: InputDecoration(
                hintText: 'password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
              Crudtutorial().Update(emailcontroller.text,
               passwordcontroller.text,id
               );
         
            }, 
            child: Text('update'))
          ],
        ),
          ],
        );
      });
    }, 
    icon: Icon(Icons.edit));
  }
}