import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_notes/ui_page/add_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  FirebaseFirestore? firestore;

  String? userId ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    firestore =FirebaseFirestore.instance;
    getUserId();
  }

  void getUserId () async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = prefs.getString("uid") ?? "";
    setState(() {
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Firebase Notes")),
      body: Container(
        child: StreamBuilder(
          stream: firestore!.collection("users ").doc(userId!).collection("notes").snapshots(),
          builder: (_, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            if (snap.hasError) {
              return Center(child: Text('Error : ${snap.error}'));
            }

            if (snap.hasData) {
              return snap.data!.docs.isNotEmpty
                  ? ListView.builder(
                  itemCount: snap.data!.docs.length,
                  itemBuilder: (_, index) {
                    Map<String,dynamic> eachDoc = snap.data!.docs[index].data();
                    return Card(child: ListTile(
                      title: Text(eachDoc["title"]),
                      subtitle: Text(eachDoc["disc"]),
                      // leading: Text("data"),
                    ),);
                  })
                  : Center(child: Text("No Notes Yet !!"));
            }

            return Container();
          },
        ),
        /*width: double.infinity,
        child: FutureBuilder(future: firestore!.collection("notes").get(), builder: (_ , snap) {


          return Container();
        }),*/
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
