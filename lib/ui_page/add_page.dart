import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddPage extends StatefulWidget {
  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  FirebaseFirestore? firestore;

  TextEditingController titleController = TextEditingController();

  TextEditingController disController = TextEditingController();
  String userId = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    firestore = FirebaseFirestore.instance;
    getUserId();

  }
  void getUserId () async {
    SharedPreferences prfs =await SharedPreferences.getInstance();
    userId = prfs.getString("uid") ?? "";
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Page"),),
      body: Container(
        width: double.infinity,
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  minLines: 1,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hint: Text("Title"),
                    label: Text("Title"),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(width: 2 , color: Colors.lightBlue),
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                TextField(
                  controller: disController,
                  maxLines: 5,
                  minLines: 4,
                  decoration: InputDecoration(
                    hint: Text("Discription"),
                    label: Text("Discription"),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(width: 2 , color: Colors.lightBlue),
                    ),
                  ),
                ),
                SizedBox(height: 30,),

                ElevatedButton(onPressed: (){
                  firestore!.collection("users ").doc(userId).collection("notes").add({
                    "title" : titleController.text,
                    "disc" : disController.text,
                    "created_at" : DateTime.now().millisecondsSinceEpoch,
                  });
                  Navigator.pop(context);
                }, child: Text("Save"))

              ],
            ),
          ),
        ),
      ),
    );
  }
}
