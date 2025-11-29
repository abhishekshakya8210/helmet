import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Dumi2Api extends StatefulWidget {
  const Dumi2Api({super.key});

  @override
  State<Dumi2Api> createState() => _Dumi2ApiState();
}

class _Dumi2ApiState extends State<Dumi2Api> {
  List<dynamic> abhishek = [];

  Future<void> fachingdata() async {
    var response = await http.get(
      Uri.parse('https://fake-json-api.mock.beeceptor.com/companies'),
    );

    if (response.statusCode == 200) {
      setState(() {
        abhishek = jsonDecode(response.body);
      });
    } else {
      print('error ${response.body}');
    }
  }

  @override
  void initState() {
    super.initState();
    fachingdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: abhishek.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: abhishek.length,
              itemBuilder: (context, index) {
                var user = abhishek[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Abhi(title: "ID", value: user["id"].toString()),
                        Abhi(title: "Name", value: user["name"]),
                        Abhi(title: "address", value: user["address"]),
                        Abhi(title: "Empoloyee", value: user["employeeCount"].toString()),
                        Abhi(title: "industry", value: user["industry"]),
                        Abhi(title: "marketCap", value: user["marketCap"].toString()),
                        Abhi(title: "Country", value: user["country"]),
                        Abhi(title: "domain", value: user["domain"]),
                        Abhi(title: "Zip", value: user["zip"]),
                          Abhi(title: "ceoName", value: user["ceoName"]),
                        const SizedBox(height: 10),

                        /// IMAGE FIXED
                        Container(
                          height: 120,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: NetworkImage(user["logo"]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class Abhi extends StatelessWidget {
  final String title;
  final String value;

  const Abhi({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold)),
          Text(value,
              style: const TextStyle(
                  fontSize: 15,
                  color: Colors.blue)),
        ],
      ),
    );
  }
}
