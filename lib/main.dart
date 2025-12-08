import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:helmet/chat/chatui.dart';
import 'package:helmet/chekbox_radiobox/checkscreen.dart';
import 'package:helmet/loginauthatication/create.dart';
import 'package:helmet/flag/flagwithnumber.dart';
import 'package:helmet/interviewquetion/Loginotp.dart';
import 'package:helmet/interviewquetion/otpvarificaion.dart';
import 'package:helmet/interviewquetion/signup.dart';
import 'package:helmet/interviewquetion/undifine.dart';
import 'package:helmet/newcrudstyle/creation.dart';
import 'package:helmet/paynew/payment.dart';
import 'package:helmet/practiceapiandmanythinks/mcsquere.dart';
import 'package:helmet/provider/api_1provider.dart';
import 'package:helmet/provider/loginprovider.dart';
import 'package:helmet/provider/mcsquerprovider.dart';
import 'package:helmet/providerscreen/api_1.dart';
import 'package:helmet/provider/countprovider.dart';
import 'package:helmet/provider/slideprovider.dart';
import 'package:helmet/providerscreen/apiwithshareprafrence.dart';
import 'package:helmet/providerscreen/asm.dart';
import 'package:helmet/providerscreen/cartomscreen.dart';
import 'package:helmet/providerscreen/diya.dart';
import 'package:helmet/providerscreen/dumiapi.dart';
import 'package:helmet/providerscreen/dumy2.dart';
import 'package:helmet/providerscreen/loginotpscreaan.dart';
import 'package:helmet/providerscreen/massagescreen.dart';
import 'package:helmet/providerscreen/newcomponent.dart';
import 'package:helmet/providerscreen/objects.dart';
import 'package:helmet/providerscreen/pro.dart';
import 'package:helmet/providerscreen/pro2.dart';
import 'package:helmet/providerscreen/product.dart';
import 'package:helmet/providerscreen/screen_1.dart';
import 'package:helmet/providerscreen/slid.dart';
import 'package:helmet/serachiteams/searchscreen.dart';
import 'package:helmet/sharefrefrence/new.dart';
import 'package:helmet/sharefrefrence/sharep.dart';
import 'package:helmet/someapi/loginwithcode.dart';
import 'package:helmet/uipart/cheking.dart';
import 'package:helmet/uipart/goodlooking.dart';
import 'package:helmet/uiusinglogic/sliditon.dart';
import 'package:helmet/whataap/whatapp.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

import 'package:firebase_database/firebase_database.dart';   

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
             FirebaseDatabase.instance.databaseURL =
    "https://helmet-26af7-default-rtdb.firebaseio.com/";

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=>Countprovider()),
      ChangeNotifierProvider(create: (_)=>Slideprovider()),
      ChangeNotifierProvider(create: (_)=>Api1provider()),
      ChangeNotifierProvider(create: (_)=>Loginprovider()),
      ChangeNotifierProvider(create: (_)=>Mcsquerprovider()),
      ChangeNotifierProvider(create: (_)=>Slideprovider()),
    ],
    child: MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:Cheking()
      //Sliditon()
      //Mcsquere()
      //Creation()
      //Createscreen()
      //Apiwithshareprafrence()
      //Newcomponent()
      //Objext()
      //Product1()
     // Diya()//////////////////// this api is very good api and i am very happy to use it
      //Pro2Screen()
      //ProScreen()
     // MassageScreen()
      /////////////Ui BASE PROJECT////////////////////////////
      //DumiApi()
      //Dumi3Api()
       //SmsApiScreen()
     // Dumi2Api()
      //CastomScreen()
      //GoodLooking()

////////////////////////////////////////////////////////////////////////////////////////////
      // Loginwithcode()
      //ApiScreeen_1()
      //SlidScreeen()
      //CountScreeen()
      ////////////////////provider works////////
      //**************interview page********/
     // SignUpPage(),
     //VerifyOtpPage()
     //LoginPage()
     //VerifyLoginOtpPage()

      //**************interview page********/
     // Sharep()//------------------------------------
    // NewScreen()//----------------------------------------------------------shareprefrence save data in over app
      //CheckScreen()
      //DataScreen(),
      //PaymentMethodPage()
      //Flag()
      //Chating()
      //SplashScreeen(),
      // Create()
      //Login(),
      //SearchScreen()
    ),
    
    );
    
  }
}

//WhatsAppLauncher()
      
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }








//  if (response.statusCode == 200) {
//         return {"success": true, "data": jsonDecode(response.body)};
//       } else {
//         return {"success": false, "error": jsonDecode(response.body)};
//       }
//     } catch (e) {
//       return {"success": false, "error": e.toString()};
//     }
//     }