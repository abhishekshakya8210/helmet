import 'package:flutter/material.dart';

class Newcomponent extends StatefulWidget {
  const Newcomponent({super.key});

  @override
  State<Newcomponent> createState() => _NewcomponentState();
}

class _NewcomponentState extends State<Newcomponent> {
  int newselecter  = 0;
  List<Widget> pages = [
    Home(),
    Location(),
    Message(),
    Profile(),
    Lock()
  ];
   @override
  Widget build(BuildContext context) {
   
    return Scaffold(
     bottomNavigationBar: BottomNavigationBar(
      currentIndex: newselecter,
      selectedItemColor: Colors.purple,
      unselectedItemColor: Colors.grey,
      onTap: (value) {
        setState(() {
          newselecter = value;
        });
      },
      items: [
      BottomNavigationBarItem(icon: Icon(Icons.home),label: 'home'),
      BottomNavigationBarItem(icon: Icon(Icons.message),label: 'messages'),
      BottomNavigationBarItem(icon: Icon(Icons.location_city_sharp),label: 'location'),
      BottomNavigationBarItem(icon: Icon(Icons.lock),label: 'lock'),
      BottomNavigationBarItem(icon: Icon(Icons.person),label: 'profile'),
     ]),
      body:pages[newselecter]
      
    );
  }
}





class Home extends StatelessWidget {
   Home({super.key});
List name = [
    {
      "name1":"Mon,Apr 4, 10:00 AM to 10:45 AM",
      "name2":"❤️ Cenceled",
      "name3":"You can request another tour anytime . if you home quetion please content your agenst",
      "name4":"Golden Meadows",
      "name5":"st Caina Deffatder 1599",
      "name6":"\$4.36",
    },
    {
      "name1":"Mon,Apr 4, 10:00 AM to 10:45 AM",
      "name2":"❌ Cenceled",
      "name3":"You can request another tour anytime . if you home quetion please content your agenst",
      "name4":"Golden Meadows",
      "name5":"st Caina Deffatder 1599",
      "name6":"\$4.36",
    },
    {
      "name1":"Mon,Apr 4, 10:00 AM to 10:45 AM",
      "name2":"✅ Cenceled",
      "name3":"You can request another tour anytime . if you home quetion please content your agenst",
      "name4":"Golden Meadows",
      "name5":"st Caina Deffatder 1599",
      "name6":"\$4.36",
    },
    {
      "name1":"Mon,Apr 4, 10:00 AM to 10:45 AM",
      "name2":"❤️ Cenceled",
      "name3":"You can request another tour anytime . if you home quetion please content your agenst",
      "name4":"Golden Meadows",
      "name5":"st Caina Deffatder 1599",
      "name6":"\$4.36",
    }
  ];
 
  @override
  Widget build(BuildContext context) {
     final screenheight = MediaQuery.of(context).size.height;
    final screenwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
             Row(
               children: [
                Icon(Icons.arrow_back_ios,size: 23,color: Colors.black,),
                SizedBox(width: screenwidth*0.20,),
                
                 Text('Past Tuors',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
               ],
             ),
             SizedBox(height: screenheight*0.04,),
             //appwar compliteted -------------------------------

           Expanded(
             child: ListView.builder(
              itemCount: name.length,
              itemBuilder: (context,index){
                var data = name[index];
              return   Card(
                elevation: 5,
                 child: Container(
                  height: screenheight*0.6,
                 width: double.infinity,
                 
                 decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10)
                 ),
                 child: Center(child: Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['name1'],style: TextStyle(
                        fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black),),
                        SizedBox(height: screenheight*0.01,),
                        Text(data['name2'],style: TextStyle(
                        fontSize: 12,fontWeight: FontWeight.bold,color: Colors.red),),
                        SizedBox(height: screenheight*0.03,),
                         Text(data['name3'],style: TextStyle(
                        fontSize: 13,fontWeight: FontWeight.normal,color: Colors.black),),
                       SizedBox(height: screenheight*0.03,),
                       Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.pink,
                          borderRadius: BorderRadius.circular(10)
                        ),
                       ),
                        SizedBox(height: screenheight*0.02,),
                         Text(data['name4'],style: TextStyle(
                        fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black),),
                        SizedBox(height: screenheight*0.02,),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.location_city,color: Colors.blue,),
                                Text(data['name5'],style: TextStyle(
                        fontSize: 12,fontWeight: FontWeight.normal,color: Colors.grey),)
                              ],
                            ),
                             Text(data['name6'],style: TextStyle(
                        fontSize: 22,fontWeight: FontWeight.bold,color: Colors.blue),)
                          ],
                        )
                       
                        
                    ],
                   ),
                 ),),
                 ),
               );
             }),
           )
          ],
        ),
      ))
    );
  }
}



class Message extends StatelessWidget {
  const Message({super.key});

  @override
  Widget build(BuildContext context) {
    final screenheight = MediaQuery.of(context).size.height;
    final screenwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(child:Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
             Row(children: [
              Icon(Icons.arrow_back_ios,color: Colors.blue,),
              SizedBox(width: screenwidth*0.09,),
              Text('Profile',style: TextStyle(fontSize: 23,color: Colors.black,fontWeight: FontWeight.bold),)
             ],),//////////////////////////
               SizedBox(height: screenheight*0.03,),
               CircleAvatar(radius: 45,
                backgroundColor: Colors.blueAccent,
               ),
                Text('Abhishek shakya',style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold),),
                 Text('Text abhishekshakya@gmail.com',style: TextStyle(fontSize: 17,color: Colors.grey,fontWeight: FontWeight.normal),),
                   SizedBox(height: screenheight*0.03,),
                 Column(crossAxisAlignment: CrossAxisAlignment.start,
                 mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                     Text('Home search',style: TextStyle(fontSize: 16,color: Colors.blueGrey,fontWeight: FontWeight.bold),),
                       Clone(icon: Icons.history, name: 'Recently viewed'),
                        Clone(icon: Icons.favorite, name: 'My Favirote'),
                         Clone(icon: Icons.tv, name: 'Past tour'),
                          Text('General',style: TextStyle(fontSize: 16,color: Colors.blueGrey,fontWeight: FontWeight.bold),),
                       Clone(icon: Icons.home, name: 'Sell my home'),
                        Clone(icon: Icons.list, name: 'my listing'),
                         Clone(icon: Icons.settings, name: 'setting'),
             
                  ],
                 )
            ],
          ),
        ),),
      ),
    );
  }
}


class Clone extends StatelessWidget {
  final String name;
  final IconData icon;  // <-- Yeh change important hai!

  const Clone({
    super.key,
    required this.icon,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(name),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
      ),
    );
  }
}







class Location extends StatelessWidget {
  const Location({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('location'),),
    );
  }
}




class Lock extends StatelessWidget {
  const Lock({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Lock'),),
    );
  }
}




class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('profile'),),
    );
  }
}