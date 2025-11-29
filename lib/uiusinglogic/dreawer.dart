import 'package:flutter/material.dart';

class Driver extends StatefulWidget {
  const Driver({super.key});

  @override
  State<Driver> createState() => _DriverState();
}

class _DriverState extends State<Driver> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Drawer menu'),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
                child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.orange,),
                    Text('\nabhishek'),
                  ],
                )

              ),
             Column(
              children: [
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text('Home'),
                ),
                ListTile(
                  leading: Icon(Icons.shop),
                  title: Text('shopping'),
                ),
                ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('LogOut'),
                )

              ],
             )
            
            
          ],
        ),
      ),

      body: Center(child: Text('data'),),
    );
  }
}