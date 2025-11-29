import 'package:flutter/material.dart';

class GoodLooking extends StatefulWidget {
  const GoodLooking({super.key});

  @override
  State<GoodLooking> createState() => _GoodLookingState();
}

class _GoodLookingState extends State<GoodLooking> {
  int selecter = 0;
  @override
  Widget build(BuildContext context) {
    final screenheight = MediaQuery.of(context).size.height;
    final screenwidht =  MediaQuery.of(context).size.width;
    return Scaffold(
                floatingActionButton: FloatingActionButton(
                
                  backgroundColor: Colors.blue,
                  onPressed: (){},child: Icon(Icons.add,size: 30,color: Colors.white,),),
                  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,



      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selecter,
        onTap: (value) {
          
          setState(() {
            selecter =value;
          });

        
        },
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.update),label: 'watch'),
        BottomNavigationBarItem(icon: Icon(Icons.add_a_photo_sharp),label: 'add'),
      ]),
      body: SingleChildScrollView(
        child: Center(child:Column(
          children: [
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.blue,
              child: Padding(
                padding: const EdgeInsets.only(left: 10,right: 10),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    
                    Column(
                      children: [
                          SizedBox(height: screenheight*0.06,),
                             Text('Riotter',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white,),),
                             Text('Team folder',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.white60,),),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade400,
                            borderRadius: BorderRadius.circular(7),
                
                          ),
                          child: Center(child: Icon(Icons.search,color: Colors.white,),),
                        ),
                        SizedBox(width: 8,),
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade400,
                            borderRadius: BorderRadius.circular(7),
                
                          ),
                          child: Center(child: Icon(Icons.notification_add,color: Colors.white,),),
                        ),
                
                      ],
                    )
                  ],
                ),
              ),
            ),
           SizedBox(height: screenheight*0.02,),
        
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text('Storage',style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),),
                    Text(' 9.1/10GB',style: TextStyle(fontSize: 18,color: Colors.black38,fontWeight: FontWeight.bold),)
                  ],
                ),
                Text('Upgrate',style: TextStyle(fontSize: 18,color: Colors.blue,fontWeight: FontWeight.bold),)
              ],
             ),
           ),
           SizedBox(height: screenheight*0.02,),
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Row(children: [
              
              Common(name: 'sources', color: Colors.blue, width: 100),
              SizedBox(width: 5,),
                  Common(name: 'Docs', color: Colors.pink, width: 80),
                  SizedBox(width: 5,),
                   Common(name: 'Images', color: Colors.yellow, width: 70),
                   SizedBox(width: 5,),
                   Common(name: '          ', color: Colors.white, width: 70),
        
             ],),////////////////////////
           ),
             SizedBox(height: screenheight*0.02,),
             Padding(
               padding: const EdgeInsets.only(left: 8,right: 230,),
               child: Text('Recently Updates',style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),),
             ),
        
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Iconic(icon: Icon(Icons.search,color: Colors.red,size: 40,)),
                  SizedBox(width: 10,),
                  Iconic(icon: Icon(Icons.notification_important,color: Colors.green,size: 40,)),
                  SizedBox(width: 10,),
                  Iconic(icon: Icon(Icons.messenger,color: Colors.yellow,size: 40,)),
                ],
               ),
             ),
              SizedBox(height: screenheight*0.02,),
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Projects',style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),),
                  Text('Create New',style: TextStyle(fontSize: 14,color: Colors.blue,fontWeight: FontWeight.bold),),
                ],
               ),
             ),
        
        
          // Container(
          //   height: 80,
          //   child: Center(
          //     child: Card(
          //       child: ListTile(
          //         leading: Icon(Icons.document_scanner,color: Colors.pink,size: 30,),
          //         title: Text('data'),
          //         trailing: Icon(Icons.menu),
          //       ),
          //     ),
          //   ),
          // )
        
          Namesvalue(name: 'Checkbox'),
          Namesvalue(name: 'Timeline'),
          Namesvalue(name: 'Comeback'),
          Namesvalue(name: 'Mainthing'),
        Namesvalue(name: 'Checkbox'),
          Namesvalue(name: 'Timeline'),
          Namesvalue(name: 'Comeback'),
          Namesvalue(name: 'Mainthing'),
        
        
          ],
        ),),
      ),
    );
  }
}



class Common extends StatelessWidget {
  final String name;
  final Color color;
  final double width;

  const Common({
    super.key,
    required this.name,
    required this.color,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 8,
          width: width,
          color: color,
        ),
        const SizedBox(height: 4),
        Text(
          name,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}



class Iconic extends StatelessWidget {
   final Icon icon;
Iconic({super.key,
required this.icon,
});

  @override
  Widget build(BuildContext context) {
    return Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Center(child: icon),
                );
  }
}

class Namesvalue extends StatelessWidget {
  String name;
   Namesvalue({super.key,
  required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
          height: 80,
          child: Center(
            child: Card(
              child: ListTile(
                leading: Icon(Icons.document_scanner,color: Colors.pink,size: 30,),
                title: Text(name),
                trailing: Icon(Icons.menu),
              ),
            ),
          ),
        );

  }
}