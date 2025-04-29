import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../login/controllers/login_controller.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {

    String uid =
        FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [

          IconButton(
            onPressed: () {

              Provider.of<LoginController>(context,listen: false).logout(context);

            },
            icon: const Icon(Icons.logout),
          )

        ],
      ),

      body: FutureBuilder<DocumentSnapshot>(

        future: FirebaseFirestore.instance
            .collection("users")
            .doc(uid)
            .get(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              !snapshot.data!.exists) {
            return const Center(
              child: Text("No Data Found"),
            );
          }

          Map<String, dynamic> data =
          snapshot.data!.data()
          as Map<String, dynamic>;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                const SizedBox(height: 20),

                Text(
                  "Email : ${data['email']}",
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  "Mobile : ${data['mobile']}",
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}