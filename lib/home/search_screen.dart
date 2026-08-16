import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../doctor/doctor_profile_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController controller = TextEditingController();

  Timer? timer;

  bool loading = false;

  bool error = false;

  List doctors = [];

  Future searchDoctor(String keyword) async {
    if (keyword.trim().isEmpty) {
      setState(() {
        doctors = [];
      });

      return;
    }

    setState(() {
      loading = true;

      error = false;
    });

    try {
      var response = await http.post(
        Uri.parse(
          "https://devtechnical.com/NewApp/medical%20booking%20app/searchdoctor.php",
        ),

        body: {"search": keyword},
      );

      var data = jsonDecode(response.body);

      setState(() {
        doctors = data;

        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;

        error = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8FC),

      appBar: AppBar(
        elevation: 0,

        backgroundColor: Colors.white,

        iconTheme: const IconThemeData(color: Colors.black),

        title: const Text(
          "Search Doctor",

          style: TextStyle(color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: controller,

              autofocus: true,

              decoration: InputDecoration(
                hintText: "Search doctor...",

                prefixIcon: const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: BorderSide.none,
                ),
              ),

              onChanged: (value) {
                if (timer != null) {
                  timer!.cancel();
                }

                timer = Timer(const Duration(milliseconds: 500), () {
                  searchDoctor(value);
                });
              },
            ),

            const SizedBox(height: 20),

            if (loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (error)
              const Expanded(
                child: Center(
                  child: Text(
                    "Something went wrong",

                    style: TextStyle(fontSize: 18),
                  ),
                ),
              )
            else if (controller.text.isNotEmpty && doctors.isEmpty)
              const Expanded(
                child: Center(
                  child: Text(
                    "No Results Found",

                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: doctors.length,

                  itemBuilder: (context, index) {
                    var doctor = doctors[index];

                    return Card(
                      elevation: 2,

                      margin: const EdgeInsets.only(bottom: 15),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 28,

                          backgroundImage: NetworkImage(doctor["image"]),
                        ),

                        title: Text(
                          doctor["name"],

                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Text(doctor["specialization"]),

                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),

                        onTap: () {
                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) => DoctorProfileScreen(
                                doctorId: int.parse(doctor["id"].toString()),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
