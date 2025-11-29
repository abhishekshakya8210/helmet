import 'package:flutter/material.dart';

class Chating extends StatefulWidget {
  const Chating({super.key});

  @override
  State<Chating> createState() => _ChatingState();
}

class _ChatingState extends State<Chating> {
  TextEditingController messagecontroller = TextEditingController();
   List<String> name = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Hello chatting app'),),
      ),
      body: Center(child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 200,left: 5,top: 20,),
            child: Container(
              height: 40,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(child: Text('data',style: TextStyle(fontSize: 18,color: Colors.white),)),
            ),
          ),
           Padding(
            padding: const EdgeInsets.only(right: 5,left: 200,top: 20,),
            child: Container(
              height: 40,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(child: Text('you reply',style: TextStyle(fontSize: 18,color: Colors.white),)),
            ),
          ),
           
           ///////////// use the listview builder////////
           
         Expanded(
           child: ListView.builder(
            itemCount: name.length,
            itemBuilder: (context,index){
            return  Padding(
              padding: const EdgeInsets.only(right: 5,left: 200,top: 20,),
              child: Container(
                height: 40,
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(name[index],style: TextStyle(fontSize: 18,color: Colors.white),)),
              ),
            );
            
           }),
         ),  
SizedBox(height: 50,),
        Container(
          height: 55,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black38,
            borderRadius: BorderRadius.circular(10),
            
          ),
          child: Row(children: [
            Expanded(
              child: TextFormField(
                controller: messagecontroller,

                decoration: InputDecoration(
                  hintText: 'type here',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            
            GestureDetector(
              onTap: () {
                
                  if(messagecontroller.text.isNotEmpty){
                   setState(() {
                     name.add(messagecontroller.text);
                   });
                   messagecontroller.clear();
                  }
                
              },
              child: Icon(Icons.send,size: 40,color: Colors.green,))
          ],),
        )



        ],
      ),),
    );
  }
}