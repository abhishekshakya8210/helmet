import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // Full user list
  final List<Map<String, String>> _allusers = [
    {"name": "Vivek Singh", "email": "vivek.singh622@gmail.com"},
    {"name": "Suman Yadav", "email": "suman.yadav641@gmail.com"},
    {"name": "Rahul Singh", "email": "rahul.singh232@gmail.com"},
    {"name": "Rohit Jain", "email": "rohit.jain369@gmail.com"},
    {"name": "Anjali Mehra", "email": "anjali.mehra685@gmail.com"},
    {"name": "Rahul Verma", "email": "rahul.verma138@gmail.com"},
    {"name": "Vivek Gupta", "email": "vivek.gupta590@gmail.com"},
    {"name": "Deepak Kumar", "email": "deepak.kumar637@gmail.com"},
    {"name": "Amit Patel", "email": "amit.patel861@gmail.com"},
    {"name": "Pooja Sharma", "email": "pooja.sharma153@gmail.com"},
    {"name": "Suman Patel", "email": "suman.patel402@gmail.com"},
    {"name": "Deepak Mehra", "email": "deepak.mehra288@gmail.com"},
    {"name": "Pooja Yadav", "email": "pooja.yadav666@gmail.com"},
    {"name": "Rohit Yadav", "email": "rohit.yadav144@gmail.com"},
    {"name": "Rohit Gupta", "email": "rohit.gupta234@gmail.com"},
    {"name": "Vivek Singh", "email": "vivek.singh663@gmail.com"},
    {"name": "Rohit Rao", "email": "rohit.rao136@gmail.com"},
    {"name": "Anjali Yadav", "email": "anjali.yadav411@gmail.com"},
    {"name": "Rohit Yadav", "email": "rohit.yadav458@gmail.com"},
    {"name": "Deepak Patel", "email": "deepak.patel100@gmail.com"},
    {"name": "Sneha Patel", "email": "sneha.patel937@gmail.com"},
    {"name": "Kavita Patel", "email": "kavita.patel181@gmail.com"},
    {"name": "Kavita Jain", "email": "kavita.jain249@gmail.com"},
    {"name": "Sneha Mehra", "email": "sneha.mehra922@gmail.com"},
    {"name": "Rohit Yadav", "email": "rohit.yadav711@gmail.com"},
    {"name": "Sneha Patel", "email": "sneha.patel305@gmail.com"},
    {"name": "Anjali Sharma", "email": "anjali.sharma498@gmail.com"},
    {"name": "Amit Singh", "email": "amit.singh142@gmail.com"},
    {"name": "Anjali Sharma", "email": "anjali.sharma136@gmail.com"},
    {"name": "Rohit Jain", "email": "rohit.jain833@gmail.com"},
    {"name": "Amit Kumar", "email": "amit.kumar375@gmail.com"},
    {"name": "Amit Gupta", "email": "amit.gupta632@gmail.com"},
    {"name": "Sneha Jain", "email": "sneha.jain567@gmail.com"},
    {"name": "Pooja Gupta", "email": "pooja.gupta293@gmail.com"},
    {"name": "Amit Mehra", "email": "amit.mehra772@gmail.com"},
    {"name": "Kavita Verma", "email": "kavita.verma913@gmail.com"},
    {"name": "Suman Singh", "email": "suman.singh200@gmail.com"},
    {"name": "Rohit Singh", "email": "rohit.singh163@gmail.com"},
    {"name": "Pooja Sharma", "email": "pooja.sharma907@gmail.com"},
    {"name": "Suman Rao", "email": "suman.rao514@gmail.com"},
    {"name": "Rohit Verma", "email": "rohit.verma854@gmail.com"},
    {"name": "Suman Mehra", "email": "suman.mehra943@gmail.com"},
    {"name": "Anjali Verma", "email": "anjali.verma714@gmail.com"},
    {"name": "Deepak Rao", "email": "deepak.rao444@gmail.com"},
    {"name": "Sneha Mehra", "email": "sneha.mehra120@gmail.com"},
    {"name": "Deepak Verma", "email": "deepak.verma828@gmail.com"},
    {"name": "Anjali Kumar", "email": "anjali.kumar763@gmail.com"},
    {"name": "Sneha Yadav", "email": "sneha.yadav788@gmail.com"},
    {"name": "Rahul Gupta", "email": "rahul.gupta406@gmail.com"},
    {"name": "Rahul Gupta", "email": "rahul.gupta502@gmail.com"},
    {"name": "Pooja Verma", "email": "pooja.verma266@gmail.com"},
    {"name": "Amit Singh", "email": "amit.singh654@gmail.com"},
    {"name": "Anjali Singh", "email": "anjali.singh665@gmail.com"},
    {"name": "Rahul Singh", "email": "rahul.singh355@gmail.com"},
    {"name": "Vivek Singh", "email": "vivek.singh728@gmail.com"},
    {"name": "Kavita Mehra", "email": "kavita.mehra220@gmail.com"},
    {"name": "Amit Jain", "email": "amit.jain820@gmail.com"},
    {"name": "Anjali Singh", "email": "anjali.singh800@gmail.com"},
    {"name": "Deepak Jain", "email": "deepak.jain92@gmail.com"},
    {"name": "Amit Yadav", "email": "amit.yadav905@gmail.com"},
    {"name": "Pooja Singh", "email": "pooja.singh943@gmail.com"},
    {"name": "Anjali Gupta", "email": "anjali.gupta456@gmail.com"},
    {"name": "Rohit Mehra", "email": "rohit.mehra492@gmail.com"},
    {"name": "Rahul Singh", "email": "rahul.singh191@gmail.com"},
    {"name": "Deepak Sharma", "email": "deepak.sharma468@gmail.com"},
    {"name": "Sneha Kumar", "email": "sneha.kumar624@gmail.com"},
    {"name": "Pooja Sharma", "email": "pooja.sharma962@gmail.com"},
    {"name": "Anjali Patel", "email": "anjali.patel878@gmail.com"},
    {"name": "Suman Patel", "email": "suman.patel48@gmail.com"},
    {"name": "Deepak Verma", "email": "deepak.verma903@gmail.com"},
    {"name": "Sneha Mehra", "email": "sneha.mehra888@gmail.com"},
    {"name": "Vivek Singh", "email": "vivek.singh38@gmail.com"},
    {"name": "Suman Jain", "email": "suman.jain602@gmail.com"},
    {"name": "Rohit Verma", "email": "rohit.verma456@gmail.com"},
    {"name": "Suman Kumar", "email": "suman.kumar407@gmail.com"},
    {"name": "Kavita Yadav", "email": "kavita.yadav232@gmail.com"},
    {"name": "Sneha Jain", "email": "sneha.jain705@gmail.com"},
    {"name": "Suman Yadav", "email": "suman.yadav430@gmail.com"},
    {"name": "Deepak Kumar", "email": "deepak.kumar955@gmail.com"},
    {"name": "Kavita Singh", "email": "kavita.singh898@gmail.com"},
    {"name": "Deepak Jain", "email": "deepak.jain219@gmail.com"},
    {"name": "Kavita Jain", "email": "kavita.jain359@gmail.com"},
    {"name": "Rohit Verma", "email": "rohit.verma506@gmail.com"},
    {"name": "Anjali Sharma", "email": "anjali.sharma265@gmail.com"},
    {"name": "Sneha Yadav", "email": "sneha.yadav161@gmail.com"},
    {"name": "Sneha Sharma", "email": "sneha.sharma863@gmail.com"},
    {"name": "Suman Mehra", "email": "suman.mehra830@gmail.com"},
    {"name": "Sneha Verma", "email": "sneha.verma131@gmail.com"},
    {"name": "Vivek Kumar", "email": "vivek.kumar926@gmail.com"},
    {"name": "Vivek Verma", "email": "vivek.verma97@gmail.com"},
    {"name": "Deepak Sharma", "email": "deepak.sharma679@gmail.com"},
    {"name": "Pooja Yadav", "email": "pooja.yadav343@gmail.com"},
    {"name": "Kavita Verma", "email": "kavita.verma39@gmail.com"},
    {"name": "Anjali Kumar", "email": "anjali.kumar972@gmail.com"},
    {"name": "Anjali Kumar", "email": "anjali.kumar15@gmail.com"},
    {"name": "Anjali Rao", "email": "anjali.rao422@gmail.com"},
    {"name": "Rohit Mehra", "email": "rohit.mehra81@gmail.com"},
    {"name": "Kavita Jain", "email": "kavita.jain483@gmail.com"},
    {"name": "Vivek Sharma", "email": "vivek.sharma729@gmail.com"},
    {"name": "Sneha Verma", "email": "sneha.verma339@gmail.com"},
  ];

  List<Map<String, String>> abhishek = [];

  @override
  void initState() {
    super.initState();
    abhishek = _allusers; // show all initially
  }

  void _runfilter(String enteredKeyword) {
    List<Map<String, String>> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allusers;
    } else {
      results = _allusers
          .where((user) =>
              user["name"]!.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    setState(() {
      abhishek = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Screen")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              onChanged: (value) => _runfilter(value),
              decoration: InputDecoration(
                hintText: 'Search name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: abhishek.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(5),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text((index + 1).toString()),
                    ),
                    title: Text(abhishek[index]['name']!),
                    subtitle: Text(abhishek[index]["email"]!),
                    trailing: const Icon(Icons.edit),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
